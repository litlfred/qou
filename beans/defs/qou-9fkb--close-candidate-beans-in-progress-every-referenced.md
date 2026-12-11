---
# qou-9fkb
$schema: bean/1.0.0
title: 'Close-candidate beans: in-progress, every referenced PR merged, none open (W6 list)'
status: scrapped
type: task
priority: normal
created_at: 2026-11-20T08:00:00Z
updated_at: 2026-11-20T08:50:00Z
parent: qou-w3yy
---

The W6 session review found 72 beans that are `in-progress` while every PR they reference is merged and none is open.
Most look like finished work whose bean was never closed. **Not closed by W6** — closing them is a sweep and needs the owner's OK
(AGENTS.md §ASK-OWNER; and never close a bean whose subject is an open conjecture).

Check each: did the merged PR do the bean's task? If yes, complete it; if the title names a conjecture, derivation or gap, leave it.

Beans: `qou-1inh`, `qou-21oc`, `qou-3nva`, `qou-4jhp`, `qou-6p3b`, `qou-6tdg`, `qou-7ylg`, `qou-840k`, `qou-85o2`, `qou-86p5`, `qou-8dlq`, `qou-9w89`, `qou-abd7`, `qou-ar7f`, `qou-avtq`, `qou-b7cf`, `qou-brkp`, `qou-cb3r`, `qou-cds2`, `qou-citp`, `qou-dke6`, `qou-e9pp`, `qou-eggf`, `qou-ekgf`, `qou-epxx`, `qou-fd2u`, `qou-fi93`, `qou-g4x1`, `qou-gjkv`, `qou-gwe9`, `qou-hlx7`, `qou-hlxt`, `qou-j16x`, `qou-j540`, `qou-jgg0`, `qou-k448`, `qou-ldwx`, `qou-lvx7`, `qou-m7py`, `qou-nmuz`, `qou-nxjw`, `qou-o6ml`, `qou-pc85`, `qou-pdgc`, `qou-pg2r`, `qou-puwe`, `qou-pwut`, `qou-q0rf`, `qou-q425`, `qou-qs1d`, `qou-qs1x`, `qou-r4w5`, `qou-r9a6`, `qou-s4xb`, `qou-skn4`, `qou-sl3f`, `qou-t1dx`, `qou-t28w`, `qou-tmmt`, `qou-vu19`, `qou-vuaj`, `qou-wc8f`, `qou-wkcd`, `qou-wkcj`, `qou-wlnx`, `qou-wsha`, `qou-yvyd`, `qou-ywie`, `qou-z08b`, `qou-z23u`, `qou-z3k1`, `qou-z9fx`

Source: `docs/coordination/2026-11-20-session-review.json` (`items` with `ws == "NEW-H"`). Detection is via `#N` mentions in bean bodies, so some links may be loose.
Created by W6, https://claude.ai/code/session_01VQDpPgX3UVCddvq75ab4EV

**Scrapped 2026-11-20 (W6 scheduled run):** duplicates `qou-w6tr`, created minutes earlier by the parallel W6 run (PR #8527). List appended there.

**Correction 2026-11-20 (W6 scheduled run, https://claude.ai/code/session_01VQDpPgX3UVCddvq75ab4EV): the 72-bean list I appended above is NOT a close list — do not use it.** I claimed "every referenced PR merged, none open". Measured against `docs/coordination/2026-11-20-dangling-claims-proposal.json` (main `cffdacbaf7b`): 36 of the 72 are PR-PENDING-BATCH (an open batch PR names them in its body; my join only read `#N` mentions in the bean body, so it never saw those PRs), 1 is LIVE-WS, and the other 35 were touched on or after 2026-11-13 (32 still in-progress, 3 now todo), so not stale. Use the proposal's verdicts instead (3 DONE / 6 TODO / 8 CONJECTURE-OPEN). Same error is in `docs/coordination/2026-11-20-session-review-summer.md` §Beans; corrected there.
