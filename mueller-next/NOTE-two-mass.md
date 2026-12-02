# INTERNAL NOTE: two masses admit no flat slice through a ring of points

**Internal.** Not for publication. Publishing this note, or any part of it, needs the partner's explicit word (brief of order 20261201-producer-mueller-next, "Authority boundaries"; shared/tickets/briefs/20261201-partner-mueller-novelty-check-note.md, "Fences as written"). Ticket 20261201-producer-mueller-next, 2026-12-02.

Labels used below: **PROVEN** = checked by the Lean kernel; **COMPUTED** = certified ball arithmetic (every number is an enclosure) or exact symbolic algebra; **TEXTBOOK** = a standard step not formalised here, with its source; **CONJECTURE** = believed, not shown.

## 1. The question

Mueller's picture needs spacetime sliced into exactly flat 3-spaces. For one mass this works (the Painlevé–Gullstrand slicing). Does it work for two masses?

## 2. The test at a point

If a spacelike slice through a point P has zero intrinsic curvature, the Gauss equation gives D = cof K at P, where D is the double dual of the spacetime curvature projected onto the slice and K is the slice's extrinsic curvature. Since det(cof K) = (det K)² ≥ 0, **a point where det D < 0 for a normal n admits no flat slice with that normal**.

- The algebra (det D < 0 ⇒ no K): **PROVEN**, parent order `no_flat_slice_of_det_neg`, tickets/20261130-einstein-625843dd-r2/lean/MuellerSlice.lean:34.
- The Gauss step itself (flat slice ⇒ D = cof K): proved in Lean in this ticket, `flat_slice_D_eq_cof` (./lean/MuellerGauss.lean:266), kernel-checked with Lean's standard three axioms only (logs/lean_MuellerGauss.log:22). Textbook form: Gourgoulhon, arXiv:gr-qc/0703035, p.35 eq. (2.92).

## 3. Leading order in the masses (parent order)

For every pair of masses m₁, m₂ and every separation L there is a circle of points (on the sphere whose diameter joins the bodies, where m₁/r₁³ = m₂/r₂³ and the lines of sight are perpendicular) at which the tidal matrix is exactly a·diag(1, 1, −2), a > 0, so det D = −2a³ < 0.

- **PROVEN** at one point of the circle: `twoBody_tidal_point` and `twoBody_no_flat_slice`, MuellerSlice.lean:259 and :303 (parent order). The rest of the circle follows by rotation about the axis (**TEXTBOOK**, symmetry).
- **Every tilt, at leading order: PROVEN** for the tensor a·diag(1,1,−2) under any complex rotation (`det_tiltedD`, `twoBody_every_tilt`, MuellerSlice.lean:319 and :330), with the **TEXTBOOK** rule that a boost acts on E + iB as a complex rotation (stated in MuellerSlice.lean:312-314).

## 4. Exact solutions

### 4a. Majumdar–Papapetrou (charged, parent order): the circle point fails at extreme tilts
**COMPUTED (floating point, parent order):** at m/d = 0.01 a tilt of rapidity 3 passes the test at the leading-order circle point (tickets/20261130-einstein-625843dd-r2/logs/expand_exact.log:6-7). The parent's preregistered prediction P4 failed there.

### 4b. Bach–Weyl (vacuum, this ticket): the circle point fails too, but a nearby ring is blocked for every tilt

Two equal Schwarzschild rods, masses m at z = ±d, Weyl coordinates; normalisation a = m/(√2 d)³. Instrument: scripts/bw_core.py, scripts/bw_tilts.py (python-flint ball arithmetic, 212 bits). Controls passed: one rod reproduces Schwarzschild, MP reproduces the parent's float numbers to 5 decimals, the quadrature for k matches the literature closed form at 20 points, and every Ricci component encloses 0 (logs/bw_controls.log:2-14, logs/bw_closedform.log:2-21).

**(i) At the leading-order circle point (ρ = d, z = 0), COMPUTED:**

| m/d | static det D / a³ | every tilt blocked up to rapidity | a tilt passes at rapidity | source |
|---|---|---|---|---|
| 0.001 | −1.978899652 ± 5e-10 | 3.41 (0.99782c) | 3.427 | logs/bw_controls.log:16, logs/bw_circle_1000.log:7-9 |
| 0.01 | −1.798806535 ± 5e-11 | 2.26 (0.97846c) | 2.279 | logs/bw_controls.log:20, logs/bw_circle_100.log:6-8 |
| 0.05 | −1.178563160 ± 3e-10 | 1.47 (0.89958c) | 1.488 | logs/bw_controls.log:24, logs/bw_circle_20.log:6-8 |
| 0.1 | −0.6977780469 ± 4e-12 | 1.14 (0.81441c) | 1.157 | logs/bw_controls.log:28, logs/bw_circle_10.log:6-8 |
| 0.2 | −0.2499010657 ± 3e-11 | 0.82 (0.67507c) | 0.840 | logs/bw_controls.log:32, logs/bw_circle_5.log:6-8 |

"Blocked up to rapidity H" means a branch-and-bound over the whole closed ball of boost velocities |v| ≤ tanh H, every box with a certified negative upper bound. "Passes" means one exact tilt with a certified det D > 0; every witness is a boost along the azimuthal direction φ. So the vacuum solution behaves like the charged one: the leading-order circle point is not blocked for all tilts once m/d ≥ 0.001.

