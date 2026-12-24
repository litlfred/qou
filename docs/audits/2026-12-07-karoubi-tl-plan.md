# Karoubi(TL) ≃ Rep U_q(sl₂) at generic q: corpus survey and milestone plan

2026-12-07. Branch `claude/aether-causal-limit-fcqa3b`. The owner asked for the theorem to be
proved, not cited. Paths are relative to `folio/quantum-observable-universe/lean/`.

**Goal.** At generic `q` (ring-first: `[k]_q` a unit for all needed `k`), the Karoubi
envelope of the Temperley–Lieb category `TL(δ)`, `δ = ±[2]`, is equivalent to the category
of finite-dimensional type-1 `U_q(sl₂)`-modules. Equivalently, it is the category of
finite-dimensional comodules of `O_q(SU(2))`. The equivalence is monoidal, and braided
once the braiding is added.

**Done in this session:** M1, M2 and M3 (in-algebra form), proved in
`HeckeTemperleyLieb/KaroubiTLJW.lean`. See §3.

---

## 1. What the corpus already has (survey)

### 1a. Temperley–Lieb algebras and Jones–Wenzl projectors (ring-first, usable as is)

| File | Contents | Base ring |
|---|---|---|
| `HeckeTemperleyLieb/TemperleyLiebAlgebra.lean` (`QOU.MathlibExt.TemperleyLieb`) | `TemperleyLiebAlgebra R δ Adj` built as a `RingQuot` of `FreeAlgebra`; `TLFin R δ n` = TL on `n+1` strands; universal property `lift`; the `augmentation` `eᵢ ↦ 0`; non-vacuity | CommRing |
| `HeckeTemperleyLieb/TemperleyLiebMarkovNondegenerate.lean` (`QOU.MathlibExt.TemperleyLiebMarkov`) | the tower `incl`; Jones' lemma (`sup_eq_top`, `exists_last_mul_eq`); Chebyshev `qint`; **`jw δ n`** (Wenzl recursion with `Ring.inverse`); **`JWSpec`**, `jw_spec_of_isUnit` (kills every `eᵢ` on both sides, idempotent, `1 − p ∈ genIdeal`, sandwich identity); **`mul_eq_aug_smul`** (`p eᵢ = 0 ∀i ⇒ p y = ε(y) p`); Markov traces, `τ(p_n) = [n+2]εⁿ⁺¹`; nondegeneracy iff `[k] ≠ 0` (Field) | CommRing (the JW part) |
| `HeckeTemperleyLieb/RTL/JonesWenzl.lean`, `RTL/JonesWenzlTL.lean` | abstract JW in any algebra with `TLRelUpTo`; `JWCore`/`JWSand`; JW on `(𝕜²)^{⊗(m+3)}` for the corpus cup-cap operators; unconditional at real `q > 1` | CommRing |
| `QOU/MassTheory/MTower/JonesWenzlPaths.lean` | `run_decomposition`: `p_k = p_n + Σ exitQ j` for any Wenzl-type tower (orthogonal idempotents); `oneRow_scalar` | any ring |
| `QOU/MassTheory/MTower/JonesWenzlBar.lean`, `JonesWenzlIntegral.lean` | bar invariance of `P_k`, and of the integral form `[k]! P_k` | CommRing |

### 1b. Temperley–Lieb as a category

