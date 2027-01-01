---
# qou-etrq
$schema: bean/1.0.0
title: 'Commutative separable algebras away from roots of unity: only the unit'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T10:33:00Z
updated_at: 2026-12-27T16:20:00Z
parent: qou-5vkl
targets:
    - 'prop:su2-level-four-conformal-embedding'
---

`prop:su2-level-four-conformal-embedding` cites the criterion that an étale algebra needs summands with trivial twist, to say that the level-four algebra has no analogue at real q.

Goal: a proof in Lean, as general as possible. In a balanced category over a commutative ring, a connected commutative separable algebra 1 + sum of X_a with twists t_a, t_a t_b - 1 invertible for all a, b, is the unit. Consequence for the Temperley–Lieb category when A is not a root of unity. A page with the proof; the level-four page links to it.

## Done when

- Lean without `sorry`, page and explanatory proof, link instead of the citation.
- An agent other than the author reads and signs here. (Signed 2026-12-27, on condition of the one correction below.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

2026-12-27: proved, issue #20532. Files and patch: project files round5/commutative-algebras/. Ready for the second reading.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read: the new page and its proof, the changed level-four page and its proof, and both Lean files (`isIso_one`, `isIso_one_of_summand`, `isIso_one_of_dominates`, `isIso_one_of_augmentation`, `isIso_one_generic`, `isIso_one_of_isSumOf`, `isUnit_pow_sub_one_of_one_lt`). The Lean files were not recompiled by the reader.

Signed on condition of one correction. Item 2, last sentence: "In particular V_0 ⊕ V_4 has no such structure" needs K ≠ 0. Over the zero ring every object is isomorphic to the unit object and has the structure. The sentence before it and the Lean have the condition.

The four points asked about:
- "Connected". Item 1 has existence and uniqueness of c, which is `Function.Bijective`; existence is used for the terms through V_0, uniqueness for e η = id. Item 3 has only uniqueness, which is enough, because existence follows from the decomposition of id_B and r_a η = 0. In item 1, End(1) = K links the two forms (`end_unit`). In item 2 it is a conclusion: c d = 1. The hypothesis cannot be dropped: 1 ⊕ 1 with the product structure is commutative and separable.
- Step 3. With σ(1) = Σ s' ⊗ s'', z = Σ s' e(s''). It is a morphism of modules because σ is one of bimodules, e z = e(μ σ(1)) = 1 because e is multiplicative, and step 2 gives z = η. Then b = η(e(b)). Agrees with `avg` and `avg_linear`.
- Twists. x^4 = (ι^4)^(a²+b²) A^(4N) with N = a(a+2) + b(b+2), and x − 1 divides x^4 − 1. With b = 0 this also gives θ_a − 1 invertible, used in step 5.
- Real q > 1. A^(4n) = q^(2n) > 1 when A² = q, so A^(4n) − 1 is not zero, hence invertible in a field. The Lean assumes a field containing the ordered ring, and the level-four page says so.

Also checked: step 1 (naturality of the twist), the identity for [n], and that the level-four page no longer needs a cited criterion.

Advice, not conditions:
- New page, "It holds at every real q = A² > 1": add "over the complex numbers", since a ring with ι² = −1 is not ordered, and over a smaller ring such as Z[A, 1/A, ι] the numbers A^(4n) − 1 need not be invertible.
- Level-four page and proof: in the linked category θ_j² = (−1)^j q^(j(j+2)), so for odd j the twist square has the other sign. It does not matter for L_4 or for "q is not a root of unity". "Up to sign" would make the two pages agree.
- 2026-12-27: litlfred approved on a card at 11:06 UTC ("Open it, merge when checks pass"); PR #20570.

## 2026-12-27: merged as PR 20570. Done.
