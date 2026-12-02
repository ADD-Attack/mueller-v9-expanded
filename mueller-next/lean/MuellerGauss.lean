/-
The Gauss equation for a `T = const` slice of a 4-metric, in coordinates, fully proved; and its
flat-slice consequence `D = cof K`, which the parent order used as a textbook step
(MuellerSlice.lean, header "Setting"; REPORT.md "What Lean doesn't cover", first bullet).
Ticket 20261201-producer-mueller-next. Internal; not for publication.

Index 0 is the slice time `T`; indices `k.succ` (k : Fin 3) are the slice coordinates.
Curvature is the coordinate formula of the parent order, copied verbatim from
MuellerCurv.lean:22-41 (order 20261130-einstein-625843dd-r2) so this file builds on its own.
-/
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic

open Matrix

namespace MuellerGauss

/-! ### Definitions copied verbatim from the parent order (MuellerCurv.lean:22-41, MuellerSlice.lean:25) -/

/-- Partial derivative in the `i`-th coordinate. -/
noncomputable def pd {n : ℕ} (i : Fin n) (f : (Fin n → ℝ) → ℝ) (p : Fin n → ℝ) : ℝ :=
  deriv (fun t => f (Function.update p i t)) (p i)

/-- Christoffel symbol of the first kind `Γ_{m,jk}` from the first derivatives `d1 i j k = ∂_k g_ij`. -/
noncomputable def chr {n : ℕ} (d1 : Fin n → Fin n → Fin n → ℝ) (m j k : Fin n) : ℝ :=
  (d1 m j k + d1 m k j - d1 j k m) / 2

/-- `R_abcd` from the inverse metric and the first and second derivatives of the metric,
`d2 i j k l = ∂_l ∂_k g_ij`. -/
noncomputable def jetRiem {n : ℕ} (gi : Matrix (Fin n) (Fin n) ℝ) (d1 : Fin n → Fin n → Fin n → ℝ)
    (d2 : Fin n → Fin n → Fin n → Fin n → ℝ) (a b c d : Fin n) : ℝ :=
  (d2 a d b c + d2 b c a d - d2 a c b d - d2 b d a c) / 2 +
    ∑ p, ∑ q, gi p q * (chr d1 p b c * chr d1 q a d - chr d1 p b d * chr d1 q a c)

/-- Riemann tensor `R_abcd` of a metric on `ℝⁿ` in coordinates. -/
noncomputable def riem {n : ℕ} (g : (Fin n → ℝ) → Matrix (Fin n) (Fin n) ℝ) (p : Fin n → ℝ) :
    Fin n → Fin n → Fin n → Fin n → ℝ :=
  jetRiem (g p)⁻¹ (fun i j k => pd k (fun q => g q i j) p)
    (fun i j k l => pd l (pd k (fun q => g q i j)) p)

/-- Cofactor matrix. -/
def cof (K : Matrix (Fin 3) (Fin 3) ℝ) : Matrix (Fin 3) (Fin 3) ℝ := (adjugate K)ᵀ

/-! ### 1. The algebraic core: the inverse metric in ADM form -/

