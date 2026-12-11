# A G₂ structure on Bring with an odd twist (bean `qou-mdod`, follow-up)

Issue [#11184](https://github.com/litlfred/qou/issues/11184). Previous step:
[`2026-12-04-bring-s3-cover-wg2-octonion.md`](2026-12-04-bring-s3-cover-wg2-octonion.md). That doc ended
with an open requirement: a construction on Bring itself that produces a `G₂`-structure on which the
odd elements of `S₅` act through the non-`W(A₂)` coset of `W(G₂)`. This doc explores it.

## What "a G₂ structure on Bring" can mean

Bring's curve `M₀` has real dimension 2, so a `G₂`-structure in the 7-manifold sense is not
available on it. Three readings make sense:

- **(L) linear:** a 7-dimensional `S₅`-representation carrying a `G₂` 3-form, i.e. `S₅ → G₂`.
- **(E) equivariant bundle:** a flat `G₂`-bundle on `M₀` with an `S₅`-action, i.e. a representation
  of the orbifold group `Γ = π₁^orb(M₀/S₅) = Δ(2,4,5)`. We require it to reduce to the torus
  normaliser `N(T)`, with odd elements landing in the non-`W(A₂)` coset.
- **(M) a 7-manifold built from Bring** with `G₂` holonomy. Not attempted (see "Not done").

## Preregistration (written before the computation)

- Q1 (L), expected negative: every homomorphism `S₅ → G₂` has image of order ≤ 2.
- Q2 (E), expected rigid: the only (E)-structure is the trivial bundle, with odd elements acting
  by `κ`, so it carries nothing beyond the sign.

Q2 turned out wrong (see Results).

## Literature (checked first)

- Finite subgroups of `G₂(ℂ)`: Cohen and Wales, *Finite subgroups of G₂(ℂ)*, Comm. Algebra 11
  (1983); *Polyhedral groups in G₂(ℂ)*, Glasgow Math. J.; Evans and Pugh, *Spectral measures for
  G₂ II: finite subgroups*, [arXiv:1404.1866](https://arxiv.org/abs/1404.1866). `A₅` occurs, through
  `SO(3) ⊂ G₂`. The argument below for `S₅` is self-contained and does not rely on these lists.
- Bring and `G₂`/octonions: searches again found no paper linking them. Searches on unramified
  covers of Bring with a group of order 600 also found nothing specific. Absence in a web search is
  not proof that no such paper exists.

## Results

Lean: [`QOU/BringsSurface/BringG2OddTwist.lean`](../../folio/quantum-observable-universe/lean/QOU/BringsSurface/BringG2OddTwist.lean),
`lean -DautoImplicit=false -s 65536` exit 0, no `sorry`, no axiom.

### Q1 confirmed: `S₅` acts on the octonions through `G₂` only through its sign (Derived)

An order-5 element of `G₂` lies in a maximal torus, which is the torus of `SU(3) = Stab(e₁)`. On
`Im 𝕆 = 1 ⊕ ℂ³` it therefore has eigenvalues `1, ζⁱ, ζʲ, ζᵏ, ζ⁻ⁱ, ζ⁻ʲ, ζ⁻ᵏ` with `i+j+k ≡ 0 (5)`.
`g2_order5_not_galois_stable` (decide over `(ZMod 5)³`): unless `i = j = k = 0`, these exponents are
never spread equally over `1,2,3,4`, so the characteristic polynomial is never rational. The possible
traces are `1 ± ...` values in `ℚ(√5) ∖ ℚ`: 4.236, 0.618, −0.236, −1.618.

Every character of `S₅` is rational. So any `S₅ → G₂` sends every 5-cycle to `1`, kills `A₅`, and has
image of order ≤ 2. (For a rational 7-dimensional character the 5-cycle spectrum must be `a` ones
plus `b` full orbits; `s5_spectrum_on_fivecycle` records the only candidate with trace 2,
`6 ⊕ sgn`, and it is excluded.) The sibling thread's finding fits this (PR
[#11197](https://github.com/litlfred/qou/pull/11197), `inversion_is_even` / `squaring_is_odd` in
`QOU/BringsSurface/BringA4ChevalleySlice.lean`): in `S₅` the odd elements act
on a 5-cycle by `ζ ↦ ζ²`, the `√5` Galois swap, and `G₂` has no order-5 element whose spectrum is
stable under it.

### Q2 refuted: a nontrivial odd-twisted structure exists, with a 5-torsion class

Take `ρ : Δ(2,4,5) → N(T)` with odd elements in the non-`W(A₂)` coset. Its image in `W(G₂) ≅ D₁₂`
has order ≤ 2 (previous doc), and `Γ^ab = ℤ/2`, so even elements go to `T` and odd ones to `wT`,
where `w` is an involution outside `W(A₂)`: `w = κ` (−1 on the Cartan) or a short-root reflection.

Write `ρ(x) = a`, `ρ(y) = b`, `c = ab ∈ T` (`x, y, z` the generators of orders 2, 4, 5). Conjugation
by `a` acts on `T` as `w`, and:

- `w = κ`: `a² = 1` holds automatically; after conjugating by `T`, the data is `c ∈ T[5] ≅ (ℤ/5)²`.
- `w` a short-root reflection: `b² = c·w(c)` satisfies `u² = u⁵ = 1`, so `c·w(c) = 1`
  (`abelian_two_five`), and `c` lies in the `w`-anti-invariant `ℤ/5`.

In both cases, for `c ≠ 1` the image is `D₁₀ = ⟨c⟩ ⋊ ⟨a⟩`, the dihedral group of order 10.
`triangle_245_d10` and `d10_generated` give the triangle data in `D₁₀`. Concretely, inside
`Aut(𝕆)`: `c = exp(cartan θ)` with `θ ∈ (2π/5)ℤ³`, `Σθ = 0`, is an automorphism (it is the
exponential of the derivation `cartan_isDer`), and `κ c κ = c⁻¹` (`kappa_conj_cartan`). So
`D₁₀ = ⟨c, κ⟩ ⊂ G₂`.

This structure is not trivial on Bring. If `ρ` restricted to `π₁(M₀)` were trivial, `ρ` would factor
through `S₅`. But `S₅` has no quotient of order 10, and directly: every 5-cycle is conjugate to its
square, while in `D₁₀` an element of order 5 conjugate to its square is `1`
(`rotation_conj_square_trivial`). So `ρ(π₁(M₀)) = ℤ/5 ⊂ T`, a flat torus bundle on Bring with
`ℤ/5` holonomy that is `S₅`-equivariant with the odd twist.

Why this was missed in the preregistration: over `ℂ`, `H¹(M₀) = 2(W ⊗ sgn)` (corpus
`BringH1Standard`) has no sign-isotypic part, so no such class exists rationally. Mod 5 it does:
the all-ones vector lies in the sum-zero hyperplane (`onesVec_sum_zero_mod5`), so the standard
representation contains the trivial line and `W ⊗ sgn` contains `sgn`. The structure is a mod-5
phenomenon.

Geometrically: `Γ` maps onto the fibre product `S₅ ×_{ℤ/2} D₁₀` (order 600, isomorphic to
`(A₅ × C₅) ⋊ C₂`) with torsion-free kernel. That gives an unramified 5-fold cover of Bring of genus 16
with an action of a group of order 600 (`cover_genus`).

| Prediction | Outcome | Label |
|---|---|---|
| Q1: `S₅ → G₂` has image ≤ 2 | Confirmed | Derived (scope-(b), invariant: order-5 spectra in `G₂` are never Galois-stable) |
| Q2: only the trivial odd-twisted structure | **Refuted**: nontrivial `D₁₀` structures with `ℤ/5` holonomy on Bring exist | Derived (existence) |

### What this does and does not show

- The structure is **built from Bring**: its torus class is the unique (up to automorphism) `D₁₀`
  quotient of `Δ(2,4,5)`, which lives on Bring only and not on `S₅`.
- The **`G₂` is still a choice, not an output.** The same `D₁₀` embeds in `N_{SU(3)}(T)` with odd
  elements in the `W(A₂)` coset (`c = (ζ, ζ⁻¹, 1)`, swap of the first two lines). Bring fixes the
  `D₁₀`; it does not prefer `κ` over an `SU(3)` reflection. So "odd `S₅` = colour conjugation" stays a
  **Reading**.
- The odd action here is inversion on the torus class, not the `√5` swap the sibling thread finds on
  `S₅`'s own pentad. They live on different quotients of `Γ` (`D₁₀` versus `S₅`), so they do not
  conflict, but any identification across the two must say which one it uses.

What would make the `κ` choice Derived: a reason from Bring itself that the `D₁₀` must sit in
`N_{G₂}(T)` with the reflection mapped to `−1` on the Cartan, for example a 7-dimensional
Bring-built space with a natural 3-form on which `c` acts with spectrum `(1, ζⁱ, ζʲ, ζᵏ, …)` and the
reflection acts by `κ`.

## Not done

- Reading (M), a 7-manifold such as a mapping torus or a twisted product of Bring with a
  `T`-bundle carrying `G₂` holonomy. Not attempted.
- The `D₁₀` embedding in `Aut(𝕆)` over `ℚ(√5)` is not in Lean (the existing octonion code is over
  `ℚ`); it is stated from the proved derivation and conjugation lemmas.
- "`S₅` has no quotient of order 10" is cited as classical (normal subgroups of `S₅` are `1, A₅, S₅`)
  and only partly formalised (`rotation_conj_square_trivial`).

Bean `qou-mdod` stays open.
