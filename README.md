# REPORT: Mueller v9, cleaned up, expanded and checked in Lean (20261130-einstein-625843dd-r2)

## Plain words

1. **Do all of Mueller's claims need to be proven in Lean? Only the mathematical ones do, and those are now checked.** The abstract, the p7 Status paragraph, Table 3 and the conclusion contain 72 claims. **24 are true, and their mathematics is proved.** In two of the 24 (T305 and CO13), Lean proves that the two travel times differ only by end-point terms. The last step, that the light paths are then the same, is standard and not in Lean. For the SR comparison (AB12, T318, CO08), the Lorentz-transformation expressions are written into the theorem. **12 are false and disproved. 30 are interpretation, with either a precise statement or a note that none exists. 6 are about measurements, and cite them.** I added 10 rows for items named in the brief or the earlier review.
   Source: logs/check_ledger.log:5, logs/check_ledger.log:7

2. **What is right.** The special-relativity part is the Lorentz transformation in different notation. For one non-rotating mass, these all hold: outward flow gives Schwarzschild, the escape-speed rule, Flamm's paraboloid, orbits, the photon sphere at 3M, the innermost stable orbit at 6M, and light bending including its second term. The Hubble-flow version holds too.
   Source: CORRECTED-MUELLER.md:11-45, lean/MuellerLight.lean:125

3. **What is wrong.**
   - **"Positive-definite, signature (+,+,+,+)".** Moving a term across an equals sign doesn't change the signature.
   - **"The height is the clock offset".** This is true for tiny steps but false over a distance. From 3M to 10M, the offset is strictly larger.
   - **"The geometry is that of general relativity", read as covering all of it.** See point 4.
   Source: lean/MuellerSR.lean:262, lean/MuellerGrav.lean:151, lean/MuellerGrav.lean:399, ledger/LEDGER.md:27

4. **How far does the flat-space picture go? We tested cases beyond one mass, and it fails in each.**
   - **Two masses: no, at the lowest order in the masses.** At that order, for every pair of masses and every separation, there is a circle of points that no flat slice can pass through, however it is tilted. Lean proves this at one point of the circle; rotating about the line through the masses gives the rest. Point 5 gives the limit of this. The Lean proof starts from the standard weak-field equation. I found no earlier paper on this in my searches.
   - **Spinning black holes (Kerr): no, at order spin².** De Felice et al. had already proved this in 2019 (their Appendix A: exactly flat slices, any change of coordinates that starts from the Painlevé–Gullstrand one). Their order-spin⁵ result is for a different question, conformally flat slices. I got the same answer a different way. The part that blocks it is exactly the hole's ordinary quadrupole, −Ma². I didn't find that identification stated in my searches.
   - **Gravitational waves: no.** No flat slice, however it is tilted, passes through a curved point of a vacuum plane wave.
   - **Anti-de Sitter space: no flat slice of any shape** when there is no mass. With a black hole, spherically symmetric flat slices fail beyond a fixed radius, which is always outside the horizon.
   Source: lean/MuellerSlice.lean:303, lean/MuellerSlice.lean:330, lean/MuellerSlice.lean:77, lean/MuellerSlice.lean:97, lean/MuellerGrav.lean:228, logs/expand_kerr_crosscheck.log:1-6, logs/euclid_check.log:4, SURVEY.md:64

5. **My one open prediction was wrong.** The others were already known or worked out by hand, so they were checks. I predicted the two-mass block would survive any tilt up to rapidity 3 in an exact solution, for m/d ≤ 0.01. It survived at 0.001 but failed at 0.01, for tilts above about 0.987c. The tilt that matches the natural flow there is far smaller, and it stays blocked. So "any tilt" holds only at leading order.
   Source: logs/expand_exact.log:4-7, logs/expand_exact.log:16-17, PREREG.md:21

