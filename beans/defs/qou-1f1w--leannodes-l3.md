---
# qou-1f1w
$schema: bean/1.0.0
title: '[LEANNODES L3] First full build and known-red baseline'
status: todo
type: feature
priority: normal
tags:
    - migration
    - leannodes
created_at: 2026-10-04T16:35:47Z
updated_at: 2026-12-30T11:50:00Z
parent: qou-ahxm
---

From the LEANNODES migration analysis (2026-10-04), story L3. Full report: docs/audits/2026-10-04-workplan-and-migration/LEANNODES_report.md.

| L3 | First full build and known-red baseline | Sharded run; status JSON, known-red list and elaborated census recorded; cache contributed with traces; library census unchanged | L | L2, `qou-wumn`/`z9bx`/`lb0f` |

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.

**2026-10-05 — L3 baseline measured locally (lean-verifier subagent).** Branch `claude/lean-l3-baseline-2026-10-05`. Files: `docs/audits/2026-10-05-lean-blocks-known-red-baseline.{json,md}`.
- **Method.** 966 modules compiled with lean-direct (`-DautoImplicit=false -s 65536`) against `lake-cache/qou-v4-24-0` @ `a792c46d01b` and mathlib-gap @ `d7e3ae8c662`. First, the 76 library modules in the targets' cone were rebuilt from current source, chosen because their Lake trace source-hash had changed. All 76 built green. No lake, no CI.
- **Result.** QOUBlocks 872 green / 30 red. UGBBlocks 22/0. Fred2005Blocks 12/0. QOUAudits 24/6. Nothing skipped or timed out, and there are **0 environment gaps**.
- **The 30 QOUBlocks reds share one cause.** `FrobeniusHopfData` now takes `[BraidedCategory C]`, and its content-block consumers were not ported. Each is green against the stale snapshot and red against current source. They are real defects, not fixed here: the fix means editing `folio/` content.
- **The 6 QOUAudits reds are not library defects.** 3 are dated audit records whose classes were removed by later repairs. 2 are concatenation fragments, which cannot work as standalone modules; that is an L2 glob membership question. 1 is a probe that is red by construction.
- **Tooling gap.** `lean-content-sweep.sh`, `lean-library-sweep.py`, `lean-shadow-verify.sh` and `lean-restore-gap-oleans.sh` still glob `content/`. The cache tarball also stores `content/` paths, so restore it with `tar --transform 's,^content/,folio/,'`.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Not started. This story is owner-gated (AGENTS.md 'ask the owner before changing things') and needs work in a platform repo as well as qou, so it was not started in the wave-1 drain.

## 2026-12-03 — the tooling gap noted above is closed
Session: https://claude.ai/code/session_0151ZZJy1AVkFZ7kVUxgipSw
- `grep -c 'content/'` gives 0 in lean-content-sweep.sh, lean-library-sweep.py and lean-restore-gap-oleans.sh. The single hit in lean-shadow-verify.sh is a comment (line 180). The L3 baseline itself still needs a full build, which is a resource-heavy story.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: migration (owner-gated, cross-repo). Verdict: open; owner-gated platform-migration story, not started in qou. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-22 — claimed (thread "Drain the stability backlog chores", session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Re-measuring the known-red baseline on current main with scripts/lean-content-sweep.sh (lean-direct against a shadow of the restored cache, no lake), one build at a time.

## 2026-12-22 — re-measured; released: the cache cannot carry a full baseline here (thread "Drain the stability backlog chores")

Ran `scripts/lean-content-sweep.sh -j 3` on main 44cb18e907 (no lake). It found 1,091 targets. The shadow rebuild planned `cone=1489 changed_since_snapshot=14095 rebuild=1427 levels=115`, so 1,427 of the 1,489 cone modules are newer than the restored olean snapshot. It failed at level 1 of 115: Mathlib oleans such as `Mathlib/LinearAlgebra/CliffordAlgebra/Contraction.olean` and `Mathlib/LinearAlgebra/Matrix/SchurComplement.olean` are missing from the restored package. This container has 3,744 Mathlib oleans, so the Mathlib restore is partial.

Needed before L3 can run: a full Mathlib cache restore, and a refreshed qou lake-cache snapshot. That is the merge steward's Lean cache lane, the same blocker as qou-lpc1. After that, the rebuild is about 1.4k modules, which on a 4-core sandbox at LEAN_NUM_THREADS=1 takes hours. It is a job for a machine with a fresh cache, or for the Antigravity swarm's larger runners (compare qou-ag7m).

The last full measurement is still docs/audits/2026-10-05-lean-blocks-known-red-baseline.{json,md}. The 2026-09-13 content-sibling sweep was 938/0 red.

## 2026-12-30 — Wave-2 `qou-5vkl` Reconciliation (`needs-owner` removed; Lean cache infrastructure dependency)
- **Status on `origin/main` (`1416b836a58e`):** `[LEANNODES L3]` is an infrastructure build/baseline story blocked on a refreshed full Mathlib v4.35 + `qou` `.olean` cache snapshot (`qou-cr35` / `qou-lpc1`), not on an owner content or mathematics ruling.
