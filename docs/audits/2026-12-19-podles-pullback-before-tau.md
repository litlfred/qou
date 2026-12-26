# Pulling the Podleś q-sphere back before τ

Owner, 2026-12-18 16:35:30Z (card tap, verbatim option): *"Yes, and research the q-sphere
pullback"*. Lead 9 of the 2026-12-19 derivation-gap ranking
(`/mnt/project-files/derivation-gap-ranking-2026-12-19/ranking.md`), dispatched 2026-12-19 on the
owner's *"Dispatch siblings on each lead"*.

**Status: research note plus two T0 Lean files; no content block, no number changes.** The owner
chose route A then B on a card (2026-12-19 13:12Z, *"A then B (characters, then internal end)"*).

## 0. Question

The 2026-12-18 ruling puts the coordinate coalgebra of `G = Aut(τ)` before τ, as the image of the
matrix-coefficient map `coeff : L_V → A` out of the internal coend `L = ∫^X X ⊗ ᘁX`
(`QOU/PreTranscription/T0FrameMatrixCoefficients.lean`: `coeff_dinatural`, `coeff_frt`,
`coeff_comul`, `coeffP_tensor`). After τ, `L_V` becomes `O_q(SU(2))`. The Podleś spheres
`S²_{q,c}` are quotient spaces of `O_q(SU(2))`. Which part of that structure exists before τ?

## 1. Literature (read first)

* **Podleś 1987** (`podles1987`), *Quantum spheres*: the one-parameter family `S²_{q,c}`,
  `c ∈ [0, ∞]`, of quantum homogeneous spaces of `SU_q(2)`; `c = 0` is the standard sphere
  (quotient by the diagonal `U(1)`), `c > 0` are not quotients by a quantum subgroup.
* **Noumi–Mimachi; Dijkhuizen–Koornwinder; Koornwinder 1993** (`koornwinder1993`): each
  `S²_{q,c}` is the algebra of invariants of a *twisted primitive* element (a coideal, not a
  Hopf subalgebra) of `U_q(sl₂)`; the zonal spherical functions are Askey–Wilson polynomials.
  Koelink–Stokman 2003 (`koelink-stokman-2003`) for the full family.
* **Kolb–Stokman, arXiv:0812.4459**, *Reflection equation algebras, coideal subalgebras and their
  centres*: a character of the reflection equation algebra (Majid's transmuted, or covariantized,
  coordinate algebra) defines a coideal subalgebra. This generalises Noumi's construction and is
  exactly the mechanism that produces the Podleś family: a solution `K ∈ End(τV)` of the
  reflection equation gives the coideal.
* **Kolb 2014** (`kolb2014`) and **Balagović–Kolb 2015** (`balagovic-kolb-2015`): quantum
  symmetric pairs and the universal K-matrix. **Kolb, arXiv:1705.04238**, *Braided module
  categories via quantum symmetric pairs*: the representations of a quantum symmetric pair coideal
  form a braided module category over `Rep U_q(g)`; the K-matrix is the module-category braiding.
* **Ostrik, math/0111139**, and **EGNO 2015** (`etingof-gelaki-nikshych-ostrik2015-tensor-categories`)
  ch. 7: a module category `M` over `C` and an object `m` give the internal endomorphism algebra
  `End_M(m)`, an algebra in `C` (or `Ind C`). Classical example: `O(G/K)` is the internal end of the
  trivial object of `Rep K` as a `Rep G`-module category.
* **Ben-Zvi–Brochier–Jordan 2018** (`ben-zvi-brochier-jordan2018-integrating`): braided module
  categories correspond to modules over the reflection equation algebra; already ruled on
  2026-12-10 (remark `rem:internal-coend-reflection-equation-algebra`).
* **Majid 1995** (`majid1995`), ch. 10: transmutation; the braided product on `L` used in
  `coeffP_tensor`.

