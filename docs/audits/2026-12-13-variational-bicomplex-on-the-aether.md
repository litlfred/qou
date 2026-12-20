# The variational bicomplex on the aether, at finite order

Thread: *Solve global inverse problem on aether filtrations* (owner request
2026-12-13: apply Giachetta–Mangiarotti–Sardanashvily, arXiv math/0006074, with
the corpus's filtrations and categorical Lagrangian, at finite jet order; do as
much as possible braided-monoidally; use the QOU axioms for the lemmas; say what
gaps it closes and whether it improves the duality infrastructure).

No measured value enters anything below. Every claim is labelled **Lean**
(sorry-free, compiled), **cited** (a published theorem, with the reference), or
**open**.

## 1. Literature first

| Source | What it gives | Held? |
|---|---|---|
| Giachetta, Mangiarotti, Sardanashvily, *Cohomology of the variational bicomplex on the infinite order jet space*, arXiv math/0006074 (2000) | Thm 18: `d_H`- and `δ`-cohomology of finite-order forms equals that of locally-finite-order forms; Thm 20: `δL = 0 ⇔ L = h₀φ + d_H ξ`, `φ` closed `n`-form on `Y`; Thm 21: Helmholtz `δE = 0 ⇔ E = δL + τ(φ)`, `φ` closed `(n+1)`-form on `Y`. Method: algebraic Poincaré lemma on contractible charts (Lemma 2), fine sheaves (Lemma 3), abstract de Rham theorem, then *finite exactness* (bounded homotopy order) glued by Mayer–Vietoris | uploaded (project files) |
| Anderson, *Introduction to the variational bicomplex*, Contemp. Math. 132 (1992) | The bicomplex, homotopy operators, the algebraic Poincaré lemma | uploaded |
| Barnich, Brandt, Henneaux, hep-th/0002245 | Local BRST cohomology; the algebraic Poincaré lemma with constants (`H^n(d_H)` = functionals) used for operator counting | uploaded |
| Connes (1985); Cuntz–Quillen (1995) | The universal differential calculus `Ωⁿ ≅ A ⊗ Āⁿ` of a unital algebra is contractible when the unit splits | standard |
| Chevalley–Eilenberg (1948) | `H*_dR(G) ≅ H*(𝔤)` for compact connected `G`; `H¹(𝔤) = (𝔤/[𝔤,𝔤])*` | standard |
| Woronowicz (1989), Beggs–Majid (2020) | First-order calculi on Hopf algebras are quotients `Λ¹ = A⁺/I` of the universal one | in references |

Corpus check: no block, audit or bean treats the variational bicomplex, the
inverse problem or the Helmholtz condition. Related corpus pieces: the
[jet object](../../folio/quantum-observable-universe/quantum-universes/categorical-jet.md)
`J¹(A) = (A⊗A)/I²`; the
[Dirac-operator origin remark](../../folio/quantum-observable-universe/quantum-observable-universes/dirac-operator-origin-remark.md)
(connection = first-order jet of the frame coaction; `π_H`, `π_V` splitting;
Woronowicz calculi); the filtration by truncation depth `N` of the counting
ring `R_N` (the
[filtered dynamical slice](../../folio/quantum-observable-universe/quantum-observable-universes/filtered-dynamical-slice.md)),
with `R_1 = R_0[ε]/ε²` the first-jet ring; and the gap bean `qou-h0ou` (the
action `HasAction` takes a scalar, so there is no field space to vary).

## 2. Dictionary: GMS on the aether

| GMS | QOU | Status |
|---|---|---|
| fibre bundle `Y → X`, `n = dim X` | the aether `A` with frame coaction; one base direction, the braid time of the temporal-braiding axiom, so `n = 1` | reading |
| jet order `r`, `J^r Y` | truncation depth `N` of `R_N`, and the `I`-adic jets `(A⊗A)/I^{r+1}`; the Peter–Weyl truncations `A_{≤J}` | reading |
| `d = d_H + d_V` | `d_q = T_q ∘ d`, `T_q = q⁻¹π_H + π_V` (Dirac origin remark) | corpus |
| contractible chart, algebraic Poincaré lemma | the counit splits `A ≅ 𝟙 ⊕ A⁺` globally | **Lean** (§3) |
| obstruction `H^n(Y)` to "variationally trivial ⇒ total derivative" | for `n = 1`, invariant part = `H¹(𝔤)` | **Lean** at the Lie point (§4) |
| obstruction `H^{n+1}(Y)` to Helmholtz ⇒ Lagrangian | for `n = 1`, `H²` | **open** (§5) |
| Lagrangian `L ∈ Q^{0,n}` | categorical Lagrangian `𝓛_q = 𝒟² + ψ*⊗𝒟ψ ∈ End(A)` | not yet a horizontal density; §6 |

