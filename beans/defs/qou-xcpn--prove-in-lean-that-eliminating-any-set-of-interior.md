---
# qou-xcpn
$schema: bean/1.0.0
title: Prove in Lean that eliminating any set of interior vertices is independent of the order
status: in-progress
type: task
priority: high
tags:
    - coordinate-free
created_at: 2026-12-28T20:57:57Z
updated_at: 2026-12-28T21:36:34Z
parent: qou-x2v3
---

Known: `kron_trans` (connected, non-negative conductances, ordered field) and `elim_comm` (two vertices, invertible pivots). Wanted: for `Response` over any commutative ring and any finite set of interior vertices, with no pivot hypothesis; then the Schur chart when the interior block is invertible. The elimination-ideal statement needs care over a ring.

Waits for the Lean 4.35 port (PR #20482).

Evidence: `docs/audits/2026-12-28-coordinate-free-networks-analysis.md`.


2026-12-28: MathlibExt/Electrical/ResistanceReading.lean proves it over any commutative ring with no pivot hypothesis (RingNet.boundaryResponse_of_subset, eliminate_comm), and the grounded matrix as a chart (isResistance_effResUnit). PR #21410. Not done: the elimination-ideal statement.
