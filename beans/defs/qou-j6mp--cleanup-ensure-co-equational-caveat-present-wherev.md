---
# qou-j6mp
$schema: bean/1.0.0
title: 'Cleanup: ensure co-equational caveat present wherever bridge equation Δ_ω f = A_ω df/dz is stated for the binding/entire-EGF side'
status: todo
type: bug
priority: normal
tags:
    - alien-habiro
    - reorg-2026-10-04
created_at: 2026-07-18T17:09:31Z
updated_at: 2026-11-29T10:26:09Z
parent: qou-frzo
---

For binding EGF e^{x+x²/2} (entire at q=1) there is NO equational Stokes phenomenon; the literal one-parameter-ODE bridge form does NOT apply verbatim — A_ω is a CO-EQUATIONAL (coefficient-plane) Stokes constant. Grep content/ + witnesses for any statement of the ODE bridge Δ_ω f = A_ω ∂f/∂z applied to the binding/entire side without the co-equational qualifier; add the caveat. Does NOT apply to the Q_β odd channel or genuinely divergent-equational objects — scope carefully. Ref: W5, Addendum 2 of 2026-07-12-alien-calculus-review-binding-gevrey-half.md.

## Progress Update (PR #8240)
- **Status**: `in-progress` (awaiting Merge Manager merge of `litlfred/qou#8240` at `cb076a625e5995208490115a8926f02d958314a7`).
- **Lean Formalization**: `QOU.QBeta.AnglePolytopeFeasibilityAndClausenUnitCircleBrick.coequational_bridge_vs_entire_egf_stokes_defect_dichotomy` (Two-channel alien bridge equation reduction when the equational Stokes multiplier vanishes (S_eq = 0) on the entire binding EGF side.)
- **80-dps Witness**: `computations/probes/angle-polytope-feasibility-and-clausen-unit-circle-brick.witness.json` (`scriptHash: 2cbc25827af3`, `scriptCommitSha: ec2c1b177f9eff729f315a26ddbb5ea7edbf540d`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.
