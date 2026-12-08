---
# qou-visr
$schema: bean/1.0.0
title: "Rust+WASM QOU Double-Slit & Evolving Particle-Network Visualizers + reusable crate API (qou-visualizer-core, qou-visualizer-wasm, folio/visualizer/)"
status: completed
type: task
priority: high
tags:
    - visualizer
    - crates
    - wasm
created_at: 2026-11-28T16:05:00Z
updated_at: 2026-11-28T17:02:20Z
parent: qou-s028
---

2026-11-28 (Antigravity coordinator `92bff8c9-777d-458a-a380-8dd5bf5cc0f3`, assigned to `Sibling 11`): Build Rust+WASM QOU Double-Slit and Evolving Particle-Network Visualizers with a clean reusable crate API (`crates/qou-visualizer-core`, `crates/qou-visualizer-wasm`, `folio/visualizer/`), clean up `simulations/*.py`, and register verified interferometry references in `references.bib`/`library/`.

- **2026-11-28 (completed)**: Landed PR `#10072` (`8ff8e0aaf5f4` -> `c8ef63caad3aaa1cdddd83e2abd4aefcbb665de4`): `crates/qou-visualizer-core` + `crates/qou-visualizer-wasm` + `folio/visualizer/` (`viz-double-slit` & `viz-particle-network`) + `VisualizerState.lean` + all 12 simulator fixes + CLI-backed `simulations/*.py` (`cargo test --release --offline -p qou-visualizer-core` `rc=0`).
