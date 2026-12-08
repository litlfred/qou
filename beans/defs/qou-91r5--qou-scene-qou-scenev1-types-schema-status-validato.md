---
# qou-91r5
$schema: bean/1.0.0
title: 'qou-scene: qou-scene/v1 types, schema, status validator'
status: in-progress
type: feature
priority: normal
tags:
    - compute
created_at: 2026-12-03T21:56:06Z
updated_at: 2026-12-03T22:09:55Z
parent: qou-2swo
---

Issue #11112. Skeleton landing: types, schemas/qou-scene/qou-scene.schema.json, validator for the three status rules, example scene. Remaining: per-kind payloads (foldingWord, qTetrahedron, towerGraph, knotOperator, mesh, subdivision) mapped to library functions, the lean field resolved via scripts/lean-ref-check.py, typed frame buffers (positions, indices, status codes) for the wasm boundary.

2026-12-03: skeleton in PR #11114 (branch claude/project-thread-nw8u73). Stays open for the remaining items listed above.

2026-12-03 22:09Z: skeleton merged to main (PR #11114). Remaining items above still open.
