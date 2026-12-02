# REPORT: Mueller follow-ons 1-3 (20261201-producer-mueller-next)

## Plain words

1. **Novelty, checked further.** Beyond the parent's arXiv, web and code-host searches I searched nine more routes: INSPIRE-HEP full text (it indexes the body text of arXiv papers, not only abstracts), INSPIRE-HEP titles and forward citations of six key papers, Semantic Scholar (4 of 19 queries answered; the rest refused with HTTP 429), OpenAlex (search and forward citations), Crossref, zbMATH Open, HAL and the Internet Archive. I then opened and searched the full text of 23 papers (each listed under a `===` header in logs/novelty_fulltext_A.log to logs/novelty_fulltext_D.log). **On these routes I found nothing that states the two-mass result or anything close to it** (a search result, not a proof of novelty). Of the 23 papers opened in full, every one that discusses flat *slices* of binaries means *conformally* flat initial data, a different question; the one intrinsically flat object found in a two-black-hole setting is a 2-dimensional disc (arXiv:1905.07638, Part 1 below), not a slice; the title-only hits name no flat slice of a two-body spacetime. The internal note is NOTE-two-mass.md; it is not for publication without your word.
   Source: Part 1 table below; NOTE-two-mass.md:1-3
2. **Bach–Weyl, tested with certified arithmetic. For equal masses at the five mass ratios tested, the two-mass result survives in this exact vacuum solution, at a ring that moved slightly.** At the leading-order circle point the vacuum solution behaves like the charged one tested earlier: every tilt is blocked up to a certified rapidity (3.41 at m/d = 0.001, 2.26 at 0.01), and a certified tilt along the ring passes just above it. But for each of the five mass ratios tested there is a nearby ring, about 0.6m to 0.7m further out, where the curvature has exactly the leading-order shape; there no flat slice passes at any tilt. Four of my five preregistered predictions held; one (B5) failed at m/d = 0.2.
   Source: Part 2 below; logs/bw_circle_1000.log:6-9, logs/bw_typeD_100.log:4-8, PREREG.md:16-26
3. **Gauss equation in Lean.** ./lean/MuellerGauss.lean proves, kernel-checked with no sorry and only Lean's standard three axioms, the Gauss equation for a T = const slice of **any** symmetric 4-metric in coordinates, at points where its spatial block is invertible and s = g₀₀ − β_kβ^k ≠ 0 (`gauss_equation`, `gauss_equation_K`), its flat-slice consequence D = cof K (`flat_slice_D_eq_cof`), and the instance for every metric of Mueller's form, any lapse and any flow (`pg_D_eq_cof`). Build log and axiom list: Part 3.
   Source: logs/lean_MuellerGauss.log:12-36, ./lean/MuellerGauss.lean:203, ./lean/MuellerGauss.lean:266, ./lean/MuellerGauss.lean:331, Part 3 below

Nothing left the fleet: no posts, uploads, accounts or contact with anyone. Downloads were papers and search results, read only (sources/novelty/SHA256SUMS.txt, sources/papers/SHA256SUMS.txt).

## Axioms

Every declaration of ./lean/MuellerGauss.lean, all 16 audited (./lean/MuellerGauss.lean:373-388), depends only on Lean's standard three axioms: `[propext, Classical.choice, Quot.sound]`. No `sorryAx`, no added axiom.
Source: logs/lean_MuellerGauss.log:12-27

## Part 1. Novelty: sources searched beyond arXiv, web and code hosts

Queries are the parent's topics (flat slices, two bodies, Painlevé–Gullstrand, Bach–Weyl, Majumdar–Papapetrou, the Gauss/electric-Weyl test) plus the new type-D ring. Every raw response is saved with its SHA-256 in sources/novelty/SHA256SUMS.txt. Script: scripts/novelty_search.py, scripts/novelty_inspire_ft.py, scripts/novelty_inspire_ft2.py, scripts/novelty_cites.py, scripts/novelty_hal2.py, scripts/novelty_retry.py; tabulation: scripts/novelty_screen.py → logs/novelty_screen.log.

