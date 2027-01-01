---
# qou-1bdm
$schema: bean/1.0.0
title: Prove that the Bloch–Wigner regulator is injective on K₃^ind(F)⊗ℝ, by comparison with Borel's regulator
status: completed
type: task
created_at: 2026-12-27T16:27:04Z
updated_at: 2026-12-27T19:56:28Z
parent: qou-rtxm
---

The depth-2 text (qou-d61q, PR 20866) leaves out this comparison. The Borel regulator ⊗ℝ isomorphism is already on main (qou-c6tz, PR 20267), and Suslin's theorem is in qou-ksu3 (PR 20821). The remaining step is to identify the Bloch–Wigner values at the r₂ complex places with Borel's regulator, up to a nonzero constant, and derive injectivity from that.

## 2026-12-27 16:28Z claimed
Claimed by 'Clear stalled milestone items, part 1' (session_01Qmmkt7PMZNBmBucEeLrTrE).

2026-12-27 18:35Z: PROVED in Lean with no hypothesis left, `IsNumberOrder.borel_regulator_eq_blochWigner` (issue #20923), branch claude/bloch-wigner-borel-regulator-2026-12-27 at 6a2e3b7432. All 16 ratchets, KG and preflight pass. The card on the paper text is open; the PR opens on the owner's answer.

2026-12-27: litlfred tapped Open and merge (18:40Z). PR #20948 is ready at 6a2e3b7432 and with the merge thread. Complete this bean when it merges.

2026-12-27: PR #20948 merged into main. Lean proof with no hypothesis left, theorem and written proof in the paper.
