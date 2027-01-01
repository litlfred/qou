# Chapter 15. The electrical group and its braid relations

*Draft for review. Part IV of the reading order in [`structure.md`](structure.md). Every result below names the Lean declaration that proves it; nothing is re-formalised here.*

The electrical Lie algebra is presented by generators `e₀, …, e_{m−1}`, with two kinds of relation: generators that are far apart commute, and neighbours satisfy `[eᵢ, [eᵢ, eⱼ]] = −2 eᵢ`. Lam and Pylyavskyy [lam-pylyavskyy2015] pass from this Lie algebra to a group by exponentiating each generator to a one-parameter family `uᵢ(a) = exp(a eᵢ)`, and their Theorem 4.1 says that these families obey three relations: `uᵢ(a) uᵢ(b) = uᵢ(a + b)`, far families commute, and neighbouring families satisfy the electrical braid relation

`uᵢ(a) uⱼ(b) uᵢ(c) = uⱼ(bc/S) uᵢ(S) uⱼ(ab/S)`, with `S = a + c + abc`.

This chapter proves that relation in several settings of decreasing generality and shows where it comes from. It is first established in any algebra without additive torsion, by differentiating along a formal path; then in the symplectic group over any commutative ring, where it reduces to an identity between unipotent elements; then it is identified with one step of Kron elimination, with the type `B` star-triangle move, and with the Temperley–Lieb relation at loop value `0`. The chapter ends with the combinatorics of products over reduced words, which needs nothing about the families except the three relations. Declaration names are given relative to the namespace `MathlibExt.Electrical`, except for the two Temperley–Lieb modules, which live in `QOU.GrobnerShirshov.ElectricalTL`.

## Exponentials without division

An exponential `Σ aⁿ eⁿ / n!` divides by factorials, and the library avoids that division by writing the exponential with divided powers. A divided-power structure on an element `e` of a ring is a sequence `e⁽⁰⁾, e⁽¹⁾, …` with `n! e⁽ⁿ⁾ = eⁿ` that vanishes from some index on, and the exponential is the finite sum of its terms.

> **Definition (divided powers and their exponential).** `DivPow e` is a sequence `pow n` with `n! • pow n = eⁿ` for every `n` and `pow n = 0` from a bound `top` on. For an algebra `A` over a commutative ring `k`, `E.exp x = Σ_{i < top} xⁱ • pow i`.
> Lean: [`ExpBraid.DivPow`, `ExpBraid.DivPow.exp`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalExpBraid.lean).

A nilpotent element of a ring without additive torsion that is divisible by every natural number, for example an algebra over the rationals, carries divided powers (`DivPow.ofDivisible`). The transvection generators below square to zero and carry divided powers over any commutative ring, with `e⁽ⁿ⁾ = 0` for `n ≥ 2` (`ExpBraid.genDivPow`). In a ring without additive torsion the exponential is a one-parameter group (`DivPow.exp_mul_exp`, which is relation (1) of Theorem 4.1), `exp(−x)` inverts `exp(x)`, and exponentials of commuting elements commute (`DivPow.commute_exp`).

The relations among neighbours are stated with the factor `2` cleared, so that no inverse of `2` is needed. A pair `e, f` satisfies `SerrePair t e f` when `2 efe = 2t e + e² f + f e²` and the same holds with `e` and `f` exchanged; a family `ε` satisfies `SerreFamily t ε` when far members commute and neighbours form such pairs. The module docstring reads them as the relations of the electrical Lie algebra at `t = 1` and the Serre relations of type `A` at `t = 0`, which is the parameter of Remark 4.1 of the source.

> **Theorem (electrical braid relation for exponentials).** Let `A` be an algebra without additive torsion over a commutative ring `k`, `ε` a family with `SerreFamily t ε`, and each `ε i` equipped with divided powers. For neighbours `i, j` and any `a, b, c ∈ k` such that `S = a + c + t abc` has an inverse `S⁻¹` in `k`, `uᵢ(a) uⱼ(b) uᵢ(c) = uⱼ(bc S⁻¹) uᵢ(S) uⱼ(ab S⁻¹)`; far families commute.
> Lean: `ExpBraid.SerreFamily.braid`, `ExpBraid.SerreFamily.commute_exp`, from `ExpBraid.exp_braid` for one pair.

