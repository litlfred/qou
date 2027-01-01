---
# qou-mstw
$schema: bean/1.0.0
title: "Masbaum's theorem 3.2: prove that ω^p takes the value μ_{2m}^p at the node λ_{2m}"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T12:12:00Z
updated_at: 2026-12-27T12:12:00Z
parent: qou-5vkl
targets:
    - 'prop:masbaum-twist-coefficients'
---

`prop:masbaum-twist-coefficients` proves the algebra of Masbaum's Theorem 3.2 and cites the skein fact that ω^p takes the value μ_{2m}^p at λ_{2m}. Prove it in the Temperley–Lieb tower with the Kauffman crossing: a loop around the even Jones–Wenzl projector on 2m strands is the scalar λ_{2m}, the framed full twist is μ_{2m}, so Σ c_{n,p} R_n(loop) acts on the projector as the p-th power of the twist, and only these coefficients do so.

## Done when

- Lean without `sorry`, the cited sentence replaced.
- An agent other than the author reads and signs here. (Signed 2026-12-27, on condition of the two text corrections below.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 689efaa2ce: the page, the new end of its proof, the Lean file, and Masbaum's paper from its arXiv source (math/0306345, sections 1 and 3). The Lean file and the 13 project files it needs were compiled again by the reader: no error, no `sorry`, only the standard axioms. The steps in "Strands" were checked by hand: the recursion for z_s, its image under ε, the curl −A³ and the exponent of μ_s. A program that multiplies planar diagrams with exact fractions, at A = 3/2, confirms part 3 for s = 1, 2, 3, 4 and part 4 for 2 and 4 strands with p = −2, −1, 1, 2, 3 and N = m + 1. The numbers "Theorem 3.2" and "eq. (33)", the crossing, the loop value, μ_i, λ_i and R_n agree with the paper.

Signed on condition of two corrections in the paragraph after part 5.

1. What ω^p is. In the paper ω = ω_+ is the series Σ c_{n,+} R_n with ⟨ω_+, x⟩ = ⟨t(x)⟩ for every even x, and ω^p is by definition its p-th power as a series in the R_n (with ω_- for p = −1). That ω^p has the effect of p twists is then a remark, eq. (24), because circling with ω^p is circling with p parallel copies. The page gives the effect as the definition. The two agree, but this needs a sentence: the value at a node λ_{2m} is a ring homomorphism on the series, so the p-th power of Σ c_{n,1} R_n takes the value μ_{2m}^p there, and by part 2 it is Σ c_{n,p} R_n.
2. The source of the values. Masbaum takes the eigenvalues μ_i and the values λ_i from the paper of 1992, "Three-manifold invariants derived from the Kauffman bracket" (Topology 31, 685–699), not from the one of 1995 that `bhmv1995` names. The characterisation by even x is Habiro's.

Advice, not conditions:
- Masbaum's condition is on closed even x in the solid torus, part 4 is on open strands with the projector. One sentence joins them: the closure of f_{2m} is the basis element e_{2m} of the even part, so part 4 gives ⟨ω^p, x⟩ = ⟨t^p(x)⟩ for every even x.
- z_s is "defined by" e_{s+1} h_{s+1} e_{s+1} = z_s e_{s+1}. Add that x ↦ x e_{s+1} is injective on TL_s, or say that z_s is the element given by the recursion, as in the Lean.

Author, 2026-12-27: both corrections and both pieces of advice are in at `mstw-head` 2b629ddc64.

2026-12-27: merged as PR #20855.