## 3. Result A (Lean): the aether's universal calculus is globally contractible at finite order

File: `lean/QOU/VariationalBicomplex/UniversalCalculusContraction.lean`.

In any preadditive monoidal category (braiding never used), let `A` carry a
unit `η`, counit `ε` with `ε∘η = id`, and a complement `Ā` with
`A ≅ 𝟙 ⊕ Ā` (for a Hopf aether, `Ā = A⁺ = ker ε`). On `A ⊗ X` (`X` standing for
`Āⁿ`) the universal differential `a₀da₁⋯daₙ ↦ da₀da₁⋯daₙ` and the homotopy
`k(a₀ ⊗ ā ⊗ x) = ε(a₀)s(ā) ⊗ x` satisfy

* `bar_d_comp_d`: `d ∘ d = 0`;
* `bar_d_comp_k_add`: in degree 0, `d≫k + (ε≫η)▷X = 𝟙`, so closed degree-0
  elements are exactly the image of the unit;
* `bar_homotopy`: in degree ≥ 1, `k≫d + d≫k = 𝟙`, so there is no cohomology.

Meaning for the owner's question. GMS need three steps: local exactness on
contractible charts, bounded homotopy order, and a Mayer–Vietoris gluing whose
failure is `H*(Y)`. For the aether's universal calculus the counit is a
**global** datum, so the first and third steps collapse into one: there is no
gluing and no obstruction, and the homotopy has order `−1`, so the
finite-order class is preserved at every filtration step. This is the global
inverse problem solved for the universal calculus.

What it does **not** say. The universal calculus is too fine to have
interesting cohomology. GMS's obstruction reappears for a quotient calculus
`Λ¹ = A⁺/I` (Woronowicz): the classical one, `I = (A⁺)²`, on `𝒪(G)` recovers
de Rham cohomology of `G`, which for `SU(2)` has `H³ ≠ 0`. So the obstruction
lives in the choice of calculus, not in the aether. §4 computes what the
axioms say about it.

## 4. Result B (Lean): observability plus duality kill exactly the degree-1 obstruction

File: `lean/QOU/VariationalBicomplex/ObservabilityDualityH1.lean`.

GMS Thm 20 with `n = 1`: a Lagrangian with vanishing Euler–Lagrange form is a
total derivative up to `h₀φ`, `φ` a closed 1-form on `Y`. On a group fibre,
invariant closed 1-forms modulo exact ones are `H¹(𝔤) = {f : f⁅x,y⁆ = 0}`
(Chevalley–Eilenberg, **cited**), the invariant functionals on the adjoint.

1. `homUnitEquivOfSelfDual` (**Lean**, any monoidal category, braided or not):
   an exact pairing `Ad ⊣ Ad^∨` and `Ad ≅ Ad^∨` give `(Ad ⟶ 𝟙) ≃ (𝟙 ⟶ Ad)`.
   `hom_unit_eq_zero_of_observable`: if every invariant state is zero
   (observability), every invariant functional is zero. In a category of
   comodules this is "no invariant 1-cochain".
2. `lie_h1_eq_zero_iff_center_trivial` (**Lean**, any commutative ring): for a
   Lie algebra with a perfect Ad-invariant pairing `L ≃ L*`,
   `H¹(L; R) = 0 ⇔` trivial centre (= observability of the adjoint, as the
   existence proof for `𝒪_q(SU(2))` reads it).

Which axiom does what:

