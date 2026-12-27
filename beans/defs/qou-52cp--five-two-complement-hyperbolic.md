---
# qou-52cp
$schema: bean/1.0.0
title: "The complement of the knot 5_2, drawn from its diagram, is H^3 modulo Riley's group"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T15:30:00Z
updated_at: 2026-12-27T15:30:00Z
---

`prop:five-two-volume-constant` cites Thurston, Mostow and Neumann-Zagier for: Riley's group is the holonomy of the complete hyperbolic structure on S^3 minus 5_2, so its covolume is the volume of the knot.

The collapse of the diagram `0 0 0 1 1` has five tetrahedra, and two of them share an edge of degree 2. Without them the gluing is `RileyIdealTriangulations.ftGluing`, the three tetrahedra behind the hyperbolic structure (checked by a program).

## Done when

- A general theorem: a double letter at the start of a 2-bridge word can be flattened, so the start of the stack is folded one flip later.
- One Lean theorem for 5_2: homeomorphism of the complement of the drawn knot to the three glued tetrahedra, complete hyperbolic structure, volume.
- A page, and links instead of the citations.
- An agent other than the author reads and signs here; the owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.
