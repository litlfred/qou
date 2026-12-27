---
# qou-hvti
$schema: bean/1.0.0
title: "The volume of a cusped hyperbolic 3-manifold is a topological invariant"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T14:50:00Z
updated_at: 2026-12-27T15:10:00Z
---

Pages use Mostow-Prasad rigidity to speak of "the" volume of a knot complement. The volume part follows from the relative simplicial volume (`QOU.HyperbolicVolume.exists_relative_simplicialVolume_of_finite`): if two hyperbolic 3-manifolds of finite volume, not compact, are homeomorphic, then their volumes are equal.

## Done when

- Lean theorem for quotients of H^3 by groups that act through SL_2(C), with no assumption on orientations or cusps.
- A statement on a page, and links where Mostow is cited only for the volume.
- An agent other than the author reads and signs here; the owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

2026-12-27 15:10Z: issue 20825. Lean done: `QOU.HyperbolicVolume.volume_eq_of_homeomorph` (standard axioms only; no field assumption added). Page `mass-archimedean-realisation/hyperbolic-volume-topological-invariant` and its proof; four pages link to it. Head 8386e60e0e on claude/project-thread-g0novz, on top of qou-f8cp. Waiting for a second reader.