| Axiom | Role |
|---|---|
| Rigidity (QOU 1) | supplies `Ad^∨` and the exact pairing |
| Non-degenerate Haar integration (QOU 2) | `Ad ≅ Ad^∨`; it is an isomorphism only on each **finite** truncation `A_{≤J}`, which is why the statement holds per filtration step and not on full `A` |
| Observability (QOU 3) | `Hom(𝟙, Ad) = 0` |
| Measurability (QOU 4) | not used; see §5 |

Because item 2 is an **iff**, the axioms supply precisely the degree-1
condition: on each truncation, in the invariant sector and at `n = 1`, every
variationally trivial Lagrangian is a total derivative (GMS Thm 20 + CE,
**cited** for the passage from `H¹(𝔤)` to the variational statement; the
algebraic core is **Lean**).

## 5. What the axioms do not give (open)

* **Helmholtz, degree 2: refuted as a consequence of the axioms (scope b, counterexample).**
  GMS Thm 21 at `n = 1` needs `H²(Y) = 0` (in the invariant sector,
  `H²(𝔤) = 0`). The conjecture that observability plus duality give this is
  stated as the Lean class `ObservabilityDualityGivesH2` and refuted by
  `not_observabilityDualityGivesH2`
  (`QOU/VariationalBicomplex/HelmholtzDegreeTwo.lean`, standard axioms only).
  The counterexample is `𝔤 = 𝔰𝔩₂(A)` with `A = ℚ[x,y]/(x², y²)`, twelve-dimensional
  over `ℚ`. Its invariant non-degenerate form is `B(X,Y) = φ(tr XY)`, with `φ` the
  `xy` coefficient. Its centre is trivial. Its 2-cocycle `ω(X,Y) = Σ c(Xᵢⱼ, Yⱼᵢ)`
  comes from the cyclic cocycle `c = (x dy coefficient of f dg)`, which is nonzero
  because `HC₁(A) ≠ 0` (Kassel–Loday). `ω` is not a coboundary: the pairs
  `(x E₁₂, y E₂₁)` and `(y E₁₂, x E₂₁)` have the same bracket but give `ω = ±1`.
  So Helmholtz exactness needs an extra hypothesis. Semisimplicity is one, by
  Whitehead's second lemma (cited). It holds in the `SU(2)` model.
  Whether a QOU axiom supplies it is settled by the next item.
* **Helmholtz, degree 2: the exact condition (proved).**
  `h2_vanishes_iff_skew_derivations_inner`
  (`QOU/VariationalBicomplex/HelmholtzSkewDerivations.lean`, any commutative
  ring, standard axioms only) proves the following. For a symmetric, invariant,
  non-degenerate `B`, every alternating 2-cocycle is a coboundary if and only if
  every `B`-skew derivation is inner. The correspondence is `ω(x, y) = B(Dx, y)`.
  This is Medina–Revoy (1985, Ann. Sci. ÉNS 18) for quadratic Lie algebras,
  **cited** and re-proved here.

  In QOU terms, Helmholtz exactness holds on a truncation exactly when every
  infinitesimal symmetry of the adjoint that preserves the Haar pairing is inner.
  That is the missing condition, stated natively. The counterexample above has an
  outer Haar-skew derivation. A semisimple truncation has none, which recovers
  Whitehead. Still **open**: a categorical (braided, `q ≠ 1`) version.
* **Frame coaction: an outer skew derivation is an unabsorbable central charge (proved).**
  `skewDerivation_splits_iff_inner`
  (`QOU/VariationalBicomplex/CentralCharge.lean`, standard axioms only). A
  Haar-skew derivation `D` gives the cocycle `ω(x, y) = B(Dx, y)` and a central
  extension `L ⊕ R` with a central charge `(0, 1)`. The extension splits, so the
  charge can be absorbed by a change of frame, exactly when `D` is inner
  (`splits_iff_coboundary` for a general cocycle). So an outer skew derivation is
  visible in the frame coaction as a central charge no change of frame removes.
  Every central extension has a centre, so the content is the splitting
  statement, not the existence of a centre.
* **Rigidity alone does not force inner skew derivations (counterexample).**
  The `𝔰𝔩₂(ℚ[x,y]/(x²,y²))` model above is rigid (finite-dimensional with a
  non-degenerate invariant pairing) and has trivial centre, yet carries an
  outer skew derivation.
