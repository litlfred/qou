---
# qou-fnlf
$schema: bean/1.0.0
title: "The 168 symmetries of the Fano plane lift to the octonions with signs, and the extension does not split"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T12:50:00Z
updated_at: 2026-12-27T18:10:00Z
parent: qou-5vkl
targets:
    - 'prop:color-su3-from-g2'
---

The page cites that every collineation of the Fano plane lifts, after sign changes, to an automorphism of the octonions, and calls the facts on the point stabiliser "computationally verified". Prove both in Lean, over every commutative ring, with the number of lifts (8 for each, 1344 in all) and the fact that PSL(2,7) itself does not lift.

## Done when

- Lean without `sorry`, the citation and "computationally verified" replaced.
- An agent other than the author reads and signs here. (Signed 2026-12-27.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at c17f0432cc: both new propositions with their proof pages, the three Lean files, and the changes in `color-su3-from-g2` (statement and proof). **Signed, no condition.**

- **The two sentences asked about are right.** The 1344 lifts are a subgroup of G2 = Aut(𝕆) over the reals, with quotient PSL(2,7), and the extension does not split (`no_section`). The permutation action on the seven units is 1 + 6, since the group is 2-transitive on them, and with the octonion signs it is an action of the group of order 1344 and not of PSL(2,7).
- **Independent program**, with octonions built by Cayley–Dickson doubling and not from the paper's table: 168 symmetries, 8 lifts each, 1344 in all; every lift of a symmetry of order 4 has order 8; no pair in the group satisfies the presentation a² = b³ = (ab)⁷ = [a,b]⁴ = 1 of PSL(2,7) with a, b, ab of orders 2, 3, 7; the point stabiliser has order 24, acts faithfully on the four lines off the point and transitively on the six other points; the norm of the permutation character is 2.
- **Quartics:** the invariants have dimension 2 over ℚ; over ℚ(t) the seventh powers of x, y, z lie in the ideal of the three derivatives; the three singular members checked.
- **Lean** compiled again at that commit from the sources of the project files: no errors, no `sorry`, only the three standard axioms for the main theorems.

Advice, not conditions:

1. The Fano statement can be stronger: the group of order 1344 contains no copy of PSL(2,7) at all. A copy is simple and not abelian, so it meets (ℤ/2)³ trivially and would map isomorphically to the quotient. G2 itself does contain other copies of PSL(2,7) (for instance inside SU(3)), so one clause saying so would prevent a misreading.
2. Item 1 of the Fano statement counts pairs (g, s). If 2 = 0 in R, the signs disappear and the eight lifts are one and the same map. "8 lifts" and "1344" as automorphisms need 2 ≠ 0.
3. The singular members have a simple form that explains them: f₂ = (x²+y²+z²)², a double conic, singular at every one of its points, and f₋₂ is the product of the four lines x ± y ± z.
4. `octahedral-quartic-pencil.ts` cites `klein1884ikosaeder`, but neither page mentions it. Cite it in the text or drop it.
