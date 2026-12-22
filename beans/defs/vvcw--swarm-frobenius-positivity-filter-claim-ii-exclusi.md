---
# vvcw
$schema: bean/1.0.0
title: 'Swarm: frobenius_positivity_filter claim_ii_exclusion_count (Config cardinality — likely closeable)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-05T23:07:21Z
updated_at: 2026-11-29T10:23:49Z
parent: qou-6qbv
---


## Swarm finding (assessed — WALL, no honest close)
Single sorry `frobenius_positivity_filter : (excludedConfigs P).card = 2^(A-1)` is **false for generic `P`** (all-positive parent/daughter products ⇒ excludedConfigs empty ⇒ card 0 ≠ 2^(A-1)). Only true under the unformalised Hoefsmit spectator-factor sign structure + confinement-LP feasibility `Gx ≥ 0`, absent from Mathlib + this file. Honest cited sorry stays.
**FOLLOW-UP (not this tranche):** restate §3b-cond with the sign-structure as an explicit `[class]` hypothesis so the statement is not universally-false.

## UPDATE — corrected + PROVED (2026-07-05, PR #3401)
Superseded the WALL verdict. Root cause was mis-formalization, not missing infra:
the count 2^(A-1) lives over the 2^A sign-pattern space (exclusion=odd parity),
not the 4^A config space. Proved `parity_odd_card` sorry-free + reframed
`frobenius_positivity_filter` as a proved §3b-cond conditional theorem (no sorry).
.md wording fixed; audit doc records finding+resolution. #print axioms clean.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-07-05 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.


## Progress (Round 53 — PR #8225)
- Implemented sorry-free, non-vacuous Lean 4 formalization + 80-dps mpmath witness in PR https://github.com/litlfred/qou/pull/8225 (HEAD `92ab8569af5ff7399510fd92cb2505df80c41b5e`).
- Marked `in-progress` pending PR merge.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

- 2026-12-22 closed (lane A drain): on main, `TwistedFrobeniusHopf/frobenius_positivity_filter.lean:125` `theorem parity_odd_card` and the conditional `frobenius_positivity_filter` (PR #3401). The 5 `sorry` hits in the file are prose. Done.