6. **Our earlier review had an error.** We cited Garat–Price and Valiente Kroon against Mueller's type of Kerr slice, but their theorems don't cover that type. De Felice et al. does. The conclusion stands, and the review's addendum corrects the citation.
   Source: SURVEY.md:9-19, REVIEW-with-addendum.md:146

7. **Mueller's programme has a close precedent: "Flatly Foliated Relativity" (2019).** It also uses flat slices and an outward flow. Its authors say it is a *different* theory from general relativity, with no gravitational waves. Mueller v9 doesn't cite it.
   Source: SURVEY.md:30-34

8. **The link to Hawking–Page.** Euclidean gravity gets a truly positive-definite metric by making time imaginary, which gives a different space. Mueller only moves a term within one equation. The paper called "2611.00175" is on hexagonmath.org; the arXiv paper with that number is unrelated. Going by its abstract, the hexagon paper calculates in a gauge theory at weak coupling, where there is no classical geometry, and compares the result with Hawking–Page. So the calculation itself isn't Euclidean gravity. I didn't check it.
   Source: EUCLID-ADS.md:5-24, SURVEY.md:97

Nothing left the fleet. There was no contact with the author or the Fluster ledger, and no public posts, pull requests, Zenodo actions or uploads. The only posts were on the internal fleet board. The downloads were papers, public code and search results, for reading only.

## Build log

Lean v4.36.0. Mathlib revision fc4f59e577feb1a4956671bc04ac18aaaf8cd842, from an existing build on the WSL disk. I didn't build anything on F: or download a Mathlib cache. Each file was built by `tools/lean-capped`, one at a time among Einstein's jobs, with a 5 GB memory limit (see departure 10 about the fleet-wide slot). Each hash below matches the delivered file (logs/lean_build_summary.txt:1-8, logs/lean_env.log:1-2):

```
MuellerSR.lean: rc=0 at 2026-12-01T14:43:17-06:00, log sha a435ff12e03f2a67 == file sha a435ff12e03f2a67, 355 lines, wall 10.9 s, errors 0, theorems printed 18, with exactly [propext, Classical.choice, Quot.sound]: 18
MuellerGrav.lean: rc=0 at 2026-12-01T15:23:36-06:00, log sha 566305491a800ecd == file sha 566305491a800ecd, 600 lines, wall 46.8 s, errors 0, theorems printed 37, with exactly [propext, Classical.choice, Quot.sound]: 37
MuellerCurv.lean: rc=0 at 2026-12-01T15:39:18-06:00, log sha 52a69d1a4fc16e29 == file sha 52a69d1a4fc16e29, 677 lines, wall 116.9 s, errors 0, theorems printed 11, with exactly [propext, Classical.choice, Quot.sound]: 11
MuellerSlice.lean: rc=0 at 2026-12-01T16:26:05-06:00, log sha 0e105dffaa607ce8 == file sha 0e105dffaa607ce8, 481 lines, wall 1286.6 s, errors 0, theorems printed 16, with exactly [propext, Classical.choice, Quot.sound]: 16
MuellerLight.lean: rc=0 at 2026-12-01T15:14:35-06:00, log sha d2a7c1c0d913fafc == file sha d2a7c1c0d913fafc, 340 lines, wall 14.8 s, errors 0, theorems printed 3, with exactly [propext, Classical.choice, Quot.sound]: 3
TOTAL theorems with #print axioms: 85
```

Source: logs/lean_build_summary.txt:1-8; the full logs, including every `#print axioms` line, are logs/lean_MuellerSR.log, logs/lean_MuellerGrav.log, logs/lean_MuellerCurv.log, logs/lean_MuellerSlice.log and logs/lean_MuellerLight.log.

**Ledger check** (logs/check_ledger.log:1-5, logs/check_ledger.log:7): 72 claims, with no unassigned text apart from Table 3's row labels. Including the 10 extra rows, all 82 pass. All 9 tampered copies were rejected (logs/test_check_ledger.log:10).

## Axioms

