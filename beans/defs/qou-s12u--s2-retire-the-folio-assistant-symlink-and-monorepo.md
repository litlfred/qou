---
# qou-s12u
$schema: bean/1.0.0
title: S2 Retire the folio-assistant symlink and monorepo paths
status: in-progress
type: feature
tags:
    - reorg-2026-10-04
created_at: 2026-10-04T15:10:15Z
updated_at: 2026-12-27T14:45:00Z
parent: qou-n4r9
---

Size M. 87 tracked files reference folio-assistant/cat-harness via a gitignored symlink; 10 blocks bypass the ../schema/builders shim (import line only). Blocked on folio-assistant resolving adapters by dependency name and on the sci repo being seeded.

Owner hard rule: no math or physics content is changed. Every story ends with a parity check: block, chapter and .lean counts unchanged, statements byte-identical by hash, witnesses unchanged.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Measured: `git grep -l 'folio-assistant/'` (excluding AGENTS.md) matches **51,730** tracked files on main, mostly witnesses and sidecars carrying the path as provenance, so the '87 files' figure here counted only code imports and needs re-measuring before any plan. Not started. This story is owner-gated (AGENTS.md 'ask the owner before changing things') and needs work in a platform repo as well as qou, so it was not started in the wave-1 drain.

## 2026-12-07 — re-measured: no longer platform-blocked (session https://claude.ai/code/session_01Qmmkt4s47BGsjsqQdA34Se, thread "Finish the cat-harness migration")
Real code count: 34 import lines in 19 .ts files plus ~20 runtime path sites in 14 files (configs, tsconfig, 3 workflows, 6 shell scripts). The 51,730 figure counted provenance strings. Both blockers are now true: adapters resolve by contentType from layer declarations; sci is seeded and mounted. 0 blocks bypass the builders shim. Next PR: repoint the 34 imports to the root mounts as folio/schema/builders.ts does; drop adapterModule from qou.config.json. Awaiting owner go-ahead (card in the thread). Details: /mnt/project-files/cat-harness-migration-2026-12-07/stories-remeasure.md (project files).

## 2026-12-07 — part 1: imports moved (session https://claude.ai/code/session_01Qmmkt4s47BGsjsqQdA34Se, owner card 2026-12-07 "Yes, all of them")
qou#13039 repoints the 34 imports (19 .ts files) and qou.config.json adapterModule from folio-assistant/<layer>/ to the root mounts; output of run-validate, run-validate-references, check-references-bib and check-wall-side is byte-identical before/after. Remaining: ~20 runtime path sites (lean-mcp.config.json, folio/tsconfig.json, qa-agent-entry.ts joins, 3 workflows, 6 shell scripts); then retire the symlink.

## 2026-12-07 progress
- Part 1 merged: #13039 (34 imports `../folio-assistant/<layer>/` → `../<layer>/`).
- Part 2 open, ready for review: #13090 (runtime paths, configs, workflows, Dockerfile through the root mounts).
- Remaining after #13090: retire the `folio-assistant/` compatibility shim (platform-root.sh, setup-folio-assistant.sh, mount-*.sh, qa-writer.sh).
- Part 2 merged (#13090) and part 3 merged (#13131: scripts and slash commands resolve the platform through the root mounts).
- Remaining: stop creating the `folio-assistant/` shim (platform-root.sh `qou_platform_shim`, setup-folio-assistant.sh, mount-platform-lite.sh link). The light platform still installs behind that link, so it must first install to a root-mount layout.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 — claimed (thread "Clear the stabilization platform chores", lane R5-N4)
Working: skills, docs and scripts that still name `folio-assistant/<layer>/...` are repointed to the root mounts. Creating the shim stays until the running swarm, whose handoffs use the old path, is done.

## 2026-12-22 — PR #17535 merged (85ab5dc3e1; thread "Clear the stabilization platform chores", lane R5-N4)
Skills, docs and scripts on main name the root-mounted platform. Left: stop creating the folio-assistant/ link, once the swarm's handoffs no longer use the old path.

## 2026-12-27 claimed (thread "Drain stability epic, third sibling", owner of the migration epics in qou-5vkl)

Working what can be done without an owner call; re-measured on main 801f7d798f.

2026-12-27 measured (thread "Drain stability epic, third sibling"): skills/ and .claude/ no longer name folio-assistant/<layer>/ paths that exist at the root (0 to rewrite; the remaining hits are github.com/litlfred/folio-assistant URLs). Scripts name folio-assistant/ only as a fallback after the root mount. In this container folio-assistant/ is an empty real directory and every hook ran through the root mounts, so the shim is not used here. Left: stop creating it, once the running swarm's handoffs stop naming the old path.