Nothing restricts `a`, `b`, `c` to be positive, and `ε i² = 0` is not assumed. The module docstring explains the method. The source checks the relation in `SL₂`, which is not available for a general `A`, so the library deforms instead: along the formal path `a(X) = 1 + (a − 1)X`, `c(X) = cX`, both sides satisfy the same first-order equation (`ExpBraid.core`) and agree at `X = 0`, so they agree in `A⟦X⟧`. Multiplying by a power of `S` turns both sides into polynomials in `X` (`ExpBraid.cleared_eq_zero`), which can then be evaluated at `X = 1`, where only `S` itself must be invertible.

## The square-zero case and the symplectic group

When both generators square to zero, the relation is a short expansion and torsion plays no role. This is the form in which Lam and Pylyavskyy's Remark 4.1 joins Lusztig's relation of total positivity (`t = 0`) to the electrical relation (`t = 1`).

> **Theorem (the deformed braid relation for square-zero pairs).** Let `A` be an algebra over a commutative ring `k`, and `e, f ∈ A` with `e² = f² = 0`, `efe = t e` and `fef = t f`. If `(a + c + t abc) S⁻¹ = 1`, then `(1 + ae)(1 + bf)(1 + ce) = (1 + bc S⁻¹ f)(1 + (a + c + t abc) e)(1 + ab S⁻¹ f)`.
> Lean: [`BraidFamily.electrical_braid_deformed`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalBraidFamily.lean).

The same module proves a second identity of the same shape, from Gorbounov and Talalaev [gorbounov-talalaev2019, Thm. 3.6]. The Ohm-law operator `φ(r)(x, y) = (rx + (1 + r)y, (1 − r)x − ry)`, acting on two coordinates of a triple over a commutative ring, solves the local Yang–Baxter equation `φ₁₂(x₁) φ₁₃(x₂) φ₂₃(x₃) = φ₂₃(x₃') φ₁₃(x₂') φ₁₂(x₁')` with `x₂' = x₁ + x₃ − x₁x₂x₃` a unit, `x₁' = x₁x₂/x₂'` and `x₃' = x₃x₂/x₂'` (`BraidFamily.ohm_local_yang_baxter`). The module docstring reads this as the same family at `t = −1`.

The symplectic group supplies square-zero generators directly. For an alternating form `ω` on a `k`-module `V` and a vector `x`, the transvection generator `v ↦ ω(x, v) x` squares to zero. Call a family `x₀, …, x_{m−1}` a path when `ω(xᵢ, xᵢ₊₁) = 1` and `ω(xᵢ, xⱼ) = 0` for `j > i + 1` (`ExpBraid.IsPath`). The signed generators `eᵢ = (−1)ⁱ ω(xᵢ, ·) xᵢ` then satisfy the relations of the electrical Lie algebra (`ExpBraid.serreFamily_gen`), their exponentials are `1 + a eᵢ` (`ExpBraid.expGen_eq`), and these preserve `ω` (`ExpBraid.expGen_isometry`).

> **Theorem (Theorem 4.1 in the symplectic group).** Over any commutative ring `k`, for an alternating form `ω` and a path `x`, the families `uᵢ(a) = 1 + a eᵢ` satisfy `uᵢ(a) uᵢ(b) = uᵢ(a + b)`, commute when `|i − j| > 1`, and satisfy the electrical braid relation for neighbours whenever `a + c + abc` has an inverse.
> Lean: [`ExpBraid.symplectic_theorem_4_1`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalSymplectic.lean).

Here `k` may have torsion, because the proof goes through the square-zero identity rather than through differentiation. The module also constructs the model case: `pathForm` on `k^m` is `ω(v, w) = Σᵢ (vᵢ wᵢ₊₁ − vᵢ₊₁ wᵢ)`, it is alternating (`pathForm_isAlt`), the standard basis is a path for it (`isPath_single`), and for even `m = 2n` only the zero vector pairs to zero with everything (`pathForm_nondegenerate`), so its isometry group is `Sp(2n, k)`, as the docstring says.

## One group on two spaces

Different paths give different matrix groups, and the module [`ElectricalRepresentation`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalRepresentation.lean) shows that they are one group. It needs the standard path and the coordinates `fromStd` from `ElectricalCells`, which the reading order places in Chapter 17, and a hypothesis on the source path: a vector `y` is a left end of `x` when `ω(y, x₀) = 1` and `ω(y, xᵢ) = 0` for `i > 0` (`Cells.IsLeftEnd`). Let `generated u` be the monoid generated by all `uᵢ(a)`; the docstring notes that it is a group, since `uᵢ(−a)` inverts `uᵢ(a)`.

