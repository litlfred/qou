---
# qou-sw31
$schema: bean/1.0.0
title: 'Swarm (coordinator, non-merge): work open items in the milestones with ten child sessions (2026-12-31)'
status: in-progress
type: task
priority: high
tags:
    - swarm
    - swarm-management
    - handoff
created_at: 2026-12-31T15:29:51Z
updated_at: 2026-12-31T15:29:51Z
parent: qou-swrm
related:
    - qou-ho13
    - qou-sw29
---

Owner, 2026-12-31, in the coordinator session, verbatim: *"work open items in milesontes.  one otehr active swarm amnager."* and *"keep remtoe workitems up to date"*. Owner, 2026-12-30, same session: *"you are NOT the active merge manager"*.

This is the swarm work item (handover document) of the coordinator session under `qou-swrm`. It replaces section 2d of `qou-ho13` (the 2026-12-30 fold-in), which stays there as history.

## 1. Role and boundaries

- **Swarm manager:** https://claude.ai/code/session_01EucfRmMzrEARLFNgZfhwsQ (cloud session; no host caps apply to its children, which are separate cloud sessions).
- **Non-merge swarm.** No merges, re-pins, labels on others' PRs, or publish runs. Ready heads go to the active merge manager as `litlfred/qou#<n> <40-hex sha>` plus the six lines, or by the `ready-to-merge` / `needs-repin` label with the six lines in the PR body.
- **Merge manager, as recorded elsewhere (not verified live by this session):** gh-pages `branches/prs.json` claims the thread "Merge the queue of ready qou PRs" (session_01Qmmkt7UnF4zS51fUvHvmxc, last board refresh 2026-12-28T08:36Z); `qou-ho13` §2d names `qou-sw29` / session_92bff8c9777d458aa3808dd5bf5cc0f3. Neither session is reachable from here.
- **Status reporting mode:** on-demand.
- **Base:** origin/main `8238b4b1a4dbf77c2c2ee71b70ddd935461bc4c9` at 2026-12-31T15:29:51Z.

## 2. Exit criteria

- EC-1: every child either has a claimed, pushed bean it is working, or has reported that nothing in its lane is open.
- EC-2: every bean a child closes or overtakes is updated on `cat/cat-harness/beans` in the same working session (owner: "keep remote workitems up to date").
- EC-3: no ready PR of this swarm is left without a merge request or a `ready-to-merge` label.

## 3. Peers (other swarm work items under qou-swrm)

- `qou-ho13` — QOU project swarm handover, keeper heartbeat every ~16 min (last seen 2026-12-31T15:15Z). No live thread sections at that time.
- `qou-sw29` — Antigravity drain of `qou-5vkl` (last push 2026-12-31T08:34Z). Its exclusion zones are honoured: #21606/#21627, #21617, #21530, #20368, #21602, #21624, #21634, `qou-afb0..afb6`, #21632, and its beans `qou-7aum`, `qou-po7i`, `qou-y48h`, `qou-sm3f`, `qou-m8zb`, `qou-en18`.
- Rule for children: claim a bean (status in-progress + a dated note naming the session) and push before working; if the bean is already in-progress or named in a peer's item, leave it.

## 4. Queues

Items were picked from `todo` beans with no open children that are not named in `qou-sw29`. The bodies were NOT read by the manager; each child reads its bean first and reports it overtaken if main already has it.

| Child session | Lane | Active (first) | Queued (next) |
|---|---|---|---|
| session_01EucfRqfVRenZDWsqBJLfS1 | N-table | `qou-tr1n` introduction .pot/.po refresh (N18 row); named-choices baseline 19 → 12 | `qou-nq18` N18/N20 extensivity; `qou-p9vd` N26; `qou-mqag` N5 |
| session_01EucfRoSvKFzH2GwGT1vKdZ | vacuum strata / strangler | `qou-690z` Tranche 4 (demote gratuitous T3/T4 hypotheses) | `qou-mp5s` post-#21664 gate-script findings; AetherExt vs the 12-29 mixed-partials ruling |
| session_01EucfRpt9tZKHoAX6iuAxzo | 6j / q-Askey | `qou-mtrc` q-difference recurrence in colour k, test q-Askey type | `qou-xg15` q-6j state sums at real q; audit gaps 2 and 3 |
| session_01EucfRq5DQ2E9WYR3PV4nNj | filtration | `qou-fst8` all-length proof of the degree-2 symbol | `qou-q64u` Milnor = leading Vassiliev bridge in Lean |
| session_01EucfRosd83tRSqn9uD9X2X | mass tower | `qou-7jok` joint graded tower over 4_1 / 5_2 / B_3 | `qou-8p6w` topological mass dilogarithm gap; `km42` |
| session_01EucfRoPjLK5N2ghvXT4GRo | scorecard audit | one bean per imported formula (owner 2026-12-30: "imported formulas need to be tracked and derived"); PR #21758 | `qou-b090` ACCURACY §5.1 row 4; `qou-y4ay` |
| session_01EucfRpmx5vQ5s5BZrP4uTV | Bring / q-NS | `qou-qs4d` polynomial quantum stress, Madelung decomposition | `qou-geon` Bring geometry: derive the unstated choices |
| session_01EucfRm6SxmV46zcaaJMjVb | ν_q / ASEP | `qou-0nqs` derive ν_q = ħ_q/2 or record it as a choice | `qou-asp3`; `qou-a9s4` literature ingest |
| session_01EucfRqm6G9mfzrAwgFGDgH | editor | `qou-mc2c` mass-class definition drift vs def:mass-identity; PR #21745 | `qou-pnhy` |
| session_01EucfRny51KLFhBaEx13gAW | review | `qou-6nd0` adjudicate the 57 C→D witness value changes | `qou-d0g8` QA of PR #21757; PR #21761 |

## 5. Standing owner directives relayed in this swarm

- 2026-12-30 card: Mathlib `Polynomial.Chebyshev.S` stays canonical for u_n(δ); bridge `ChebyshevSeq` to it.
- 2026-12-30: "imported formulas need to be tracked and derived." Card in the audit thread: 80 Bridge-module rows carry the status word "External formula".
- No new fitted or selected quantity without the owner's card. Math, paper-text and compute PRs wait on the owner's approval.

## 6. Open PRs of this swarm at creation (not re-checked)

#21745 (editor, draft), #21749 and #21765 (vacuum, ready-to-merge label), #21751 (filtration, ready), #21758 (audit, draft), #21761 (review, draft). #21812 (6j) merged 2026-12-30T14:56Z.

## 7. Cold takeover

Read this bean, then `qou-ho13` and `qou-sw29`. Message each child session by id (claude-code-remote send_message) with the handoff envelope; children report in their own threads and in their beans. Nothing of the manager's is unpushed; it holds no branch.

## Heartbeat log

- 2026-12-31T15:29:51Z created; ten assignment messages going out.
