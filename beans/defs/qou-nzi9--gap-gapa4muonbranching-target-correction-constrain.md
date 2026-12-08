---
# qou-nzi9
$schema: bean/1.0.0
title: 'GAP: GapA4MuonBranching target_correction_constraint needs exact Wedderburn E_{3,2} polynomial evaluation to close the 210 ppb muon correction'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-08-04T22:16:19Z
updated_at: 2026-11-29T10:24:30Z
parent: qou-rtxm
---

## 2026-11-16 — Wedderburn E_{(3,2)} Branching Split & Muon Target Correction (`QOU.Foundations.ConventionDKeystoneTraceTower`, PR #8214)
- Formalized `wedderburn_E32_branching_trace_split` and `wedderburn_E32_target_correction_residual` in `folio/quantum-observable-universe/lean/QOU/Foundations/ConventionDKeystoneTraceTower.lean` (pure Lean 4 core, generic `CommRingOps R` per §7c, `0` `sorry`, `0` warnings, `0` vacuity audit hits; wired into `QOU.lean`).
- Commit: `7cc3c04b0719e92286ff6279855cbf3f0b9a7826` | PR: `https://github.com/litlfred/qou/pull/8214`
- Kept at `status: in-progress` per merge-manager protocol.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.
