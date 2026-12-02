# PREREG: Bach–Weyl certified test (part 2 of 20261201-producer-mueller-next)

Frozen before any Bach–Weyl computation was run. Hash in PREREG.sha. Later changes go in PREREG-CHANGES.md, never here.

## What is tested

The Bach–Weyl (1922) static vacuum solution for two Schwarzschild "rods" in Weyl coordinates:
ds² = −e^{2U} dt² + e^{−2U} [e^{2k}(dρ² + dz²) + ρ² dφ²], U = U₁ + U₂,
U_i = ½ ln[(R⁺ᵢ + R⁻ᵢ − 2m)/(R⁺ᵢ + R⁻ᵢ + 2m)], R^±ᵢ = √(ρ² + (z − zᵢ ∓ m)²), rods centred at zᵢ = ±d, equal masses m < d.
k from the line integral dk = ρ(U_ρ² − U_z²) dρ + 2ρ U_ρ U_z dz, with k = 0 on the axis above both rods.

Method: certified ball arithmetic (python-flint arb). 4-metric 2-jets from Taylor jets of U (order 3) and of k (value by certified quadrature, derivatives from the line-integral formulas). Riemann tensor by the same coordinate formula as the parent order. D(n) = ¼ εε of the Riemann tensor projected orthogonally to a unit timelike normal n, as in the parent's expand_exact.py. A flat slice through a point with normal n needs D(n) = cof K, impossible when det D(n) < 0.

Grid and normalisation as in the parent (P4): test point ρ = d, z = 0 (the leading-order circle point), a = m/(√2 d)³, m/d ∈ {0.001, 0.01, 0.05, 0.1, 0.2}.

## Predictions

- **B1 (controls).** (a) One rod alone reproduces Schwarzschild: static D = (M/R³) diag(2, −1, −1) (radial first) at the matching areal radius R, enclosures overlapping. (b) Two rods: every Ricci component's enclosure contains 0 at every point tested, and ∂_z k_ρ and ∂_ρ k_z overlap.
- **B2.** At the circle point the static-frame det D < 0 for every m/d listed.
- **B3.** As for Majumdar–Papapetrou: at m/d = 0.001 every tilt with rapidity ≤ 3 is blocked (certified over the whole range, not only a grid); at m/d = 0.01 some tilt with rapidity ≤ 3 passes (certified witness with det D > 0). The first passing rapidity lies within ±0.5 of the parent's MP grid values (3.64, 2.50, 1.72, 1.40, 1.10).
  Reason: at this point the exact field is Petrov type I with eigenvalue splitting of relative size O(m/d); an extreme boost multiplies the splitting by about e^{2η}, so passing starts near η ≈ ½ ln(d/m) + O(1).
- **B4 (the open one).** On the plane z = 0 there is a radius ρ* with |ρ* − d| < 5m at which the static D is exactly of type D, μ·diag(1, 1, −2) in the (ρ, z, φ) frame, with μ > 0 (certified sign change of D_ρρ − D_zz on a bracket, and μ > 0 on the whole bracket). At that ring, every tilt is blocked, with no bound on rapidity: this follows from the parent's Lean theorem `twoBody_every_tilt` and the textbook rule that a boost acts on E + iB by a complex rotation. A direct certified check over the bracket up to rapidity 3 also blocks every tilt.
- **B5.** The natural-flow tilt (rapidity artanh √(2|U_N|), U_N the Newtonian potential at the point) is blocked at the circle point for every m/d listed (certified over all directions at that rapidity and below).

## What would count against

B3's second half fails if all tilts up to rapidity 3 are certified blocked at m/d = 0.01. B4 fails if no certified bracket is found within 5m, or μ ≤ 0 there. Any Ricci enclosure excluding 0 means the pipeline is wrong, and no other result is reported as certified until that is fixed.
