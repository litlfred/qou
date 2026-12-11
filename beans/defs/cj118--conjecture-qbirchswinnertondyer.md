---
# cj118
$schema: bean/1.0.0
title: 'Conjecture carrier: QBirchSwinnertonDyer (QBirchSwinnertonDyer.lean) — §3b, famous-open (aspirational §3b encoding)'
status: completed
type: task
priority: low
tags:
    - reorg-2026-10-04
created_at: 2026-07-05T13:20:00Z
updated_at: 2026-11-28T21:10:00Z
parent: qou-d1td
---

§3b conjecture-class Lean carrier `instance : QBirchSwinnertonDyer := sorry` at folio/quantum-observable-universe/lean/QOU/AppendixSurreals/QBirchSwinnertonDyer.lean:49. The sorry IS the conjecture (per AGENTS.md §3b) — do NOT fabricate an instance (audit-dodge). Category: famous-open (aspirational §3b encoding). Track backing/derivation status; advance only via genuine derivation or owner-directed reframing. Parent: b9cj.



**2026-08-01 (PR #4489):** FIXED — degenerate residual=0 → content-bearing (Weak q-BSD ord=r_q + rank-0 Full-BSD collapse + derived ord_zero_iff_rank_zero). Aspirational famous-open: stated honestly, NOT proved. Instance-less. lean-direct exit 0.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-01 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## Claim reset and applicability review 2026-11-22T21:40:00Z

Reset in-progress -> todo on owner card 2026-11-22 ("Do all three", analytic-conjectures drain thread). No bean update or main commit was carrying this claim. Re-claim with `bun run beans:claim` if you pick it up.

Applicability check against the rulings in force on 2026-11-22 (docs/coordination/owner-rulings.md): strand colour states, the rescaled generator b = -qX, convention D, photon norm 1, block-level U(1)_em charge, the photon/electron words. Verdict: Still applies. The body's `instance := sorry` is stale: on main `class QBirchSwinnertonDyer` has no instance, plus four proved consequences (ord_zero_iff_rank_zero etc.). Pure arithmetic geometry.

## 2026-11-22T21:58:00Z: applicability review — APPLIES

Owner instruction 2026-11-22 ("reviewed for applicability ... critical analysis"). Checked against docs/coordination/owner-rulings.md on origin/main, git log since the bean's last update, and the state of every PR it cites. Famous-open, pure arithmetic geometry. Body's `instance := sorry` is stale: the class has no instance on main.


Correction 2026-11-22T22:00:00Z: the reset note above lists "photon norm 1" among the rulings checked. That wording was wrong: the 2026-11-22 ruling keeps the photon as 1 + phi0 s0 + phi1 s1 + phi01 s0 s1^-1 with its fixed constant term 1, not a norm-one definition. No verdict here depended on it.

## Merge Resolution (2026-11-28)
- Closed on `origin/main` via PR #10078 (`b8fff8553039b9438d0c9de479e72af5696a8b0c`).
