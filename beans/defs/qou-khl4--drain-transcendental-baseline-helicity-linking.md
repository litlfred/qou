---
# qou-khl4
$schema: bean/1.0.0
title: "Drain the 33 transcendental-per-theorem baseline entries of the helicity and linking proofs"
status: todo
type: task
priority: normal
created_at: 2026-12-23T07:40:00Z
updated_at: 2026-12-23T07:40:00Z
parent: qou-khl1
---

https://github.com/litlfred/qou/pull/18068 raises `docs/audits/transcendental-per-theorem-baseline.json` by 33 files with 353 statements in `QOU/Transcendental/MathlibExt/{AsymptoticLinking,GaussLinking,ArnoldSphere}/`. litlfred accepted them unsplit on a card (DR-2072, 2026-12-23). Admits are temporary (owner, 2026-12-19), so this bean drains them.

How to drain: move each statement that is algebra (determinant and cross-product identities, the alternating form `alt4`, chart polynomial identities) to a file over a commutative ring outside the analytic directory, and split each remaining proof so that only its limit or integral step is counted. The theorems that are about integrals and limits (the ergodic theorem, Gauss's integral, Arnold's theorem) stay analytic.

## Done when

The baseline entries of these 33 files are at the smallest count that the integral and limit statements need, and each entry that stays names that step.
