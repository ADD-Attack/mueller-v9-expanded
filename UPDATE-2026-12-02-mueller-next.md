# Update — 2026-12-02: mueller-next

This update adds the **mueller-next** delivery (Judge PASS, closed 2026-12-02) to the
v9 expansion published in `README.md`. Full report: [`mueller-next/REPORT.md`](mueller-next/REPORT.md).

Three results:

1. **Novelty check, deepened.** Nine further search routes (INSPIRE-HEP, Semantic Scholar,
   OpenAlex, Crossref, zbMATH, HAL, Internet Archive, among others) plus the full text of
   23 papers. Nothing found states the two-mass result; every "flat slices" hit in the
   literature means *conformally* flat initial data. The closest flat object is a 2-D disc
   in arXiv:1905.07638. Detail: [`mueller-next/NOTE-two-mass.md`](mueller-next/NOTE-two-mass.md).
2. **Bach–Weyl exact vacuum test.** The two-mass result survives an exact Bach–Weyl test
   spacetime. At the leading-order circle point every tilt is blocked up to a certified
   rapidity (3.41 at m/d = 0.001, 2.26 at m/d = 0.01). One preregistered prediction did
   **not** hold: test B5 failed at m/d = 0.2. Four of five preregistered predictions held.
   Preregistration: [`mueller-next/PREREG.md`](mueller-next/PREREG.md).
3. **The Gauss equation in Lean.** [`mueller-next/lean/MuellerGauss.lean`](mueller-next/lean/MuellerGauss.lean)
   proves the Gauss equation for a T = const slice of any symmetric 4-metric, its
   flat-slice consequence D = cof K, and the instance for every metric of Mueller's form.
   Kernel-checked, no `sorry`, 16 declarations audited.

Proof index: [`mueller-next/proof.md`](mueller-next/proof.md).
