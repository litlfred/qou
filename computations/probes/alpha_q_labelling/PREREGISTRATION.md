# Preregistration: proton labellings for the α-decay step

**Date:** 2026-12-07 · **Scope:** (a) probe only; nothing wired, nothing fitted · **Follows:** [`docs/audits/2026-12-07-alpha-q-structure.md`](../../../docs/audits/2026-12-07-alpha-q-structure.md) · Committed before any number of the arms below is computed. AME2020 is the comparison side only.

## Question
The production α-decay Q error (128 % median, 1051 emitters) is 81 % a rough part that sits in the mixed-isospin face count, which depends on the proton labelling. Does a parameter-free labelling that is regular under an α step remove it, without costing binding or β⁻?

## Fixed for every arm
Same FCC sites and radial order as production (`build_fcc_shell_ordering`), same complex, same weights, same contact-budget rule (s = 1/2 on edges, three-strand cap on cells), same mirror rule (strong part with min(Z, N) protons), same corpus Coulomb `coulomb_energy_mev(Z, A)` and same folded-Yukawa shell term `delta_b` on the arm's own pre-shell binding. Only the set of sites that carry the min(Z, N) protons changes. Gate: arm P below must reproduce `B_pred_MeV` of `mass-table-comprehensive.witness.json` to 1e-6 MeV on every nuclide it is run on, or the probe stops.

## Arms
* **P (production).** Protons on the first min(Z, N) sites of `p_pref` (sublattices (0,0,0) and (1,1,0) in radial order).
* **A (quartet core plus neutron skin).** With z = min(Z, N): the first 2z sites in radial order are the core and carry the production sublattice labelling (p on `p_pref`), so every full tetrahedron inside the core is 2p2n; the remaining A − 2z outer sites carry the excess nucleons only. If the core's `p_pref` sites number more or fewer than z, the excess or shortfall is taken in radial order (outermost core `p_pref` sites become the other kind, or innermost core `n_pref` sites become protons). This is the Wigner SU(4) quartet reading: an α step at fixed N − Z removes one quartet from the core.
* **B (shell-averaged).** For each radial shell (equal distance from the tetrahedral hole), keep the number of protons that arm P puts in it, and replace the labelling inside the shell by the exact average over all placements of that many protons on the shell's sites (uniform on subsets). Cell counts are exact expectations (hypergeometric over the cell's vertices in each shell); no sampling.
* **B2 (orientation average, comparison arm).** Average arm P over the six choices of which two of the four FCC sublattices are `p_pref`. Added before any number as a comparison; not in the bar.

## Measures (all on the same nuclides as the diagnosis)
α: median |ΔQ|/Q, median signed ΔQ, rough part median (same filter as the diagnosis: mean over same N − Z, |ΔA| ≤ 8). β⁻: median |ΔQ|/Q over the 1009 transitions with measured Q_n. Binding: mean and median |B − B_AME|/B_AME over the 2542 nuclides.

## Predictions (made now)
* P-A1: arm A rough part median < 3.0 MeV (production 4.42).
* P-A2: arm A binding mean moves by less than 1 point from production (5.84 %).
* P-B1: arm B rough part median < 2.0 MeV.
* P-B2: arm B α signed median > +5 MeV (disorder inside shells raises the mixed counts, as the S_A average did at +13.6).
* P-B2arm: arm B2 lowers the rough part by 20–50 % against production.

## Bar for a wiring card (per arm A or B)
All four must hold: α median ≤ 90 %; α rough part median ≤ 2.5 MeV; binding mean ≤ 6.34 % (production + 0.5 points); β⁻ median ≤ 126.4 % (production + 5 points). An arm that passes goes to the owner as a card; nothing is wired by this probe.

## Amendment 1 (2026-12-07, before any arm number; run time only)
The folded-Yukawa shell term costs about 1–7 s per call, so evaluating it on each arm's own pre-shell binding would take hours. For every arm the shell term is taken from the production row (`B_shell_MeV`), so the arms differ only in their strong part. To bound what this changes, every 10th nuclide also records the shell term recomputed on the arm's own pre-shell binding, and the audit reports the median and largest difference. Bars and predictions are unchanged.
