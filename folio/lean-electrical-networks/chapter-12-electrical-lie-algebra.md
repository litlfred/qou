# Chapter 12. The electrical Lie algebra

*Draft for review. Part IV of the reading order in [`structure.md`](structure.md). Every result below names the Lean declaration that proves it; nothing is re-formalised here.*

Lam and Pylyavskyy [lam-pylyavskyy2015, §3] define a Lie algebra on generators `e₀, …, e_{m−1}` by two families of relations: generators that are not neighbours commute, and neighbouring generators satisfy `[eᵢ, [eᵢ, eⱼ]] = −2eᵢ`, where the Serre relations of type `A` would have `0` on the right. Their Theorem 3.1 identifies the resulting Lie algebra on `2n` generators with the symplectic Lie algebra `sp_{2n}`, and their Lemma 3.2 computes its dimension. This chapter follows the library's proof of both statements. The paper works over the real numbers; the library works over a commutative ring, and in doing so finds the exact condition on the ring under which Theorem 3.1 holds: `2` must be invertible, unless `n ≤ 1`. The declarations live in the namespace `MathlibExt.Electrical`.

## The relations and their consequence

The relations come first, stated for any family of elements of a Lie algebra `L` over a commutative ring `R`, so that they can be checked in a concrete Lie algebra before any abstract one is built.

> **Definition (electrical relations).** A family `e : Fin m → L` is electrical if `[eᵢ, eⱼ] = 0` whenever `|i − j| > 1` and `[eᵢ, [eᵢ, eⱼ]] = −2 eᵢ` whenever `|i − j| = 1`.
> Lean: [`IsElectrical`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalLieAlgebra.lean).

A third relation, on three consecutive generators, turns out to be decisive. It reads `[eᵢ₊₁, [eᵢ, [eᵢ₊₁, eᵢ₊₂]]] = [eᵢ₊₁, eᵢ₊₂] − [eᵢ, eᵢ₊₁]` (`IsMiddle`), and it is not independent of the first two, or not quite.

> **Theorem (twice the middle relation).** If `[a, c] = 0`, `[b, [b, a]] = −2b` and `[b, [b, c]] = −2b`, then `2 · [b, [a, [b, c]]] = 2 · ([b, c] − [a, b])`.
> Lean: `two_smul_middle`.

So the middle relation follows from the electrical relations whenever `2` can be cancelled; the library proves it when `2` is a unit (`IsElectrical.isMiddle`). Over a ring in which `2` is not a unit the question is open from this lemma alone, and the last module of the chapter settles it.

The point of the middle relation is that it makes the Lie algebra small. Define the iterated bracket of consecutive generators, `chain e i d = [eᵢ, [eᵢ₊₁, [… , eᵢ₊d]]]` (`chain`). The module proves, case by case, how a single generator brackets with a chain: a generator far from the chain commutes with it, the next generator extends it, the first and last generators of a long chain kill it, and the middle relation is what handles the second generator (`Relations.lie_chain_left`, `lie_chain_next`, `lie_chain_first`, `lie_chain_second`, `lie_chain_inner` and their companions). In every case the bracket is again a combination of chains (`Relations.lie_chain_mem`), which gives the spanning result.

> **Theorem (the chains span, Lam–Pylyavskyy Lemma 5.1 for type `A`).** Over any commutative ring, if `e : Fin m → L` is electrical, satisfies the middle relation, and generates `L` as a Lie algebra, then the chains `chain e i d` with `i + d < m` span `L` as a module.
> Lean: `IsElectrical.span_chainOf`.

The chains are indexed by a first generator and a length (`ChainIndex m`), and there are `m(m + 1)/2` of them (`card_chainIndex`, stated as `2 · |ChainIndex m| = m(m + 1)`). The upper bound on the dimension in Lemma 3.2 is therefore already in hand; the work that remains is to show that the chains are independent.

## Two presentations

The abstract Lie algebra is built in [`ElectricalLiePresentation`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalLiePresentation.lean) as a quotient of a free Lie algebra. The general construction comes first: `PresentedLie R r` is the free Lie algebra on a set of generators modulo the Lie ideal spanned by a set `r` of relators, with the expected universal property (`PresentedLie.lift`, `PresentedLie.hom_ext`) and the fact that the images of the generators generate (`PresentedLie.lieSpan_range`).