**All 85 theorems use exactly Lean's three standard axioms: propext, Classical.choice and Quot.sound.** There is no `sorry`, `admit`, `native_decide` or custom axiom. The ledger checker tests this.
Source: logs/lean_build_summary.txt:8, logs/check_ledger.log:6, scripts/check_ledger.py:28

**What Lean doesn't cover.** Some claims also rest on steps outside Lean:
- **The Gauss equation** on a slice (D = cof K), and the effect of a boost on the tidal tensor, are textbook results. I checked the Gauss equation numerically for Schwarzschild. Lean has the linear algebra behind the weak-field equation (`leading_order_flat_slice`), but not its derivation from a spacetime.
- **For plane waves**, the form of E in every frame is textbook; Lean covers every such E.
- **The Kerr order-a² equations** come from a sympy script. Lean proves they have no solution. The reduction for each multipole also comes from a script (l = 2 to 6), with a prefactor argument for general l.
- **Curvature** uses the standard coordinate formula as its definition, because Mathlib has none. The unit sphere gives 2, as it should.
Source: CORRECTED-MUELLER.md:47-50, CORRECTED-MUELLER.md:72, logs/expand_exact.log:1-2, logs/expand_kerr.log:4-7, lean/MuellerCurv.lean:155

## Where each bar is met

