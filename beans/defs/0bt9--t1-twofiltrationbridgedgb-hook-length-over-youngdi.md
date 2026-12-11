---
# 0bt9
$schema: bean/1.0.0
title: 'T1: TwoFiltrationBridge.dGB → hook-length over YoungDiagram'
status: completed
type: task
priority: normal
tags:
    - keystone-infra
    - tier1
created_at: 2026-06-25T17:06:54Z
updated_at: 2026-11-28T15:11:06Z
parent: 08a2
---

Build/locate GB-depth = max hook length on YoungDiagram (Mathlib YoungDiagram cached; hookLength may need building from cells). De-abstract dGB. File: QOU/BraidKnot/TwoFiltrationBridge.lean (already YoungDiagram-based after #2797).

Done 2026-06-25: hookLength+gbDepth built (max hook over YoungDiagram cells); TwoFiltrationBridge.dGB de-abstracted. lean-direct exit 0.

- **2026-11-28 (merge-steward)**: PR `#10040` (`bae80a340168` -> `e8c9a97154c2256e71fa925f668e7aa5b99d5c17`, `MISSING: 0`) landed `HookLengthAndContentCompleteBridges.lean` (`0 sorry`).
