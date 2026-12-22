---
# qou-ih9k
$schema: bean/1.0.0
title: 'RECHECK: satellite cable — ''escapes the bound'' fails on β_Bor (ratio 0.193 vs 4.99)'
status: completed
type: task
priority: normal
created_at: 2026-12-19T14:06:49Z
updated_at: 2026-12-22T16:50:15Z
parent: qou-5vkl
---

Re-scored on β_Bor in PR #15964. computations/meson/satellite-cable-escapes-the-bound.witness.json went True→False. Cited as positive in docs/audits/2026-08-25-vol-trm-division-of-labour-is-sound.md. Decide whether that doc's division-of-labour conclusion still stands. See docs/audits/2026-12-19-intra-word-rescore-on-bbor.md.

2026-12-19: re-scored on beta_Bor, PR 15996 (issue 15995). 2-cable ratio 0.193139 on beta_Bor vs 4.99378 on grouped (reproduces record). The satellite escape belongs to the old word. Open: higher cables and other companions of beta_Bor untested. Left open.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.

## 2026-12-22 closed: re-checked on main 63191e01e9
The bean asked whether the division-of-labour conclusion still stands. docs/audits/2026-12-19-satellite-cable-on-bbor.md (merged PR #15996) answers it: the structural conclusion stands, and the claim that trace magnitude no longer binds the satellite route fails on beta_Bor (2-cable ratio 0.193). Higher cables and other companions remain untested, as that audit records; nothing on main relies on them.
(thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE)