| Bar | Files |
|---|---|
| 1 Survey | SURVEY.md; logs/arxiv_survey.log, logs/arxiv_survey2.log, logs/mathlib_grep.log, logs/codehost_sweep.log, logs/repo_topic_grep.log |
| 2 Ledger | ledger/LEDGER.md (data in ledger/ledger_data.py); checker output in logs/check_ledger.log and logs/test_check_ledger.log |
| 3 Lean | lean/*.lean, lean/STATEMENTS.md (docstring beside exact statement), logs/lean_*.log |
| 4 Expansion | PREREG.md, PREREG.sha, PREREG-CHANGES.md, EXPANSION.md, scripts/expand_*.py and their logs |
| 5 Euclidean/AdS | EUCLID-ADS.md, logs/euclid_check.log |
| 6 Corrected note | CORRECTED-MUELLER.md |
| 7 Addendum | Appended to the parent REVIEW.md; delivered here as REVIEW-with-addendum.md |
| 8 Report | REPORT.md (this file) |

## The Lean results named in the brief

| Asked for | Theorem | In plain words | Where |
|---|---|---|---|
| Proposition = Lorentz transformation | `proposition_item1` to `proposition_item5` | Items 1-5, for −c < v < c, including composition | lean/MuellerSR.lean:49, lean/MuellerSR.lean:118, logs/lean_MuellerSR.log:3, logs/lean_MuellerSR.log:8 |
| Boost-invariant forms on ℝ² | `boost_invariant_form`; ℝ⁴: `no_posDef_boost_invariant` | Any symmetric form kept by **one** non-trivial boost is a multiple of diag(1, −1). On ℝ⁴ no positive-definite form is kept | lean/MuellerSR.lean:214, lean/MuellerSR.lean:262, logs/lean_MuellerSR.log:14, logs/lean_MuellerSR.log:16 |
| Flat-slice condition, β² = 2m/R ≥ 0 | `flat_slice_condition`, `flat_slice_needs_nonneg`, `sphere_slice_flat_imp`, `sph_flat` | With the Misner–Sharp mass, e² = 1 ⇔ U² = 2m/R. Curvature: flat ⇒ B = 1, and B = 1 ⇒ flat | lean/MuellerGrav.lean:213, lean/MuellerCurv.lean:265, logs/lean_MuellerGrav.log:16, logs/lean_MuellerGrav.log:17, logs/lean_MuellerCurv.log:39 |
| Outward PG → Schwarzschild | `pg_outward_to_schwarzschild`, `hasDerivAt_offset`, `schwarzschild_vacuum` | The metric identity, the time change as a real function, and Ricci = 0 (16 components) | lean/MuellerGrav.lean:32, lean/MuellerCurv.lean:579, logs/lean_MuellerGrav.log:4, logs/lean_MuellerGrav.log:6, logs/lean_MuellerCurv.log:45 |
| Photon sphere and ISCO | `photon_sphere_3M`, `isco_6M` | Photon sphere: if and only if R = 3M and b² = 27M². On a circular orbit: marginal ⇔ R = 6M, stable ⇔ R > 6M | lean/MuellerGrav.lean:537, lean/MuellerGrav.lean:513, logs/lean_MuellerGrav.log:39, logs/lean_MuellerGrav.log:38 |
| Offset ≠ Flamm height | `offset_integral_ne_flamm_3M_10M`, `offset_gt_height` | The actual integral from 3M to 10M, and a strict inequality for any two exterior radii | lean/MuellerGrav.lean:399, logs/lean_MuellerGrav.log:32, logs/lean_MuellerGrav.log:31 |
| Hamiltonian constraint | `hamiltonian_constraint_coord`, `lieK_radial`, `flow_rule` | With K derived from the flow, R3 + (tr K)² − KᵢⱼKⁱʲ = 16πρ ⇔ (Rβ²)′ = 8πρR²; integrated to β² = 2m/R | lean/MuellerCurv.lean:319, lean/MuellerCurv.lean:297, logs/lean_MuellerCurv.log:41, logs/lean_MuellerCurv.log:40, logs/lean_MuellerGrav.log:24 |
| Kerr/Doran slice has R3 ≠ 0 | `doran_slice_scalar`, `doran_square_form` | R3 = **2ma²/r⁵** on the equator, for every m, r > 0 | lean/MuellerCurv.lean:420, lean/MuellerCurv.lean:364, logs/lean_MuellerCurv.log:43, logs/lean_MuellerCurv.log:42 |
| Beyond the brief's list | `light_deflection`, `twoBody_no_flat_slice`, `twoBody_every_tilt`, `multipole_no_flat_slice`, `kerr_order_a2_no_flat_slice`, `no_flat_slice_typeN`, `ads_flat_slice_iff` | See CORRECTED-MUELLER.md | lean/MuellerLight.lean:125, lean/MuellerSlice.lean:303, lean/MuellerSlice.lean:412, logs/lean_MuellerLight.log:4, logs/lean_MuellerSlice.log:16, logs/lean_MuellerSlice.log:18 |

Source: lean/STATEMENTS.md:1, lean/MuellerSR.lean:118, lean/MuellerSR.lean:214, lean/MuellerGrav.lean:32, lean/MuellerGrav.lean:213, lean/MuellerGrav.lean:271, lean/MuellerGrav.lean:399, lean/MuellerGrav.lean:513, lean/MuellerGrav.lean:537, lean/MuellerCurv.lean:420, lean/MuellerCurv.lean:579, lean/MuellerLight.lean:125

**Already known in Lean.** Schwarzschild's zero Ricci tensor is in grlab. The lightlike library has material on the Hamiltonian constraint. I wrote these proofs independently and don't claim they are new. Source: SURVEY.md:84, SURVEY.md:86

## Departures from the brief, and limits

1. **Bar 5 paper ID.** The brief says "Anthropic's 2611.00175". I used hexagon:2611.00175v1 and said how its calculation differs from Euclidean gravity (EUCLID-ADS.md:19-20).
2. **Hawking & Page (1983) was not read.** The publisher's site returned an HTML page instead of the PDF. I used Witten, hep-th/9803131, PDF pp. 8-10 (EUCLID-ADS.md:17).
3. **Preregistration.** PREREG.md's header is wrong in two ways. First, it says the survey reading was done, but I finished De Felice et al.'s Appendix A about a minute after freezing (PREREG-CHANGES.md:3). Second, it says only P1 and P2 had been worked out by hand, but I had also worked out P6, P7 and the reasoning for P5b before freezing it. I worked out P3 by hand after freezing but before running any script, and P5a was in the literature. So only P4 was an open prediction, and it failed (PREREG-CHANGES.md:5). P5a's condition "only constants" was false. I logged that before running any script. P4 failed. Its post hoc analysis is labelled and doesn't rescue it. The first run of `expand_exact.py` is kept; its control failed only because the test expected the eigenvalues in a different order (PREREG-CHANGES.md:3-4).
4. **Two-body scope.** The result is at leading order. The exact check is a floating-point scan of Majumdar–Papapetrou (electrically charged) at one point. I didn't run an exact vacuum pair such as Bach–Weyl (EXPANSION.md:55).
5. **Kerr scope.** It covers slice families that are smooth in a and become the PG slice as a → 0, not isolated values of a (EXPANSION.md:72).
6. **AdS scope.** D1 covers spherically symmetric slices. With M > 0, a large enough sideways tilt passes the one-point test (logs/euclid_check.log:5), and I didn't study those slices further (EUCLID-ADS.md:59).
7. **Reading scope.** The three papers the brief named were read in full. De Felice et al. was read except for App. B. Some other sources were read only in part or only as abstracts. The addendum lists the pages. v9 was re-read as extracted text, pp. 1-14 (REVIEW-with-addendum.md:162-177).
8. **Survey scope.** "Not found" means not found on the arXiv, web and code-host searches listed. I grepped nine Lean repos but didn't build them (SURVEY.md:80).
9. **Lean memory stop.** At 14:42, MuellerSR.lean hit its own 3.2 GB limit. It wasn't a memguard kill. I posted on the internal fleet board (receipt c456bf9608758f38), then restarted with a 5 GB limit and one thread (bin/lchk.sh:8).
10. **Lean rules: one build broke a Producer ruling.** At 15:39:54 Producer ruled that all Lean work goes through `fleet-run --lean`. A note saying so was put in my ticket folder (NOTES-MAIN.md) at 15:46. I didn't read it before my next launch. MuellerSlice.lean then ran through `tools/lean-capped` from 16:04:38 to 16:26:05, outside the fleet's Lean slot (rc=0; 21 minutes because the disk was busy). Other Lean jobs may have waited for it; I didn't measure that. All my earlier builds today also used `lean-capped`, which checks only for other Einstein jobs. At 16:30 I read the rules, told Producer on the board (receipt 89bd0d0c24611533) and said I need no more Lean time. My old build script now refuses to run. No Lean job has been started since (logs/lean_MuellerSlice.log:28, bin/lchk.sh:2).
11. **Earth's +1.48 mm.** This is a prediction, GM/(3c²). As far as I found, nobody has measured the excess radius directly. The ledger says so and cites Cassini for the related space-curvature effect (ledger/LEDGER.md:103).
12. **Pre-flight.** I read LESSONS-CORE in full, built a context pack (tags lean, research, verification, presubmit and prior-art), and searched LESSONS.md for mueller, schwarzschild, kerr and painlev.

## Suggested next steps (none filed; each needs your word)

- **Check novelty further**, then consider a short internal note on the two-mass result. I searched only arXiv, the web and code hosts. Publishing it would need your explicit approval.
- **Test an exact vacuum two-body solution (Bach–Weyl)** with certified arithmetic.
- **Prove the Gauss equation in Lean** for these metrics. That would remove the largest textbook step.

lessons: einstein#748 (check a no-go theorem's hypotheses; resolve bare paper IDs), einstein#749 (a low-cost curvature method in Lean), einstein#750 (ledger quotes that tile the text, tampered-copy tests, and why P4 failed). Text: LESSONS-ADDED.md:1-21. Evidence: logs/expand_exact.log:7, logs/test_check_ledger.log:10, logs/lean_build_summary.txt:8
Source: LESSONS-ADDED.md:1-21
uses: einstein#190, einstein#191, einstein#192, einstein#193, einstein#206, einstein#313, einstein#421, einstein#424, einstein#444, einstein#480, einstein#717
