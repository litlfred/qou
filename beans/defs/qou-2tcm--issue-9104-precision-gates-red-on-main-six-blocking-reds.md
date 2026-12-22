---
# qou-2tcm
$schema: bean/1.0.0
title: 'Issue #9104: Precision gates red on main: six blocking reds (q0 flip/drift, q0 refill, dps, reference-literal, value-copy)'
status: completed
type: task
priority: normal
tags:
    - github-issue
    - issue-mirror-2026-12-04
created_at: 2026-12-04T15:51:31Z
updated_at: 2026-12-22T16:46:04Z
parent: qou-5vkl
---

Mirror of GitHub issue https://github.com/litlfred/qou/issues/9104 (no bean was named in it).
Merged PRs that reference it: #9237, #9293, #9302.

Next step: read the merged PRs against the issue. If they settle it, mark this bean
completed and close the issue. Otherwise record what is still open here.

## Issue text (copied 2026-12-04)

`scripts/precision-gates.sh` exits 1 on `main` at `1d70f8f89e` (2026-11-22). Reproduced locally; the same set was already red at the #8930 merge (`a28890cc0b`) and the q0 flip back to at least `f28b8067c4` (2026-11-20).

| gate | what is new | root cause |
|---|---|---|
| q0-anchor flip | `hadron-knot-table.witness.json` anchor=muon, q0Value=1.10997859555733… (live muon 1.109978595642…) | witness computed at the retired pre-2026-08-22 muon pin; producer never re-run (repin sweep: TypeError; #8983: non-convergent, ne20/si28 fail Frobenius) |
| q0-value drift | same witness, −0.0769 ppb | same |
| q0-anchor refill | 56 newly unstamped witnesses (28 leray-dss probes, qbeta/probes cluster, others) | producers landed without a q0Anchor declaration |
| never-raises-dps | `probes/he4_multi_gap_bond/he4_multi_gap_bond_probe.py` computes at dps 15 | no `set_compute_dps()` |
| reference-literal | 7 typed q0 literals in `probes/mn_own_identity/*` and `probes/qbeta_energy_map/*` | typed copies of `Q_MP` / `q_muon_at()` |
| witness-value copy | 8 typed witness values (qbeta_colour_gl6 / framed_gluon / gluon_strand_words, two others) | values typed instead of read from the witness |

Plan: fix each at the producer (no baseline widening, no hand-edited JSON). The hadron-knot-table witness needs an owner decision because its producer cannot currently be re-run.

Work: project thread "Fix red precision gates on main", session https://claude.ai/code/session_01Qmmkt7BsFU1kJyGSrrwHB7

2026-12-04 triage (thread "Fix repo hygiene beans from watch batch 1"): kept open. scripts/precision-gates.sh on main 001b11413 (qou_substrate installed) exits 1 with 4 reds: q0-anchor refill ratchet, import-time dps ratchet, reference-literal ratchet, mpf json encoder ratchet. The gates that #9302 turned green have regressed, so this is not settled.

2026-12-04 (thread "Fix repo hygiene beans from watch batch 1"): Same as qou-rlqb: PR #11439.
2026-12-04 21:30Z: PR #11439 merged (all 4 reds fixed at the producer, plus q_ilp ehrhart 'seconds' -> durationSeconds for the raw-float64 ratchet). Still red on main: 'mixed mpf/f64 -> serializer', with 3 candidates in computations/probes/shell_coulomb_attribution/ (folded_yukawa, kruppa_radius, two_strand_range) from PR #11336. Routed to that thread for a verdict (carry mpmath through, or mark float64-intentional). Close once that lands and precision-gates.sh exits 0.

## 2026-12-07 13:55Z — claimed (thread "Restore repository stability", milestone sibling for qou-5vkl)
scripts/precision-gates.sh on main e38f29984 exits 1 with 8 reds, all from probes landed since 12-04: q0-anchor refill (32 new), import-time dps (3), never-raises-dps (1), module-const precision (1 lossy), raw-float64 (8 witnesses), reference-literal (16), mpf json encoder (39 bare json.dump files), mixed mpf/f64 (2 candidates). Fixing at the producer on branch claude/precision-gates-drain-2026-12-07.
Session: https://claude.ai/code/session_01Qmmkt4oEAWmqF4GsWrzvEe

2026-12-07 17:30: PR #12897 head f2954ac. 7/8 precision gates green; last red = q0 refill on bcs.witness.json (producer restored in #12962, non-reproducing-witnesses thread). Awaiting steward merge.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.

## 2026-12-22 closed: re-checked on main 63191e01e9
The six reds this bean was filed for were fixed by merged PRs #11439 and #12897, and the hadron-knot-table witness is retired. The q0 flip gate exits 0 with the fixes of PR #17401. Gates that are red today for later reasons are tracked by qou-rlqb. Issue #9104 is left open for its owner.
(thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE)