| File | Contents | Gap for this programme |
|---|---|---|
| `HeckeTemperleyLieb/RTL/Diagrams.lean`, `Assoc.lean`, `Planar.lean`, `AssocDiag.lean`, `LoopsAssoc.lean` | **rectangular** diagrams `TLDiagram n m`; linear composition `compLin δ` over any CommRing; **general associativity** `RTL.Assoc.compLin_assoc_all` | identity laws only for `n, m < 5` (`idCheck_small`, by `decide`); no `Category` instance; no tensor (juxtaposition) |
| `HeckeTemperleyLieb/RTL/Rho.lean`, `Generator.lean`, `Bridge.lean`, `Injective.lean` | the fibre representation `ρ q d` on `(𝕜²)^{⊗n}`; `ρ(Uᵢ)` equals the corpus `temperleyLiebOp`; **`rho_linearIndependent`**: ρ is injective on `Hom(n,n)` for every `q ≠ 0` (NoZeroDivisors) | functoriality `ρ(d₁∘d₂) = δ^L ρ(d₁)ρ(d₂)` is not proved for general diagrams |
| `HeckeTemperleyLieb/TLCupCapCorner.lean` | `capEmb a = δ⁻¹ ι²(a) g`, a multiplicative map `TL_{n+1} → E·TL_{n+3}·E`; `corner_surj`; `capEmb_inj` on nondegenerate levels; `simple_mvn_std` | Field; one algebra at a time |
| `HeckeTemperleyLieb/TLNegligibleQuotient.lean`, `TLRectangularHom.lean`, `TLGlued*.lean`, `TLGluedMonoidal.lean` | the **semisimplified** TL category (quotient by negligibles): rectangular homs `[b]·Q N·[a]`, the glued `K`-linear category `GObj`, its hand-rolled idempotent completion **`TLMonObj` with `MonoidalCategory`, `MonoidalLinear K`**; the simples at roots of unity; modular data | Field and `MarkovTower T` data. At generic `q` the negligible ideal is zero (`coe_inj_of_nondegenerate`, `nondegenerate_iff`), so this is a Field-based model of Karoubi(TL), with monoidal structure. It is not ring-first, and its idempotent completion is its own, not Mathlib's `Karoubi` |
| `HeckeTemperleyLieb/HeckeBraidedMonoidalCategory.lean` | `HeckeCat R q` braided monoidal over CommRing (block-diagonal: `Hom(m,n) = 0` for `m ≠ n`); `JimboSchurWeylCat`; braided monoidal functor `tauJimboFunctor` (Jimbo R-matrix on `(Fin n → Fin d) → R`) | Hecke, not TL; no rectangular homs |
| `HeckeTemperleyLieb/FramedTangleAndReshetikhinTuraevFunctor.lean` | `FreeTangleCat`; corpus cup/cap operators `temperleyLiebOp` with the TL relations | — |

### 1c. Categorical infrastructure (MathlibExt)

* `MathlibExt/PivotalCategory.lean`: `rightDualFunctor`, `PivotalCategory` (Mathlib has neither).
* `MathlibExt/Ribbon.lean`: `BalancedCategory`, `RibbonCategory`.
* `MathlibExt/NegligibleMorphisms.lean`: the negligible ideal in a pivotal preadditive category, the quotient category, and the tensor-ideal property.
* **Mathlib (pinned v4.24)** has `CategoryTheory.Idempotents.Karoubi` (category,
  `Preadditive`, `toKaroubi` full and faithful, `IsIdempotentComplete`), `Biproducts`
  (`Karoubi.decomposition`), `FunctorExtension` (extending a functor along `toKaroubi` to an
  idempotent-complete target, which is the M9 tool), and `Preadditive.SingleObj` (a ring as a
  one-object preadditive category). There is **no** Linear or Monoidal instance on `Karoubi` in
  this Mathlib; those have to be proved (M4b). The olean of `Mathlib.CategoryTheory.Preadditive.SingleObj` was missing from the restored cache and was compiled locally.

### 1d. The quantum-group side

* `QOU/LiftingDescent/OqSU2FRTCoend.lean`: `Coproduct.fundData q` (cup and cap of the
  fundamental representation, matrix `ω = ((0,1),(−q,0))`), and
  **`coendEquiv : Coend (fundData q) ≃ₐ[R] OqSU2 R q`** with `coendEquiv_comul`. The
  coproduct of `O_q(SU(2))` is derived from the fibre functor. CommRing, `q : Rˣ`.
* `MathlibExt/TannakaCoendOneObject.lean`, `MathlibExt/TannakaFibreFunctor.lean`: the
  one-object coend, its bialgebra structure, `coaction_natural`, `coaction_monoidal`. Every
  `τ(V^{⊗m})` is a comodule, and every TL-generated map is a comodule map.
