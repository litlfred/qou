---
# qou-4zu7
$schema: bean/1.0.0
title: 'Sorry: single_calibration_framework needs struct constraint'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-08-04T01:39:43Z
updated_at: 2026-12-15T12:14:57Z
parent: qou-rtxm
---

compound-beta-shell-calibration.lean: single_calibration_framework claims chain.reference_E_0_MeV = 0.782 for arbitrary chain. Needs hypothesis added to CompoundBetaChain struct.

## 2026-11-17 — Pinned Compound Beta-Shell Calibration (`QOU.Foundations.CalibrationJMGibbsBarPoincare`, PR #8223)
- Formalized `CalibratedBetaChain`, `calibratedShellEnergy`, and `single_calibration_framework_pinned` in `folio/quantum-observable-universe/lean/QOU/Foundations/CalibrationJMGibbsBarPoincare.lean` (pure Lean 4 core, generic `CommRingOps R` per §7c, `0` `sorry`, `0` warnings, `0` vacuity audit hits; wired into `QOU.lean`).
- Commit: `71263060fde5e0d5c09fecd66cf05ada5b6cd208` | PR: `https://github.com/litlfred/qou/pull/8223`
- Kept at `status: in-progress` per merge-manager protocol.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

2026-12-15 re-measure on main 088284e8f4 (milestone drain round 2, card 3 option A; session https://claude.ai/code/session_01Qmmkt88rCRVW6cTqNPcmjv). Comment-stripped scan of every .lean under folio/quantum-observable-universe (excluding .lake): 0 axiom declarations and 0 sorry tokens, against 78,269 theorem declarations. single_calibration_framework (knots-particles-confinement/compound-beta-shell-calibration.lean:64) no longer pins 0.782 and has no sorry: it states chain.reference_E_0_MeV = chain.E_0_MeV by rfl, with E_0 a named field of the chain.
