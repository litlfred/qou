# Kowalski's independence of Frobenius angles: algebraic core over a commutative ring

Date: 2026-12-04. Requested by Carl ("lean prove Kowalski + Katz in comm ring R").
Thread: RH algebraic routes. Branch `claude/kowalski-algebraic-core-2026-12-04`.

## Literature

- Kowalski, *The large sieve, monodromy and zeta functions of curves*, J. reine angew.
  Math. 601 (2006) (`kowalski2006`, arXiv math/0503714).
- Kowalski, *The large sieve, monodromy, and zeta functions of algebraic curves, II:
  independence of the zeros*, IMRN 2008 (`kowalski2008`, arXiv 0807.2118). Main theorem:
  in a family of curves of genus `g` over `𝔽_q` with symplectic monodromy, most members have
  Frobenius angles `θ₁, …, θ_g` with `1, θ₁/π, …, θ_g/π` linearly independent over `ℚ`.
- Katz–Sarnak, *Random Matrices, Frobenius Eigenvalues, and Monodromy* (1999)
  (`katz-sarnak1999`): monodromy `Sp_{2g}`.
- Chavdarov, Duke 87 (1997) (`chavdarov1997`): generic Galois group `W(C_g)`.
- Girstmair, Acta Arith. 89 (1999) (`girstmair1999`): relation lattices of roots as
  Galois modules.

## What is proved (sorry-free)

`QOU/Core/KowalskiWeylIndependence.lean`, over an arbitrary commutative ring `R` (no field,
no ℝ):

- `weylCharPoly_weylAct`: `∏ (X - aᵢ)(X - bᵢ)` is invariant under the hyperoctahedral group
  `W(C_g) = (ℤ/2)^g ⋊ S_g`.
- `reflect_comp_weylCharPoly`: if `aᵢ bᵢ = q`, then `X^{2g} P(q/X) = q^g P(X)` (division-free).
  This is the functional equation of the zeta function of a curve at the level of `L(T)`.
- `weyl_dichotomy`: if all `g` sign flips (`αᵢ ↦ q αᵢ⁻¹`) and a transitive set of pair
  permutations are ring automorphisms of `R`, and `q` is not a root of unity, then either
  every `βᵢ = αᵢ² q⁻¹` is a root of unity, or `∏ αⱼ^{nⱼ} q^m ∈ μ_∞(R)` only for `n = 0, m = 0`.
  Sharp (`relation_of_isOfFinOrder_beta`). Proof: apply the `i`-th flip to a relation and
  divide; the quotient is `βᵢ^{nᵢ}`.
- `beta_independent`: the `βⱼ` are multiplicatively independent modulo `μ_∞` unless all are
  torsion.

Also in the core: `isOfFinOrder_of_unitsMap` (an injective ring hom reflects roots of unity),
the family data `FrobeniusFamily` / `FullWeyl` / `SupersingularType` / `HasRelation`, and
`card_hasRelation_le`, the stage-by-stage count behind the family theorem.

The transcendental side is split one archimedean statement per module (per-theorem
strangler, 2026-12-04):

- `QOU/Transcendental/Zeta/KowalskiWeylAngles.lean`: `angles_rational_independent`
  (Archimedean step T2): with `βⱼ = e^{2iθⱼ}`, independence modulo `μ_∞` is
  `ℚ`-independence of `1, θⱼ/π`.
- `QOU/Transcendental/Zeta/KowalskiWeylBeta.lean`: `beta_eq_exp`, `αⱼ = √q e^{iθⱼ}` gives
  `βⱼ = e^{2iθⱼ}`.
- `QOU/Transcendental/Zeta/KowalskiWeylAnglesOfWeyl.lean`: `angles_independent_of_weyl`,
  composition with the core through an injective `R →+* ℂ`.
- `QOU/Transcendental/Zeta/KowalskiFamilyLimit.lean`: `proportion_dependent_tendsto_zero`,
  `KowalskiGenericWeyl` (cited) plus a vanishing proportion of supersingular-type members
  gives a vanishing proportion of members with a relation. The predicates carry decision
  procedures, so no choice enters.

## What is cited, not proved

`KowalskiGenericWeyl` (one field: the proportion of members without full Weyl action
tends to 0). It composes Katz–Sarnak monodromy, Chebotarev density for function fields /
Chavdarov, and the large sieve, all of which need étale cohomology (Deligne, Weil II), which
Mathlib does not have. These three are not separate Lean classes because without étale
cohomology they would be opaque Props.

## Note on the supersingular branch

The first branch of the dichotomy is real: for `g = 1`, `T² + q` has Galois group
`W(C_1) = ℤ/2` and `β = -1`. Over `ℚ` with `g ≥ 2` it is excluded: if every `βᵢ` is a root
of unity then every root is `√q` times a root of unity, so the splitting field lies in the
abelian field `ℚ(√q, μ_∞)` (Kronecker–Weber, or Gauss sums for `√q`), while `W(C_g)` is
non-abelian for `g ≥ 2`.

**Update (Dec 4 evening): now formalised, with no field and no Galois theory**
(`QOU.Core.KowalskiWeylIndependence`, Part D). The abelian-extension argument is replaced
by its local shadow. Over a domain, a ring automorphism acts on the finite cyclic group
`μ_k(R)` by a power map, so any two ring automorphisms commute on roots of unity
(`comm_on_isOfFinOrder`). Take the flip `F` at pair `i` and the transposition `P` of pairs
`i ≠ j`; they do not commute in `W(C_g)`. If `βᵢ` is a root of unity, so are
`γ = αⱼ² q⁻¹ = P βᵢ` and `ρ = αⱼ αᵢ⁻¹` (`ρ² = γ βᵢ⁻¹`). Commuting on `γ` gives
`(αᵢ² q⁻¹)² = 1`, commuting on `ρ` gives `(αᵢ αⱼ q⁻¹)² = 1`, so `q αᵢ⁻¹ = ±αᵢ` and
`αⱼ = ±q αᵢ⁻¹`; each sign pattern makes two of `αᵢ, q αᵢ⁻¹, αⱼ` equal
(`false_of_flip_swap`). Hence, with distinct roots (`RootsDistinct`),
`not_isOfFinOrder_beta` and `not_supersingularType` (any `g ≥ 2`), and the counting bound
`card_hasRelation_le_of_two_le` has no supersingular term. The family theorem
`QOU.Transcendental.Zeta.KowalskiWeylAngles.proportion_dependent_tendsto_zero_of_two_le`
(module `KowalskiFamilyLimitHigherGenus`) needs only the cited `KowalskiGenericWeyl`.
`FullWeyl` now asks for every pair permutation (the Galois group is all of `W(C_g)`), not
only a transitive set; `FullWeyl.transitive` recovers the old form. For `g = 1` the
hypothesis in `proportion_dependent_tendsto_zero` stays, as it must.