**(ii) The type-D ring, COMPUTED + PROVEN + TEXTBOOK:** on the plane z = 0, for each of the five m/d values, the function f(ρ) = D_ρρ − D_zz (static normal) changes sign on a certified bracket at ρ* − d ≈ 0.60m to 0.71m, and over the whole bracket D_ρρ and D_zz are enclosed above 0:

| m/d | bracket for ρ* (d = 1) | (ρ* − d)/m | μ/a on the bracket | source |
|---|---|---|---|---|
| 0.001 | [1.0007066065601831, 1.0007066065601844] | 0.706607 | 0.99541746 ± 1e-9 | logs/bw_typeD_1000.log:4-7 |
| 0.01 | [1.0070208465205357, 1.0070208465205504] | 0.702085 | 0.95537486 ± 4e-9 | logs/bw_typeD_100.log:4-7 |
| 0.05 | [1.0340774965509625, 1.0340774965510354] | 0.681550 | 0.80071789 ± 5e-9 | logs/bw_typeD_20.log:4-7 |
| 0.1 | [1.0654857146441645, 1.0654857146443100] | 0.654857 | 0.65031726 ± 2e-10 | logs/bw_typeD_10.log:4-7 |
| 0.2 | [1.1195730481675130, 1.1195730481678039] | 0.597865 | 0.44546724 ± 7e-11 | logs/bw_typeD_5.log:4-7 |

At the zero ρ* of f the static D is exactly μ·diag(1, 1, −2) in the (ρ, z, φ) frame, μ > 0: D_ρρ = D_zz by the intermediate value theorem (f is continuous away from the rods); the off-diagonal terms vanish by the z → −z and φ → −φ reflection symmetries of equal-mass Bach–Weyl at z = 0 (**TEXTBOOK**, symmetry); and tr D = 0 in vacuum (D = −E, parent MuellerSlice.lean:7-8). That is the leading-order tensor shape of §3, so `twoBody_every_tilt` (**PROVEN**) with the boost rule (**TEXTBOOK**) blocks **every tilt, at every rapidity**, at the ring ρ = ρ*, z = 0. As a direct check that does not use the boost rule, every tilt up to rapidity 3 is certified blocked for every ρ in each bracket (logs/bw_typeD_1000.log:8, logs/bw_typeD_100.log:8, logs/bw_typeD_20.log:8, logs/bw_typeD_10.log:8, logs/bw_typeD_5.log:8).

**Result.** For equal masses with m/d ∈ {0.001, 0.01, 0.05, 0.1, 0.2}, the exact vacuum two-body solution has a ring of points (radius ρ*, in the symmetry plane) through which no exactly flat spacelike slice passes, whatever its tilt. The leading-order statement "a ring blocked for every tilt" survives in the exact vacuum solution; only the ring moves outward, by about 0.6m–0.7m.

## 5. What this does not show

- Only five mass ratios, equal masses only. **CONJECTURE:** a type-D ring with μ > 0 exists on z = 0 for every 0 < m/d < 1; for unequal masses an isolated type-D ring near the leading-order circle exists (a codimension-2 condition in the meridian plane, so existence needs a degree argument; this conjecture is outside the scope of the computations here, which used equal masses only).
- "No flat slice through the ring" is a local statement; it does not say what slices exist elsewhere.
- Bach–Weyl has a strut on the axis between the masses (a conical singularity, the Weyl strut: Klein & Zejly, sources/papers/2604.15975.pdf p.2). The ring is away from it, but the spacetime is not a regular two-body vacuum everywhere.
- Majumdar–Papapetrou was not re-examined for a type-D ring: it is not vacuum, so the Ricci part enters D and D ≠ −E there (parent order: /home/openclaw/.openclaw/workspace-einstein/tickets/20261130-einstein-625843dd-r2/REPORT.md).
- Two steps are textbook, not Lean: the boost rule for E + iB and the reflection-symmetry argument for the off-diagonal terms.

## 6. Novelty status

Routes searched beyond arXiv, general web and code hosts (full list with what each returned: REPORT.md, Part 1): INSPIRE-HEP full-text (which indexes the body text of arXiv papers, not only abstracts), INSPIRE-HEP title and citation searches, Semantic Scholar (only 4 of 19 queries answered; the rest refused with HTTP 429), OpenAlex (search, and the 241 works citing six key papers, screened by title), Crossref, zbMATH Open, HAL and the Internet Archive. **Nothing found states either result**: no paper found discusses intrinsically flat slices of a two-body spacetime (the "flat slices" hits on binaries are all about conformally flat initial data), and no paper found locates Petrov type-D points of the Bach–Weyl solution. The closest flat object found is the intrinsically flat 2-dimensional disc spanned by an Appell ring between two black holes (arXiv:1905.07638 p.2, logs/novelty_fulltext_A.log:6-7), which is not a flat 3-dimensional slice. This is a search result, not a proof of novelty: no library catalogue, no paywalled full text, and no pre-1970 literature beyond what these indexes hold were checked.

## 7. Sources

Parent order files: tickets/20261130-einstein-625843dd-r2/lean/MuellerSlice.lean, logs/expand_exact.log, REPORT.md. This ticket: PREREG.md (frozen 2026-12-01 23:34:52, PREREG.sha), scripts/bw_*.py, logs/bw_*.log, ./lean/MuellerGauss.lean. Literature: Gourgoulhon, arXiv:gr-qc/0703035 (Gauss relation p.35 eq. 2.92; ADM extrinsic curvature p.67 eq. 4.104); Klein & Zejly, arXiv:2604.15975 (Weyl form p.2 eq. 1; double Schwarzschild closed form p.3 eqs. 5-7). Downloaded copies and SHA-256 sums: sources/papers/.
