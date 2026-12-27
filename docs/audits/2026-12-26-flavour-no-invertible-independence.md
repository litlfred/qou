# Does main force "no nontrivial invertible object" for flavour? No (Dec 26 2026)

Lean: `QOU/EightfoldWay/FlavourNoInvertibleIndependence.lean`. Follows
`docs/audits/2026-12-26-conductor-seven-routes.md` and `FlavourOddConductorPremise.lean`: on the
standing hypotheses of `FlavourLevelSelection` (3-dimensional, irreducible, finite projective
image, not projectively self-dual up to a character), "odd twist order" = primitivity = "no
nontrivial invertible simple" forces conductor 7. Is that premise forced by anything on main?

## What main says about flavour
- `def:flavoured-quantum-observable-universe` constrains V and the colour fundamental W
  (Λ³W ≅ 𝟙, the two Noetherian clauses, hence Hom(𝟙, W⊗W) = 0). It defines no flavour category;
  its Scope reads the SU(3) statements on "the derived, approximate flavour triple".
- Hypothesis (E) (flavour = integer-spin part of SU(2)_k, rank 3) is named, not adopted.
- Müger centre: in (E), level 4 has L₄ transparent (`level_four_top_transparent`), level 5 splits as
  a Deligne factor (`level_five_top_splits`).
- Colour condensation: colour is the condensed level-4 sector (named hypothesis); nothing says
  flavour cannot sit at the same level.

## Counterexample 1: Ising (no (E))
σ₁ ↦ T = diag(1, ζ, −1), σ₂ ↦ STS, S = ½[[1, √2, 1], [√2, 0, −√2], [1, −√2, 1]], ζ⁸ = −1, over any
commutative ring with 2 a unit:
| Clause | Status | Lean |
|---|---|---|
| braid relation | holds | `ising_braid` (S² = 1: `ising_S_sq`) |
| irreducible | commutant is scalar | `ising_commutant_scalar` |
| not projectively self-dual up to a character | T is not isospectral to μT⁻¹ for any μ | `ising_not_dual_up_to_character` |
| finite image | monomial in the basis e₀ ± e₂, √2 e₁ with entries powers of ζ; at most 6·16³ (numerically 3072, projectively 384) | `ising_image_finite` |
| invertible simple | ψ, since S_{𝟙ψ} = S_{𝟙𝟙} | `ising_psi_invertible` |
| conductor | 16, even (as the imprimitive case must be) | `ising_conductor_sixteen` |
Every clause on main that touches flavour holds, and there is an invertible simple. So main does
not force the premise.

## Counterexample 2: level 4 inside (E)
The integer-spin part of SU(2)₄ has rank 3 and L₄ invertible (`level_four_counterexample`). It is
excluded by exactly one extra demand, that the flavour category be modular (trivial Müger centre),
because L₄ is transparent there. Main does not make that demand. So with (E), the premise is
equivalent to "the flavour category is modular", and with (E) and modularity, k = 5 and the
conductor is 7 (`FlavourEvenPartLevel`).

## Verdict
The premise is independent of main: a proof is impossible, and two models satisfy every other
clause. The candidates for closing the gap, all owner choices and none adopted:
- odd twist order (`FlavourOddConductorPremise`), on the B₃ standing hypotheses;
- (E) plus modularity of the flavour category;
- (E) plus "flavour is not the condensed colour sector" (would also exclude level 4).
No measured input.
