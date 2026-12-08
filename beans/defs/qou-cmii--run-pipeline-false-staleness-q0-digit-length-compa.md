---
# qou-cmii
$schema: bean/1.0.0
title: 'run_pipeline false staleness: q0 digit-length compare and _path_bridge drift'
status: completed
type: task
priority: normal
created_at: 2026-11-24T21:01:22Z
updated_at: 2026-12-03T13:30:00Z
parent: qou-s028
---

## 2026-11-24 (agent, session 01Eucf)
(1) The q0 width artifact is fixed in PR https://github.com/litlfred/qou/pull/9401 (02ef1d94019): matches_live_q0 now uses max(ulp_recorded, ulp_live), with a 5-test file. Corpus stale-q0 witnesses 452 -> 275; run_pipeline --content-only stale-q0 reason 35 -> 10 (the remaining 10 carry muon pins or q*).
(2) MEASURED: the '_path_bridge' cascade (134 of 226 in --content-only --dry-run) is NOT drift. _path_bridge.py has not changed since 2026-10-10 (77b39c7d1f3). run_pipeline treats every imported local module as a script, and a module with no witness returns 'no witness file' -> stale. Every importer then inherits 'dependency _path_bridge.py is stale'. The same applies to lp_dual_solver, knot_braid_database and binding_canonical (1 each). The right rule, which is a POLICY CHANGE and so goes to the owner: a dependency that emits no witness should propagate staleness only through a source-hash change, as the INFRA_SCRIPTS mechanism already does, never through 'no witness file'. Note that .infra-hashes.json is gitignored and absent in fresh containers, so the infra mechanism also flags everything on a first run.

## 2026-11-25 owner ruling 'Change it' implemented (https://github.com/litlfred/qou/pull/9404, 0fc223c65c0)
A witness-less dependency propagates only if its last commit is newer than the dependent witness's computedAt, or it has uncommitted edits. Dry-run: 1422 -> 1250 stale (172 cleared, 0 new); content-only 225 -> 177. CORRECTION to my 2026-11-24 note: _path_bridge.py DID change after most of the cascaded witnesses (77b39c7d1f3, 2026-10-10, deprecated-witness fallback moved to the fsh-guts mount), so 457 flags (104 content-only) remain under the rule as ruled. Options A/B/C are framed on https://github.com/litlfred/qou/pull/9404. .infra-hashes.json is not tracked: its absence produces 0 flags (measured).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-03 — closed: both halves landed (Stability migration sweep)
Session: https://claude.ai/code/session_0151ZZJy1AVkFZ7kVUxgipSw
- (1) q0 width artifact: on origin/main, `computations/substrate/witness_constant_staleness.py:101-136` holds the one-ulp / live-ulp tolerance (PR #9401, merged).
- (2) Witness-less dependency rule: on origin/main, `computations/run_pipeline.py:289-367` (`_module_last_commit`, the computedAt comparison) implements the owner ruling of 2026-11-25 'Change it' (PR #9404, merged; owner-rulings.md row 221).
- The leftover choice for the remaining 457 `_path_bridge` flags (A leave / B accepted-change list / C call-graph narrowing) was framed on #9404 with A as the default and the recommendation. Nobody has ruled, so A is in force and needs no work. Reopen only if the owner picks B or C.