* **A normalised Haar integral supplies it, through a complement (proved, plus cited chain).**
  `inner_of_observable_of_complement`
  (`QOU/VariationalBicomplex/HelmholtzFromComplement.lean`, any commutative
  ring, standard axioms only). If the inner derivations have a complement `W`
  stable under `[ad x, ·]`, then with observability every derivation that splits
  as inner plus an element of `W` is inner. The step is `[ad x, w] = ad(−w x)`,
  inner and in `W`, hence zero, so `w x` is central, so `w x = 0`. Complete
  reducibility supplies `W`. At the classical point the chain is: a normalised
  Haar integral holds exactly for a cosemisimple aether (Sweedler, **cited**, as in
  `haar-integral-hypotheses`), cosemisimple means linearly reductive, which gives
  a reductive Lie algebra; with trivial centre it is semisimple, so every
  derivation is inner (Zassenhaus, **cited**) and `H² = 0` (Whitehead). The
  corpus truncations are Peter–Weyl subcoalgebras, so they sit in this setting.
  **Reduced to averaging (proved).** `h2_vanishes_of_averaging` (same file)
  proves the following. Suppose there is an `R`-linear map `π` from all linear
  endomorphisms onto the inner derivations, fixing the inner derivations and
  commuting with `[ad x, ·]` (a Reynolds operator, `InnerAveraging`). Then
  observability makes every derivation inner, and for a symmetric invariant
  non-degenerate `B` every alternating 2-cocycle is a coboundary. `π` must be
  defined on all endomorphisms, not only on derivations, so the hypothesis is not
  equivalent to the conclusion. The counterexample above therefore has no such
  `π`. Averaging against a normalised Haar integral is the standard source of a
  Reynolds operator (**cited**).
* **The Haar integral gives the averaging, categorically (proved).**
  `avg_idem` and `avg_natural` (`QOU/VariationalBicomplex/HaarAveraging.lean`,
  any monoidal category, no braiding, no ring, no value of `q`; standard axioms
  only). For a left-invariant, normalised integral `∫` and a coassociative
  coaction `δ`, the averaging `E = λ ∘ (∫ ⊗ X) ∘ δ` is idempotent and commutes
  with every comodule map. This is the Reynolds operator at the categorical
  level.
* **Core definition completed (owner card 2026-12-13, "Add both to the core").**
  `HopfHaarData` had an invariant integral but no normalisation, and the frame
  coaction had no coassociativity or counit axiom, although the prose
  (`haar-integral-hypotheses`) states normalisation. Added in all three copies
  (`quantum-universes/quantum-universe.lean`, `PreTranscription/T0RingFree.lean`,
  `Core/FunctorialQOUModelsAndNaturality.lean`): `haar_normalised : ∫ ∘ η = 𝟙`,
  `coaction_coassoc`, `coaction_counit`. The one inhabitant on `ModuleCat R`
  satisfies all three (proved), and `toQUModelFromLegacy` now takes them as
  hypotheses. The Woronowicz copy already had normalisation. All touched files
  compile under lean-direct.
* **Without normalisation (proved).** `avg_comp_avg`: for a left-invariant
  integral with `c = ∫ ∘ η` free, `E ∘ E = c · E`. So relaxing normalisation
  keeps a projection up to the scalar `c` when `c` is invertible; only `c = 0`
  (no normalisable integral, the root-of-unity case) loses it, and there
  `E ∘ E = 0`.