> **Definition (electrical Lie algebra).** `ElectricalLie R m` is the Lie algebra over `R` with generators `e₀, …, e_{m−1}` and the electrical relations. `ElectricalLieInt R m` has, in addition, the middle relation on every three consecutive generators.
> Lean: `ElectricalLie`, `ElectricalLieInt`.

The paper's `el_{2n}` is `ElectricalLie ℝ (2n)`. Both Lie algebras come with generators that satisfy their relations (`ElectricalLie.isElectrical`, `ElectricalLieInt.isMiddle`), generate (`lieSpan_gen`), and map uniquely to any Lie algebra containing elements with the same relations (`ElectricalLie.lift`, `ElectricalLieInt.lift`, `hom_ext`). The translation between families satisfying the relations and maps killing the relators is `isElectrical_iff` and `isMiddle_iff`. With the universal property in place, independence of the chains can be tested in any Lie algebra that receives a map, and the next two modules construct one.

## Generators from an alternating form

The concrete Lie algebra is made of quadratic Hamiltonians. The module [`ElectricalLieQuadratic`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalLieQuadratic.lean) isolates exactly which brackets are needed, so that the verification of the relations is done once, abstractly, and reused.

> **Definition (quadratic brackets).** Given a bilinear form `ω` on a module `V` (alternating wherever it is used below), maps `T : V → L` and `S : V → V → L` have quadratic brackets if `S` is symmetric, `S(x, x) = 2T(x)`, `[T(x), T(u)] = ω(x, u) S(x, u)`, and `[T(x), S(u, v)] = ω(x, v) S(u, x) + ω(x, u) S(v, x)`.
> Lean: `IsQuadratic`.

The docstring reads `T(x)` as half the square of `x` in the Lie algebra of quadratic Hamiltonians. The other input is a path: vectors `x₀, …, x_{m−1}` with `ω(xᵢ, xᵢ₊₁) = 1` and `ω(xᵢ, xⱼ) = 0` for `j > i + 1` (`ExpBraid.IsPath`, defined in `ElectricalSymplectic`, which the reading order places with the electrical group). For such a path the signed elements `(−1)ⁱ T(xᵢ)` (`signed`) are electrical and satisfy the middle relation (`IsQuadratic.isElectrical`, `IsQuadratic.isMiddle`), and their chains are explicit.

> **Theorem (chains of quadratic generators).** If `ω` is alternating, `x` is a path and `j = i + d + 1`, then the chain of the signed generators from `i` of length `d + 1` is `s · S(xᵢ, xⱼ)` for some scalar `s` with `s² = 1`; the chains of length zero are `(−1)ⁱ T(xᵢ)`.
> Lean: `IsQuadratic.chain_eq`, `IsQuadratic.chain_zero_eq`.

Up to sign, then, the chains are the elements `T(xᵢ)` and `S(xᵢ, xⱼ)` for `i < j`, exactly `m(m + 1)/2` of them. Whether they are independent depends on the Lie algebra `L`, and the next module chooses one in which they are.

## The symplectic realisation

The module [`ElectricalLieSymplectic`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalLieSymplectic.lean) chooses the quadratic Hamiltonians to be operators on `V`. The infinitesimal transvection `ω(x, ·) x` plays `T(x)` (`ExpBraid.trans`), and the symmetric operator `symOp ω u v = ω(u, ·) v + ω(v, ·) u` plays `S(u, v)`; for alternating `ω` these satisfy the quadratic bracket relations (`isQuadratic_trans`). The electrical generators are then `eᵢ = (−1)ⁱ ω(xᵢ, ·) xᵢ` (`ExpBraid.gen`), electrical and satisfying the middle relation along any path (`isElectrical_gen`, `isMiddle_gen`), and their chains are `±symOp ω (xᵢ) (xⱼ)` (`chain_gen`).

Independence and spanning in this concrete Lie algebra rest on a dual family, vectors `yᵢ` with `ω(yᵢ, xⱼ) = δᵢⱼ` (`IsDualFamily`). Pairing a chain against `yᵢ` and `y_{i+d}` reads off its coefficient, which gives independence.

