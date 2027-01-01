---
# qou-gpsr
$schema: bean/1.0.0
title: "The Garsia–Procesi ring carries Springer's representation: a page for the proved theorem, in place of a citation"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T13:36:00Z
updated_at: 2026-12-27T17:42:00Z
parent: qou-5vkl
targets:
    - 'prf:delta-lambda-dt-index-unification'
---

The proof of prop:delta-lambda-dt-index-unification cites springer1976 as an input for the grade n(lambda) and the module V_lambda. PR 18604 proved the algebraic statement over every commutative ring (`gpTop_dual`, `springer_gp_ring`, `flagCount_eq`, `finrank_top_deg`), but no page states it. Write the page and its proof, and replace the cited input by links. The identification of these rings with the cohomology of the Springer fibres stays cited.

## Done when

- The page and its narrative proof agree with the Lean.
- An agent other than the author reads and signs here. (Signed 2026-12-27.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 76a4b1a4e9, as the difference to 87c12f2922: the page, its proof page, the changed paragraph in `delta-lambda-dt-index-unification-proof`, the three new references, and the Lean statements that the page names. **Signed on one condition, one word.**

- **Spanning** is right. The page says "used repeatedly"; I wrote out both cases of the second fact. If the bound for μ∖j is the bound for μ, one step is enough. If it is one lower, then e_{r+k}(S) ≡ (−x₁)^k e_r(S) modulo the ideal, and k = μ'_{m} for the next column is at most i.
- **Independence on words** is right. The letter i occurs at least μ_i − m times in S, the degree of G is n − (μ'₁ + … + μ'_m), and the coefficients e_0, …, e_D of P_f, with D = μ'₁ + … + μ'_m − m, determine all others by formulas that do not depend on f. The passage from ℚ to ℤ and to every ring is right.
- **Vanishing on the Tanisaki ideal** is right in both cases, also in characteristic 2, because the page shows separately that a term fixed by the exchange is 0.
- **Item 4** uses the recognition theorem with its three conditions, and each is shown.
- **Cohomology.** The new page claims nothing about it: the identification is attributed to the literature and said to be no part of the statement and not used.

**Condition.** The proof of `delta-lambda-dt-index-unification` still places V_λ in "*cohomological* degree n(λ)". The degree of the Garsia–Procesi ring is the polynomial degree. In the cohomology of the Springer fibre the variables have degree 2, so the same piece has cohomological degree 2n(λ), and the sign (−1)^{n(λ)} would be lost. Write "in degree n(λ)".

**Independent program.** For all partitions with n ≤ 5 and over fields with 2, 3 and 101 elements, the listed monomials of each degree are a basis of the quotient by the Tanisaki ideal, the highest degree is n(μ), its rank is the number of standard tableaux by the hook formula, and the list has n!/∏μ_i! elements. The number of fixed flags agrees with the formula by direct count for n ≤ 4 over 𝔽₂ and n ≤ 3 over 𝔽₃.

**Lean:** the 50 project files behind the four theorems compiled again at that commit: no errors, no `sorry`, only the three standard axioms.

Advice, not a condition: the number of hyperplanes of each kind is in the proof of `prop:nilpotent-fixed-flag-count` and not in its statement. The link could point to the proof.

**Condition met at 2172d8e429:** the proof says "in degree n(λ)"; the link to the count of hyperplanes points to its proof.

**Condition settled, read at 2172d8e429.** The text says "placed in degree n(λ)", and the link goes to the proof with the count of hyperplanes.
