---
# qou-sdx8
$schema: bean/1.0.0
title: 'Root finders, fits and PSLQ identifications to algebraic numbers and proofs'
status: completed
type: task
priority: normal
tags:
    - nonexact-compute
    - strangler
created_at: 2026-12-04T19:20:00Z
updated_at: 2026-12-22T17:40:00Z
parent: qou-sdx0
---

612 root-finder calls (338 files), 134 fit/optimizer calls (69), 127 PSLQ/identify calls (74); concentrated in computations/probes and computations/qbeta (5₂ routes, Ohtsuki κ). A root found by iteration becomes a named root of an explicit Z-polynomial with a selector (template: qou-sdx2, FiveTwoCollisionExact); a PSLQ identification becomes a proof or stays labelled 'numerically identified' in a named hypothesis. Fits are not allowed in derivations at all (standing rule).

## 2026-12-22 17:40Z carved into 8 slices (lattice-stiffness thread)
Measured on main 63191e01e9: 381 python files, rootfind 479, fit 165, identify 108. The slices are child beans of this one and are listed in /mnt/project-files/milestone-drain-2026-12-22/round5/SELF-SERVE-POOL.txt. The lattice-stiffness thread claimed slice 1.
- **2026-12-23 (Batch 63, PR #18323, Ready):** Drained 5 `identify` sites across `qbeta_ohtsuki_kappa1_extract.py`, `qbeta_ohtsuki_higher_rungs.py`, and `qbeta_ohtsuki_kappa5_exact.py` via exact Legendre CF (`Fraction.limit_denominator`) + certified `flint.arb`/`acb` evaluators (`KG-UPDATE: PASS`).
- **2026-12-23 (Post-Merge Non-Prec Batch 1, PR #18379, Ready):** Drained `fit: 2->0` (`x050_50a_hecke_gate_probe`) & `rootfind: 1->0` (`qbeta_c3_deformed_median_discontinuity_probe`, exact quadratic roots; both bit-identical witnesses, `KG-UPDATE: PASS`).
- **2026-12-23 (Batch 73, PR #18389, Ready):** Drained `fit: 1->0` in `whitehead_p_extend.py` (replaced `np.linalg.lstsq` with exact `mp.lu_solve` normal equations; `KG-UPDATE: PASS`).
- **2026-12-23 (Batch 80, PR #18461, Ready):** Bonus drain of `rootfind: 1->0` in `two_bridge_cusp_rows_apoly_probe.py` via analytical-Jacobian `flint.acb_mat.solve` (`20/20 PASS`, `KG-UPDATE: PASS`).

## 2026-12-26 claim: the remainder after the 8 slices
Claimed by thread "Prove the n = 2 Koszul dual ranks" (coordinator pick). Measured on main 4a695cb33f: 23 python files left, rootfind 6, fit 4, identify 21 (a_operator, alpha PSLQ, audits/chunk_s_li3_zeta5, habiro, meson, probes, qbeta). Plan: exact roots where the polynomial is explicit, exact normal equations for fits, prove or label each PSLQ identification, exclusions with reasons otherwise. One PR, values checked unchanged.

- 2026-12-26 11:54Z owner tap "Admit them, open PR": PR litlfred/qou#19808 lists the last 23 files with per-file reasons; rootfind/fit/identify clusters at zero. Close this bean when it merges.
- 2026-12-26: PR #19808 MERGED.
