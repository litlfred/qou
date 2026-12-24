# Why the β⁻ step follows the S_A average and binding the arranged state

**Date:** 2026-12-07 · **Scope:** (a) comparison probe plus four elementary Lean statements; nothing wired, nothing fitted · Issue #12862 · **Preregistration:** `computations/probes/beta_average_vs_arranged/PREREGISTRATION.md` (commit 8be6e0d48b, before any number; Amendment 1, 5f3c44d828, before any C3 number) · **Probe:** `probe.py`, output `probe.out.txt`, `result.json`, `per_transition.json`, `binding-hybrid.json` · **Lean:** `QOU/Nuclear/BetaAverageVsArranged.lean`.

Builds on PR #12867 (route C, S_A step), PR #12898 (analog split, Heisenberg lift, isospin projection, surface flips) and PR #12901 (ground-state placement). Strong parts per nuclide are PR #12901's table; AME enters only through the existing need / Q / binding comparisons.

## Literature checked

* `scripts/library-question-scan.py` on "Wigner supermultiplet symmetry energy T(T+1) Casimir isospin": held `wigner1937` (SU(4) supermultiplets; the symmetry energy follows the Casimir), `satula1997` (origin of the Wigner energy), `bentley2012` (Wigner energy and pn pairing) — reference entries, cited. Corpus blocks `mass-theory/wigner-coefficient-derivation`, `wigner-np-pairing`: categorical Wigner coefficients, not a placement statement.
* "order-disorder alloy, Bragg–Williams, FCC Ising ground state": nothing on point held. Cited from outside, not ingested: Bragg & Williams, Proc. R. Soc. A 145 (1934) 699 (random / mean-field alloy energy ∝ x(1 − x)); Kanamori, Prog. Theor. Phys. 35 (1966) 16 and Richards & Cahn, Acta Metall. 19 (1971) 1263 (FCC ordered ground states L1_2 at x = 1/4, L1_0 at x = 1/2: energy piecewise linear in concentration).
* "isobaric multiplet mass equation": `arxiv-nucl-th-0103005v2` held. The IMME (Wigner 1957) is quadratic in T_z **within one isospin multiplet** (analog states, first-order isospin breaking); a ground-state β⁻ changes T, so it governs the analog step (PR #12898 Part 1), not the step studied here.

## The structure (L1, proved)

On an isobar, write the strong count as isoscalar part (its value at the symmetric point Z0 = ⌊A/2⌋) plus isovector part (the Z-dependence). Absolute binding sees both; the β⁻ step sees only the isovector part. `isobar_step_eq_iff_diff_const`: two counts give the same step at every Z iff they differ by an isobar constant. So "β follows one placement and binding another" is consistent exactly when the two placements differ mostly in the isoscalar part.

## Preregistered checks

| check | reading | result | verdict |
|---|---|---|---|
| A2 mean \|δD\| < 0.5 MeV (D = S_gs − S_avg) | (a) difference constant along isobars | 3.27 MeV (mean δD 3.07; by band −0.57 / 1.75 / 3.41 / 3.59) | **fail** (expected; not blind) |
| A3 projection onto T = \|T_z\| | (a) | PR #12898 Part 3: 75.0 % median | fail (cited) |
| B1 sudden step ≤ arranged step | (b) | proved (`sudden_step_le`, given a true maximum) | holds |
| B2 a sudden arm < 30 % | (b) | PR #12898 Part 4: best 67.5 %, all-site average 211.6 % | **fail** (cited) |
| C1 \|δS_gs\| ≥ 3\|δS_avg\| at the conversion into N = Z, ≥ 80 % of even isobars A ≥ 40 | (c) arranged state has a cusp | 19 / 21 = 90.5 % | **pass** |
| C2 need's growth with I closer to the average than to the arranged state | (c) | ln-distance gs 0.26, avg 0.97 | **fail** |
| C3 hybrid S_H: binding mean < 4.48 % and heavy improves | (c) | mean 4.486 % (gs 4.477 %), heavy +1.36 % (gs −3.00 %) | **fail on the mean bar** (heavy passes) |
| C4 quantum Casimir cusp c_A < 0.3 MeV for A ≥ 40 | (c) | max 0.050 MeV (A = 40), 0.011 at A = 208 | **pass** |

### Reading (a): fails

The arranged and averaged counts do not differ by an isobar constant: the arranged step is larger by 3.07 MeV on average, growing with A (−0.57 MeV for A ≤ 16, +3.59 MeV for A ≥ 151). β can and does distinguish them. Projection onto good isospin does not fix this (PR #12898 Part 3), and C4 says why it cannot: on the mean-field (complete) graph the isospin-invariant lift exceeds the classical count by min(Z, N) exactly (`complete_graph_casimir`), a Wigner-type cusp of only 0.01–0.05 MeV per conversion, two orders below the 3 MeV gap. Isospin restoration is too small an effect.

### Reading (b): excluded

Q is a ground-state mass difference; the sudden approximation fixes which daughter states are populated, not Q. Formally, any average of sudden (single-flip) daughter counts is at most the arranged daughter count (`sudden_step_le`), so it can only move the step below the arranged one, and the cited flip arms miss (67.5 % to 211.6 %).

### Reading (c): ordering vs mean field — what holds

* The arranged state is a classically ordered isospin alloy. C1: at the conversion into N = Z its step is ≥ 3× the averaged one in 19 of 21 isobars — a cusp (cost linear in |N − Z|), as the ordered-alloy convex hull predicts. The S_A average is the Bragg–Williams value, smooth through N = Z.
* C2 failed as preregistered. Bin means for A ≥ 57 (MeV; gs / avg / need − ladder): I in [0.08, 0.16): 5.81 / 2.45 / 3.36 (n = 82); [0.16, 0.24): 7.55 / 3.98 / 4.40 (n = 613); [0.24, ∞): 7.80 / 4.72 / 6.15 (n = 111). The lowest bin holds a single transition, which drives the ratio test. Post hoc and not a check: between the populated bins the need rises by 2.80 MeV, the average by 2.27, the arranged state by 1.99; in absolute size the average is within 0.4–1.4 MeV of the need, the arranged state 1.6–3.2 MeV above it.
* **C3, one structure for both.** S_H(A, Z) = S_gs(A, Z0) + S_avg(A, Z) − S_avg(A, Z0): isoscalar value from the arranged state, isovector part from the average, no parameter. By `hybrid_step` its β step is the average's exactly, so its β score is arm G1's (median 24.5 %, PR #12867 Addendum 2). Binding, 2,542 nuclides (175 symmetric points computed by PR #12901's search, reproduced to 4e-10 MeV where the table has them):

| | mean | median | A ≤ 16 | 17–56 | 57–150 | ≥ 151 |
|---|---:|---:|---:|---:|---:|---:|
| ground state (PR #12901) | 4.48 % | 3.35 % | +26.4 | +5.1 | −2.6 | −3.0 |
| **hybrid S_H** | **4.49 %** | **2.95 %** | +24.7 | +6.9 | +0.5 | +1.4 |
| S_A average | 25.45 % | 26.46 % | +7.1 | −15.3 | −25.3 | −28.4 |

The bar (mean < 4.48 %) misses by 0.009 points, so C3 is a preregistered fail; the heavy band moves from −3.0 to +1.4 %, the median from 3.35 to 2.95 %, and the 17–56 band worsens (+5.1 → +6.9 %). One parameter-free structure now gives the arranged state's binding (to 0.01 point in mean) and the average's β step (24.5 % vs 63.3 %).

## What is proved (Lean, `QOU/Nuclear/BetaAverageVsArranged.lean`)

lean-direct against the restored Mathlib oleans, exit 0, no sorry. `#print axioms`:

* `isobar_step_eq_iff_diff_const` (additive group): [propext, Quot.sound]
* `hybrid_step`, `hybrid_center`: [propext]
* `complete_graph_casimir` (commutative ring): [propext, Classical.choice, Quot.sound]
* `sudden_step_le` (ordered field): [propext, Classical.choice, Quot.sound]

All four are elementary; they fix the logic of the comparison, not any physics. No measured value enters.

## Status and open

* **Answer to "why":** the β step is blind to the isoscalar part (L1). The arranged and averaged states differ in both parts: the arranged state has the right isoscalar size but a classically ordered, too steep (cusp-like) isovector part; the average has a mean-field isovector part close to the need but a quarter too little isoscalar size. Isospin projection and the sudden picture do not reconcile them (A, B fail).
* **One structure:** the isoscalar/isovector hybrid is a **Reading**, not a derivation. It is motivated by the standard nuclear-matter picture (saturation from correlations; symmetry energy from the mean-field product of proton and neutron densities, ∝ ρ_p ρ_n), but nothing in the model yet forces the isovector part to be uncorrelated while the isoscalar part is correlated.
* Open: (1) derive why the isovector response is uncorrelated — candidate: the converting nucleon is a delocalised (plane-wave) Fermi-surface state, whose pair expectation with the cluster is the one-body-density product; (2) the light and 17–56 over-binding of the base, untouched; (3) a version of S_H that interpolates smoothly rather than switching at Z0 (e.g. an operator with the arranged ground state at T = 0 and Casimir-like T-dependence), to be preregistered.
