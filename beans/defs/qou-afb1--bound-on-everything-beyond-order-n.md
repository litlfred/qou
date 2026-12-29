---
# qou-afb1
$schema: bean/1.0.0
title: 'Bound everything beyond order n for one spinless charged strand on a finite lattice'
status: in-progress
type: task
priority: high
created_at: 2026-12-29T21:10:00Z
updated_at: 2026-12-29T21:55:00Z
parent: qou-afb0
---

Branch claude/fine-structure-remainder-bound-2026-12-29. Thread "Bound the fine-structure constant's correction series". Notes: /mnt/project-files/fine-structure-bound-2026-12-29/.

## 2026-12-29
Proved in Lean: the ceiling (response_le_one_loop) and the order-n envelope (order_n_envelope, not uniform in the volume). By hand still: -log det as a positive loop sum, the Gaussian average as positive currents, the strength far away. To do: put these three in Lean.

Before a pull request: ChargedLoopBound.lean has per-theorem debt 14 (scripts/transcendental-per-theorem-audit.py, run on this module only), which would count as a new strangler crossing. Move the general lemmas (exp envelope, cos semiconvexity, averages of cosine sums) to MathlibContrib in the mathlib4 fork. The full strangler comparison was stopped before it finished.

## 2026-12-29, exact error formula (draft PR https://github.com/litlfred/qou/pull/21618)
Owner, 21:32Z: "make a new PR to track... exact formula for error bound?" Branch claude/fine-structure-error-formula-2026-12-29, write-up docs/audits/2026-12-29-fine-structure-error-formula.md.
Done: exact error of the averaged weight (order_n_error_exact) and of the response, a ratio (ratio_error), both in Lean; test on two solved spin 1/2 lattices (30 cases; one missed the preregistered rule in double precision by rounding, all agree with 50 digits).
Volume: only the cumulant form lets independent parts drop out. That form is in Lean at every order (response_error_exact, kap_independent). Open: a bound uniform in the volume for n >= 2 (linked-cluster estimate). Spinless n = 1 is uniform.

After two orders the error is at most t² (g³ + 5/2 g β + δ/8)/(1 - t g)² in every volume (docs/audits/2026-12-29-fine-structure-uniform-bound.md, PR 21618). By hand with Brascamp-Lieb; Lean UniformLoopBound.lean has the elementary steps. Open: order three and up.

All orders: |P - D_t| <= 3 s g/(1-s), s = t g < 1, D_t = loops damped by their own photon, uniform in the volume (docs/audits/2026-12-29-fine-structure-dressed-bound.md, Lean DressedLoopBound.lean, independently checked by an agent). At q0 as bare gap, spinless: error -0.10% to +0.21% of D_t.