* `CompactQuantumMetrics/OqSU2*.lean`: the algebra `OqSU2 R q`, coproduct, coassociativity,
  PBW basis (`OqSU2PBW`), characters (the torus), and `haarState`. The Haar state is proved
  invariant only under the torus (`haarState_torus`), not under the full coproduct.
* **Missing:** the category of `O_q(SU(2))`-comodules; the comodules `V_k` and their
  q-Clebsch–Gordan decomposition. `grep qCG|ClebschGordan` finds only classical or numeric
  uses (`QOU/Nuclear/TermCompletenessClebschGordan.lean`,
  `QOU/StandardModel/ProtonQCGSpinFlavourState.lean`). Also missing: cosemisimplicity
  (Peter–Weyl) of `O_q(SU(2))`, and any `U_q(sl₂)` algebra as a Hopf algebra.
  `QOU/Core/UqSl2HochschildComplex.lean` holds only module data.
* `QOU/FluidDynamics/AetherNetworkShunt.lean` (sister effort) works with the **fusion graph**
  of `V₁` for `U_q(sl₂)`: degrees, quantum dimensions, the shunt `m² = [2] − 2`. It takes the
  fusion rule `Σ_B N_AB d_B = d_X d_A` as a hypothesis. M3/M5 are the categorical source of
  that rule (`V₁ ⊗ V_n ≅ V_{n+1} ⊕ V_{n−1}`).

---

## 2. Milestones

Difficulty: S (≤ 1 session), M (2–4 sessions), L (a front of its own), XL (several fronts).

| # | Milestone | Needs | Corpus supplies | Difficulty | Status |
|---|---|---|---|---|---|
| **M1** | `p_n` is an object of the Karoubi envelope of `TL_{n+1}` | `jw`, its idempotence | `jw_spec_of_isUnit` | S | **done** (`jwObj`) |
| **M2** | `p_n x p_n = ε(x) p_n`; `ε(p_n) = 1`; `End(p_n) ≃+* K` | `mul_eq_aug_smul`, `1 − p_n ∈ genIdeal` | both | S | **done** (`jw_mul_mul_jw`, `augmentation_jw`, `endJWEquiv`) |
| **M3** | fusion inside `TL_{n+2}`: `ι(p_n) = p_{n+1} + r_n` (orthogonal), `ι(p_n) ≅ p_{n+1} ⊞ r_n`, `r_n ≅ s_n = δ⁻¹ ι(ι p_{n−1}) e` | Wenzl recursion, sandwich identity | `jw_succ_inverse`, `JWSpec` | S | **done** (`fusionIso`, `remIsoCap`, `cap_eq_succ`) |
| M4a | the rectangular TL category `TLCat K δ` over a CommRing: objects `ℕ`, `Hom(n,m) = K^{TLDiagram n m}`, `Category`, `Preadditive`, `Linear K` | the **general identity law** `(id n).comp d = some (d, 0)` (at present only `n, m < 5` by `decide`) | `compLin_assoc_all` (the hard part, done) | M | open |
| M4b | monoidal structure on `TLCat` (juxtaposition) and on `Karoubi (TLCat)` | diagram juxtaposition and interchange (planarity bookkeeping as in `RTL/Planar.lean`); Mathlib has no monoidal `Karoubi` | `TLGluedMonoidal` is the Field-based template | L | open |
| M4c | bridge `TLFin K δ n ≃ₐ End_{TLCat}(n+1)` (`eᵢ ↦ Uᵢ`) | `lift` gives `→`; bijectivity needs a basis count (Catalan) | `TemperleyLiebNormalForm*`, `TemperleyLiebNormalIdxCatalan`, `RTL/Generator` (`U i r` diagrams) | M | open |
| M5 | `p_1 ⊗ p_n ≅ p_{n+1} ⊕ p_{n−1}` across strand counts | M3 + M4a,c: the cup `n → n+2` makes `s_n ≅ p_{n−1}` | M3 (this file), `TLCupCapCorner` (algebra of the corner) | S once M4 exists | open |
| M6 | Karoubi(TL) is semisimple at generic `q`: `Hom(p_n, p_m) = 0` (`n ≠ m`), `End(p_n) = K`; every object is a finite sum of `p_n`; multiplicities are ballot numbers | through-strand filtration (JW kills every cap); induction from M5; `End = K` (M2) for Krull–Schmidt uniqueness | `BallotNumbers.lean`, `TwoRowCatalan.lean`, `TemperleyLiebWedderburn.lean` | M | open |
| M7 | the fibre functor `ρ : TLCat → Mod_K` on `(K²)^{⊗n}`, as a (monoidal) functor; faithful | functoriality of `ρ` for general diagrams (loops give `δ`) | `RTL/Rho`, `Bridge`, `Generator` (`rho_U`), `Injective` (faithfulness on `Hom(n,n)`) | M | open |
| M8 | `ρ` lands in `O_q(SU(2))`-comodules and is **full** onto comodule maps between tensor powers of `V` (quantum Schur–Weyl / first fundamental theorem for `U_q(sl₂)`) | comodule category; `dim Hom_{comod}(V^{⊗n}, V^{⊗m}) ≤ #TLDiagram n m` | `coendEquiv`, `coaction_natural`, `coaction_monoidal` (TL maps are comodule maps); `OqSU2PBW` | L | open |
| M9 | every finite comodule is a summand of a sum of `V^{⊗n}` (cosemisimplicity / Peter–Weyl; coefficients of `V^{⊗n}` span `O_q`); then the extension of `ρ` along `toKaroubi` is an equivalence | a bi-invariant Haar functional (only torus invariance is in the corpus) or an algebraic complete-reducibility argument; Mathlib `Idempotents.FunctorExtension` | `haarState`, PBW, `coendEquiv` | XL | open |
| M10 | monoidal and braided upgrade; identify `p_n ↦ V_n` (dimension `n+1`, quantum dimension `[n+1]`) | M4b, M7 monoidal, Kauffman braiding `A·id + A⁻¹·cupcap` | `TLGluedMonoidal`, `TLKauffmanCrossingJonesWenzl`, `HeckeBraidedMonoidalCategory` | L | open |

