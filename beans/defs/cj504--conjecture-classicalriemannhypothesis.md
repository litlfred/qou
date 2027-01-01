---
# cj504
$schema: bean/1.0.0
title: 'Conjecture carrier: ClassicalRiemannHypothesis (ClassicalRiemannHypothesis.lean) — §3b, famous-open (aspirational §3b encoding)'
status: todo
type: task
priority: low
tags:
    - reorg-2026-10-04
created_at: 2026-07-05T13:20:00Z
updated_at: 2027-01-01T05:22:00Z
parent: qou-spm1
---

§3b conjecture-class Lean carrier `instance : ClassicalRiemannHypothesis := sorry` at folio/quantum-observable-universe/lean/QOU/BraidKnot/ClassicalRiemannHypothesis.lean:43. The sorry IS the conjecture (per AGENTS.md §3b) — do NOT fabricate an instance (audit-dodge). Category: famous-open (aspirational §3b encoding). Track backing/derivation status; advance only via genuine derivation or owner-directed reframing. Parent: b9cj.

## Progress Update (2026-11-18 — Round 66, PR #8415)

- Added conditional critical-line consumer theorems (`two_mul_re_eq_one`, `re_pos_of_nontrivial_zero`, `re_lt_one_of_nontrivial_zero`, `one_sub_re_eq_re_of_nontrivial_zero`) in `QOU/BraidKnot/ClassicalRiemannHypothesis.lean` (PR litlfred/qou#8415).

## 2026-11-22T21:58:00Z: applicability review — APPLIES

Owner instruction 2026-11-22 ("reviewed for applicability ... critical analysis"). Checked against docs/coordination/owner-rulings.md on origin/main, git log since the bean's last update, and the state of every PR it cites. Classical RH, famous-open, no physics premise. #8415 open, unmerged.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-22, re-measured on main (thread "Make the conjecture carriers honest statements", via the drain manager)
The carrier is now an honest class with no instance and no code-level sorry, so the "instance := sorry" this bean describes no longer exists. The file path above is stale: carriers moved (for example He4DemandClosure is now in QOU/Confinement/NuclearOperatorRegimes.lean, and QCollatz is in the collatz_* files under QOU/Observations). What remains is the open research conjecture itself, which moves forward only through a genuine derivation.

## Moved to Speculative Milestone `qou-spec` (2027-01-01)

Re-parented to `qou-spm1` under dedicated 8th milestone `qou-spec` (*Speculative & Off-Core Open Problems*) per owner directive.
