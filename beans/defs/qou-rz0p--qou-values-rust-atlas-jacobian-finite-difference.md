---
# qou-rz0p
$schema: bean/1.0.0
title: 'qou-values (Rust): atlas Jacobian still a binary-epsilon finite difference'
status: in-progress
type: task
priority: normal
tags:
    - precision
    - nonexact-compute
created_at: 2026-12-11T19:05:00Z
updated_at: 2026-12-11T19:55:00Z
parent: qou-sdx0
---

The Python atlas Jacobian (computations/master_atlas_jacobian_80dps.py) is certified to all 80 serialized digits on main (6a65264f3, bean qou-zl0p). The Rust port in crates/qou-values still takes its own difference with eps = 1e-31 / 1e-28 (solvers.rs ~L1185, witness.rs ~L95). Port the verified two-pass stencil, or read the certified entries from the witness.

Done when: the Rust Jacobian agrees with master-atlas-80dps.witness.json to its serialized width, or consumes it.

Filed 2026-12-11 by thread 'Drain the strangulation milestones' (session_01VQDpPg2RGjqg4fd6gi7hFe).

Claimed 2026-12-11T19:55:00Z by thread 'Drain the strangulation milestones' (session_01VQDpPg2RGjqg4fd6gi7hFe), branch `claude/sleepy-sagan-34c977`, via a background sibling. Owner: 'do all. launch sibling'.
