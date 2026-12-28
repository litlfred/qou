---
# qou-olta
$schema: bean/1.0.0
title: "One Lean theorem stating every item: ten pages (torus links, zeta products, modular categories, Hecke trace)"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T23:40:00Z
updated_at: 2026-12-27T23:40:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21069. Pages one-variable-alexander-torus-links, ihara-euler-product, toffoli-circuits-reversible-functions, habiro-cyclotomic-series, commutative-algebras-away-from-roots, exceptional-algebras-local-modules, observable-mtc-modular, q-integers-over-vacuum-ring, jones-trace-form-nondegenerate, writhe-normalised-markov-invariance.

New results, not only bundles: the second twist of the modular category (MathlibExt/RibbonScaledTwist.lean) and the link invariance of the writhe-normalised Hecke trace (QOU/BraidsAndKnots/WritheNormalised.lean).

## Done when
- [x] Each page has one Lean theorem that states all of its items. Head 701357b1e27400b0b1f494cdfb30906aaebb421c.
- [ ] Second reading (signed 2026-12-27); owner card; merged.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 701357b1e2 and signed without conditions. I compared every item of the ten pages with its conjunct, looked up the definitions that the statements use, and compiled the ten theorems and what they import from source, the block file of the writhe page included. All depend on at most propext, Classical.choice and Quot.sound.

- `writhe_normalised_markov_invariance`: the relations a b = z and b⁻¹ a = z − h, the two squares, conjugation by any unit, both stabilisations, and one function on link types with these values, which is unique because every link type is a closure. The strands are m + 1, the exponent of a is −m, the exponent of b is minus the exponent sum, and σ_i counts +1, as on the page.
- `observable_mtc_modular`, signs: with A = −ι t one gets A² = −t², so q = −A² = t² and δ = −(q + q⁻¹), and ι A³ = −t³. So the first twist is −t³ on V_1 and the second is t³, as on the page. The dimensions (−1)^i [i+1] and the Hopf links (−1)^{i+j} [(i+1)(j+1)] belong to the first twist, and the second has them without signs. (A² − A⁻²)² = (q − q⁻¹)², so the formula for S² is that of the page.
- The new paragraph "The other twist" in the proof is correct: parity is additive on tensor products and constant along nonzero morphisms, and the closing of a strand passes the twist once.

Notes, no change asked:
- `observable_mtc_modular` states S² for the first twist only. For the second twist it follows at once, since the signs form a diagonal matrix with square 1.
- The twist and the double braiding of V_1 are stated for `strand`, the object of one strand, which is V_1 because the first Jones–Wenzl projection is the identity.
- `jones_trace_form_nondegenerate`: `qd q t i` is [i + 1] and M = n + 1, so the ranges of r and of the primes case are those of the page. The remark about zero divisors is included.

Merged into main 2026-12-28.