/-- The inverse of a 4-metric written with lapse and shift: `g⁰⁰ = 1/s`, `g⁰ˡ = −βˡ/s`,
`gᵏˡ = hᵏˡ + βᵏβˡ/s`, where `hi = h⁻¹` is the inverse slice metric, `β^k` the shift and
`s = g₀₀ − β_k β^k` (`= −N²`, minus the squared lapse). -/
noncomputable def admInv (s : ℝ) (bu : Fin 3 → ℝ) (hi : Matrix (Fin 3) (Fin 3) ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.of fun i j =>
    Fin.cases (Fin.cases s⁻¹ (fun l => -(s⁻¹ * bu l)) j)
      (fun k => Fin.cases (-(s⁻¹ * bu k)) (fun l => hi k l + s⁻¹ * bu k * bu l) j) i

/-- `Ĝ_bc = Γ_{0,bc} − β^k Γ_{k,bc}` (spatial `b, c`): `N` times the extrinsic curvature. In the
usual notation `Ĝ_bc = ½(D_b β_c + D_c β_b − ∂_T h_bc)`; see `ghat_eq_adm`. -/
noncomputable def ghat (d1 : Fin 4 → Fin 4 → Fin 4 → ℝ) (bu : Fin 3 → ℝ) (b c : Fin 3) : ℝ :=
  chr d1 0 b.succ c.succ - ∑ k, bu k * chr d1 k.succ b.succ c.succ

/-- Spatial parts of the metric jets. -/
def sp1 (d1 : Fin 4 → Fin 4 → Fin 4 → ℝ) : Fin 3 → Fin 3 → Fin 3 → ℝ :=
  fun i j k => d1 i.succ j.succ k.succ

def sp2 (d2 : Fin 4 → Fin 4 → Fin 4 → Fin 4 → ℝ) : Fin 3 → Fin 3 → Fin 3 → Fin 3 → ℝ :=
  fun i j k l => d2 i.succ j.succ k.succ l.succ

set_option simprocs false in
/-- **Gauss equation, jet level.** If the inverse 4-metric has the ADM form `admInv s bu hi`, then
for spatial indices the spacetime curvature formula equals the slice curvature formula (built from
`hi` and the spatial jets only) plus `s⁻¹ (Ĝ_bc Ĝ_ad − Ĝ_bd Ĝ_ac)`. Pure algebra: no hypothesis on
the jets at all. (Simprocs are off so that `Fin.succ 0` is not rewritten to the literal `1`, which
would block `Fin.cases_succ`.) -/
theorem gauss_jet (s : ℝ) (bu : Fin 3 → ℝ) (hi : Matrix (Fin 3) (Fin 3) ℝ)
    (d1 : Fin 4 → Fin 4 → Fin 4 → ℝ) (d2 : Fin 4 → Fin 4 → Fin 4 → Fin 4 → ℝ) (a b c d : Fin 3) :
    jetRiem (admInv s bu hi) d1 d2 a.succ b.succ c.succ d.succ =
      jetRiem hi (sp1 d1) (sp2 d2) a b c d +
        s⁻¹ * (ghat d1 bu b c * ghat d1 bu a d - ghat d1 bu b d * ghat d1 bu a c) := by
  simp only [jetRiem, ghat, sp1, sp2, chr, admInv, Matrix.of_apply, Fin.sum_univ_succ,
    Fin.sum_univ_zero, Fin.cases_zero, Fin.cases_succ]
  ring

set_option simprocs false in
/-- **The ADM inverse.** For a symmetric 4×4 matrix `G` whose spatial block `h` is invertible,
with `β_k = G₀ₖ`, `β^k = (h⁻¹ β)^k` and `s = G₀₀ − β_k β^k ≠ 0`, the inverse is `admInv s β^· h⁻¹`. -/
theorem adm_inv_mul (G : Matrix (Fin 4) (Fin 4) ℝ) (h hi : Matrix (Fin 3) (Fin 3) ℝ)
    (bl bu : Fin 3 → ℝ) (s : ℝ)
    (hG : ∀ i j, G i j = G j i) (hh : ∀ i j, G i.succ j.succ = h i j) (hb : ∀ k, G 0 k.succ = bl k)
    (hih : hi * h = 1) (hbu : bu = hi *ᵥ bl) (hP2 : bu ᵥ* h = bl)
    (hsdef : s = G 0 0 - ∑ k, bl k * bu k) (hs : s ≠ 0) :
    admInv s bu hi * G = 1 := by
  have hb' : ∀ k, G k.succ 0 = bl k := fun k => (hG _ _).trans (hb k)
  have hss : s * s⁻¹ = 1 := mul_inv_cancel₀ hs
  have hsd := hsdef
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero] at hsd
  ext i j
  refine Fin.cases ?_ (fun i => ?_) i <;> refine Fin.cases ?_ (fun j => ?_) j
  · -- (0, 0)
    rw [Matrix.one_apply_eq]
    simp only [Matrix.mul_apply, Fin.sum_univ_succ, Fin.sum_univ_zero, admInv, Matrix.of_apply,
      Fin.cases_zero, Fin.cases_succ, hb']
    linear_combination (-s⁻¹) * hsd + hss
  · -- (0, succ j)
    rw [Matrix.one_apply_ne (Fin.succ_ne_zero j).symm]
    have E2 := congrFun hP2 j
    simp only [Matrix.vecMul_apply_eq_sum, Fin.sum_univ_succ, Fin.sum_univ_zero] at E2
    simp only [Matrix.mul_apply, Fin.sum_univ_succ, Fin.sum_univ_zero, admInv, Matrix.of_apply,
      Fin.cases_zero, Fin.cases_succ, hb, hh]
    linear_combination (-s⁻¹) * E2
  · -- (succ i, 0)
    rw [Matrix.one_apply_ne (Fin.succ_ne_zero i)]
    have E3 := congrFun hbu i
    simp only [Matrix.mulVec_apply_eq_sum, Fin.sum_univ_succ, Fin.sum_univ_zero] at E3
    simp only [Matrix.mul_apply, Fin.sum_univ_succ, Fin.sum_univ_zero, admInv, Matrix.of_apply,
      Fin.cases_zero, Fin.cases_succ, hb']
    linear_combination (-1 : ℝ) * E3 + (s⁻¹ * bu i) * hsd + (-bu i) * hss
  · -- (succ i, succ j)
    have hδ : (1 : Matrix (Fin 4) (Fin 4) ℝ) i.succ j.succ = (1 : Matrix (Fin 3) (Fin 3) ℝ) i j := by
      by_cases hij : i = j
      · subst hij; rw [Matrix.one_apply_eq, Matrix.one_apply_eq]
      · rw [Matrix.one_apply_ne hij, Matrix.one_apply_ne (fun e => hij (Fin.succ_inj.mp e))]
    rw [hδ]
    have E1 := congrFun (congrFun hih i) j
    simp only [Matrix.mul_apply, Fin.sum_univ_succ, Fin.sum_univ_zero] at E1
    have E2 := congrFun hP2 j
    simp only [Matrix.vecMul_apply_eq_sum, Fin.sum_univ_succ, Fin.sum_univ_zero] at E2
    simp only [Matrix.mul_apply, Fin.sum_univ_succ, Fin.sum_univ_zero, admInv, Matrix.of_apply,
      Fin.cases_zero, Fin.cases_succ, hb, hh]
    linear_combination E1 + (s⁻¹ * bu i) * E2

/-- The spatial block, the lower shift, the upper shift and `s = −N²` of a 4×4 matrix. -/
def hOf (G : Matrix (Fin 4) (Fin 4) ℝ) : Matrix (Fin 3) (Fin 3) ℝ := Matrix.of fun i j => G i.succ j.succ
def blOf (G : Matrix (Fin 4) (Fin 4) ℝ) : Fin 3 → ℝ := fun k => G 0 k.succ
noncomputable def buOf (G : Matrix (Fin 4) (Fin 4) ℝ) : Fin 3 → ℝ := (hOf G)⁻¹ *ᵥ blOf G
noncomputable def sOf (G : Matrix (Fin 4) (Fin 4) ℝ) : ℝ := G 0 0 - ∑ k, blOf G k * buOf G k

theorem adm_inverse (G : Matrix (Fin 4) (Fin 4) ℝ) (hG : ∀ i j, G i j = G j i)
    (hdet : IsUnit (hOf G).det) (hs : sOf G ≠ 0) :
    G⁻¹ = admInv (sOf G) (buOf G) (hOf G)⁻¹ := by
  apply Matrix.inv_eq_left_inv
  have hsym : (hOf G)ᵀ = hOf G := by
    ext i j; simp only [Matrix.transpose_apply, hOf, Matrix.of_apply]; exact hG _ _
  have hiT : ((hOf G)⁻¹)ᵀ = (hOf G)⁻¹ := by rw [Matrix.transpose_nonsing_inv, hsym]
  have hih : (hOf G)⁻¹ * hOf G = 1 := Matrix.nonsing_inv_mul _ hdet
  have hP2 : buOf G ᵥ* hOf G = blOf G := by
    have e1 : buOf G = blOf G ᵥ* (hOf G)⁻¹ := by
      rw [buOf, ← Matrix.vecMul_transpose, hiT]
    rw [e1, Matrix.vecMul_vecMul, hih, Matrix.vecMul_one]
  exact adm_inv_mul G (hOf G) (hOf G)⁻¹ (blOf G) (buOf G) (sOf G) hG (fun i j => rfl)
    (fun k => rfl) hih rfl hP2 rfl hs

/-! ### 2. From a metric field to the jets: the slice metric and its derivatives -/

/-- The induced metric of the slice `T = c`, in the slice coordinates `x`. -/
def sliceMetric (g : (Fin 4 → ℝ) → Matrix (Fin 4) (Fin 4) ℝ) (c : ℝ) :
    (Fin 3 → ℝ) → Matrix (Fin 3) (Fin 3) ℝ :=
  fun x => Matrix.of fun i j => g (Fin.cons c x) i.succ j.succ

/-- A slice-coordinate derivative is the spacetime derivative in the matching coordinate. -/
theorem pd_cons (F : (Fin 4 → ℝ) → ℝ) (c : ℝ) (k : Fin 3) (x : Fin 3 → ℝ) :
    pd k (fun y => F (Fin.cons c y)) x = pd k.succ F (Fin.cons c x) := by
  simp only [pd, Fin.cons_update, Fin.cons_succ]

theorem pd2_cons (F : (Fin 4 → ℝ) → ℝ) (c : ℝ) (k l : Fin 3) (x : Fin 3 → ℝ) :
    pd l (pd k (fun y => F (Fin.cons c y))) x = pd l.succ (pd k.succ F) (Fin.cons c x) := by
  have e : pd k (fun y => F (Fin.cons c y)) = fun y => pd k.succ F (Fin.cons c y) := by
    funext y; exact pd_cons F c k y
  rw [e]; exact pd_cons (pd k.succ F) c l x

/-- The slice curvature is the jet formula with the spatial jets of the spacetime metric. -/
theorem riem_slice (g : (Fin 4 → ℝ) → Matrix (Fin 4) (Fin 4) ℝ) (p : Fin 4 → ℝ) :
    riem (sliceMetric g (p 0)) (Fin.tail p) =
      jetRiem (hOf (g p))⁻¹ (sp1 fun i j k => pd k (fun q => g q i j) p)
        (sp2 fun i j k l => pd l (pd k (fun q => g q i j)) p) := by
  have hp : (Fin.cons (p 0) (Fin.tail p) : Fin 4 → ℝ) = p := Fin.cons_self_tail p
  unfold riem
  have h0 : sliceMetric g (p 0) (Fin.tail p) = hOf (g p) := by
    ext i j; simp only [sliceMetric, hOf, Matrix.of_apply, hp]
  rw [h0]
  congr 1
  · funext i j k
    simp only [sp1]
    have e := pd_cons (fun q => g q i.succ j.succ) (p 0) k (Fin.tail p)
    rw [hp] at e
    exact e
  · funext i j k l
    simp only [sp2]
    have e := pd2_cons (fun q => g q i.succ j.succ) (p 0) k l (Fin.tail p)
    rw [hp] at e
    exact e

/-! ### 3. The Gauss equation -/

/-- `Ĝ` of a metric field at a point (built from its first derivatives and its ADM shift). -/
noncomputable def ghatAt (g : (Fin 4 → ℝ) → Matrix (Fin 4) (Fin 4) ℝ) (p : Fin 4 → ℝ) (b c : Fin 3) : ℝ :=
  ghat (fun i j k => pd k (fun q => g q i j) p) (buOf (g p)) b c

/-- **The Gauss equation in coordinates (any 4-metric, any `T = const` slice).** At a point where
the metric is symmetric, the slice metric is invertible and `s = g₀₀ − β_kβ^k ≠ 0`:
`⁴R_abcd = ³R_abcd + s⁻¹ (Ĝ_bc Ĝ_ad − Ĝ_bd Ĝ_ac)` for all spatial `a, b, c, d`. -/
theorem gauss_equation (g : (Fin 4 → ℝ) → Matrix (Fin 4) (Fin 4) ℝ) (p : Fin 4 → ℝ)
    (hG : ∀ i j, g p i j = g p j i) (hdet : IsUnit (hOf (g p)).det) (hs : sOf (g p) ≠ 0)
    (a b c d : Fin 3) :
    riem g p a.succ b.succ c.succ d.succ =
      riem (sliceMetric g (p 0)) (Fin.tail p) a b c d +
        (sOf (g p))⁻¹ * (ghatAt g p b c * ghatAt g p a d - ghatAt g p b d * ghatAt g p a c) := by
  rw [riem_slice]
  unfold riem
  rw [adm_inverse (g p) hG hdet hs]
  exact gauss_jet _ _ _ _ _ a b c d

/-- With `s = −N² < 0` and `K = Ĝ/N`: the textbook form `⁴R_abcd = ³R_abcd − (K_bc K_ad − K_bd K_ac)`. -/
noncomputable def extK (g : (Fin 4 → ℝ) → Matrix (Fin 4) (Fin 4) ℝ) (p : Fin 4 → ℝ) :
    Matrix (Fin 3) (Fin 3) ℝ :=
  Matrix.of fun b c => ghatAt g p b c / √(-sOf (g p))

theorem gauss_equation_K (g : (Fin 4 → ℝ) → Matrix (Fin 4) (Fin 4) ℝ) (p : Fin 4 → ℝ)
    (hG : ∀ i j, g p i j = g p j i) (hdet : IsUnit (hOf (g p)).det) (hneg : sOf (g p) < 0)
    (a b c d : Fin 3) :
    riem g p a.succ b.succ c.succ d.succ =
      riem (sliceMetric g (p 0)) (Fin.tail p) a b c d -
        (extK g p b c * extK g p a d - extK g p b d * extK g p a c) := by
  rw [gauss_equation g p hG hdet hneg.ne]
  have hN : √(-sOf (g p)) ^ 2 = -sOf (g p) := Real.sq_sqrt (by linarith)
  have hinv : (sOf (g p))⁻¹ = -((√(-sOf (g p))) ^ 2)⁻¹ := by rw [hN]; ring
  rw [hinv]
  simp only [extK, Matrix.of_apply]
  ring

/-- `Ĝ` is the textbook `½(∂_b β_c + ∂_c β_b − ∂_T h_bc) − β^k Γ_{k,bc}` (`= ½(D_bβ_c + D_cβ_b − ∂_T h_bc)`
with `D` the slice covariant derivative), where `β_c = g_{0c}`. -/
theorem ghat_eq_adm (d1 : Fin 4 → Fin 4 → Fin 4 → ℝ) (bu : Fin 3 → ℝ) (b c : Fin 3) :
    ghat d1 bu b c =
      (d1 0 b.succ c.succ + d1 0 c.succ b.succ - d1 b.succ c.succ 0) / 2 -
        ∑ k, bu k * chr (sp1 d1) k b c := by
  simp only [ghat, chr, sp1]

/-! ### 4. Flat slice: `D = cof K` -/

/-- Levi-Civita symbol. -/
def eps3 : Fin 3 → Fin 3 → Fin 3 → ℝ
  | 0, 1, 2 => 1
  | 1, 2, 0 => 1
  | 2, 0, 1 => 1
  | 0, 2, 1 => -1
  | 2, 1, 0 => -1
  | 1, 0, 2 => -1
  | _, _, _ => 0

/-- Double dual `D_ij = ¼ ε_ikl ε_jmn R_klmn` of a 4-index array (the parent's `D`). -/
noncomputable def dd (R : Fin 3 → Fin 3 → Fin 3 → Fin 3 → ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  Matrix.of fun i j => (1 / 4 : ℝ) * ∑ k, ∑ l, ∑ m, ∑ n, eps3 i k l * eps3 j m n * R k l m n

/-- The double dual of `K ∧ K` is the cofactor matrix of `K` (any real 3×3 `K`). -/
theorem dd_wedge (K : Matrix (Fin 3) (Fin 3) ℝ) :
    dd (fun k l m n => K k m * K l n - K k n * K l m) = cof K := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [dd, eps3, Fin.sum_univ_three, cof, adjugate_fin_three] <;> ring

/-- **Flat slice ⇒ `D = cof K`.** If the slice `T = p₀` has zero curvature at the point, then the
double dual of the spatially projected spacetime curvature is the cofactor matrix of `K`. In
coordinates with `h = I` at the point these are the orthonormal components the parent order used. -/
theorem flat_slice_D_eq_cof (g : (Fin 4 → ℝ) → Matrix (Fin 4) (Fin 4) ℝ) (p : Fin 4 → ℝ)
    (hG : ∀ i j, g p i j = g p j i) (hdet : IsUnit (hOf (g p)).det) (hneg : sOf (g p) < 0)
    (hflat : ∀ a b c d, riem (sliceMetric g (p 0)) (Fin.tail p) a b c d = 0) :
    dd (fun k l m n => riem g p k.succ l.succ m.succ n.succ) = cof (extK g p) := by
  rw [← dd_wedge]
  congr 1
  funext k l m n
  rw [gauss_equation_K g p hG hdet hneg, hflat]
  ring

/-! ### 5. The report's metrics: every flat-slice (Painlevé–Gullstrand-type) metric -/

/-- `ds² = −N² dT² + Σₖ (dxᵏ − βᵏ dT)²`: flat Cartesian slices `T = const`, any lapse `N` and any
flow `β`, each a function of all four coordinates. Mueller's metrics are of this form: Schwarzschild
(`N = 1`, `β = ±√(2M/r) x/r`), the Hubble flow (`β = H x`), and the flow with matter. -/
noncomputable def pgMetric (N : (Fin 4 → ℝ) → ℝ) (β : Fin 3 → (Fin 4 → ℝ) → ℝ) :
    (Fin 4 → ℝ) → Matrix (Fin 4) (Fin 4) ℝ :=
  fun q => Matrix.of fun i j =>
    Fin.cases (Fin.cases (-(N q ^ 2) + ∑ k, β k q ^ 2) (fun l => -β l q) j)
      (fun k => Fin.cases (-β k q) (fun l => if k = l then 1 else 0) j) i

lemma pgMetric_symm (N : (Fin 4 → ℝ) → ℝ) (β : Fin 3 → (Fin 4 → ℝ) → ℝ) (p : Fin 4 → ℝ) (i j : Fin 4) :
    pgMetric N β p i j = pgMetric N β p j i := by
  refine Fin.cases ?_ (fun i => ?_) i <;> refine Fin.cases ?_ (fun j => ?_) j
  · rfl
  · simp [pgMetric]
  · simp [pgMetric]
  · simp only [pgMetric, Matrix.of_apply, Fin.cases_succ]
    by_cases h : i = j
    · subst h; rfl
    · rw [if_neg h, if_neg (Ne.symm h)]

lemma hOf_pg (N : (Fin 4 → ℝ) → ℝ) (β : Fin 3 → (Fin 4 → ℝ) → ℝ) (q : Fin 4 → ℝ) :
    hOf (pgMetric N β q) = 1 := by
  ext i j; simp [hOf, pgMetric, Matrix.one_apply]

set_option simprocs false in
lemma sOf_pg (N : (Fin 4 → ℝ) → ℝ) (β : Fin 3 → (Fin 4 → ℝ) → ℝ) (q : Fin 4 → ℝ) :
    sOf (pgMetric N β q) = -(N q ^ 2) := by
  simp only [sOf, buOf, hOf_pg, inv_one, Matrix.one_mulVec, blOf]
  simp only [pgMetric, Matrix.of_apply, Fin.cases_zero, Fin.cases_succ, Fin.sum_univ_succ,
    Fin.sum_univ_zero]
  ring

/-- The slices of `pgMetric` are flat: the slice metric is the constant identity. -/
lemma pg_slice_flat (N : (Fin 4 → ℝ) → ℝ) (β : Fin 3 → (Fin 4 → ℝ) → ℝ) (c : ℝ) (x : Fin 3 → ℝ)
    (a b e f : Fin 3) : riem (sliceMetric (pgMetric N β) c) x a b e f = 0 := by
  have hc : ∀ i j : Fin 3, (fun q : Fin 3 → ℝ => sliceMetric (pgMetric N β) c q i j) =
      fun _ => if i = j then 1 else 0 := by
    intro i j; funext q; simp [sliceMetric, pgMetric]
  have h1 : ∀ i j k : Fin 3, pd k (fun q => sliceMetric (pgMetric N β) c q i j) x = 0 := by
    intro i j k; rw [hc]; simp [pd]
  have h2 : ∀ i j k l : Fin 3, pd l (pd k (fun q => sliceMetric (pgMetric N β) c q i j)) x = 0 := by
    intro i j k l
    have : pd k (fun q => sliceMetric (pgMetric N β) c q i j) = fun _ => 0 := by
      funext y; rw [hc]; simp [pd]
    rw [this]; simp [pd]
  simp only [riem, jetRiem, chr, h1, h2]
  simp

/-- **Gauss for Mueller's metrics.** For every lapse `N` and flow `β`, at every point with
`N(p) > 0`, the double dual of the spatial curvature of `pgMetric N β` equals `cof K` with
`K_bc = −(∂_b β_c + ∂_c β_b) / (2N)` (the time derivative of the flat slice metric is zero).
For Schwarzschild in Painlevé–Gullstrand form (`N = 1`, `β = ∇(2√(2Mr))`) this is the step
`D = cof K` of the parent order, now a theorem. -/
theorem pg_D_eq_cof (N : (Fin 4 → ℝ) → ℝ) (β : Fin 3 → (Fin 4 → ℝ) → ℝ) (p : Fin 4 → ℝ)
    (hN : 0 < N p) :
    dd (fun k l m n => riem (pgMetric N β) p k.succ l.succ m.succ n.succ) =
      cof (Matrix.of fun b c => -(pd b.succ (β c) p + pd c.succ (β b) p) / (2 * N p)) := by
  have hneg : sOf (pgMetric N β p) < 0 := by
    rw [sOf_pg]; have := pow_pos hN 2; linarith
  have hdet : IsUnit (hOf (pgMetric N β p)).det := by rw [hOf_pg]; simp
  rw [flat_slice_D_eq_cof (pgMetric N β) p (pgMetric_symm N β p) hdet hneg
    (fun a b c d => pg_slice_flat N β (p 0) (Fin.tail p) a b c d)]
  congr 1
  ext b c
  have hsq : √(-sOf (pgMetric N β p)) = N p := by
    rw [sOf_pg, neg_neg, Real.sqrt_sq hN.le]
  have hbu : buOf (pgMetric N β p) = fun k => -β k p := by
    funext k
    simp only [buOf, hOf_pg, inv_one, Matrix.one_mulVec, blOf]
    simp [pgMetric]
  have hsp : ∀ i j k : Fin 3, pd k.succ (fun q => pgMetric N β q i.succ j.succ) p = 0 := by
    intro i j k
    have : (fun q => pgMetric N β q i.succ j.succ) = fun _ => if i = j then 1 else 0 := by
      funext q; simp [pgMetric]
    rw [this]; simp [pd]
  have h0 : ∀ i j : Fin 3, pd 0 (fun q => pgMetric N β q i.succ j.succ) p = 0 := by
    intro i j
    have : (fun q => pgMetric N β q i.succ j.succ) = fun _ => if i = j then 1 else 0 := by
      funext q; simp [pgMetric]
    rw [this]; simp [pd]
  have hshift : ∀ i k : Fin 3, pd k.succ (fun q => pgMetric N β q 0 i.succ) p = -pd k.succ (β i) p := by
    intro i k
    have e : (fun q => pgMetric N β q 0 i.succ) = fun q => -(β i q) := by
      funext q; simp [pgMetric]
    rw [e]
    have e2 : (fun t => -(β i (Function.update p k.succ t))) =
        -(fun t => β i (Function.update p k.succ t)) := rfl
    simp only [pd]
    rw [e2]
    exact deriv.neg
  simp only [extK, ghatAt, ghat, chr, Matrix.of_apply, hsq, hbu, hsp, h0, hshift, add_zero,
    sub_zero, sub_self, zero_div, mul_zero, Finset.sum_const_zero]
  ring

/-! ### Axiom audit -/
#print axioms gauss_jet
#print axioms adm_inv_mul
#print axioms adm_inverse
#print axioms pd_cons
#print axioms pd2_cons
#print axioms riem_slice
#print axioms gauss_equation
#print axioms gauss_equation_K
#print axioms ghat_eq_adm
#print axioms dd_wedge
#print axioms flat_slice_D_eq_cof
#print axioms pgMetric_symm
#print axioms hOf_pg
#print axioms sOf_pg
#print axioms pg_slice_flat
#print axioms pg_D_eq_cof

end MuellerGauss
