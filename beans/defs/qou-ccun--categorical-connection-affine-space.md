---
# qou-ccun
$schema: bean/1.0.0
title: "Categorical connections form an affine space over a module over End(1)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T21:35:00Z
updated_at: 2026-12-27T22:05:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21022.

`prop:categorical-connection-unique`: `connections_affine_space` (derivations are a submodule over End(1), exactly one derivation between two connections, nonempty, any bimodule object).

## Done when
- [x] Lean and page.
- [ ] Second reading (signed 2026-12-27); owner card; merged.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 67fb16075f: statement, proof, `connections_affine_space`, `MathlibExt.UnitScalars`, and the definition of a categorical connection. Recompiled from source; axioms propext, Classical.choice, Quot.sound. **Signed, no condition.**

1. **The action of End(1): right.** r_X is natural in X, so r f = f ∘ r_X = r_Y ∘ f. Additivity needs the biadditive tensor product, which the definition of a connection assumes.
2. **The braiding: right, and used in one place only.** r_{X⊗Y} = r_X ⊗ 1 needs only the coherence of the unit. r_{X⊗Y} = 1 ⊗ r_Y follows from it by naturality of the action along the braiding. A quantum universe is braided by definition, so nothing is added to the hypotheses.
3. **The zero morphism: right.** The definition asks for the Leibniz rule into A ⊗ Ω¹(A) and nothing else, and 0 satisfies it. So under this definition a connection is the same thing as a derivation A → A ⊗ Ω¹(A), and the affine space is the module itself. The proof says this.

Suggestion, not a condition: move that last fact into the text after the statement, since it says how much "unique up to translation by a derivation" means here.

2026-12-27: signed at 67fb16075f; both suggested sentences added. Opened as PR #21026 (owner card 21:40Z), head 7dd09300f97355dc07116b36a85d463542173c5d.
