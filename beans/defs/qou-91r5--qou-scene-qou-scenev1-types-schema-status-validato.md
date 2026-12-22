---
# qou-91r5
$schema: bean/1.0.0
title: 'qou-scene: qou-scene/v1 types, schema, status validator'
status: completed
type: feature
priority: normal
tags:
    - compute
created_at: 2026-12-03T21:56:06Z
updated_at: 2026-12-22T17:30:27Z
parent: qou-2swo
---

Issue #11112. Skeleton landing: types, schemas/qou-scene/qou-scene.schema.json, validator for the three status rules, example scene. Remaining: per-kind payloads (foldingWord, qTetrahedron, towerGraph, knotOperator, mesh, subdivision) mapped to library functions, the lean field resolved via scripts/lean-ref-check.py, typed frame buffers (positions, indices, status codes) for the wasm boundary.

2026-12-03: skeleton in PR #11114 (branch claude/project-thread-nw8u73). Stays open for the remaining items listed above.

2026-12-03 22:09Z: skeleton merged to main (PR #11114). Remaining items above still open.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed (thread "Clear stalled milestone items, part 2", https://claude.ai/code/session_01Qmmkt8g4fxNdSNvS5gDFek)
Remaining items: per-kind payloads, resolving the lean field, typed frame buffers.

2026-12-22: typed payloads, frame buffers and Lean-name resolution of scenes are in PR #17398 (issue #17397).

## 2026-12-22 completed
PR #17398 merged (03006d86ce): per-kind payloads, Lean-name resolution through lean-ref-check, typed frame buffers. All remaining items above are on main.