**Ring-first caveat for M8–M9.** At M1–M7 the base ring stays a CommRing, with `IsUnit [k]`.
The comodule side needs projectivity of `V^{⊗n}` and complete reducibility. Over a ring
these hold only for free summands and with all `[k]!` invertible. The honest target is the
equivalence of `Karoubi(TL)` with the category of comodules that are finitely generated
projective summands of tensor powers. Over a field of characteristic 0 with `q` not a root
of unity, this is the full category of finite-dimensional comodules. The ring-first form
should be stated first; a Field specialisation can be a corollary, without new `Field`
binders in the main line.

**Recommended order.** M4a, M4c and M5 next: they are cheap, and the identity law is the
only new combinatorics. Then M6 and M7 in parallel. M8 and M9 are the substantive quantum-group
fronts.

---

## 3. What was proved now (M1–M3)

File: `folio/quantum-observable-universe/lean/HeckeTemperleyLieb/KaroubiTLJW.lean`,
namespace `QOU.HeckeTemperleyLieb.KaroubiTLJW`, 515 lines, no `sorry`, no axiom.
Every declaration depends only on `[propext, Classical.choice, Quot.sound]`.
`strangler-ratchet-diff.py` is clean. The category is
`Karoubi (SingleObj (TLFin K δ n))`, with `K` a CommRing and the hypotheses
`IsUnit (qint δ (k+1))`.

* `jwObj δ n hg : Karoubi (SingleObj (TLFin K δ n))` (M1).
* `jw_mul_mul_jw : jw δ n * x * jw δ n = aug n x • jw δ n`; `augmentation_jw : aug n (jw δ n) = 1`;
  `endJWEquiv δ n hg : End (jwObj δ n hg) ≃+* K` (M2).
