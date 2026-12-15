---
# 1c24
$schema: bean/1.0.0
title: 'Swarm: shell_filling_rule shell_filling_inner_shells (assess: closeable vs honest wall)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-05T23:07:22Z
updated_at: 2026-12-15T12:44:50Z
parent: qou-6qbv
---


## Swarm finding (assessed — 3× WALL, no honest close)
All 3 sorries (`shell_filling_inner_shells`, `shell_filling_hund_rule`, `shell_filling_lp_strong_duality`) need conclusions (occupancy `=` capacity; `ground` maximises `singly`; `primal_obj = Z·y_0`) not derivable from the deliberately input-only `ShellFillingRuleContext` class (only `occupancy_le_capacity` `≤`, free fields). Closing would reintroduce the self-assuming-projection anti-pattern removed in bean qsb2. Honest cited sorries stay.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-07-05 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.


## Progress (Round 53 — PR #8225)
- Implemented sorry-free, non-vacuous Lean 4 formalization + 80-dps mpmath witness in PR https://github.com/litlfred/qou/pull/8225 (HEAD `92ab8569af5ff7399510fd92cb2505df80c41b5e`).
- Marked `in-progress` pending PR merge.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
`lean/QOU/Observations/shell_filling_rule.lean`: the `aufbau_holds : Prop` / `impl_*` anti-pattern is gone; the class carries data plus the assumed capacity bound, and `shell_filling_pauli_bound` / `shell_filling_inner_shells` are proved from it. Honest wall, not closeable further without an aufbau derivation. No detector flags it.

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.
