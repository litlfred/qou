---
# qou-7028
$schema: bean/1.0.0
title: Prove H4 idempotency e^2=e for the central idempotent
status: completed
type: task
priority: normal
created_at: 2026-11-17T23:08:25Z
updated_at: 2026-12-14T23:45:47Z
parent: qou-k4oq
---

A sibling left the H4 idempotency claim unproved. Left: Lean proof, sorry-free.

Recorded 2026-11-17 from the stale-sibling-session sweep (table: /mnt/project-files/qou-sibling-consolidation/table.md). Source session archived; work not lost.

## Round 70 Update (lane-e667)
- Formalized in `folio/quantum-observable-universe/lean/QOU/Foundations/DyadicShellSummationCentralIdempotentFiberAdjointPlanarTransferPivotalMonoidality.lean`
- 80-dps mpmath probe: `computations/probes/dyadic_shell_summation_central_idempotent_fiber_adjoint_planar_transfer_pivotal_monoidality_probe.py`
- Witness: `computations/probes/dyadic-shell-summation-central-idempotent-fiber-adjoint-planar-transfer-pivotal-monoidality.witness.json` (`scriptHash = 65da05b0114c`, `scriptCommitSha = e3073696f062c7ba6a16becdc35a768b99bba3c2`)
- PR: https://github.com/litlfred/qou/pull/8382 (`eaf480ab4ed647b2e4dc199177fe5aeacf717fb8`)



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-14 — reconciled: completed (milestone drain wave 2, batch B, qou-sfms)
Verified on main @ bef0c2941dd. Session https://claude.ai/code/session_01Qmmkt5rgZTGsBSSqJSYpHA.
Done on main: `HeckeTemperleyLieb/TrivialCentralIdempotent.lean` proves `e_mul_e` (e² = e for e = pinv·x, any commutative ring with P(q) invertible), plus `e_mem_center` and `e_ne_zero`; theorem bodies sorry-free. Landed in PR #12957 ("## 1. qou-7028: proved").
