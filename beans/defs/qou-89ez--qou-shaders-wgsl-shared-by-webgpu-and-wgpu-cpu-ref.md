---
# qou-89ez
$schema: bean/1.0.0
title: 'qou-shaders: WGSL shared by WebGPU and wgpu, CPU reference kernels'
status: in-progress
type: feature
priority: normal
tags:
    - compute
created_at: 2026-12-03T21:56:06Z
updated_at: 2026-12-03T22:09:55Z
parent: qou-2swo
---

Issue #11112. Skeleton landing: status-style fragment shader, subdivision-expand compute shader, mod-p sparse sweep compute shader, CPU reference kernels and entry-point tests. Remaining: naga validation in tests, a native wgpu runner on a software GPU (no hardware here) checking shader output equals the CPU kernels, dataviz palette tokens as a uniform buffer.

2026-12-03: skeleton in PR #11114 (branch claude/project-thread-nw8u73). Stays open for the remaining items listed above.

2026-12-03 22:09Z: skeleton merged to main (PR #11114). Remaining items above still open.
