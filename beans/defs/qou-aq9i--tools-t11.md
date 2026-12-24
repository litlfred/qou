---
# qou-aq9i
$schema: bean/1.0.0
title: '[TOOLS T11] Reconcile and retire 8 forked scripts, 3 forked pipeline modules and lake-cache-refresh.yml'
status: completed
type: feature
priority: normal
tags:
    - migration
    - tools
created_at: 2026-10-04T16:35:45Z
updated_at: 2026-12-23T03:09:15Z
parent: qou-k3er
---

From the TOOLS migration analysis (2026-10-04), story T11. Full report: docs/audits/2026-10-04-workplan-and-migration/TOOLS_report.md.

| T11 | Reconcile and retire 8 forked scripts, 3 forked pipeline modules and `lake-cache-refresh.yml` | each qou-only delta is either upstreamed or recorded as qou-specific; afterwards qou calls the f-a path | M | — |

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.


## 2026-10-04 (session_01NdDGeP1SyShmoUssLuRZ91): ledger done; retirement mostly needs platform PRs first
Ledgers: docs/audits/2026-10-04-workplan-and-migration/T11_fork_deltas_{scripts,pipeline}.tsv.
- Done: qa-agent-drain-queue fork retired to fsh-guts (it was broken; the platform copy runs on qou). Fixed lean_leanpath (content/ → folio/) and install-beans (`beans version`).
- KEY FINDING: the platform's lean-build-bg.sh, setup-lean-toolchain.sh and lib/lean-env.sh are old, un-generalised copies of the qou scripts (/tmp/qou-* names, folio/quantum-observable-universe/lean; REPO_ROOT resolves to cat-harness/, which has no lean-toolchain). Retiring them needs a platform PR that absorbs the qou changes and makes the paths configurable. qou is strictly ahead on setup-lean-toolchain.
- Upstream deltas (platform PRs): install-beans (absolute GOBIN, BEANS_BIN_DIR, smoke test); lean-build-bg (no-trace restored-cache guard qou-r13s, has-curl check); lean-env (merge both function sets, read LEAN_DIR from env, fix the `python -c '$config'` quoting); qa-agent-entry (evidence required for fail/warn; lean + lean_statement in the field hash); refresh-authors-note (lean-coverage.json witness).
- Owner-gated: language-trap-audit and qa-agent-entry switch the verdict location from sibling .qa.json to test/results (one-way); git config --global vs --local for the mathlib insteadOf.
- HAZARD: lake-cache-refresh.yml cleanup (both repos) keeps the newest 2 lake-cache/<pkg>-* by date and would delete 7 of the 9 live qou cache branches, including qou-v4-24-0, if a push trigger is armed. Dormant today (dispatch-only).
- Remaining qou bugs, not fixed here: session-start-coord-sweep has an unguarded flock under set -e, points to an archived STATUS.md, and uses '4b' twice; refresh-authors-note write mode succeeds on a missing pattern; build-pdf callers point at ../folio-assistant/scripts/split-pdf-by-chapter.py, which does not exist.

## Claim reset 2026-11-15

Was in-progress with no bean update since October 2026. Reset to todo by the owner-approved bean triage (same rule as the 2026-10-04 reset). Nothing in the work was judged. Re-claim it if you pick it up.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Not started. This story is owner-gated (AGENTS.md 'ask the owner before changing things') and needs work in a platform repo as well as qou, so it was not started in the wave-1 drain.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: migration (owner-gated, cross-repo). Verdict: open; owner-gated platform-migration story, not started in qou. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-20: started, one file at a time (owner card tap 17:58Z, "One file at a time")

Re-checked against today's repos: 11 of the 12 forks listed in October still exist in qou (qa-agent-drain-queue was retired in October).
1. `scripts/setup-elan-symlinks.sh`: still byte-identical to `cat-harness-tools/scripts/setup-elan-symlinks.sh`. Retired to fsh-guts (`retired-scripts/t11-forks`), and the SessionStart hook runs the platform copy after `mount-fsh-guts.sh`. PR #16441, issue #16440.
2. `scripts/install-beans.sh`: the platform copy now covers the fork and more; retired to fsh-guts, five references repointed. PR #16443, issue #16442.
Next: lean-env.sh, setup-lean-toolchain.sh and lean-build-bg.sh, which need platform PRs first because qou is ahead.

## 2026-12-22: claimed by thread "Catch unresolved value tokens in rendering" (session_01Qmmkt4tjYwXRkDpmxdQaM7), continuing with lean-env.sh.

