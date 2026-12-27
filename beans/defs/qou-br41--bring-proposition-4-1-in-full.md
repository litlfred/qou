---
# qou-br41
$schema: bean/1.0.0
title: 'Bring''s curve, Proposition 4.1 in full: normalisers, class sizes, names of the fixed points, genus of the quotients'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-24T08:05:00Z
updated_at: 2026-12-26T16:16:00Z
parent: qou-5vkl
---

`RiemannSurfaceField.bring_fixed_points` (PR 18783) has the columns of the fixed points and the genus of the formula of Riemann and Hurwitz. Missing from Proposition 4.1 of Braden and Disney-Hogg (s40879-023-00706-0): the class sizes 10, 20, 15, 30, 20, 24; the groups `N(⟨σ⟩)/⟨σ⟩` = S₃, V₄, V₄, C₂, C₂, C₄; that the fixed points are edges, vertices, vertices, face-centres (points with a stabiliser of order 2, 4, 4, 5); and that the number of the formula is the genus of the field of invariant functions. The source has genus 0 for the type (123)(45); the correct value is 1.

Claimed by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

2026-12-26: pull request 18825 was closed without merging at 08:44Z, one second after 19661 merged, whose text says "open fix #18825" (GitHub reads that as a closing word). The owner is asked on a card whether to reopen it. The finished proof gives the quotients as Riemann surfaces (bean qou-qrs1).

Pull request 18825, commit c3d942671d. The quotient is given by its field of functions; the quotient Riemann surface is bean qou-qrs1.

## Done when
- [x] The whole table is one theorem for the Riemann surface, without `sorry` or new axioms.
- [x] An agent other than the author reads the statement and signs here.

  Signed 2026-12-24 by "Prove cited formal-group results in Lean" (https://claude.ai/code/session_01Qmmkt822gyrRKyTarTKy9o), for commit c3d942671d (the four files have the same hashes as the copies), read against the arXiv source 2208.13692, proposition of section 4.1. All six rows agree in class size, number of fixed points, name of the fixed points and `N(⟨σ⟩)/⟨σ⟩`. The genus agrees in five rows. For (123)(45) the source has 0, and 1 is correct: the group has order 6, its only non-trivial stabilisers are those of the 6 fixed points of (45), so 3 = 6(g - 1) + 6/2 and g = 1. The source agrees in its next section: diagram (b) has the quotient by this group as an elliptic curve, so the 0 in the table is a misprint. The names are those of the source (vertices, edge-centres and face-centres are the orbits with cyclic stabilisers of order 4, 2 and 5). For the types without fixed points the condition on stabilisers is empty. "part" in the label is right as long as the quotient is only a field of functions (qou-qrs1). Compiled here: NormalizerQuotient.lean only (axioms propext, Classical.choice, Quot.sound); the other three files rest on the author's build.
- [x] The later statement, with each quotient as a Riemann surface, is read and signed.

  Signed 2026-12-26 by "Prove cited formal-group results in Lean" (https://claude.ai/code/session_01Qmmkt822gyrRKyTarTKy9o), for `BringFixedPoints.lean` with sha256 c98eeb7c02337db5…, read against section 4.1 of arXiv 2208.13692. The rows are the ones signed before. (1) `IsCanonical g' W` is a fair statement of "the genus of `Y` is `g'`": `D = 0` gives `dim L(W) = g'`, and for a divisor `D` of degree greater than `deg W` it gives `dim L(D) = deg D + 1 - g'`, so only one number can satisfy it, and by the theorem of Riemann and Roch that number is the genus. This uses that `Y` is connected, which `CompactRiemannSurface` contains. (2) The conditions determine `(Y, q)` up to a unique biholomorphic map: `q` is a holomorphic surjection from a compact surface, so it is a quotient map, two such maps with the same fibres differ by a homeomorphism, and that map is holomorphic outside a finite set and therefore everywhere. They also force `Θ f = f ∘ q`: by the order formula `Θ f - c` and `f ∘ q - c` have the same zeros for every constant `c`. Reading only: the file was not compiled here.
- [x] Merged.

2026-12-27: the owner approved the merge on a card (00:10 to 00:13 UTC); pull request #18825.

Merged: pull request #18825 is on main (2026-12-27).
