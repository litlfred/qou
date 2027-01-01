---
# qou-tweg
$schema: bean/1.0.0
title: 'Does a strand crossing have two eigenvalues? Not forced; elliptic strand allowed in Volume I'
status: in-progress
type: task
priority: high
tags:
    - axioms
    - coordinate-free
created_at: 2026-12-29T18:17:58Z
updated_at: 2026-12-29T18:17:58Z
parent: qou-x2v3
---

**Result (by hand and by computer, no Lean).**
- N0, N2, W2, W3 and "elementary" do not force two eigenvalues, in any degree k >= 2. Example: x_i x_j -> q_ij x_j x_i with q_ij q_ji = c^2, q_ii = (-c)^(1-k), column products 1, made cyclic. Eigenvalues c, -c, (-c)^(1-k).
- An elliptic (Sklyanin) strand of degree 3 fits Volume I with one fixed crossing by cube roots of 1. Its double crossing has order three, so it is not elementary. A numerical search found none of infinite order.
- Two different eigenvalues with S0's other conditions gives: q not a root of 1, antisymmetric coform, W not elliptic (Ohn, math/0210244, Theorem B, over C).

**Open.**
1. S0 wording: settled. Owner tapped "V and W: two eigenvalues" 2026-12-29T18:18:27Z. The page change is with bean qou-sm3a.
2. A proof that an elliptic crossing has finite order.
3. Does a loop value different from 3 force two eigenvalues for W, as thm:crossing-from-loop-value does for V?
4. Lean: the three-eigenvalue example, the elliptic crossing, the antisymmetric coform, the loop spectrum for general k.