> **Theorem (the electrical group acts on every space with a path).** Let `x` be a path for an alternating form on `V` with a left end `y`, and `x'` a path of the same length for an alternating form on `V'`, over a commutative ring. There is exactly one monoid homomorphism from the group generated by the `uᵢ(a)` on `V` to the operators on `V'` that sends each `uᵢ(a)` to the `uᵢ(a)` of `x'`.
> Lean: `Cells.exists_unique_hom`, from `Cells.snd_eq_of_fst_eq`.

The proof shows that the second operator of a pair is determined by the first: a product of the `uᵢ(a)` on `V` is matched with one on the extended standard path (`Cells.Matches`, `Cells.exists_matches`), the left end makes the vectors `y, x₀, …, x_{m−1}` linearly independent so the standard operator is determined, and every system of values `ω'(x'ᵢ, w)` occurs on the standard path (`Cells.exists_pathForm_eq`). The module docstring names the use: statements about products of the `uᵢ(a)` acting on boundary voltages and currents depend only on the product in the symplectic group.

## The braid parameters as one elimination

The parameter map `(a, b, c) ↦ (bc/S, S, ab/S)` looks arbitrary until it is read as a network. The module [`ElectricalBraidKennelly`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalBraidKennelly.lean) takes a star on four vertices, with centre `3` joined to port `1` by conductance `a⁻¹`, to port `2` by `c⁻¹` and to ground `0` by `b`, and eliminates the centre with the Schur-complement step `elim` of `NonabelianKron`, which the reading order places in Chapter 5.

> **Theorem (the braid parameters are a Kennelly elimination).** Over a commutative ring, let `a ai = 1`, `c ci = 1`, `(a + c + abc) Si = 1`, and let `dinv` invert the degree `ai + ci + b` of the centre. Then `dinv = ac Si`, and after eliminating the centre the conductance between the ports is `Si`, and the conductances from ports `1` and `2` to ground are `bc Si` and `ab Si`.
> Lean: `electrical_braid_params_eq_elim`.

So the two sides of the braid relation are a T-section and the Π-section it becomes after one star–mesh step, with series resistance `S = a + c + abc` [kennelly1899]. The inverse of the pivot is not assumed to have any particular form; the statement shows it is forced.

## The type B move and the Temperley–Lieb form

In type `B₂` the generators come with a scalar factor, and the relation among four of them is Proposition 5.7 of the source. The module [`ElectricalBraidTypeB`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalBraidTypeB.lean) states it for square-zero elements `n, f` with `nfn = τ n` and `fnf = τ f` (`TypeB.SquareZeroPair`), a function `χ` with `χ(x + y) = χ(x) χ(y)`, and `u(t) = χ(t)(1 + tn)`, `v(t) = 1 + tf`.

> **Theorem (the star-triangle move of type B).** Over any commutative ring, with `π₁ = t₁t₂ + (t₁ + t₃)t₄ + τ t₁t₂t₃t₄` and `π₂ = t₁²t₂ + (t₁ + t₃)²t₄ + τ t₁t₂t₃t₄(t₁ + t₃)` both units, `u(t₁) v(t₂) u(t₃) v(t₄) = v(t₂t₃²t₄/π₂) u(π₂/π₁) v(π₁²/π₂) u(t₁t₂t₃/π₁)`.
> Lean: `TypeB.typeB_move`, with `TypeB.gl2_relations` for the `B₂` model at `τ = 1`.

At `τ = 1`, `n = e − 1` for the type `B₂` generator acting on `R²` as in the model of `ElectricalLieRankTwo` (Chapter 14 in the reading order), which is what `gl2_relations` checks; the docstring records that `τ = 0` gives the relation of Berenstein and Zelevinsky.

The last two braid modules compare the relation with the Temperley–Lieb algebra. In [`GrobnerShirshov/ElectricalTL`](../quantum-observable-universe/lean/ElectricalNetworks/GrobnerShirshov/ElectricalTL.lean), a pair with `eᵢ² = d eᵢ`, `e₁e₂e₁ = e₁` and `e₂e₁e₂ = e₂` (`TLPair d`) is expanded in both orders, and with `D = a + c + dac + abc` a unit the two sides of the star–triangle relation differ only in the coefficient of `e₂`.

