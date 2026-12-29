---
# qou-afb1
$schema: bean/1.0.0
title: 'Bound everything beyond order n for one spinless charged strand on a finite lattice'
status: in-progress
type: task
priority: high
created_at: 2026-12-29T21:10:00Z
updated_at: 2026-12-29T21:10:00Z
parent: qou-afb0
---

Branch claude/fine-structure-remainder-bound-2026-12-29. Thread "Bound the fine-structure constant's correction series". Notes: /mnt/project-files/fine-structure-bound-2026-12-29/.

## 2026-12-29
Proved in Lean: the ceiling (response_le_one_loop) and the order-n envelope (order_n_envelope, not uniform in the volume). By hand still: -log det as a positive loop sum, the Gaussian average as positive currents, the strength far away. To do: put these three in Lean.

Before a pull request: ChargedLoopBound.lean has per-theorem debt 14 (scripts/transcendental-per-theorem-audit.py, run on this module only), which would count as a new strangler crossing. Move the general lemmas (exp envelope, cos semiconvexity, averages of cosine sums) to MathlibContrib in the mathlib4 fork. The full strangler comparison was stopped before it finished.
