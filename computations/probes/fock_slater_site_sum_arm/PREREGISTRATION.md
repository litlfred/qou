# Preregistration: Fock-Slater exchange on the site-sum Coulomb, with zero-fit charge-symmetry breaking (bean qou-pj0t)

**Date:** 2026-12-15, pushed before any arm code exists. Owner tap "All three" (12:16Z, milestone-drain card C1,
option B): "preregister a Fock-Slater arm on the site-sum Coulomb with zero-fit CSB, scored on B, Q_β, Q_α and
the mirror pairs together; report any loss to arm_4; no tuning." Builds on PR #14648 (site-sum Coulomb,
`../coulomb_fcc_site_radii/sitesum.py`), so this branch starts from that PR's head.

## Harness (fixed)

Production's own producer, `computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py`, run from its
source with only the edits below (as the #14648 compensation diagnostic did). Its arm_4
(`arm_4_combined_ln_shared_hf_pauli_y1`) is the baseline. The producer's witness is never written.

## Arms (all three scored, none selected)

| Arm | Coulomb wherever arm_4 calls `ec_single_yukawa` | CSB |
|---|---|---|
| **F0** | unchanged (reproduction check: must reproduce arm_4 to the printed digits) | none |
| **F1** | site sum E_C^site(Z, A) at d = (3/2)λ̄_π, spread Y½ (the #14648 main arm), times the Fock-Slater factor 1 − c_FS (Z^{4/3} − Z)/(Z(Z − 1)), c_FS = (5/4)(3/2π)^{2/3} (the w9a2 constant, #13355) | none |
| **F2 (the arm)** | as F1 | B_CSB(Z, N) = (δ/2)·a_vol·(N − Z), added to every nuclide's binding |

**CSB premise (named, zero fit).** nn pairs are stronger and pp pairs weaker than the mean pair by the fraction
δ/2 each, where δ = (q₀ − 1)²(1 − q₀⁻⁴)/3 is the proved leading n–p flavour split (prop:flavor-split-aether,
`flavor_split_leading`). With the Hartree pair-count weights N(N−1) and Z(Z−1) of the volume term a_vol·A, this
gives (δ/2)·a_vol·(N − Z) exactly. a_vol is production's `a_vol_tfcg`. Nothing is tuned; the size of this term
(about 0.02 MeV per unit of N − Z) is a consequence of the premise, and is stated now.

Light-phase nuclides keep the producer's own light-sector Coulomb (only the calls to `ec_single_yukawa` change:
the bulk E_C, the ⁴He singlet and the shared-core Q_β Coulomb shift).

## Scores (all reported for every arm, together)

1. Binding: median |ΔB|/B over the 2,548 measured nuclides (producer's `binding_2548_median_pct`), plus signed
   median ΔB in MeV for A 57–150, 151–208, > 208.
2. Q_β⁻: the 1,009 canonical and 1,013 unified medians (producer's own).
3. Q_α: the 1,051 median, A ≥ 150 and 150–209 bands, and the 6-emitter WKB median (dex) with ²¹⁰Po (producer's own).
4. Mirror pairs: every T = 1/2 pair (A = 2Z ± 1) in the producer's nuclide set with both members measured in
   AME2020 (expected 37). Residual r = [B(Z, Z+1) − B(Z+1, Z)]_model − [same]_AME. Report median |r| and signed
   median, in MeV, and the count.

## Verdict rules (fixed now)

* **Loss to arm_4:** any of scores 1–3 worse for F2 than F0 is reported as a loss, with its size. No rule picks
  an arm, and no term is adjusted after the run.
* **Mirror test:** F2 is said to "close the Nolen–Schiffer residual" only if its median |r| is below 0.10 MeV;
  otherwise the report gives the residual and the fraction of it the CSB term supplies.
* Expected from #14648 §4 (stated before running): the site sum alone raised the median binding error from
  0.556 % to 4.41 %, because arm_4's other terms compensate the weaker Y1 Coulomb; Fock-Slater exchange removes
  only about 2 % of E_C at ²⁰⁸Pb, so F1 and F2 are expected to lose heavily on binding and Q_α. That is the
  finding to measure, not a reason to change the arm.

No measured value enters a model number; AME2020 is used only to score. No content block and no Lean change.
No production wiring: the combined production-wiring card follows the result.
