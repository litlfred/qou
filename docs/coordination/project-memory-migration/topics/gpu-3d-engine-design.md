---
name: gpu-3d-engine-design
description: 2026-12-03 GPU 3D engine design (PR #11101, option B chosen) and Stage 0 wasm ship (issue #11109, PR #11110)
metadata:
  type: project
---
Thread "Design GPU real-time 3D engine" (cmsg_011bkBLBMGfXd4kzKFRJBWKuJPR1HMG7s9173wgKmykL7D).
Design doc docs/design/2026-12-03-gpu-3d-visualization-engine.md, PR #11101 (closes issue #11098). User chose option B (Rust core in wasm worker + thin WebGPU layer), recorded in owner-rulings 2026-12-03. Sections 10-10.6 cover GPU compute: GPU proposes, exact CPU checks (mod-p+CRT or float+arb bound); Clarabel f64 on GPU only as warm start; GB linearised as normal-form action matrices (Macaulay/F4), q-tower in fusion path basis.
Stage 0: issue #11109, PR #11110 (branch claude/wasm-stage0-ship-visualizer-2026-12-03) ships simulators/pkg plus scripts/build-visualizer-wasm.sh (--check, --load) and dispatch-only workflow visualizer-wasm.yml. Both pages now report WASM. Follow-up: site does not embed the pages.
Both PRs MERGED 2026-12-03 ~22:24Z. Related: [[q-tetrahedra-mockups]], [[hadron-step-visualizer]].