The library holds no ingested copy of Podleś 1987 (bibliography entry only). The 2026-12-14 audit
`2026-12-14-algebraic-podles.md` is a different question (Hopf quotients of `O_q(SL₂)` for the fusion
rule) and does not overlap. The 2026-12-07 audit `2026-12-07-podles-bring-galois-connection.md`
treats the standard sphere `c = 0` as a Hopf–Galois quotient after τ.

## 2. Structural finding

**(a) A character of `L` before τ sees only central data.** A morphism `L → 𝟙` in `C` is, by the
coend's universal property, a dinatural family `χ_X : X ⊗ ᘁX → 𝟙`. Taking mates through the
coevaluation, `θ_X = (ρ⁻¹ ≫ X ◁ η ≫ α⁻¹ ≫ χ_X ▷ X ≫ λ) : X → X`, dinaturality of `χ` is
naturality of `θ`. So pre-τ characters of `L` are natural endomorphisms of the identity functor on
the dualizable objects. On `Rep U_q(sl₂)` that is one scalar per simple object: the centre. Under
τ these give only central (bi-invariant) points, never a non-trivial coideal.

**(b) Hence the Podleś parameter `c` is post-τ as a character.** The Podleś K-matrix for `c > 0`
is an element of `End(τV)` that does not commute with the braiding on `V ⊗ V`; it is not a
morphism of `C`. A character that produces it exists only after τ (Kolb–Stokman).

**(c) What does pull back: a module category.** Before τ, the datum that carries `c` is a
`C`-module category `M_c` with an object `m` (Kolb 1705.04238: the coideal's representations, with
the K-matrix as module braiding). The q-sphere is the internal endomorphism algebra
`S_c = End_{M_c}(m)`, an algebra in `Ind C`, and τ carries it to `S²_{q,c}` inside `τ(A)`. The
2026-12-18 map `coeff : L_V → A` composes with the canonical coaction of `L` on `End_M(m)`; that is
the pre-τ form of "`S²_{q,c}` is a right `O_q(SU(2))`-comodule algebra".

This is a scope-(a) statement for the character route (it holds for characters natural in every
morphism of `C`); it does not exclude a pre-τ Podleś sphere, it says where it lives.

## 3. Lean targets

| Route | Statement | Stage |
|---|---|---|
| A | `charOfCoend_natural`: a dinatural family `X ⊗ ᘁX → 𝟙` on objects with left duals gives a natural transformation `𝟭 → 𝟭` on them, and back (mates), in a monoidal category with no ring | T0 (category only) |
| B | internal end: for a left `C`-action on `M` with internal Hom, `End_M(m)` is a monoid object and carries an `L`-coaction compatible with `coeff` | T0, but needs a module-category action structure the pinned Mathlib may not have |
| C | the `U_q(sl₂)` check after τ: the Podleś K-matrix solves the reflection equation and is not a C-morphism | T2/T3, post-τ, Volume I Models only |