3. `scripts/lib/lean-env.sh`: the platform copy was dead (nothing sourced it; it named qou's old content/ path). Merged both into one copy configured by REPO_ROOT/LEAN_DIR: cat-harness-tools PR #2712 (issue #2710), needs the owner's merge. Then qou's copy becomes a wrapper; first resolve that lean-build-bg.sh sources it at SessionStart before the platform mount.

4. 2026-12-22: qou side of lean-env in PR #17237 (issue #17236), draft. Wrapper over the platform copy; SessionStart mounts the platform first; the two Lean workflows run .github/mount-from-lock.sh. Fork copied to fsh-guts 4288da87482a. Waits on owner card cmsg_01H9cBvdoT3vcjHkS7QAyTqg8RHBaQwfdWDic6AJc7KrdZ (platform copy only vs keep qou copy).
   Coordinator chose platform copy only (tooling, revertible); #17237 handed to the steward 2026-12-22. Revert: git revert 9722a91.
   #17237 merged 2026-12-22. Next: setup-lean-toolchain.sh.
5. `scripts/setup-lean-toolchain.sh`: platform copy is in folio-assistant-sci (behind qou). Merged qou's into it, configurable by REPO_ROOT / LEAN_CACHE_FETCH / LEAN_TOOLCHAIN_LOCK: folio-assistant-sci PR #330 (issue #329). Then qou re-pins sci (consent needed) and its copy becomes a wrapper. lean-build-bg.sh has no platform copy any more (none in cat-harness-tools or sci at the 2026-12-22 pins): check whether it is still a fork at all.
6. `lean-build-bg.sh`: no platform copy remains (none in cat-harness, cat-harness-tools, sci or core at the 2026-12-22 pins; code search 0). It is qou's own script now, nothing to reconcile.
7. `session-start-coord-sweep.sh` (measured 2026-12-22 on qou): qou's emits 2,498 lines, 442 of them scrapped/completed beans under "non-completed", and a recommended action pointing at an archived STATUS.md; the platform's emits 322 lines (beans prime, prefs, roadmap, bun pin, processes, siblings waiting) and says honestly when sibling branches are not visible. Platform lacks two qou things: the first-parent ahead count on a shallow clone (it prints 285 where qou prints 42), and qou's Lean sections (artifact freshness, axiom gate liveness). Plan: platform PR for the first-parent count plus a per-folio extension point; qou keeps the two Lean sections as its extension and calls the platform primer.
   2026-12-22: #17315 merged (sci be0bc38 + core b8a027f re-pin; setup-lean-toolchain.sh is a wrapper; fork in fsh-guts). File 4 done.
   2026-12-22: #17315 merged (sci be0bc38 + core b8a027f re-pin; setup-lean-toolchain.sh is a wrapper; fork in fsh-guts). File 4 done.

## 2026-12-22 22:50Z — file 5 of T11: session-start-coord-sweep.sh
- Platform: cat-harness-tools PR 2715 merged (41ebb0c): first-parent ahead count; runs scripts/session-start.d/* (60 s each).
- qou PR 17729: re-pin cat-harness-tools 41ebb0c (owner tap "Yes, merge, re-pin, switch"), Lean freshness + axiom-gate liveness moved to scripts/session-start.d/, script is a wrapper, fork in fsh-guts retired-scripts/t11-forks. Handed to the merge steward.
- Next: refresh-authors-note.ts (sci copy), split-pdf-by-chapter.py, language-trap-audit.ts, qa-agent-entry.ts, lake-cache-refresh.yml.

## 2026-12-23 01:10Z — files 6–8 of T11
- 6 refresh-authors-note.ts: sci PR 336 merged (fork's rules + --note/--witness); qou PR 17770 makes qou's a wrapper (with sci + cat-harness-tools re-pins, regenerated index, refreshed coverage numbers).
- 7 split-pdf-by-chapter.py: unused (publish uses the platform's); retired in qou PR 17853.
- 8 language-trap-audit.ts: older fork, identical findings; retired in qou PR 17863, skill repointed.
- Remaining: qa-agent-entry.ts (cat-harness-tools pipeline), lake-cache-refresh.yml (no platform copy; cleanup hazard).

## 2026-12-23 01:40Z — files 9–10 of T11; the list is worked through
- 9 qa-agent-entry.ts: platform copy has the fork's guards (tests ported); qou PR 17871 makes qou's a wrapper that installs the Lean layer first (library-Lean blocks keep lean + lean_statement), fork + 2 tests to fsh-guts.
- 10 lake-cache-refresh.yml: not a fork — no platform copy exists (cat-harness-tools and sci carry no lake-cache workflow). It is dispatch-only and its cleanup job only reports prune candidates, never deletes (lines 134–209). Stays qou's own, like lean-build-bg.sh. No change.
- Open PRs with the merge steward: 17770, 17853, 17863, 17871. Close this bean when they merge.


## 2026-12-23 03:30Z — closed
All four PRs merged: 17770, 17853, 17863, 17871. Every file on the T11 list is a wrapper over the platform, retired to fsh-guts, or (lake-cache-refresh.yml) recorded as qou's own. Thread "Catch unresolved value tokens in rendering".