| Source (beyond the parent's routes) | How searched | What it returned | Where |
|---|---|---|---|
| INSPIRE-HEP, full text | 25 + 10 full-text phrase queries (e.g. `fulltext:"flat slices" and fulltext:"two black holes"`) | 0 to 64 hits per query. All "flat slices" + binary hits that were opened concern conformally flat initial data (Bowen–York, Brill–Lindquist, numerical relativity reviews). 0 hits for flat slices with Bach–Weyl, double Schwarzschild, Israel–Khan, or flat slices + Gauss equation + electric part | logs/novelty_inspire_ft.log:2-336, logs/novelty_inspire_ft2.log:2-103 |
| INSPIRE-HEP, titles | 8 title queries: `t "flat slices"`, `t "flat slicing"`, `t "flat foliation(s)"`, `t "flatly foliated"`, `t "Painleve-Gullstrand"`, `t "Bach-Weyl"`, `t "double Schwarzschild"` | 0 to 39 titles each; the flat-slice titles are Kerr (conformally flat), spherical symmetry, cosmology and FFR, all already in the parent survey or off topic | logs/novelty_inspire_ft.log:275-336 |
| INSPIRE-HEP, forward citations | records citing FFR, Visser–Liberati, De Felice et al., Garat–Price, Natário, Valiente Kroon (`refersto:recid:`) | 2, 8, 9, 116, 30, 57 records; none on flat slices of a two-body spacetime (titles marked `>` were screened by title; 9 of the citing papers were also opened in full text: 1408.5259, 1409.0014, 1509.04875, 1608.02283, gr-qc/0012023, gr-qc/0305071, gr-qc/0410095, gr-qc/0411008, gr-qc/0411060, all listed in logs/novelty_fulltext_A.log to logs/novelty_fulltext_D.log) | logs/novelty_cites.log:2-229 |
| INSPIRE-HEP, keyword search (first pass) | 19 free-text queries | mostly off-topic matches; superseded by the full-text queries above | logs/novelty_search.log:3-59 |
| Semantic Scholar | 19 queries | first pass: 3 answered, 16 refused with HTTP 429. Second pass (4 tries each): 1 more answered (`Painleve-Gullstrand coordinates binary`, 106 hits; the 10 titles logged are all single-body or cosmology), 15 refused again with HTTP 429. So Semantic Scholar covered 4 of 19 queries | logs/novelty_search.log:60-155, logs/novelty_retry.log:262-292 |
| OpenAlex, search | 19 queries | 12,572 to 139,859 relevance-ranked matches per query; first 25 titles each; none on flat slices of two-body spacetimes | logs/novelty_search.log:156-357 |
| OpenAlex, forward citations | the six seed papers, `filter=cites:` | 1, 11, 8, 123, 33, 65 works (241 titles, all listed). Screened by title: the binary-black-hole titles are conformally flat or Bowen–York initial data; the Painlevé–Gullstrand titles are single-body (Kerr, Kerr–Newman, Lense–Thirring, spherical); none on intrinsically flat slices of a two-body spacetime. Titles only; none of these was opened. The Visser–Liberati list contains works dated before 2022 (e.g. a 2005 review), an OpenAlex data error | logs/novelty_retry.log:293-541 |
| Crossref (publisher metadata, books, pre-1991 journals) | 19 queries | relevance-ranked; first 20 titles each; 77 titles contain a topic word, none on flat slices of two-body spacetimes | logs/novelty_search.log:358-568, logs/novelty_screen.log |
| zbMATH Open (mathematics reviews, books, pre-1991) | 19 + 12 queries | zbMATH answers HTTP 404 "No results found" for an empty result (probe in logs/novelty_retry.log:2), which the first pass logged as failures. Second pass: 17 of the 19 topic queries have 0 results; `flat slices binary black hole` has 2 (1+log slicing; a 2026 toy model), `river model two black holes` 8 (off topic). Of the 12 short terms, `Bach-Weyl` gives 7 and `static two-body Weyl` 8 (incl. the 2012 republication of Bach–Weyl 1922); none of the titles logged (the first 20 per query; totals up to 645) concerns flat slices of a two-body spacetime or type-D points | logs/novelty_search.log:569-650, logs/novelty_retry.log:2-261 |
| HAL (open archive) | 19 long queries, then 13 phrase queries | long queries: 0 each (all words are ANDed); 13 queries: a bare `Schwarzschild` query with 723 hits (none listed), and 12 phrase queries with 0 to 25 hits each; nothing on flat slices of two bodies | logs/novelty_search.log:651-671, logs/novelty_hal2.log:2-64 |
| Internet Archive (scanned books, old journals) | 19 queries | off-topic metadata hits only (concert recordings, software, radio) | logs/novelty_search.log:672-716 |
| Full text of candidate papers | 23 papers downloaded from arXiv and searched for flat-slice, Petrov-type and Gauss-equation phrases | none discusses intrinsically flat slices of a two-body spacetime or type-D points of a two-body Weyl solution | logs/novelty_fulltext_A.log:1-25, logs/novelty_fulltext_B.log:1-24, logs/novelty_fulltext_C.log:1-118, logs/novelty_fulltext_D.log:1-35 |

**Not searched, and why.** NASA ADS needs an API token (an account: owner stop). Google Scholar refuses automated clients. MathSciNet, Web of Science and Scopus are subscription services. No library catalogue, paywalled full text or printed book was read. So "not found" means not found on the routes in this table.

**What the search returned for the two results.**
- *Two masses, no flat slice through a ring:* nothing found. The closest material is (a) conformally flat binary initial data, a different condition (e.g. arXiv:gr-qc/9803005 p16, logs/novelty_fulltext_A.log:2), and (b) statements that Kerr has no intrinsically flat slicing (arXiv:1509.04875 p2, logs/novelty_fulltext_D.log:2), which the parent already covered.
- *Closest flat object found:* arXiv:1905.07638 p.2 notes that the disc z = 0, ρ ≤ a spanned by the Appell ring (in a configuration with two Schwarzschild-type black holes) is intrinsically flat (logs/novelty_fulltext_A.log:6-7). That is a 2-dimensional disc, the analogue of Kerr's R = 0 disc, not a flat 3-dimensional slice through a two-body spacetime, so it does not state either result here.
- *Type-D ring in Bach–Weyl:* nothing found. The full-text hits for Petrov type D with Bach–Weyl or Majumdar–Papapetrou, arXiv:1608.05961 (a Schwarzschild hole inside a Bach–Weyl ring) and arXiv:1608.05948, were opened; they mention type D only in general remarks (Kerr scalars; Killing–Yano tensors), not as points of a two-body solution (logs/novelty_fulltext_B.log:1-6). The other Petrov-type hits discuss the C-metric, which is type D everywhere (arXiv:2006.03376 p.11, logs/novelty_fulltext_B.log:7-10), or classify type I spacetimes as a whole, assuming the type does not depend on position (arXiv:2111.01283 p.2, logs/novelty_fulltext_C.log:32-43); none locates type-D points of a two-body solution.

## Part 2. Bach–Weyl with certified arithmetic

**What was tested.** Two equal Schwarzschild rods (Bach–Weyl, the static vacuum two-body solution) in Weyl coordinates, masses m at z = ±d, d = 1; Weyl form and closed form from Klein & Zejly, arXiv:2604.15975 p.2 eq. (1) and p.3 eqs. (5)-(7). A slice through a point with unit normal n can be flat only if det D(n) ≥ 0, where D is the double dual of the projected curvature (parent theorem `no_flat_slice_of_det_neg`, /home/openclaw/.openclaw/workspace-einstein/tickets/20261130-einstein-625843dd-r2/lean/MuellerSlice.lean:34; paper copy sources/papers/2604.15975.pdf; potential of one rod: scripts/bw_core.py:142).

**Method.** The curvature is first put in the static orthonormal frame (scripts/bw_core.py:247), and for a tilted normal only the sign of det D(n) is used, read through det D′(v) (scripts/bw_tilts.py:9), the step from a flat slice to D = cof K in that orthonormal frame is the textbook Gauss equation: Part 3 proves it in Lean in adapted coordinates, and carrying it to an orthonormal frame is the TEXTBOOK tensoriality step listed in Part 3, items (1)-(2). python-flint 0.9.0 ball arithmetic at 212 bits: every number below is an enclosure. Metric 2-jets from Taylor jets of U; k by certified quadrature (`acb.integral`) along a path from the upper axis; Riemann tensor by the parent's coordinate formula; D(n) for n = (1, v) via a basis of n-perp in which D is quadratic in v, with det D(n) = det D′(v)/(1 − |v|²)². "Every tilt up to rapidity H" is a branch-and-bound over boxes covering the whole closed ball |v| ≤ tanh H, each box with a certified negative upper bound. Code: scripts/bw_core.py, scripts/bw_tilts.py; hashes ./logs/bw_scripts.sha256 (written 00:01:32) and ./logs/bw_scripts.final.sha256 (at delivery; see Departures 5). Preregistered before any Bach–Weyl run: PREREG.md (sha in ./PREREG.sha, frozen 2026-12-01 23:34:52).

**Controls (all passed).**
- Jet arithmetic against exact derivatives (logs/bw_controls.log:2-3).
- One rod is Schwarzschild: quadrature k equals the closed form; Ricci encloses 0; D = (M/R³)·diag(2, −1, −1) (logs/bw_controls.log:4-9).
- Majumdar–Papapetrou reproduces the parent's float eigenvalues to 5 decimals (logs/bw_controls.log:11-12).
- Two rods: all 16 Ricci components enclose 0 at every test point, and the two k mixed derivatives agree (logs/bw_controls.log:14-33).
- My e^{2U} and quadrature e^{2k} overlap the literature closed form at 20 points (logs/bw_closedform.log:2-22).
- Two independent routes to det D agree at a test tilt (logs/bw_controls.log:17, 21, 25, 29, 33).

**Result A: at the leading-order circle point (ρ = d, z = 0).** COMPUTED (certified; each row cites its log, e.g. logs/bw_circle_1000.log:4-10).

| m/d | static det D/a³ | every tilt blocked up to rapidity | certified passing tilt (along φ) | natural-flow rapidity | source |
|---|---|---|---|---|---|
| 0.001 | −1.978899652 | 3.41 | 3.427, det D/a³ = +0.0176105 | 0.0532 | logs/bw_controls.log:16, logs/bw_circle_1000.log:4-10 |
| 0.01 | −1.798806535 | 2.26 | 2.279, +0.0170776 | 0.1698 | logs/bw_controls.log:20, logs/bw_circle_100.log:4-10 |
| 0.05 | −1.178563160 | 1.47 | 1.488, +0.0130178 | 0.3955 | logs/bw_controls.log:24, logs/bw_circle_20.log:4-9 |
| 0.1 | −0.6977780469 | 1.14 | 1.157, +0.00776967 | 0.5927 | logs/bw_controls.log:28, logs/bw_circle_10.log:4-9 |
| 0.2 | −0.2499010657 | 0.82 | 0.840, +0.00274864 | 0.9778 | logs/bw_controls.log:32, logs/bw_circle_5.log:4-9 |

In table A, enclosure radii are below 10⁻⁹ in these units (largest det D/a³ radius 4.47e-10, logs/bw_controls.log:16; the logs give each ball). Compared with Majumdar–Papapetrou (parent: 3.64, 2.50, 1.72, 1.40, 1.10 on a 0.02 grid, /home/openclaw/.openclaw/workspace-einstein/tickets/20261130-einstein-625843dd-r2/logs/expand_exact.log:16-20), the certified vacuum passing tilts (3.427, 2.279, 1.488, 1.157, 0.840) are lower than the MP grid values by 0.21 to 0.26 (3.64 − 3.427 = 0.213 … 1.10 − 0.840 = 0.260); the MP values are first passes on a 0.02 grid.

**Result B: the type-D ring.** COMPUTED, then PROVEN + TEXTBOOK for every tilt.

| m/d | ρ* lies in | ρ* − d, in units of m | μ in units of a, over the bracket | every tilt up to rapidity three blocked over the bracket | source |
|---|---|---|---|---|---|
| 0.001 | [1.0007066065601831, 1.0007066065601844] | 0.706607 | 0.99541746 | yes, 21,343 boxes, 0 undecided | logs/bw_typeD_1000.log:4-8 |
| 0.01 | [1.0070208465205357, 1.0070208465205504] | 0.702085 | 0.95537486 | yes, 21,343 boxes, 0 undecided | logs/bw_typeD_100.log:4-8 |
| 0.05 | [1.0340774965509625, 1.0340774965510354] | 0.681550 | 0.80071789 | yes, 21,343 boxes, 0 undecided | logs/bw_typeD_20.log:4-8 |
| 0.1 | [1.0654857146441645, 1.0654857146443100] | 0.654857 | 0.65031726 | yes, 21,343 boxes, 0 undecided | logs/bw_typeD_10.log:4-8 |
| 0.2 | [1.1195730481675130, 1.1195730481678039] | 0.597865 | 0.44546724 | yes, 21,343 boxes, 0 undecided | logs/bw_typeD_5.log:4-8 |

On each bracket D_ρρ − D_zz changes sign (certified at both ends), and D_ρρ, D_zz are enclosed above 0. At the zero ρ*, D = μ·diag(1, 1, −2) exactly (D_ρρ = D_zz by continuity; off-diagonal terms vanish by the z and φ reflection symmetries at z = 0; trace zero in vacuum). So the parent's Lean theorem `twoBody_every_tilt` (/home/openclaw/.openclaw/workspace-einstein/tickets/20261130-einstein-625843dd-r2/lean/MuellerSlice.lean:330), with the textbook boost rule stated at /home/openclaw/.openclaw/workspace-einstein/tickets/20261130-einstein-625843dd-r2/lean/MuellerSlice.lean:312-314, blocks every tilt at every rapidity there. That step is PROVEN (Lean) + TEXTBOOK (the boost rule), not certified arithmetic: the arithmetic check covers rapidity ≤ 3. Not certified: rapidity 6 over the m/d = 0.01 bracket ran out of its 4,000,000-box budget with one box undecided (logs/bw_typeD_100_H6_budget.log:8-9); that is a budget limit, and it does not affect the every-tilt argument above.

**Prediction scoreboard (PREREG.md).**

| Prediction | Outcome | Evidence |
|---|---|---|
| B1 controls | held | logs/bw_controls.log:2-33, logs/bw_closedform.log:22 |
| B2 static det D < 0 at the circle point | held, all five | logs/bw_controls.log:16-32 |
| B3 as for MP: blocked to rapidity 3 at 0.001, a pass ≤ 3 at 0.01, thresholds within ±0.5 of MP | held (vacuum passing tilts lower than the MP grid values by 0.21-0.26) | logs/bw_circle_1000.log:6, logs/bw_circle_100.log:10 |
| B4 type-D ring within 5m with μ > 0, blocked for every tilt | held, all five, at 0.60m-0.71m | logs/bw_typeD_1000.log:4-8, logs/bw_typeD_100.log:4-8, logs/bw_typeD_20.log:4-8, logs/bw_typeD_10.log:4-8, logs/bw_typeD_5.log:4-8 |
| B5 natural-flow rapidity blocked over all directions | **failed at m/d = 0.2**: the natural-flow tilt (rapidity 0.978) along φ is certified to pass, det D/a³ = +0.202 > 0 (that check was run after B5 failed to certify, so it is POST HOC; the preregistered run only shows 0.978 above the certified-blocked bound 0.82); held at the other four | logs/bw_circle_5.log:9, logs/bw_posthoc.log:16 |

POST HOC (not preregistered): along its own direction (ρ) the natural-flow tilt is blocked at all five m/d; the passing direction at m/d = 0.2 is φ (logs/bw_posthoc.log:2-16).

## Part 3. The Gauss equation in Lean

**The target, in plain words.** Take any spacetime metric written in coordinates whose time coordinate T labels the slices. Restrict the spacetime curvature to the three directions along a slice. The Gauss equation says this equals the slice's own curvature minus a term built from the slice's bending in spacetime, its extrinsic curvature K: ⁴R_abcd = ³R_abcd − (K_bc K_ad − K_bd K_ac), the textbook relation (Gourgoulhon, arXiv:gr-qc/0703035 p.35 eq. 2.92, with K as in p.67 eq. 4.104). For a flat slice it gives the parent's step D = cof K. Statements: ./lean/MuellerGauss.lean:203, ./lean/MuellerGauss.lean:266; paper copy sources/papers/gr-qc_0703035.pdf.

| Theorem | In plain words | Where |
|---|---|---|
| `gauss_jet` | the identity at the level of metric derivatives at a point, for any inverse metric of ADM form; no hypothesis on the derivatives | ./lean/MuellerGauss.lean:76 |
| `adm_inv_mul`, `adm_inverse` | a symmetric 4×4 metric with invertible spatial block and s = g₀₀ − β_kβ^k ≠ 0 has that ADM inverse | ./lean/MuellerGauss.lean:88, ./lean/MuellerGauss.lean:139 |
| `riem_slice` | the slice's curvature is the same formula fed the spatial derivatives of the 4-metric | ./lean/MuellerGauss.lean:173 |
| `gauss_equation` | **the Gauss equation for any symmetric 4-metric and its T = const slice**, at any point where the spatial block is invertible and s ≠ 0 (hypotheses `hG`, `hdet`, `hs`) | ./lean/MuellerGauss.lean:203 |
| `gauss_equation_K` | the textbook form with K = Ĝ/N, N = √(−s), for spacelike slices (s < 0) | ./lean/MuellerGauss.lean:219 |
| `ghat_eq_adm` | Ĝ is ½(∂_bβ_c + ∂_cβ_b − ∂_T h_bc) − β^kΓ_{k,bc}, the textbook N·K | ./lean/MuellerGauss.lean:234 |
| `dd_wedge` | the double dual of K∧K is cof K | ./lean/MuellerGauss.lean:257 |
| `flat_slice_D_eq_cof` | a flat slice has D = cof K | ./lean/MuellerGauss.lean:266 |
| `pg_D_eq_cof` | for **every** metric −N²dT² + Σ(dxᵏ − βᵏdT)² (Mueller's form: Schwarzschild in PG form, the Hubble flow, flows with matter; any lapse N > 0, any flow β), D = cof K with K_bc = −(∂_bβ_c + ∂_cβ_b)/(2N), at every point p with N(p) > 0 (hypothesis `hN`). Schwarzschild, Hubble and matter flows are instances by choosing N and β (the metrics of Mueller's report, as summarised in the parent order: /home/openclaw/.openclaw/workspace-einstein/tickets/20261130-einstein-625843dd-r2/REPORT.md:8; the form is the docstring at ./lean/MuellerGauss.lean:278-280); they are not separate Lean theorems | ./lean/MuellerGauss.lean:331 |

Before the build, the statements were checked numerically: `gauss_jet` with `adm_inverse` on 20 random metrics (error 5e-15), `dd_wedge`, the hyperboloid sign check, and `pg_D_eq_cof` exactly in sympy for a random polynomial lapse and flow (logs/gauss_numcheck.log:1-4). These checks are not proofs.

**Build.** Kernel-checked, exit code 0. Lean v4.36.0 with pinned Mathlib fc4f59e (the parent order's setup, /home/openclaw/.openclaw/workspace-einstein/tickets/20261130-einstein-625843dd-r2/logs/lean_env.log:1-2), run through lean-capped (the fleet's single Lean slot) at a 3000 MB memory cap, `lean -M 2900 -j 1`, Producer ruling of 12-02 11:33 (./NOTES-MAIN.md:10). Source sha256 75d509d16911747637484454d4cbdf17a99492d9153b9ab0e5ba4b5827ac995e (the log prints its first 16 hex digits), wall 420 s, memory peak 2.9G, no swap. No errors. Two warnings, both the deprecated name `if_neg` at line 296. Every declaration's `#print axioms` gives `[propext, Classical.choice, Quot.sound]`.
Source: logs/lean_MuellerGauss.log:1, logs/lean_MuellerGauss.log:4-8, logs/lean_MuellerGauss.log:12-27, logs/lean_MuellerGauss.log:30-36

**First build failed in one step (fixed).** Build r1, source sha256 d4a8f6c4776e1f1eaa803740ca8b7ff39d339c2b1ebc9182a955ecc6d3e03714 (kept as logs/MuellerGauss.r1.lean.bak), ended with exit code 1 and one error. At line 344, inside the helper step `hbu` of `pg_D_eq_cof`, `simp` unfolded `pgMetric` before it could rewrite with `hOf_pg`, which left the goal `(hOf …)⁻¹ *ᵥ blOf … = -β k p` unsolved. So r1's `pg_D_eq_cof` showed `sorryAx`; its other 15 declarations already gave the standard three axioms. The fix is 3 lines, in the same rewrite order `sOf_pg` uses (./lean/MuellerGauss.lean:305). No statement changed. The r1 log and source are kept.
Source: logs/lean_MuellerGauss.r1.log:13-32, logs/lean_MuellerGauss.r1.log:47-62, logs/MuellerGauss.r1.lean.bak:345, ./lean/MuellerGauss.lean:344-347

**What Lean still does not cover.** (1) That the coordinate formula `riem` transforms as a tensor, so a statement in adapted coordinates is a statement about the geometry; and that any spacelike slice has adapted coordinates. (2) D here is in coordinate components; they are orthonormal components when the slice metric is the identity at the point, as for `pg_D_eq_cof` everywhere. (3) Differentiability: `pd` is Mathlib's `deriv`, which is 0 where a function is not differentiable, and the theorems carry no smoothness hypothesis. They are identities about the coordinate formula; that formula is the curvature only for metrics (and N, β) that are twice differentiable at the point, as Mueller's are away from r = 0 (definition of `pd`: ./lean/MuellerGauss.lean:24). (4) The boost rule for E + iB used in Part 2 is a separate textbook step (/home/openclaw/.openclaw/workspace-einstein/tickets/20261130-einstein-625843dd-r2/lean/MuellerSlice.lean:312-314). Definition of `riem`: ./lean/MuellerGauss.lean:28-41, copied verbatim from /home/openclaw/.openclaw/workspace-einstein/tickets/20261130-einstein-625843dd-r2/lean/MuellerCurv.lean:22-41.

## Proven, computed, conjectured

- **PROVEN (Lean, Part 3):** the theorems in the Part 3 table, kernel-checked, standard three axioms only (logs/lean_MuellerGauss.log:12-27, :34).
- **PROVEN earlier (parent order, rebuilt there):** `no_flat_slice_of_det_neg`, `twoBody_every_tilt` (/home/openclaw/.openclaw/workspace-einstein/tickets/20261130-einstein-625843dd-r2/logs/lean_MuellerSlice.log:7, :18).
- **COMPUTED (certified ball arithmetic):** every number in Part 2 tables A and B; the controls (logs/bw_controls.log:2-33, logs/bw_circle_1000.log:4-10, logs/bw_typeD_100.log:4-8 and the other rows' logs).
- **COMPUTED (floating point, not certified):** the float threshold search that chose where to certify (logs/bw_circle_1000.log:5, logs/bw_circle_100.log:5, logs/bw_circle_20.log:5, logs/bw_circle_10.log:5, logs/bw_circle_5.log:5) and the numerical statement checks of Part 3 (logs/gauss_numcheck.log:1-4).
- **TEXTBOOK (cited, not formalised):** the boost rule (/home/openclaw/.openclaw/workspace-einstein/tickets/20261130-einstein-625843dd-r2/lean/MuellerSlice.lean:312-314); the reflection-symmetry argument at z = 0 (REPORT.md Part 2, Result B); tensoriality of `riem` (sources/papers/gr-qc_0703035.pdf, Gourgoulhon p.35).
- **CONJECTURE:** a type-D ring with μ > 0 exists for every 0 < m/d < 1, and near the leading-order circle for unequal masses (NOTE-two-mass.md:62).
- **SEARCH RESULT (not a proof of novelty):** Part 1 (logs/novelty_screen.log, logs/novelty_retry.log:2-541).

## Departures and limits

1. The note is internal (NOTE-two-mass.md:3). Publishing needs your word.
2. Semantic Scholar refused 15 of 19 queries even after a second pass with 4 tries each (HTTP 429, logs/novelty_retry.log:262-292), so that route covered only 4 queries. zbMATH's 404 means "no results", which the first pass logged as failures (logs/novelty_search.log:569-650); the second pass records them correctly (logs/novelty_retry.log:4-261). The 241 OpenAlex citing works were screened by title only.
3. The first pass's INSPIRE citation query (`refersto:arxiv:`) was not a citation filter (25,349 and 142,478 records, logs/novelty_search.log:718); it is superseded by logs/novelty_cites.log.
4. Bach–Weyl scope: equal masses at five mass ratios, m/d = 0.001, 0.01, 0.05, 0.1, 0.2 (PREREG.md:14). Unequal masses are outside the scope of this test, so no result is claimed for them.
5. A NaN can pass an `overlaps` check (LESSONS einstein#514, /home/openclaw/.openclaw/workspace-einstein/memory/LESSONS.md). One literature cross-check hit exactly that at first (NaN from `**2`); I fixed it, added finiteness guards to every containment test, and re-ran every Bach–Weyl log from the final scripts (./logs/run_all_bw.status:1-15). One exception: bw_controls.py was edited once more at 00:06:42, after that batch and after the hash list ./logs/bw_scripts.sha256 was written at 00:01:32, and logs/bw_controls.log is the run of that edited script (its header, logs/bw_controls.log:1). So the old hash list does not match bw_controls.py. At delivery I re-ran the current bw_controls.py: its output equals the delivered log line for line after the header (logs/bw_controls.rerun.log), and ./logs/bw_scripts.final.sha256 lists the hashes of all six scripts as delivered.
6. Pre-flight: LESSONS-CORE read in full at the start. The context pack and LESSONS grep were re-run before delivery (see Lessons below).
7. Bar 3 waited about 13 h (order started 2026-12-01 23:24, first build queued 12:34:13 and started 12:35:04 (./logs/lean_MuellerGauss.r1.log:1-4), the passing build at 12:52:40, ./logs/lean_MuellerGauss.log:1) for the fleet's single Lean slot, in the order Producer set (./NOTES-MAIN.md:2-9, ./logs/lean_MuellerGauss.r1.log:1-4). The build ran at 3000 MB, not the 5 GB first planned (Producer 12-02 11:33). The first build failed in one proof step, which was fixed (Part 3); no statement changed.

## Lessons

Pre-flight route: /home/openclaw/.openclaw/workspace-einstein/memory/LESSONS-CORE.md read in full; `context-pack --tags lean,presubmit` (2026-12-02T13:16:59, 277 lessons matched; pack shows the first 30); `grep -cE 'Mueller|lean-capped|sorryAx' /home/openclaw/.openclaw/workspace-einstein/memory/LESSONS.md` = 17 hits read.
lessons: new entries are appended to /home/openclaw/.openclaw/workspace-einstein/memory/LESSONS.md at close, numbered there, not here. Content: (1) a board-text watcher false-fired twice on its trigger words inside a delivery post and a ruling (logs/watch_slot.log:7, logs/watch_slot.log:11); key watchers on unit state and lean-gate.jsonl, not on board prose. (2) `simp [defn, lemma]` can unfold `defn` before `lemma` (stated about `defn`) can fire; rewrite with the lemma first in `simp only`, as r1 to r2 showed (logs/lean_MuellerGauss.r1.log:13, ./lean/MuellerGauss.lean:344-347).
