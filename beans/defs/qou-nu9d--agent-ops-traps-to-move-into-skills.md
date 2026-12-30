---
# qou-nu9d
$schema: bean/1.0.0
title: Agent-ops traps to move into skills
status: in-progress
type: epic
tags:
    - reorg-2026-10-04
created_at: 2026-10-04T15:10:13Z
updated_at: 2026-12-30T11:43:00Z
parent: qou-5vkl
---

Sub-epic P6.OPS of Platform, tooling and hygiene (work-plan reorganisation 2026-10-04).


## 2026-12-27T14:12:00Z — claimed by thread "Drain stability epic, fourth sibling"

Owner 2026-12-27 14:07Z: one agent per epic in qou-5vkl. This thread owns epics qou-5bkr, qou-xip2, qou-nu9d. Re-measuring on main 801f7d798f before working.

## 2026-12-30T11:43:00Z — Ready Non-Math Skills Hardening PR `#21725` opened (Worker S5, `90364b3dd347`)

Opened Ready Non-Math PR `#21725` (`claude/nu9d-lean-v435-and-split-ops-skills-2026-12-30` @ `90364b3dd347d7cc4aede85b3cabcb2e811fd2a8`, `Closes #21724`, `merge:guard` `9/9 PASS`, `KG-UPDATE: PASS`, `16/16` `strangler-ratchet-diff` clean) documenting the Dec-30 Lean `v4.35.0` and `#21664` 5-volume split operational traps across `skills/local/{lean-build-hygiene,lean-environment-setup,proof-narrative-lean-equivalence,result-completeness,lean-mathlib-qa-audit,corpus-grep-checklist,strangler-guard,qou-merge-workflow}.md`:
1. Lean `v4.35.0` 5-artifact module overlay requirement (`.olean`, `.olean.server`, `.olean.private`, `.ir`, `.ir.sig` symlink-farm mirroring and 5-sibling unlink before `lean -o`) + post-`#21664` `folio/meqou-*/` sibling path note.
2. Symlinked `node_modules` 4-key `field_hash` preload rule (`bun run --preload ./scripts/preload-registry.ts .../qa-agent-entry.ts`), clearing gitignored `test/results/block-qa/folio` before `--paths` ratchet verification, scoping corpus-wide `qa:attestations:migrate`, and inspecting central `test/attestations/block-qa/` in `corpus-grep-checklist` Path 7 (`qou-tv74`).
3. Rebasing onto `origin/main` before running `strangler-ratchet-diff.py` across major folder splits (`#21664`), sharing `TMPDIR=/tmp/qou-ratchet-shared` under `--fast --jobs 1`, and paginated REST fallback for GitHub GraphQL 100-PR `HTTP 502/504` gateway timeouts.