* **Normalisation relaxed to invertibility (owner card 2026-12-13, "Relax to
  invertible").** The core field is now `haar_normalisable : IsIso (η then ∫)`,
  i.e. `c = ∫ ∘ η` is invertible in `End(𝟙)`, in all three copies; the
  `ModuleCat R` inhabitant satisfies it (`c = 𝟙`), and `toQUModelFromLegacy`
  takes an `IsIso` hypothesis. A normalised integral is then derived, not
  chosen. Proved in `HaarAveraging.lean`: `scalar_pass` (a scalar `s : 𝟙 ⟶ 𝟙`
  passes through any point `η`), `rescale_left_invariant` (`s ∘ ∫` is again
  left-invariant), `rescale_normalised` (`c⁻¹ ∘ ∫` sends `η` to `𝟙`),
  `avg_rescaled_idem` (the averaging against `c⁻¹ ∘ ∫` is a projection), and
  `avg_sq_zero` (preadditive case: `c = 0` gives `E ∘ E = 0`). All touched and
  importing files compile; standard axioms only. The prose block
  `haar-integral-hypotheses` speaks of a normalised integral, which remains
  true as the derived rescaling.
* **Archimedean reading, `∫ 1 > 0` (proved, `HaarPositivity.lean`).** On the
  substrate side `End(𝟙)` has no order, so only invertibility can be stated.
  After the wall, for a functional `φ` on a star algebra: positivity gives
  `φ 1 ≥ 0` (`haar_unit_nonneg`), and positivity plus faithfulness gives
  `φ 1 > 0` (`haar_unit_pos`). Positivity alone does not give strictness.
* **Quantum pressure (checked; partial link, `HaarPressureLink.lean`).** The
  discrete quantum pressure `Q_A = −(Δa)_A / a_A` has the same dichotomy:
  rescaling the amplitude by the inverse of an invertible `c` leaves it unchanged
  (`qp_normalise`, from `qp_smul`), and at a site where the amplitude is not a
  unit it collapses to `0` (`qp_of_not_isUnit`). Not derived: that the
  pressure amplitude at the vacuum is the Haar value `c`; the amplitude is an
  input of `DiscreteQuantumPressure`. Classical cited fact, not formalised: an
  integral with `∫(1)` invertible exists exactly for cosemisimple Hopf algebras
  (Larson–Sweedler / Maschke type).
* **Weyl's trick builds the inner-derivation averaging (bean `qou-pylz`,
  `WeylAveraging.lean`, proved, conditional).** Literature: Weyl's unitary trick;
  Hochschild–Mostow. The Haar averaging projects onto *invariants*, so it is not
  itself an `InnerAveraging`. Averaging any linear projection `p₀` onto the inner
  derivations, `π = ∫ g ↦ g ∘ p₀ ∘ g⁻¹`, is one: `π` lands in and fixes the inner
  derivations and is `G`-equivariant (`weylProj_comp_p0`, `p0_comp_weylProj`,
  `weylProj_equivariant`; idempotence of `p₀` is not needed). Over a field `p₀`
  exists in any dimension (`exists_inner_projection`), and stability holds when
  `G` preserves inner derivations (`hstab_of_preserves`). Hence
  `h2_vanishes_of_weyl`. Premises left: a normalised, left-invariant integral
  over `G` compatible with composition (the core's invertible `c`, rescaled), and
  `hbicomm`: every `G`-equivariant endomorphism of `End(L)` commutes with the
  adjoint action of `L`, i.e. the Lie action is the infinitesimal group action.
  `hbicomm` is NOT derived; it is what remains of the gap.
* **Reduction of `hbicomm` (no new Lean; uses `avg_natural`).** `avg_natural`
  never uses invariance or normalisation: for ANY functional `φ : A → 𝟙`, the
  map `λ ∘ (φ ⊗ X) ∘ δ` commutes with every comodule map. So `hbicomm` follows
  from two statements: (a) each `ad x` is the action of a functional on the
  aether (the Lie algebra as tangent vectors at the counit, the standard
  definition for coordinate Hopf algebras), and (b) the group-equivariant maps
  in the Weyl step are comodule maps. Neither is stated in the core today.
  Now in Lean (`CoactionBicommutant.lean`): `comodule_map_comm_actBy` (a comodule
  map commutes with the action `(φ ⊗ id) ∘ δ` of every functional),
  `hbicomm_of_coaction`, and `h2_vanishes_of_weyl_coaction`, which states H² = 0
  with `hbicomm` replaced by (a) and (b). (b) is the cited identification of
  rational `G`-modules with `O(G)`-comodules; (a) is the definition of the Lie
  algebra as tangent vectors at the counit. Neither is stated in the core.
* **Trying to derive (a) (2026-12-13, card option "Try to derive (a) first").**
  Negative, scope (b): the ring-free core (`RingFreeQuantumUniverse`, its
  `HopfHaarData`) holds a Hopf object with a Haar integral and no Lie algebra and
  no comodule `L`, so no core axiom mentions `ad x` and (a) cannot follow from
  them. (a) is the definition of the Lie algebra of the aether as tangent vectors
  at the counit (Hochschild, *Basic theory of algebraic groups and Lie algebras*,
  Ch. 4; Waterhouse, *Introduction to affine group schemes*, §12). What does
  follow is that (a) propagates along tensor products: a functional `x` with
  `x(ab) = ε(a)x(b) + x(a)ε(b)` acts on the tensor comodule `M ⊗ N` as
  `x_M ⊗ id + id ⊗ x_N` (`PointDerivationLeibniz.lean`,
  `actBy_tensorCoaction`, sorry-free, standard axioms). So (a) on `L` gives the
  Leibniz action on every tensor power of `L`; passing to `End(L) ≅ L ⊗ L*`
  needs the dual comodule, which is not formalised here.
* **Mathlib infrastructure (owner, 2026-12-13: "add all needed mathlib infra
  properly").** Mathlib at our pin has coalgebras, bialgebras and Hopf algebras
  but no convolution dual, no tangent Lie algebra and no comodules. Added, all
  sorry-free with standard axioms:
  - `QOU/MathlibExt/ConvolutionDual.lean`: the convolution algebra
    `ConvDual K A` of a coalgebra (`Ring`, `Algebra K`, hence `LieAlgebra K`
    by commutators), the product rule for tangent vectors
    (`ConvDual.mul_apply_mul`), and the Lie subalgebra `tangentLie K A` of
    tangent vectors at the counit (Sweedler §1.1; Waterhouse §12.2).
  - `QOU/MathlibExt/Comodule.lean`: the class `Comodule K A M`, the action
    `Comodule.act` of the dual, which reverses convolution (`act_mul`;
    Montgomery Lemma 1.6.4), comodule maps commuting with every functional
    (`IsHom.comm_act`), and the tensor product comodule over a bialgebra with
    coassociativity and counitality proved (`tensorComodule`).
  - `PointDerivationLeibniz.lean` restated on these classes:
    `Comodule.act_tensor_of_mem_tangentLie` and `Comodule.act_end_eq_adActL`
    (premise (a) on `End(L)` follows from (a) on `L` once evaluation is a
    comodule map).
  - `QOU/MathlibExt/Antipode.lean`: the antipode reverses products,
    `S (a b) = S b · S a` (`antipode_mul_rev`), and coproducts,
    `Δ ∘ S = (S ⊗ S) ∘ τ ∘ Δ` (`comul_antipode`), via the convolution product
    `cv f g = μ ∘ (f ⊗ g) ∘ Δ` (Sweedler Prop. 4.0.1; Kassel Thm. III.3.4).
    Neither was in Mathlib at our pin.
  - `QOU/MathlibExt/EndComodule.lean`: for `L` free of finite rank with basis
    `b`, `δ (b k) = Σ i, c k i ⊗ b i`, the matrix coefficients satisfy
    `Δ (c k i) = Σ j, c k j ⊗ c j i` and `ε (c k i) = δ_{k i}`; the coaction
    `δ_E (E k l) = Σ i j, S (c j l) · c k i ⊗ E i j` makes `End(L)` a comodule
    (`endComodule`) and evaluation `L ⊗ End(L) → L` a comodule map
    (`eval_comm`). No commutativity of `A` is used. With `End(L)` on the left
    of the evaluation one would need the inverse antipode, which a general Hopf
    algebra lacks, so the order `L ⊗ End(L)` is the one that works.
  - `QOU/VariationalBicomplex/EndComoduleAction.lean`:
    `act_endComodule_eq_adActL` discharges the evaluation hypothesis. For a
    finite free comodule `L` over a Hopf algebra, a tangent vector at the
    counit that acts on `L` as `ad y` acts on `End(L)` as `[ad y, -]`, with no
    further hypothesis. Premise (a) on `End(L)` therefore reduces to premise
    (a) on `L`, which is the definition of `Lie(G)`.
* **Open**: stating (a) and (b) in the core (or deriving them),
  and the braided `q ≠ 1` version of the derivation statements. At a root of unity there is no normalised
  Haar integral and this route does not apply.
* **Measurability.** `c₁ = c₂ = 0` are classes of a bundle, not of the
  Chevalley–Eilenberg complex. I found no route from them to `H²` or `H⁴` of
  the bicomplex. A plausible link (Gysin / Serre for `Y` a principal bundle)
  is a direction, not a result. **Open.**
* **`q ≠ 1`.** The degree-1 categorical statement (§4 item 1) is proved for any
  monoidal category with an exact pairing. It needs no symmetry and no value of
  `q`, so this need is closed at the categorical level. Item 2 is the
  classical point. The quantum analogue (braided Lie algebra, quantum Killing
  form, `H¹` of the left-invariant complex of a bicovariant calculus) is
  **open**.
* **The non-invariant sector.** Theorem 20's obstruction is all of `H¹(Y)`;
  the axioms only see its invariant part. For compact connected `G` invariant
  and full cohomology agree (CE, **cited**), but the aether is not assumed to
  be a compact group.

### 5b. N-table pass against the Haar results (owner "y", 2026-12-13)

| Row | Effect of a normalised (or normalisable) invariant Haar state | Status |
|---|---|---|
| N18 (absorbs N15: scale `1/dim V₁`, arithmetic mean `[2]_q/2`) | A functional on `End(V)` that is invariant under the undeformed adjoint action and normalised is `trace/dim V` (`card_mul_phi_eq_trace`, `NormalisedInvariantTrace.lean`). On `K = diag(q, q⁻¹)` that is `[2]_q/2`. So the N15 scale is forced by normalisation plus classical invariance. The choice left is classical versus quantum invariance: the quantum-invariant normalised state is `tr_q/dim_q`, which gives `(q² + q⁻²)/[2]_q` instead (not formalised). | narrowed, not retired |
| N20 (Molien colour measure) | Both families on the slot (Molien, and `d_q²/D²`) are normalised, so normalisation cannot select between them. | unaffected |
| N44 (bulk Markov share `z_D`) | The Markov parameter is not fixed by `tr(1) = 1`; it comes from the cited Ocneanu–Jones premise. | unaffected |
| N45 (sign and normalisation conventions) | Conventions rename quantities; a normalisable integral makes `∫ ∘ η = 1` a derived rescaling, which is consistent with the row being a convention. | consistent, no change |
| N24 (tower sign) | Positivity of a state gives `∫ 1 ≥ 0`; it says nothing about the sign of the tower term. | unaffected |
| N12, N32, others | No trace or state normalisation enters. | unaffected |

No row retires. N18 is the only row the Haar results narrow, and the register
change (if any) is the owner's call.

## 6. Gaps this can close, and how

| Gap | How this helps | State |
|---|---|---|
| `qou-h0ou`: the action `HasAction` takes a scalar, so there is no field space | GMS place the action in `H^n(d_H)` on the jet algebra (Remark 22: `H^n(d_H)/H^n(Y) = δ(Q^{0,n})`). The field space is the horizontal-density class, and the duality equivalence of §4 is the tool that turns its variation (a functional) into a state | design, not done |
| Uniqueness of the categorical Lagrangian is currently "by its formula" | §4 gives the real statement: on each truncation, the Lagrangian is determined by its Euler–Lagrange operator up to a total derivative | needs `𝓛_q` written as a horizontal density; open |
| Operator-count completeness (Hilbert-series thread) needs exactness of the total-derivative complex | §3 is exactness for the universal calculus; the polynomial jet algebra with one total derivative (the IBP complex) is a separate, classical algebraic Poincaré lemma (Anderson, BBH) not formalised here | that thread needs Koszul exactness for an M-regular sequence, not jet-space IBP; it owns that piece on PR 14083 |
| Duality infrastructure | `homUnitEquivOfSelfDual` is a reusable bridge from statements about states to statements about functionals, valid in any rigid monoidal category | **Lean**, done |

## 7. Paper wording

One content block is added, on the owner's card tap "Add the remark"
(2026-12-13, recorded in `docs/coordination/owner-rulings.md`):
`rem:observability-duality-degree-one`. Any further wording, for instance on
the normalised-Haar route to Helmholtz, goes to the owner as a decision card
first.
