---
# qou-89ez
$schema: bean/1.0.0
title: 'qou-shaders: WGSL shared by WebGPU and wgpu, CPU reference kernels'
status: completed
type: feature
priority: normal
tags:
    - compute
created_at: 2026-12-03T21:56:06Z
updated_at: 2026-12-22T17:30:27Z
parent: qou-2swo
---

Issue #11112. Skeleton landing: status-style fragment shader, subdivision-expand compute shader, mod-p sparse sweep compute shader, CPU reference kernels and entry-point tests. Remaining: naga validation in tests, a native wgpu runner on a software GPU (no hardware here) checking shader output equals the CPU kernels, dataviz palette tokens as a uniform buffer.

2026-12-03: skeleton in PR #11114 (branch claude/project-thread-nw8u73). Stays open for the remaining items listed above.

2026-12-03 22:09Z: skeleton merged to main (PR #11114). Remaining items above still open.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed (thread "Clear stalled milestone items, part 2", https://claude.ai/code/session_01Qmmkt8g4fxNdSNvS5gDFek)
Remaining items: naga validation in tests, software-GPU check against the CPU kernels, palette uniform.

2026-12-22: naga validation and the native software-GPU runner are in PR #17398 (issue #17397).

## 2026-12-22 completed
PR #17398 merged (03006d86ce): naga validation, native wgpu runner matching the CPU kernels on a software GPU (no hardware GPU here), palette uniform. All remaining items above are on main.
