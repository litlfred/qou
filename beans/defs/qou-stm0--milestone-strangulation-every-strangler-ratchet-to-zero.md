---
# qou-stm0
$schema: bean/1.0.0
title: 'Strangulation: exact, constructive, ring-first — every strangler ratchet drains to zero'
status: todo
type: milestone
priority: high
tags:
    - strangler
created_at: 2026-12-11T14:50:00Z
updated_at: 2027-01-01T05:18:00Z
---

Umbrella over the strangler fronts. Picks up Carl's outside session "Strangulation milestones" (Dec 11; it never started, only its title survives). A strangler is a strict `--check` ratchet in scripts/lean-qa.py; new crossings block in the merge queue (Carl's card Dec 4 20:34Z). Hub thread: "Keep every strangler closed".

Counts measured on main 08df7223c55 (2026-12-11):

| Front | Milestone | Gate | Count now | Gate on main |
|---|---|---|---|---|
| Transcendental per-theorem | qou-tnz0 | transcendental-per-theorem | debt 5612 (baseline 6814); 2974 modules under QOU/Transcendental, 35 in Bridges + Realisation | RED: grew 65 |
| Base ring (§7c) | qou-stm1 | base-ring | 1593 algebraic-side files; field-class 3418 + field-tactic 3598 hits; 299 exceptions | RED: grew 92 in 69 files, 10 stale |
| Coev routing | qou-stm2 | coev-routing | 80 unrouted quantities (baseline 75); 0 Coev binders outside a named conjecture | RED: 5 new |
| Non-exact compute | qou-sdx0 | nonexact-compute | python 2371 files / 4682 hits, rust 85 / 1314, lean 0 | green (3 drained, rebaseline) |
| Saddle exactness | qou-sdx0 | saddle-exactness | lean 6 files (paper 8, compute 82 warn) | green |
| Local classical | qou-ifwe | local-classical | 1368 uses in 523 files | green |
| Named choices | qou-nt00 | named-choices | 13 active IDs | green |
| Already at zero | qou-stm3 | transcendental-boundary, mathlibext-namespace, divided-power, ame2020-single-source | 0 each | green |

Exit criteria: every child milestone closed; every strict gate above reads 0 (or only reasoned exceptions); every gate is strict in lean-qa and blocks in the merge queue; the strangler-guard skill and qou-lean-rules cover each authoring rule.

Rules: baselines only shrink; a red gate on main is fixed forward by finding the crossing PR with scripts/strangler-ratchet-diff.py; never grow a baseline. No empirical values in formal proofs.

Children: qou-tnz0, qou-stm1, qou-stm2, qou-sdx0, qou-ifwe, qou-nt00, qou-stm3, qou-axp1.


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Now one of the 7 milestones: absorbs constructive strata (qou-ifwe), exact forms (qou-sdx0), tiny transcendental (qou-tnz0) and its former sub-milestones stm1–stm3 as epics.

- 2026-12-31 (work item `qou-axp1`): added Annex-to-Vol-0/1 Strangulation Pull-Up epic on owner directive — generalize particle-free/algebraic theorems in Annexes C, H, I, J up to Volumes 0–1 for non-Standard-Model reuse (`related: qou-sm5m, qou-v5c1`).

## Pass-2 Consolidation (2027-01-01, Owner Option B)

- Completed `qou-stm3` (all 4 drained stranglers at 0, enforced in CI by `strangler-ratchet-diff.py`: `transcendental-boundary-audit`, `mathlibext-namespace-audit`, `divided-power-survey`, `ame2020-single-source`).
- Completed `qou-n72n` (14/14 child tasks completed; standing exact-solution enforcement continues under `qou-sdx0`).
- Demoted 6 zero-open-child single-topic strangler epics (`qou-8h7w`, `qou-b18u`, `qou-wb99` under `qou-ifwe`; `qou-g48s`, `qou-stm2`, `qou-pt00` under `qou-stm1`) from `type: epic` to `type: task` (all 6 stay open, zero content lost).