> **Theorem (the Temperley–Lieb residue).** For a `TLPair d e₁ e₂` and `D` a unit, `u₂(bc D⁻¹) u₁(D) u₂(ab D⁻¹) − u₁(a) u₂(b) u₁(c) = −(d abc (D − b) D⁻²) e₂`, where `D⁻¹` is `Ring.inverse D`. At `d = 0` the relation holds exactly whenever `a + c + abc` is a unit.
> Lean: `QOU.GrobnerShirshov.ElectricalTL.starTriangle_residue`, `…electrical_starTriangle`.

So for `d ≠ 0` the relation holds on the locus where `d abc (D − b)` vanishes, which the docstring discusses for `abc ≠ 0`. [`GrobnerShirshov/ElectricalTLNilpotent`](../quantum-observable-universe/lean/ElectricalNetworks/GrobnerShirshov/ElectricalTLNilpotent.lean) then shows that the two forms of the relation are one: a `TLPair 0` is exactly a square-zero pair with `efe = e` and `fef = f` (`tlPair_zero_iff`), negating both generators turns `TLPair d` into `TLPair (−d)` and `u_e(t)` into `u_{−e}(−t)` (`tlPair_neg`, `u_neg`), and the Temperley–Lieb relation at `d = 0` follows from `electrical_braid` of `NonabelianKron` (`electrical_starTriangle_of_braid`).

## Products over reduced words

The final module [`ElectricalWords`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalWords.lean) forgets where the families come from. It takes one-parameter families `uᵢ` in an arbitrary monoid, indexed by the adjacent transpositions `sᵢ` of `m + 1` letters, and assumes only `BraidRelations`: `uᵢ(0) = 1`, `uᵢ(a) uᵢ(b) = uᵢ(a + b)`, far families commute, and neighbours satisfy the electrical braid relation whenever `a + c + abc` has an inverse. Parameters lie in an ordered commutative ring in which every positive element is a unit.

For a reduced word `i₁ ⋯ i_ℓ` of a permutation `w`, defined inductively as a word along which the length goes up at every step (`Cells.IsReduced`, with `isReduced_iff` the usual description and `exists_isReduced` existence), the product `u_{i₁}(a₁) ⋯ u_{i_ℓ}(a_ℓ)` is `evalWord`. The set `E(w)` is built from `1` by multiplying on the left by `uᵢ(a)` with `a > 0`, each step lengthening `w` by one (`Cells.Cell`).

> **Theorem (cells are independent of the word and cover the nonnegative part).** Under `BraidRelations`, with positive parameters invertible: an element lies in `E(w)` if and only if it is a product with positive parameters over a given reduced word of `w`; and an element lies in the monoid generated by the `uᵢ(a)` with `a ≥ 0` if and only if it lies in some `E(w)`.
> Lean: `Cells.mem_cell_iff`, `Cells.exists_cell`.

The proof is the exchange argument `Cells.Cell.exchange`: if `w` has a descent at `j`, every element of `E(w)` factors as `uⱼ(a) g` with `a > 0` and `g ∈ E(sⱼ w)`. The docstring notes that Matsumoto's theorem is not used. The permutation side, adjacent transpositions, ascents, the braid relation among the `sᵢ` (`adj_braid`) and the inversion count, is proved in the same module. The module docstring cites [lam-pylyavskyy2015, Proposition 4.2] for these statements.

## The modules of this chapter

[`ElectricalExpBraid`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalExpBraid.lean) builds divided-power exponentials and proves the three relations of Theorem 4.1 and Remark 4.1 for any algebra without additive torsion. [`ElectricalBraidFamily`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalBraidFamily.lean) proves the square-zero form over any commutative ring and the local Yang–Baxter equation for the Ohm-law operator. [`ElectricalSymplectic`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalSymplectic.lean) realises the generators as transvections and proves Theorem 4.1 in the isometry group of an alternating form, and [`ElectricalRepresentation`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalRepresentation.lean) shows that the groups of two paths are one when the first has a left end. [`ElectricalBraidKennelly`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalBraidKennelly.lean) identifies the braid parameters with one Kron elimination, [`ElectricalBraidTypeB`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalBraidTypeB.lean) proves the type `B` move, and the two `GrobnerShirshov` modules compare the relation with the Temperley–Lieb algebra. [`ElectricalWords`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalWords.lean) derives the cell decomposition of the nonnegative part from the relations alone, which is what Chapter 16 uses when the families act on response matrices.