* `fusion_sum : iP n = jw δ (n+1) + rem n`, `jw_mul_rem`, `rem_mul_jw`, `rem_idem`;
  `fusionBicone_isBilimit`; `remIsoCap : remObj ≅ capObj`;
  `fusionIso δ n hg : iPObj δ n hg ≅ jwObj δ (n+1) hg ⊞ capObj δ n hg`;
  `cap_eq_succ : capI (m+1) = δ⁻¹ • (ι(ι p_m) * e_{m+2})`, `cap_eq_zero : capI 0 = δ⁻¹ • e_1`;
  `sandwich_succ` (the JW sandwich identity with explicit `Q`) (M3).
* Non-vacuity: over `ℚ` with `δ ≥ 2` every `[k]`, `k ≥ 1`, is `≥ k` (`qint_bounds`,
  `isUnit_qint_succ`); an `example` builds `fusionIso` at `δ = 5/2` for every `n`.

**Not proved.** `capObj ≅ p_{n−1}` across strand counts (needs M4); anything in M4–M10.

## 4. Progress on the separate Karoubi PR (issue #13190)

- **M4a: done.** `HeckeTemperleyLieb/TLRectDiagrams.lean`: `id_comp_diag`, `comp_id_diag` (the
  identity law for every strand count, previously only below 5), generator stackings, cup/cap
  relations. `HeckeTemperleyLieb/TLRectCategory.lean`: `TLCat K δ` with `Category`,
  `Preadditive`, `Linear K`; `dg_comp`.
- **M4c: half done.** `toEnd : TLFin K δ n →ₐ[K] End (n+1)` (eᵢ ↦ Uᵢ), with cup/cap
  intertwining (`toEnd_comp_cupH`, `toEnd_comp_capH`, `cupH_capH`, `capH_cupH`). Bijectivity is
  not proved: it needs a diagram normal form (every planar diagram a product of the Uᵢ).
- **M5: done (non-monoidal form).** `HeckeTemperleyLieb/KaroubiTLFusion.lean`: `capIsoJW`
  (s_{m+1} on m+3 strands ≅ p_m on m+1 strands) and `fusionIsoRect`
  (ι(p_{m+1}) ≅ p_{m+2} ⊞ p_m in Karoubi(TLCat)), with ι(p_n) standing for p₁ ⊗ p_n until M4b.
  Non-vacuity over ℚ at δ = 5/2.
- All: standard axioms only, strangler clean. Open: M4b (monoidal), M4c bijectivity, M6 to M10.

### Update (second push)

- **M4c: done.** `HeckeTemperleyLieb/TLRectGenerators.lean`, `TLRectBridge.lean`: `dg_mem_range`
  (every planar matching is a loop-free product of the Uᵢ), `toEnd_surjective`,
  `toEnd_injective` (Catalan count plus Orzech), `toEndEquiv : TLFin K δ n ≃ₐ[K] End(n+1)`,
  `normalBasis`, `finrank_eq_catalan`. No hypothesis on δ. This supersedes "half done" above.
- **M6: partly done.** `HeckeTemperleyLieb/KaroubiTLSemisimple.lean`: `hom_jwR_eq_zero`
  (Hom(p_n, p_m) = 0 for n ≠ m), `endJWRectEquiv` (End p_n ≃+* K), `jwR_not_iso`,
  `karFullyFaithful`. Not yet: every Karoubi object is a sum of p_k with ballot multiplicities
  (needs the strand-adding functor on morphisms, part of M4b).

### Update (third push)

- **M4b-lite: done.** `HeckeTemperleyLieb/TLRectAddStrand.lean`: `addD_comp` (adding a free
  strand keeps loops), `addStrand : TLCat K δ ⥤ TLCat K δ` (additive, K-linear),
  `addStrand_toEnd`, `addStrandK` on the Karoubi envelope. The full juxtaposition tensor and a
  `MonoidalCategory` instance are still open.
