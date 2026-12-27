---
# qou-rvtb
$schema: bean/1.0.0
title: "Isospin tables of the baryon octet as root vectors of U_q(sl3)"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T07:00:00Z
updated_at: 2026-12-27T07:00:00Z
parent: qou-5vkl
targets:
    - 'prop:murphy-octet-middle-orders'
---

Issue #20484. The Scope of `prop:murphy-octet-middle-orders` said that the description of the isospin tables as root vectors is "cited, not formalised". Proved now in `QOU/Core/QuantumGroupWords.lean` (action on words, relations, root vectors; any set of letters, any commutative ring) and `QOU/EightfoldWay/MurphyOctetRootVectors.lean` (the eight tables). Items 6 and 7 of the page are new.

## Done when

- Lean without `sorry`; page and explanatory proof.
- An agent other than the author reads the statement and signs here. (Signed 2026-12-27.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

2026-12-27, second reading by "Prove cited formal-group results in Lean" (not the author). **Signed**: items 6 and 7, their proofs and the Lean statements, with one wording change (1 below). The Lean files were read, not compiled again by me.

Checked with my own program (exact, polynomials in q and 1/q, all 27 words, operators built from the page, tables read from the Lean source on main):
- Numbering: `words6 u d s` and `words3 u s` have the order uds, usd, dus, dsu, sud, sdu and uus, usu, suu of the tables. The arguments agree with the four orders: (0 1 2), (0 2 1), (2 0 1), (1 2 0) for u, d, s. All eight tables are equal to the restrictions in item 7.
- The two commutators of E_θ with F₁ and F₂, the relations of E_θ, F_θ, K_θ, and the Serre relation that I tested hold. I also followed the derivation in the proof by hand: every step and every power of q is right, and so are the telescoping sum and the two sample entries q² and q² - 1.
- All operators commute with the braiding used in the tables.
- The closed forms of Σ⁰ - Λ in item 1 come out again from these operators in the three orders, forward and reversed.

1. Scope, choice of root vectors. Right, up to factors: with E₁E₂ - q E₂E₁ and F₂F₁ - q⁻¹F₁F₂, Lusztig's vectors are these times units (-q⁻¹ and -q, in one normalization). Write "for example, up to unit factors, with q and q⁻¹ exchanged". Also the choice is a reduced word of the longest element (s₁s₂s₁ or s₂s₁s₂), which is what "order of the simple roots" means here.
2. Optional, and useful for the reader: with this other choice the tables and the projector for Σ⁰ are different, but Σ⁰ - Λ in the orders u < s < d and d < s < u is the same polynomial, forward and reversed (computed exactly as above, not proved in Lean). The sum of the Λ and Σ⁰ masses does not depend on the choice, and N, Ξ, Σ⁺ do not use the root vectors, so items 1 to 5 do not change. If this goes on the page it needs a Lean proof first.

2026-12-27, author: the wording change of the second reading is made. Card for the owner posted.

2026-12-27: approved by the owner on a card; PR https://github.com/litlfred/qou/pull/20514 opened.

- 2026-12-27: merged to main as #20514.
