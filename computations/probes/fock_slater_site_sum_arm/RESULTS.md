# Results: Fock-Slater exchange on the site-sum Coulomb, with zero-fit CSB (bean qou-pj0t)

Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md), pushed in 950ffa7e81 before any arm code.
Script: [`fock_slater_arm.py`](fock_slater_arm.py) (`python3 fock_slater_arm.py F0|F1|F2`, about 35 s each).
Outputs: `arm-F0.json`, `arm-F1.json`, `arm-F2.json` and `run-*.out.txt`. Nothing fitted, nothing tuned, nothing
wired. AME2020 is used only to score.

## Reproduction check

F0 reproduces production's arm_4 exactly: binding 0.55606 %, Q_α 18.436 %, WKB 1.0035 dex, Q_β 9.586 %
(1009) and 9.6164 % (1013). Its mirror residual, 0.603 MeV, is the 37-pair Nolen–Schiffer residual that bean
qou-pj0t quotes for arm_4. The harness is therefore production's own.

## Scores (all arms, together)

| Score | F0 = arm_4 | F1 site sum × Fock-Slater | **F2 = F1 + CSB (the arm)** | F2 vs arm_4 |
|---|---|---|---|---|
| Binding, median over 2,548 | 0.556 % | 2.933 % | **2.917 %** | **loss, 5.2×** |
| Binding, mean | 1.126 % | 3.005 % | 2.987 % | loss |
| Signed median ΔB, A 57–150 / 151–208 / > 208 (MeV) | +1.9 / +16.2 / +30.1 | −20.1 / −52.2 / −70.6 | −19.9 / −51.9 / −70.2 | sign flips, larger |
| Q_α, median over 1,051 | 18.44 % | 74.98 % | **74.98 %** | **loss, 4.1×** |
| Q_α, A ≥ 150 / 150–209 | 16.40 / 24.17 % | 68.83 / 70.22 % | 68.83 / 70.22 % | loss |
| Q_α(²⁰⁸Pb) (MeV) | −0.164 | +3.887 | +3.887 | loss |
| WKB, 6 emitters, median abs (dex) | 1.003 | 14.58 | **14.58** | **loss** |
| Q_β⁻, median over 1,009 / 1,013 | 9.59 / 9.62 % | 26.75 / 26.82 % | **26.75 / 26.82 %** | **loss, 2.8×** |
| Mirrors, 37 T = ½ pairs: median \|r\| (MeV), all r < 0 | 0.603 | 0.392 | **0.372** | **gain** |

E_C(²⁰⁸Pb) is 756.4 MeV under F1 and F2 (site sum 781.0 MeV, less the 3.2 % Fock-Slater exchange), against
arm_4's 674.4 MeV. The CSB term is δ/2·a_vol·(N − Z) with δ = 0.0013757 (the proved leading flavour split); at
²⁰⁸Pb it adds 0.447 MeV, and to each mirror pair it adds δ·a_vol = 0.020 MeV.

## Verdict, by the preregistered rules

1. **Loss to arm_4 on every one of scores 1–3.** F2 is worse than arm_4 on binding (5.2×), Q_α (4.1×), the WKB
   cohort (1.0 → 14.6 dex) and Q_β (2.8×). This is the expected outcome stated before the run: arm_4's other
   terms (volume, surface, symmetry, shell) are compensating its weak Y1 Coulomb, so replacing the Coulomb alone
   flips every heavy band from over-bound to under-bound, as #14648 §4 found for the bare site sum.
2. **Mirror test: not closed.** The median |r| falls from 0.603 to 0.372 MeV, which is still above the 0.10 MeV
   bar. Most of the gain comes from the Coulomb, not from the CSB term: on the 30 bulk-phase pairs (A ≥ 17),
   whose Coulomb the site sum replaces, the residual goes 0.706 → 0.386 (F1) → 0.366 MeV (F2). On the 7 light
   pairs, which keep the light-sector Coulomb, only the CSB moves it (0.392 → 0.372). The CSB term supplies
   0.020 MeV per pair, about 5 % of the remaining residual. A CSB at the size of the proved quark flavour split
   is about 20 times too small to account for the Nolen–Schiffer anomaly under this pair-count premise.
3. Q_α is unchanged between F1 and F2, as it must be: an α particle carries N − Z = 0, so the CSB term cancels.

## What this means for production wiring

The arm cannot be wired as it stands. The site sum is the better Coulomb by every Coulomb-specific test
(charge radii, the isobar slope in #14648, now the mirror residual), but swapping it in needs arm_4's
compensating bulk terms to be re-derived at the same time. That is the combined production-wiring decision,
sent separately on one card. Nothing here was adjusted after the run.
