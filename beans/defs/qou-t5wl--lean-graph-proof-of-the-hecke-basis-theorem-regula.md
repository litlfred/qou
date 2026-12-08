---
# qou-t5wl
$schema: bean/1.0.0
title: 'Lean: graph proof of the Hecke basis theorem (regular representation + triangularity)'
status: todo
type: task
priority: low
tags:
    - graph-theory
created_at: 2026-11-29T17:10:48Z
updated_at: 2026-11-29T17:14:43Z
parent: qou-tpzf
---

Alternative to the ~18,700-line critical-pair route in HeckeCompletion.lean: (1) define the regular representation on functions on S_n as the edge-local 2x2 rule; (2) check quadratic/braid/far-commutation on squares and hexagons only; (3) irreducible words of the completed system are reduced and map to distinct permutations, so T_w(delta_e)=delta_w gives independence; (4) termination is proved. Bourbaki/Matsumoto route; needs Mathlib Coxeter length + exchange condition.

Report: /mnt/project-files/braid-graph-rewrites-2026-11-29/report.md (thread 'Explore braid relations as graph rewrites', 2026-11-29). Issue #10379.
