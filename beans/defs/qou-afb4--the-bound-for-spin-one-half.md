---
# qou-afb4
$schema: bean/1.0.0
title: 'The bound for charged matter with spin 1/2, where loops carry signs'
status: in-progress
type: task
priority: high
created_at: 2026-12-29T21:10:00Z
updated_at: 2026-12-29T21:10:00Z
parent: qou-afb0
---

Branch claude/fine-structure-remainder-bound-2026-12-29. Thread "Bound the fine-structure constant's correction series". Notes: /mnt/project-files/fine-structure-bound-2026-12-29/.

## 2026-12-29
Upper side proved for loops of either sign, with the sum of the sizes of the loops (one_loop_ceiling); weaker than one loop. Open: choose the lattice form of the spin 1/2 strand, compute that sum, and prove a lower side.

Owner tap 2026-12-29 21:20Z: "Not yet, do spin 1/2 first" (no PR before this).

Result: a finite ceiling X1(m, d) holds for the Wilson form in every order and every volume on open hypercubic boxes (proof in the audit, by hand; Lean for its inputs: gap_in_every_field, hop_norm, average_ceiling). It has no numerical use at q0. On a finite lattice the series for the averaged weight converges, with a proved error (order_n_error). It replaces the sum of sizes, not shown finite at a small gap.

Open: whether the averaged response stays below the one-loop value. It fails field by field on a ring (ring_exceeds_one_loop), and held in 80 exact cases after averaging. Also open: the lower side (reflection positivity), and A4*.

The spin 1/2 work is on branch claude/fine-structure-spin-half-2026-12-29, on top of the branch of PR 21611. Another session opened that PR 32 seconds after the tap above; this thread did not.

Owner tap 2026-12-29 21:32Z: "Add spin 1/2 to it". Pushed to PR 21611 (head cb5b62aee30); no merge go-ahead in this thread. Another session is watching that PR.

## 2026-12-29, one-loop ceiling (PR https://github.com/litlfred/qou/pull/21618)
Proved by hand for a very heavy Wilson strand (m >= 20921 in four dimensions, crude) in every volume, t g <= 1/2. Open for a light strand: no counterexample in 35 box/mass pairs at four couplings, nor in 40 larger pairs at first order. Obstruction: long loops carry both signs.