> **Theorem (the operator chains are independent).** If `ω` is alternating, `x` is a path, and `x` has a dual family, then the chains of the generators `eᵢ = (−1)ⁱ ω(xᵢ, ·) xᵢ` are linearly independent over `k`.
> Lean: `linearIndependent_chainOf_gen`.

Independence pulls back along any Lie algebra map (`linearIndependent_chainOf_of_map`), and a map whose source is spanned by chains with independent images is injective (`injective_of_chainOf`). For surjectivity onto the skew-adjoint operators of `ω` the module needs more than a dual family: every vector must expand as `v = Σ ω(yᵢ, v) xᵢ`. Under that hypothesis every skew-adjoint operator lies in the span of the transvections `ω(xᵢ, ·) xᵢ` and the operators `symOp ω (xᵢ) (xⱼ)` with `i < j` (`mem_of_isSkewAdjoint`). The generators are skew-adjoint (`gen_mem_skewAdjoint`), and the resulting injectivity and surjectivity criteria for a map into `skewAdjointLieSubalgebra ω` are `injective_of_skewGen` and `surjective_of_skewGen`.

## Theorem 3.1 and Lemma 3.2

The module [`ElectricalLieTheorem`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalLieTheorem.lean) assembles the pieces, first for the Lie algebra with the middle relation, over any commutative ring. For an alternating form, a path of even length `2n` always has a dual family (`exists_dual`); in a free module of rank `m`, a family of `m` vectors with a dual family expands every vector in the required way (`IsDualFamily.sum_smul`); and for every `m` there is a path of length `m` with a dual family in `k^{2m}`, built from the standard basis and the form `pathForm` (`exists_path`). Together with the spanning theorem this gives a basis.

> **Theorem (basis and rank of the integral form).** Over any commutative ring `k`, the chains of the generators form a basis of `ElectricalLieInt k m`. If `k` is nontrivial, `2 · finrank k (ElectricalLieInt k m) = m(m + 1)`.
> Lean: `ElectricalLieInt.basis`, `ElectricalLieInt.two_mul_finrank`.

The map `ElectricalLie k m → ElectricalLieInt k m` that sends generators to generators is always surjective (`ElectricalLie.toInt_surjective`), and it is injective exactly when the middle relation already holds in `ElectricalLie k m` (`toInt_injective_iff`). When `2` is a unit, the twice-the-middle lemma supplies that relation, and the two Lie algebras are isomorphic (`ElectricalLie.equivInt`). The basis transfers, and its members are the chains of the generators of `ElectricalLie k m` itself (`ElectricalLie.basis`, `basis_apply`).

> **Theorem (Lam–Pylyavskyy, Lemma 3.2).** If `k` is nontrivial and `2` is a unit in `k`, then `finrank k (ElectricalLie k (2n)) = n(2n + 1)`; more generally `2 · finrank k (ElectricalLie k m) = m(m + 1)`.
> Lean: `ElectricalLie.lemma_3_2`, `ElectricalLie.two_mul_finrank`.

The identification with skew-adjoint operators needs a target module of the right rank. For an alternating form `ω` on a module with a basis of `2n` elements, and a path `x₀, …, x_{2n−1}` in it, the integral form on `2n` generators is isomorphic to `skewAdjointLieSubalgebra ω` over any commutative ring (`ElectricalLieInt.equivSkewAdjoint`), sending each generator to the corresponding `eᵢ` (`equivSkewAdjoint_gen`); composing with `equivInt` gives the same for `ElectricalLie k (2n)` when `2` is a unit (`ElectricalLie.equivSkewAdjoint`).

It remains to find such a path for the standard symplectic form `ω((a, b), (c, d)) = Σᵢ (aᵢ dᵢ − bᵢ cᵢ)` on `kⁿ × kⁿ` (`symplecticForm`), whose skew-adjoint operators form `sp_{2n}` (`Symplectic k n`). The path is the one in the paper, `(a₁, 0), (0, b₁), −(a₂, 0), −(0, b₂), (a₃, 0), …`, with `aᵢ₊₁ = εᵢ₋₁ + εᵢ` and `bᵢ₊₁ = εᵢ` in the standard basis `ε` of `kⁿ` (`vecA`, `vecB`, `paperVec`, `isPath_paperVec`).