- **M6: done for (n, 𝟙).** `HeckeTemperleyLieb/KaroubiTLDecomp.lean`, with every [k] a unit:
  `isoBiproduct : T δ N ≅ ⨁ S(s j)`, `decompT_mult` (multiplicity = paths), `tlMult_ballot`
  (= ballot numbers), `hom_S_eq_zero`, `retractT` (every (n, e) is a retract of T δ n). The
  simple objects include the empty object S 0. Over a general CommRing an arbitrary (n, e) need not
  be a biproduct of simples (an idempotent scalar c ∉ {0,1} gives c·p_s); over a field or local
  ring it is. Krull–Schmidt uniqueness is not stated.

### Update (quantum-group side, issue #13252)

- **M7: done (non-monoidal).** `HeckeTemperleyLieb/TLRectFibreFunctor.lean`:
  `rho_comp` (ρ(d2)ρ(d1) = δ^L ρ(e) for every pair of composable diagrams, any CommRing, q a unit,
  δ = −(q + q⁻¹); proved over ℤ[T, T⁻¹] and specialised by `eval₂`), `rhoF : TLCat K δ ⥤ ModuleCat K`
  (additive, K-linear), `rhoF_faithful` (over a domain), `rhoM_addStrand` (ρ(f ⊔ |) = ρ(f) ⊗ 1).
  Not proved: the full monoidal structure of ρ, fullness.
- **M8 route (first part now done, see below):** the corpus `qForm p` in `OqSU2FRTCoend.lean` equals `capE q` at p = q⁻¹,
  so the statement is O_{q⁻¹}(SU(2))-equivariance of ρ at q. Close the comodule-map property under
  products and sums, prove it for Cap/Cup via `intertwines_fund_iff`, then extend to all diagrams
  by the same induction as `rho_comp`.

- **M8 first part: done.** `HeckeTemperleyLieb/TLRectFibreComodule.lean`: `isComod_rho_oqSU2`
  (every TL diagram is an O_p(SU(2))-comodule map, p = q⁻¹), `isComod_rho_coend` (same for the
  coend), `isComod_rhoM_of_intertwines`, `coact_natural`, `rhoF_map_comodule` (every morphism of
  TLCat intertwines the coactions). No hypothesis on δ beyond δ = −(q + q⁻¹); matrix entries are
  never commuted. Not proved: fullness (needs rank Hom_comod ≤ #TLDiagram via the `OqSU2PBW`
  basis), a functor into a comodule category (Mathlib has none), the link to the corpus
  `coaction` (needs M4b monoidal), M9, M10.
- **M8 fullness: done.** `HeckeTemperleyLieb/TLRectFibreFull.lean`: `rhoM_full`, `mem_span_rho`,
  `isComod_iff_exists` (a K-matrix (K²)^{⊗n} → (K²)^{⊗m} is an O_p(SU(2))-comodule map iff it
  is ρ of a TL morphism), `inv_full` (invariants), over any CommRing with q a unit and
  [1], …, [n+m] units. Route: two algebra points of O_p(SU(2)) give raising/lowering equations;
  a cap-killed invariant vanishes (`eq_zero_of_inv`); induction through the Jones–Wenzl
  projector; bending. Not proved: a free Catalan basis of Hom_comod over a general ring (over a
  domain it follows with `rhoF_faithful`), the coend/`coaction` form, a Mathlib comodule
  category, roots of unity, M9, M10.