**Done (2026-12-19):** route A is `QOU/PreTranscription/T0CoendCharacterCentral.lean` (`toEnd`, `ofEnd`,
`toEnd_ofEnd`, `ofEnd_toEnd`, `toEnd_natural`, `ofEnd_dinatural`). The monoid half of route B is
`QOU/PreTranscription/T0InternalEndMonoid.lean` (`InternalEnd`, `mul`, `one`, `one_mul`, `mul_one`,
`mul_assoc`, over Mathlib's `MonoidalLeftAction`). Both are stage T0, `lean`-direct exit 0,
sorry-free.

The coaction step of route B is `QOU/PreTranscription/T0CoendCoaction.lean`. A dinatural family
`ι_X : X ⊗ ᘁX ⟶ L` gives each left-dualisable `X` a coaction
`δ_X = ρ⁻¹ ≫ (X ◁ η) ≫ α⁻¹ ≫ (ι_X ▷ X) : X ⟶ L ⊗ X`. `coact_natural` proves that dinaturality of
`ι` makes `δ` natural, and `coact_counit` proves the counit law: if `ε_L` restricts along `ι_X` to
the evaluation, then `δ_X` followed by `ε_L` is the identity. The counit proof reuses route A's
`toEnd_ofEnd`. Stage T0, `lean`-direct exit 0, sorry-free; axioms `propext`, `Classical.choice`,
`Quot.sound` only.

`coact_coassoc` (same file) proves coassociativity: if `Δ : L ⟶ L ⊗ L` restricts along `ι_X`
to the defining formula of the coend comultiplication (insert a unit between `X` and `ᘁX`, then
apply `ι_X ⊗ ι_X`), then `δ_X ≫ (Δ ▷ X) ≫ α = δ_X ≫ (L ◁ δ_X)`. The hypothesis is that formula on
the one component `X`; it does not assume `L` is a coend or that `Δ` is coassociative. Both sides
are the same string diagram with the caps inserted in a different order, so the proof routes both
through `η ⊗ η` and `ι ⊗ ι`. Stage T0, `lean`-direct exit 0, sorry-free.

`QOU/PreTranscription/T0CoendCoactionCoeff.lean` ties the coaction to the 2026-12-18
matrix-coefficient map. For left-dualisable `X`, `coact` and `coeff` are inverse bijections
between maps `X ⊗ ᘁX ⟶ A` and coaction components `X ⟶ A ⊗ X` (`coeff_coact`, `coact_coeff`;
each is one zigzag identity of the pairing `(ᘁX, X)`), and `coeff` is natural in `A`. So pushing
the universal coaction forward along any `φ : L ⟶ A` gives the coaction whose matrix coefficient
is `ι ≫ φ` (`coeff_coact_comp`). Stage T0, `lean`-direct exit 0, sorry-free; axioms `propext`,
`Classical.choice`, `Quot.sound` only.

The tensor-product form (`δ_{X⊗Y}` through `δ_X ⊗ δ_Y` and the braided product of `L`), which
needs a braiding, is §3a. The same form on `End_M(m)` is §3b.

### 3a. Preregistered 2026-12-19 16:35Z, before any proof: the tensor-product form

Literature: this is the statement that the coend `L` coacts monoidally, with the braided
(transmuted) product on `L`, from Majid, *Foundations of Quantum Group Theory* (1995), §9.4
\cite{majid1995}, and Lyubashenko (1995) \cite{lyubashenko1995}. There the product of `L` is
defined componentwise and the coaction on `X ⊗ Y` is the braided product of the two coactions.
The braiding requirement is corpus-derived, as for the antipode package (bean `qou-k4zx`):
`QuantumUniverse` already carries a braiding.

Setting: `[BraidedCategory C]`, left-dualisable `X`, `Y`, components `ι_X`, `ι_Y`, and a component
`ι₂ : (X ⊗ Y) ⊗ (ᘁY ⊗ ᘁX) ⟶ L` for `X ⊗ Y` with dual `ᘁY ⊗ ᘁX`. Write `coact₂ ι₂` for the
coaction built from `ι₂` and the unit `𝟙 ⟶ (ᘁY ⊗ ᘁX) ⊗ (X ⊗ Y)` that nests `η_X` inside `η_Y`.

* **Hypothesis (one component, nothing else):** `μ : L ⊗ L ⟶ L` satisfies
  `(ι_X ⊗ ι_Y) ≫ μ = (X ◁ β_{ᘁX, Y⊗ᘁY}) ≫ ι₂` up to associators. This is the componentwise
  definition of the braided product. It does not assume `μ` is associative or that `L` is a coend.
* **Claim:** `coact₂ ι₂ = (δ_X ⊗ δ_Y) ≫ (L ◁ β_{X,L} ▷ Y) ≫ (μ ▷ (X ⊗ Y))` up to associators.
* **Prediction:** provable sorry-free with `β.hom` in both places, from naturality of the braiding,
  the hexagon `β_{ᘁX ⊗ X, -}` and `β_{𝟙,-} = unitors`, so the cap `η_X` slides through `Y ⊗ ᘁY`.
* **If it fails:** record which step fails. If it holds only with `β⁻¹` in one place, report that
  as the convention the corpus must use, and do not change the hypothesis to make it pass without
  saying so.

Not covered: the same statement for `End_M(m)` under a module-category action, which needs the
action to be braided-compatible.

**Result (2026-12-19, after the preregistration was pushed in b7c92cab60).** The prediction holds
as stated: `coact₂_eq` in `QOU/PreTranscription/T0CoendCoactionBraided.lean`, with `β.hom` in both
the hypothesis and the claim, no change to either. The proof follows the preregistered route:
naturality of `β_{X,-}` moves `ι_Y` past the braiding, the hypothesis replaces `(ι_X ⊗ ι_Y) ≫ μ`,
the hexagon merges the two braidings into `β_{ᘁX ⊗ X, Y ⊗ ᘁY}`, naturality in the first argument
slides `η_X` through, and `β_{𝟙,-}` is the unitors. Stage T0, `lean`-direct exit 0, sorry-free;
axioms `propext`, `Classical.choice`, `Quot.sound` only. Still not covered: the `End_M(m)` form,
which needs a braided-compatible module action.

### 3b. Preregistered 2026-12-19 16:50Z, before any proof: the internal end is an `L`-comodule monoid

Literature: Majid (1995) §9.4 \cite{majid1995}. Every algebra in a braided category is a comodule
algebra over the coend, with the braided product on `L` (transmutation).

Setting: `[BraidedCategory C]`, a left `C`-action on `D`, `I : InternalEnd m` with `I.E`
left-dualisable, and coend data: components `ι_E`, `ι₀` on `𝟙`, `ι₂` on `E ⊗ E`, plus `μ` with the
§3a hypothesis. The dinaturality hypotheses are stated with Mathlib's adjoint mate `ᘁf`, along
`I.mul` and `I.one`. For `E ⊗ E` the dual is `ᘁE ⊗ ᘁE`, through a pairing built here from `unit₂`
and its counit; its two zigzag identities are proved, not assumed.

* **Claim (product):** `I.mul ≫ δ_E = ((δ_E ⊗ δ_E) ≫ (L ◁ β_{E,L} ▷ E) ≫ (μ ▷ (E ⊗ E))) ≫ (L ◁ I.mul)`,
  up to associators.
* **Claim (unit):** `I.one ≫ δ_E = δ_𝟙 ≫ (L ◁ I.one)`, where `δ_𝟙` is the coaction of `𝟙` built from `ι₀`.
* **Prediction:** both follow from `coact_natural` plus §3a. Two points the prediction makes explicit:
  1. The action plays no role beyond producing `I.mul` and `I.one`.
  2. No compatibility between the action and the braiding is needed.

  The comodule-algebra property belongs to any monoid object of `C`. It is not a property of the
  module category.
* **If it fails:** record the failing step. If a compatibility condition on the action turns out
  to be needed after all, state it, and do not add it silently.

**Result (2026-12-19, after the preregistration was pushed in 58b86df86c).** The prediction holds:
`mul_coact` and `one_coact` in `QOU/PreTranscription/T0InternalEndComodule.lean`, with the claims
and hypotheses as preregistered. The action appears only through `I.mul` and `I.one`, and no
compatibility between the action and the braiding was used; `one_coact` does not use the braiding
at all. The pairing `(ᘁE ⊗ ᘁE, E ⊗ E)` is `tensorExactPairing`, whose two zigzags
(`unit₂_zigzag_right`, `unit₂_zigzag_left`) are proved. With it the Mathlib `coact` of `E ⊗ E` is
`coact₂` by `rfl`, so `mul_coact` is `coact_natural` followed by §3a. `coact_unit` writes the
coaction of `𝟙` as the unit `λ⁻¹ ≫ ι₀` of `L` followed by `ρ⁻¹`. Stage T0, `lean`-direct exit 0,
sorry-free; axioms `propext`, `Classical.choice`, `Quot.sound` only.

With this, route B of lead 9 is formalised at T0: the internal end is a monoid (§3) and an
`L`-comodule monoid. What stays after `τ` is the identification of `E` with `S²_{q,c}`.

### 3c. Preregistered 2026-12-19 17:05Z, before any proof: identifying `E` with `S²_{q,c}` after τ

**Literature (read first).**

* **De Commer–Yamashita I, arXiv:1211.6552** (abstract checked 2026-12-19). For a compact quantum
  group `G`, quantum homogeneous spaces up to equivariant Morita equivalence correspond one-to-one
  to indecomposable module C*-categories over `Rep G`. The algebra is recovered from the module
  category and a generating object.
* **De Commer–Yamashita II, arXiv:1212.3413** (abstract checked 2026-12-19). For `SU_q(2)`, the
  quantum homogeneous spaces are classified by weighted oriented graphs. For `|q|` close to 1, all
  of them are realised by coideals. The Podleś spheres are among these.
* **Ostrik, math/0111139**, and **EGNO 2015**, ch. 7 (`etingof-gelaki-nikshych-ostrik2015-tensor-categories`).
  These give the algebraic form. For a module category `M` and an object `m`, `M` is equivalent to
  the category of right `End_M(m)`-modules in `C` when `m` generates. In the other direction, for a
  monoid `B` in `C`, the internal end of `B` in `Mod_C(B)` is `B` itself. That second fact is the
  free-module adjunction `Hom_{Mod B}(X ⊗ B, B) ≅ Hom_C(X, B)`.
* **Takeuchi (relative Hopf modules) and Müller–Schneider (Israel J. Math. 111, 1999)**, *Quantum
  homogeneous spaces with faithfully flat module structures*. For a coideal subalgebra `B ⊂ H` over
  which `H` is faithfully flat, `B`-modules in `H`-comodules are equivalent to comodules over the
  quotient coalgebra. Müller–Schneider show that the Podleś spheres satisfy this. This is cited from
  the journal record only: the paper is not on arXiv and is not in the library.
* **Kolb, arXiv:1705.04238** (§1 above). This describes the same module category from the K-matrix
  side.

**What the identification is.** After τ, `C = Comod O_q(SL₂)` at generic `q`. Let
`B_c = O(S²_{q,c}) ⊂ O_q(SL₂)` be the Podleś coideal subalgebra. It is a left `O_q(SL₂)`-comodule
algebra, so it is a monoid in `C`. Take `M_c = Mod_C(B_c)`, with `C` acting by `X ⊙ N = X ⊗ N`,
and take `m = B_c`.

**Predictions.**

* **P1 (T0, category only).** For any monoid `B` in a monoidal category `C`, the free module `B`
  has internal end `B` in `Mod_C(B)`. The universal action map is the multiplication. Then the
  monoid structure from §3 (`mul`, `one`) is that of `B`. Expected: holds as stated.
* **P2 (T0, braided).** Under P1, the `L`-coaction of §3b on `E` is the canonical coaction of `L` on
  `B` as an object of `C`. This follows from `coact_natural` applied to the identification.
  Expected: holds, with no further hypothesis.
* **P3 (after τ, literature plus a finite check).** With `B = B_c`, `E ≅ O(S²_{q,c})` as an
  `O_q(SL₂)`-comodule algebra, for every `c`. Hence `Hom_{M_c}(V_k ⊙ m, m) = Hom_C(V_k, B_c)` has
  dimension 1 for even `k` and 0 for odd `k`. This is Podleś's decomposition of `S²_{q,c}` into the
  spin-`n` subcomodules, each appearing once. Falsifier: any `k` with a different dimension, or
  any `c > 0` at which `M_c` is decomposable.
* **P4 (after τ, not a theorem here).** Kolb's K-matrix module category for `c` is equivalent to
  `M_c`. This needs the Takeuchi equivalence and Müller–Schneider's flatness, so it is cited, not
  proved.

**Honest scope.** P1 and P2 are nearly formal once `B` is given. All of the `c`-dependence enters
through `B_c`, and `B_c` is defined from `τ(V)`. This matches §2(b): the Podleś parameter is post-τ.
What the pull-back adds is that the coaction, the monoid structure and the comodule-algebra
compatibility are all T0 facts about any such `B`. Only the choice of `B` needs τ.

**Lean plan.** P1 and P2 in Lean, if the pinned Mathlib's module-object API (`Mod_`) gives right
modules with a left `C`-action at reasonable cost. Building a `MonoidalLeftAction` on `Mod_C(B)`
needs the pentagon and unit coherence fields. If the cost is too high, record P1 as the cited
EGNO/Ostrik fact and report that. P3's dimension count is a finite symbolic check, done in exact
arithmetic over `ℚ(q, c)` if done at all. P4 stays a citation.

**Result (2026-12-19, after the preregistration).**

* **P1 held as stated.** See [`QOU/PreTranscription/T0FreeModuleInternalEnd.lean`](../../folio/quantum-observable-universe/lean/QOU/PreTranscription/T0FreeModuleInternalEnd.lean). This proves the universal property directly instead of building a `MonoidalLeftAction` on `Mod_C(B)`. That coherence boilerplate would add nothing mathematical.
  * Maps `c ⟶ B` and right `B`-linear maps `c ⊗ B ⟶ B` are inverse bijections (`freeLift_freeAct`, `freeAct_freeLift`, `freeAct_isRightLinear`, `eq_freeLift`).
  * The multiplication and unit that the internal end induces are `μ` and `η` (`freeLift_mul`, `freeLift_one`).
  * Stage T0, `lean`-direct exit 0, sorry-free; axioms `propext`, `Classical.choice`, `Quot.sound` at most.
* **P2 is immediate once `E = B`.** The coaction on `E` is `coact` on the same object, so there is nothing further to prove.
* **P3 is confirmed from the literature, not computed here.** Podleś (1987) decomposes `S²_{q,c}` as a comodule into the spin-`n` pieces `V_{2n}`, each once. That gives dimension 1 for even `k` and 0 for odd `k`. No exact finite check was run.
* **P4 stays a citation.** It rests on Takeuchi, Müller–Schneider and Kolb.

So the identification after τ is: `E` is `B_c` for the free module `B_c` in `Mod_C(B_c)`. Only the choice of `B_c` needs τ.

### 3d. Preregistered 2026-12-19 17:20Z, before any computation: each integer spin once in `O(S²_{q,c})`

**Literature (read first).**

* **Podleś 1987** (`podles1987`), Eq. (7a). The algebra is presented this way in
  Dąbrowski–D'Andrea–Landi–Wagner, *Dirac operators on all Podleś quantum spheres*,
  arXiv:math/0606480, §2. I read the source on 2026-12-19.
  * The generators are `A`, `B` and `B*`.
  * The relations are `AB = q⁻²BA`, `AB* = q²B*A`, `B*B = A − A² + c` and
    `BB* = q²A − q⁴A² + c`.
  * In the same paper, `U_q(su₂)` acts on `x₋₁, x₀, x₁` as on the spin-1 basis `v¹₋₁, v¹₀, v¹₁`.
    Here `A` is affine in `x₀`, `B ∝ x₋₁` and `B* ∝ x₁`.
  * So `K` has weight 0 on `A`, weight −1 on `B` and weight +1 on `B*`, and `span{1, A, B, B*}` is
    `V₀ ⊕ V₁`.
* **Bergman 1978**, *The diamond lemma for ring theory*. If every overlap ambiguity of a reduction
  system resolves, then the irreducible words form a basis.

**Route (ring-first).** Write `p = q²`. Orient the relations as
`BA → p·AB`, `AB* → p·B*A`, `B*B → A − A² + c` and `BB* → p·A − p²·A² + c`. Every coefficient is
in `ℤ[p, c]`, with no inverses and no fractions. Order words by length, then lexicographically
with `B* < A < B`. Each rule then lowers its word, and the irreducible words are `B*ᵏAⁱ` and `AⁱBʲ`.

**Predictions.**

* **P5 (exact, over `ℤ[p, c]`).** The five overlap ambiguities `BAB*`, `AB*B`, `B*BA`, `B*BB*` and
  `BB*B` all resolve. So `{B*ᵏAⁱ, AⁱBʲ}` is a basis, for every `p` and `c`.
* **P6 (counting).** Let `F_n` be the span of products of at most `n` generators. It is a
  `U_q`-submodule, because the action makes the algebra a module algebra and the generators span
  `V₀ ⊕ V₁`. Its basis words with `K`-weight `m` number `n − |m| + 1` for `|m| ≤ n`. That is the
  character of `V₀ ⊕ V₁ ⊕ … ⊕ V_n`.
* **P3 (follows from P5 and P6).** At `q` not a root of unity, the category is semisimple and a
  finite-dimensional type-1 module is determined by its character (cited, not proved here). So
  `F_n/F_{n−1} ≅ V_n`, and `O(S²_{q,c}) ≅ ⊕_{l≥0} V_l` with each integer spin once.
  * In §3c's highest-weight labelling this reads `V_{2l}`: even highest weight, multiplicity one.
  * Falsifier: an overlap that does not resolve, or a weight count that differs.

**Result of the preregistered run: P5 FALSIFIED as oriented.** The probe is
[`computations/podles/podles_pbw_multiplicity_probe.py`](../../computations/podles/podles_pbw_multiplicity_probe.py).

* Three of the five overlaps resolve: `BAB*`, `B*BB*` and `BB*B`.
* `AB*B` and `B*BA` do not. Both leave the same nonzero difference:
  `p·B*AB − c·A + A³ − A² = 0` in the algebra. The word `B*AB` contains none of the four
  left-hand sides, so it is irreducible.
* P6 then fails from degree 3 on: 17 irreducible words against the 16 predicted.

This is a defect in the chosen reduction system, not in the algebra. With `A` in the middle of the
order, the two q-commutations push `A` in opposite directions, so `B*AB` is never rewritten. The
algebra itself is unaffected.

**Scope (a).** This orientation, with these four rules, is not a complete rewriting system over
`ℤ[p, c]`. That does not exclude a complete system over `ℤ[p, c]`. For example, the missing
relation can be oriented as `A³ → A² − c·A + p·B*AB`, which has no inverse, but it gives a different
basis.

**P5′, preregistered 2026-12-19 17:30Z, before the rerun.**

* Put `A` first: the normal words are `AⁱBʲ` and `AⁱB*ᵏ`.
* Orient `BA → p·AB`, `B*A → p⁻¹·AB*`, `B*B → A − A² + c` and `BB* → p·A − p²·A² + c`, over the
  Laurent ring `ℤ[p, p⁻¹, c]`. A Laurent ring is still a ring, with no fractions, as for `ℤ[q, q⁻¹]`
  elsewhere in the corpus.
* Order words by length, then lexicographically with `A < B < B*`.
* The overlaps are `BB*A`, `B*BA`, `BB*B` and `B*BB*`. All four are predicted to resolve, and P6's
  counts `n − |m| + 1` to hold.

**Result of the P5′ run: P5′ and P6 hold.** Run on 2026-12-19 with the same probe. It records
P5 as the negative above, then runs P5′.

* All four overlaps resolve over `ℤ[p, p⁻¹, c]`: `B*BA`, `B*BB*`, `BB*A` and `BB*B`.
* The order (length, then `A < B < B*`) is compatible with multiplication and has the descending
  chain condition. By Bergman's diamond lemma, `{AⁱBʲ, AⁱB*ᵏ}` is therefore a basis for every
  `p` and `c`.
* P6 holds for every `n`, not only for the degrees ≤ 6 that the probe lists:
  * `AⁱBʲ` has weight `−j` and `AⁱB*ᵏ` has weight `+k`;
  * in degree ≤ `n`, weight `m` is carried by `n − |m| + 1` words, the values `i = 0, …, n − |m|`;
  * this is the character of `V₀ ⊕ … ⊕ V_n`.
* With the cited facts (semisimplicity at generic `q`, and a module determined by its character),
  `O(S²_{q,c}) ≅ ⊕_{l≥0} V_l`, each integer spin once. That is P3, now derived rather than quoted.
  It is independent of `c`.

The ring-first point stands with one qualification. A basis over a ring without `p⁻¹` was not
obtained in the A-first form. The A-middle form needs the extra rule `A³ → …`, which was not
pursued. Lean was not used for the weight count: the count is the two-line argument above, and a
Lean statement of it would add nothing beyond `Finset` arithmetic.

**Scope.** This is the algebra side. The step "character determines the module" is cited, as is
semisimplicity at generic `q`. P5 is checked by exact symbolic computation over `ℤ[p, c]`. The
weight count in P6 is elementary, and is put in Lean if that is cheap.

### 3e. P4, Kolb's category against `Mod_C(B_c)`: assessment, 2026-12-19

**Literature.** Kolb, arXiv:1705.04238; I read the abstract on 2026-12-19. The category of all
finite-dimensional representations of a quantum symmetric pair coideal `B_{c,s}` is a braided
module category over an **equivariantization** of `O_int`. It is not a module category over
`O_int` itself.

**Finding: P4 as worded in §3c is not supported by that source.** Two mismatches separate the
categories.

1. **The acting category.** Kolb's category is acted on by an equivariantization of `C`. `M_c` is
   acted on by `C`. A comparison has to restrict Kolb's action along `C → C^G`, or extend `M_c`.
2. **The objects.** Kolb takes all finite-dimensional `B_{c,s}`-modules. The relative Hopf modules
   in `Mod_C(B_c)` correspond, through Takeuchi's equivalence and Müller–Schneider's flatness, to
   comodules over the quotient coalgebra `O_q(SL₂)/B_c⁺O_q(SL₂)`. Under the Hopf pairing these are
   the integrable modules of the coideal. So at most a full subcategory of Kolb's category is
   expected to match.

**Tractability.** Neither step is a T0 or a short Lean statement.

* Step 1 needs equivariantization.
* Step 2 needs Takeuchi's equivalence, faithful flatness, and the nondegeneracy of the pairing
  between `U_q` and `O_q`. All three are post-τ and analytic-algebraic. None is in the pinned
  Mathlib.

The honest restatement of P4 is a conjecture: "the integrable part of Kolb's category, restricted
along `C → C^G`, is equivalent to `Mod_C(B_c)` as a `C`-module category." It is not attempted here.
Nothing else in §3 depends on it. The identification `E = B_c` (§3c) and the multiplicity count
(§3d) use only `Mod_C(B_c)`.

Route A is small and closes (a)–(b) formally. Route B is the positive pull-back and is larger.
Route C stays after τ and belongs with the Podleś block in Models (2026-12-18 placement).

## 4. Open

* Route B: the pinned Mathlib has `Mathlib/CategoryTheory/Monoidal/Action/Basic.lean` (`MonoidalLeftAction`), so the action structure exists. Its olean is not on the cache branch; build it with `lean -o` (9 s).
* Whether the jet-rigid hypothesis (duals only for `V` and the truncations) changes (a): it does
  not, since `End_C(V)` is still scalars, but this should be stated on the restricted objects.