> **Theorem (Lam–Pylyavskyy, Theorem 3.1).** If `2` is a unit in the commutative ring `k`, there is a Lie algebra isomorphism `ElectricalLie k (2n) ≃ sp_{2n}(k)`. Over every commutative ring, `ElectricalLieInt k (2n) ≃ sp_{2n}(k)`.
> Lean: `ElectricalLie.equivSymplectic`, `ElectricalLieInt.equivSymplectic`.

Both are constructions of an equivalence (`def`s) rather than theorems, which is why the statement with the exact condition, in the next section, is phrased as the existence of one.

## Why `2` must be invertible

The final module, [`ElectricalLieTwo`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalLieTwo.lean), shows that the hypothesis on `2` cannot be dropped, and it does so with a single small counterexample. Over a ring `S` in which `2 = 0`, the module defines a Lie algebra `TwoLie S`, free of rank `7` with basis vectors named `a, b, c, [a, b], [b, c], [a, [b, c]], [b, [a, [b, c]]]`, by writing out its bracket in coordinates (`TwoLie.br`). The proof of the Jacobi identity for this bracket uses `2 = 0`.

> **Theorem (a characteristic-two counterexample).** If `2 = 0` in `S` and `S` is nontrivial, the images of the first three generators in `TwoLie S`, with the remaining generators sent to `0`, form an electrical family that does not satisfy the middle relation, for any number `m ≥ 3` of generators.
> Lean: `TwoLie.isElectrical_gen`, `TwoLie.not_isMiddle_gen`.

If `2` is not a unit in `k`, the quotient `k/2k` is nontrivial and has `2 = 0`, so mapping `ElectricalLie k m` to `TwoLie (k/2k)` shows that the middle relation fails in `ElectricalLie k m`. Hence, for `m ≥ 3`, the middle relation holds in `ElectricalLie k m` exactly when `2` is a unit (`ElectricalLie.isMiddle_iff_isUnit_two`).

> **Theorem (Theorem 3.1 with the exact condition).** For every commutative ring `k` and every `n`, there exists a Lie algebra isomorphism `ElectricalLie k (2n) ≃ sp_{2n}(k)` if and only if `n ≤ 1` or `2` is a unit in `k`.
> Lean: `ElectricalLie.nonempty_equiv_symplectic_iff`.

The two directions use different arguments. If `n ≤ 1` there are at most two generators, the middle relation is vacuous, and the integral form gives the isomorphism; if `2` is a unit, `equivSymplectic` does. Conversely, an isomorphism with `sp_{2n}(k)` composes with the integral-form isomorphism to give a surjective endomorphism of the finite free module `ElectricalLieInt k (2n)`, which is injective by the Orzech property of commutative rings; so `toInt` is injective, the middle relation holds, and `2` is a unit when `n ≥ 2`.

## The modules of this chapter

[`ElectricalLieAlgebra`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalLieAlgebra.lean) states the electrical and middle relations for a family in any Lie algebra, shows that twice the middle relation is a consequence of the others, and proves that the chains of consecutive generators span. [`ElectricalLiePresentation`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalLiePresentation.lean) builds Lie algebras by generators and relators and defines `ElectricalLie` and its integral form `ElectricalLieInt` with their universal properties. [`ElectricalLieQuadratic`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalLieQuadratic.lean) verifies the relations once for any maps with the brackets of quadratic Hamiltonians, and [`ElectricalLieSymplectic`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalLieSymplectic.lean) realises them as skew-adjoint operators and proves the independence, injectivity and surjectivity criteria. [`ElectricalLieTheorem`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalLieTheorem.lean) assembles the basis, the rank formula of Lemma 3.2 and the isomorphism of Theorem 3.1, and [`ElectricalLieTwo`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalLieTwo.lean) shows with a rank-seven Lie algebra in characteristic two that Theorem 3.1 holds exactly when `n ≤ 1` or `2` is invertible.