- **M9a: done (issue #14252).** `HeckeTemperleyLieb/KaroubiTLEquivalence.lean`: `TPComod K p`
  (tensor powers of K² with O_p(SU(2))-comodule maps, a K-linear category), `rhoC` (full;
  faithful over a domain; bijective on objects), `tlEquivComod : TLCat K δ ≌ TPComod K p`,
  `karoubiEquiv` (an equivalence lifts to Karoubi envelopes, written by hand), and
  `karoubiTLEquivComod : Karoubi (TLCat K δ) ≌ Karoubi (TPComod K p)`, with every [k] a unit and
  K a domain. Not proved: a functor into an actual comodule-module category (the corpus has none),
  M9b (every finite comodule is such a summand: needs a bi-invariant Haar functional), M10.
- **M4b / M10 part 1: done.** `HeckeTemperleyLieb/TLRectMonoidal.lean`: `tensD` (juxtaposition of
  TL diagrams, planar), `tensD_comp` (interchange, loops add), `tensD_assoc`, `tensL` (bilinear
  tensor of morphisms), `MonoidalCategory (TLCat K δ)` (strict up to `eqToIso` on ℕ). Kauffman
  crossing `kauf = A·𝟙 + A⁻¹·U` with δ = −(A² + A⁻²): invertible (`kaufIso`), braid relation
  (`kauf_braid`), not symmetric (`kauf_sq_ne_id_rat`). The `BraidedCategory` instance is in the
  next bullet. Not proved here: a monoidal Karoubi, ρ monoidal, p_n ↦ V_n.
- **M10 part 2: done.** `HeckeTemperleyLieb/TLRectBraided.lean`: `kaufBraided : BraidedCategory
  (TLCat K δ)` with the Kauffman braiding (β_{n,m} = `brIso`, hexagons `hexF_all`/`hexR_all`,
  naturality for all morphisms `natL_all`/`natR_all` via `generated`: every morphism is built
  from cup and cap), `kaufBraided_one_one`, non-symmetry `braiding_sq_ne_id_rat`; also
  `ExactPairing (obj 1) (obj 1)`, `MonoidalPreadditive`, `MonoidalLinear`. Not proved: ribbon /
  pivotal / full rigid structure, braided Karoubi, the braided fibre functor (R-matrix), p_n ↦ V_n.
- **Correction.** The corpus already has a bi-invariant Haar functional:
  `QOU/FluidDynamics/q_ns_haar_coproduct_invariance.lean` (`haarState_leftInvOp`,
  `haarState_leftConv`, ring-first, `IsUnit (q^n − 1)`). Earlier lines here saying "only torus
  invariance" are out of date.
- **M9b: done for finite free comodules.** `CompactQuantumMetrics/OqSU2HaarBiinvariant.lean`:
  antipode `antipodeOp` with `sL_coprod`/`sR_coprod`, corepresentations `IsCorep`, averaging
  `avg` (`avg_isCoMap`, `avg_comp`, `avg_id`), spanning `mem_span_words`, and
  `exists_tpowSum_summand_haar` / `exists_tpow_retract_haar` (every finite free comodule is a
  comodule retract of a finite sum of tensor powers). `HeckeTemperleyLieb/KaroubiTLCosemisimple.lean`:
  `exists_tl_idempotent` (the splitting idempotent has TL blocks: essential surjectivity for
  finite free comodules). Not proved: projective non-free comodules, uniqueness of the
  decomposition, an additive-envelope equivalence as a Mathlib `≌` (no biproducts on TLCat).
- **M10: done except p_n ↦ V_n.** `KaroubiTLBraided.lean` (Karoubi of a braided monoidal category
  is braided monoidal, `karoubiKaufBraided`), `TLRectFibreMonoidal.lean` (`TPComod` monoidal, ρ
  strict monoidal, `karoubiMap ρ` monoidal), `TLRectFibreBraided.lean` (R-matrix braiding `brLin`
  from the R-form, `brLin_one_one_eq`: ρ(Kauffman crossing) = R-matrix braiding at q = s⁻²,
  `tpBraided`, `rhoSBraided`, `karoubiTLEquivComodBraided`: the Karoubi equivalence is braided
  monoidal; non-symmetry over ℚ). p_n ↦ V_n: next bullet.
- **p_n ↦ V_n: done.** `HeckeTemperleyLieb/TLRectFibreTrace.lean`: for the JW projector on N strands,
  `trace_weight` (trace 1 on each weight space k = 0..N), `rank_one`, `trace_char` (character
  z^0 + … + z^N), `trace_jw` (trace N+1), `qtrace_jw` (pivotal trace [N+1]_q), `markov_trace_jw`
  and `markov_sign` (Markov weights give (−1)^N [N+1]_q, the TL quantum dimension). Not proved:
  the statement for the comodule objects of `karoubiTLEquivComod`, packaging as a `MarkovTower`.
