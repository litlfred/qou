/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.LiftingDescent.DeformationClasses
import MathlibExt.FibredGerbe.TotalTrivialization

/-!
# No really twisted deformations when `H¹` and `H²` of the structure sheaf vanish

`R` is a commutative ring with an ideal `𝔞`, and `𝒪` is a sheaf of commutative `R/𝔞`-algebras on a
space `X`, with enough acyclic open covers. The deformations of `𝒪` are asked to be flat, complete,
and to reduce to `𝒪` over the `𝒪`-acyclic open sets.

* `hasSplittingCovers_of_cohomology`: if `H¹(X, 𝒪) = H²(X, 𝒪) = 0`, every open cover of `X` has an
  acyclic refinement on which the Čech cocycles with values in the layers `(𝔞ⁿ⁺¹/𝔞ⁿ⁺²) ⊗ 𝒪` split.
* `yekutieli_corollary_7_5`: then the map from gauge classes of sheaf deformations to twisted gauge
  classes of twisted deformations is a bijection.

Every `𝔞ⁿ⁺¹/𝔞ⁿ⁺²` is asked to be a finitely generated projective `R/𝔞`-module. This makes the layers
direct summands of finite powers of `𝒪`, so that the cohomology of `𝒪` controls them. In the paper
`R/𝔞` is a field and `𝔞` is finitely generated, so this holds
(`yekutieli_corollary_7_5_of_isMaximal`).

Twisted deformations are given here by a cover, local deformations, gluing maps and a twist: the
descent data of the paper's twisted deformations, §6. The paper also treats Poisson deformations,
which are not covered.

No `sorry`, no axiom, no empirical input.

-- Ref: [yekutieli2015-twisted-dq] Cor 7.5, arXiv:0905.0488 (bean qou-yk72)
-/

set_option autoImplicit false

universe w u

namespace QOU.LiftingDescent

open CategoryTheory Opposite TopologicalSpace CentralExtension.Cech MathlibExt.AdicDeformation
  MathlibExt.FibredGerbe

variable {X : Type u} [TopologicalSpace X] {R : Type u} [CommRing R] {𝔞 : Ideal R}
  {𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{u} R} {ℬ : Set (Opens X)}

/-- A sheaf of algebras, given by the sheaf condition on its additive groups, has the gluing
property. -/
theorem hasGluing_of_isSheaf
    (h𝒪 : Presheaf.IsSheaf (Opens.grothendieckTopology X) (addPresheaf 𝒪)) :
    HasGluing ⊤ (asAlg 𝒪) := by
  intro K T _ V hV hT s hs
  let F : AbSheaf X := ⟨addPresheaf 𝒪, h𝒪⟩
  obtain ⟨t, ht⟩ := F.exists_glue hV hT s fun k l => hs k l (homOfLE _) (homOfLE _)
  exact ⟨t, ht, fun y hy => F.ext_of_cover hV hT fun k => (hy k).trans (ht k).symm⟩

section Split

variable {K : Type u} {V : K → Opens X} (hV : FiniteMeetsIn ℬ V) (n : ℕ)

include hV

theorem meetsIn_of_finiteMeetsIn : MeetsIn ℬ V := ⟨inf_one hV, inf_two hV, inf_three hV⟩

/-- The 1-cocycles of a layer split, if they do in additive notation on the double intersections. -/
theorem splitsOne_layer (h : CentralFiltration.SplitOne (layerPresheaf 𝔞 𝒪 n) V) :
    SplitsOne (layer 𝔞 𝒪 n) V ℬ := by
  intro c hc hc'
  let c₀ : ∀ k l, (layer 𝔞 𝒪 n).obj (op (V k ⊓ V l)) := fun k l =>
    c k l (inf_two hV k l) (homOfLE inf_le_left) (homOfLE inf_le_right)
  have h₀ : ∀ k l ⦃T : Opens X⦄ (hT : T ∈ ℬ) (a : T ⟶ V k) (b : T ⟶ V l),
      (layer 𝔞 𝒪 n).map (homOfLE (le_inf (leOfHom a) (leOfHom b))).op (c₀ k l) = c k l hT a b :=
    fun k l T hT a b => hc k l hT _ _ _ _
  obtain ⟨e, he⟩ := h (fun k l => Multiplicative.toAdd (c₀ k l)) fun k l m => by
    have e := hc' k l m (inf_three hV k l m) (homOfLE (inf_le_left.trans inf_le_left))
      (homOfLE (inf_le_left.trans inf_le_right)) (homOfLE inf_le_right)
    rw [← h₀, ← h₀, ← h₀] at e
    exact congrArg Multiplicative.toAdd e
  let v : ∀ k, (layer 𝔞 𝒪 n).obj (op (V k)) := fun k => Multiplicative.ofAdd (e k)
  refine ⟨v, fun k l T hT a b => ?_⟩
  have e1 : c₀ k l = ((layer 𝔞 𝒪 n).map (homOfLE inf_le_left).op (v k))⁻¹ *
      (layer 𝔞 𝒪 n).map (homOfLE inf_le_right).op (v l) :=
    (congrArg Multiplicative.ofAdd (he k l)).trans
      (congrArg Multiplicative.ofAdd (sub_eq_neg_add _ _))
  rw [← h₀, e1, map_mul, map_inv, ← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply,
    ← Functor.map_comp, ← Functor.map_comp]
  rfl

/-- The 2-cocycles of a layer split, if they do in additive notation on the triple
intersections. -/
theorem splitsTwo_layer (h : SplitTwo (layerPresheaf 𝔞 𝒪 n) V) :
    SplitsTwo (layer 𝔞 𝒪 n) V ℬ := by
  intro c hc hc'
  let c₀ : ∀ k l m, (layer 𝔞 𝒪 n).obj (op (V k ⊓ V l ⊓ V m)) := fun k l m =>
    c k l m (inf_three hV k l m) (homOfLE (inf_le_left.trans inf_le_left))
      (homOfLE (inf_le_left.trans inf_le_right)) (homOfLE inf_le_right)
  have h₀ : ∀ k l m ⦃T : Opens X⦄ (hT : T ∈ ℬ) (a : T ⟶ V k) (b : T ⟶ V l) (d : T ⟶ V m),
      (layer 𝔞 𝒪 n).map (homOfLE (le_inf (le_inf (leOfHom a) (leOfHom b)) (leOfHom d))).op
        (c₀ k l m) = c k l m hT a b d := fun k l m T hT a b d => hc k l m hT _ _ _ _ _
  obtain ⟨e, he⟩ := h (fun k l m => Multiplicative.toAdd (c₀ k l m))
    fun k l m p T hk hl hm hp hT => by
      have hT' : T ∈ ℬ := hT ▸ inf_four hV k l m p
      have e := hc' k l m p hT' (homOfLE hk) (homOfLE hl) (homOfLE hm) (homOfLE hp)
      rw [← h₀, ← h₀, ← h₀, ← h₀] at e
      exact congrArg Multiplicative.toAdd e
  let v : ∀ k l, (layer 𝔞 𝒪 n).obj (op (V k ⊓ V l)) := fun k l => Multiplicative.ofAdd (e k l)
  refine ⟨⟨fun k l T a b => (layer 𝔞 𝒪 n).map
    (homOfLE (le_inf (leOfHom a) (leOfHom b))).op (v k l), fun k l T T' f a b => by
      rw [← ConcreteCategory.comp_apply, ← Functor.map_comp]; rfl⟩, fun k l m T hT a b d => ?_⟩
  have e1 : c₀ k l m = (layer 𝔞 𝒪 n).map (homOfLE inf_le_left).op (v k l) *
      (layer 𝔞 𝒪 n).map (homOfLE (le_inf (inf_le_left.trans inf_le_right) inf_le_right)).op
        (v l m) *
      ((layer 𝔞 𝒪 n).map (homOfLE (le_inf (inf_le_left.trans inf_le_left) inf_le_right)).op
        (v k m))⁻¹ :=
    (congrArg Multiplicative.ofAdd (he k l m)).trans
      (congrArg Multiplicative.ofAdd (sub_eq_add_neg _ _))
  rw [← h₀, e1, map_mul, map_mul, map_inv, ← ConcreteCategory.comp_apply,
    ← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply, ← Functor.map_comp,
    ← Functor.map_comp, ← Functor.map_comp]
  rfl

end Split

/-- The quotients `𝔞ⁿ⁺¹/𝔞ⁿ⁺²` are finitely generated if `𝔞` is. -/
theorem finite_grPiece (hfg : 𝔞.FG) (n : ℕ) : Module.Finite (R ⧸ 𝔞) (grPiece 𝔞 (n + 1)) :=
  haveI : Module.Finite R (𝔞 ^ (n + 1) : Ideal R) :=
    Module.Finite.iff_fg.2 (Submodule.FG.pow hfg (n + 1))
  Module.Finite.of_restrictScalars_finite R _ _

/-- The quotients `𝔞ⁿ⁺¹/𝔞ⁿ⁺²` are vector spaces over `R/𝔞` if `𝔞` is maximal. -/
theorem projective_grPiece [𝔞.IsMaximal] (n : ℕ) :
    Module.Projective (R ⧸ 𝔞) (grPiece 𝔞 (n + 1)) :=
  haveI := @Module.Free.of_divisionRing (R ⧸ 𝔞) (grPiece 𝔞 (n + 1))
    (Ideal.Quotient.field 𝔞).toDivisionRing _ _
  Module.Projective.of_free

section Cohomology

variable [HasExt.{w} (AbSheaf X)] [∀ n, Module.Finite (R ⧸ 𝔞) (grPiece 𝔞 (n + 1))]
  [∀ n, Module.Projective (R ⧸ 𝔞) (grPiece 𝔞 (n + 1))]
  (h0 : ∀ (T : (Opens X)ᵒᵖ), ∀ r ∈ 𝔞, algebraMap R (𝒪.obj T) r = 0)
  (h𝒪 : Presheaf.IsSheaf (Opens.grothendieckTopology X) (addPresheaf 𝒪))
  (hE : Enough (acyclicOpens.{w} ⟨addPresheaf 𝒪, h𝒪⟩))
  (h1 : Vanishes ⟨addPresheaf 𝒪, h𝒪⟩ 1 ⊤) (h2 : Vanishes ⟨addPresheaf 𝒪, h𝒪⟩ 2 ⊤)

include h0 hE h1 h2

/-- **Acyclic covers are splitting covers** if `H¹(X, 𝒪) = H²(X, 𝒪) = 0`. -/
theorem hasSplittingCovers_of_cohomology :
    HasSplittingCovers 𝔞 𝒪 (acyclicOpens.{w} ⟨addPresheaf 𝒪, h𝒪⟩) := by
  intro J W hW
  obtain ⟨K, V, hV, hVW, hB⟩ := hE ⊤ W hW
  choose ρ hρ using hVW
  refine ⟨K, V, ρ, hV, hρ, meetsIn_of_finiteMeetsIn hB, fun n => ?_⟩
  obtain ⟨κ, _, i, r, hr⟩ := exists_summand h0 n
  exact ⟨splitsOne_layer hB n (SplitOne.of_summand i r hr
      (splitOne_of_cohomology ⟨addPresheaf 𝒪, h𝒪⟩ hV h1)),
    splitsTwo_layer hB n (SplitTwo.of_summand i r hr
      (splitTwo_of_cohomology ⟨addPresheaf 𝒪, h𝒪⟩ hV h2 fun k => inf_one hB k 1 one_pos))⟩

/-- **There are no really twisted deformations if `H¹(X, 𝒪) = H²(X, 𝒪) = 0`** (Yekutieli,
Corollary 7.5, associative case), over a commutative ring `R` with an ideal `𝔞` such that every
`𝔞ⁿ⁺¹/𝔞ⁿ⁺²` is finitely generated and projective over `R/𝔞`. The map from gauge classes of
deformations of `𝒪` to twisted gauge classes of twisted deformations is a bijection, and twisted
gauge equivalence, over all open covers, is an equivalence relation. -/
theorem yekutieli_corollary_7_5 :
    Function.Bijective (toTwistedClasses 𝔞 𝒪 (acyclicOpens.{w} ⟨addPresheaf 𝒪, h𝒪⟩)) ∧
      Equivalence (TwistedData.Rel (𝔞 := 𝔞) (𝒪 := 𝒪)
        (ℬ := acyclicOpens.{w} ⟨addPresheaf 𝒪, h𝒪⟩)) :=
  have hC := hasSplittingCovers_of_cohomology h0 h𝒪 hE h1 h2
  ⟨classes_bijective_of_splits (hasGluing_of_isSheaf h𝒪) hC,
    TwistedData.rel_equivalence_of_splits (hasGluing_of_isSheaf h𝒪) hC⟩

end Cohomology

/-- **There are no really twisted deformations if `H¹(X, 𝒪) = H²(X, 𝒪) = 0`** (Yekutieli,
Corollary 7.5, associative case), in the setting of the paper: `𝔞` is a finitely generated maximal
ideal of `R`.

Cited result: arxiv-0905.0488v5#corollary:7.5 -/
theorem yekutieli_corollary_7_5_of_isMaximal [HasExt.{w} (AbSheaf X)] [𝔞.IsMaximal] (hfg : 𝔞.FG)
    (h0 : ∀ (T : (Opens X)ᵒᵖ), ∀ r ∈ 𝔞, algebraMap R (𝒪.obj T) r = 0)
    (h𝒪 : Presheaf.IsSheaf (Opens.grothendieckTopology X) (addPresheaf 𝒪))
    (hE : Enough (acyclicOpens.{w} ⟨addPresheaf 𝒪, h𝒪⟩))
    (h1 : Vanishes ⟨addPresheaf 𝒪, h𝒪⟩ 1 ⊤) (h2 : Vanishes ⟨addPresheaf 𝒪, h𝒪⟩ 2 ⊤) :
    Function.Bijective (toTwistedClasses 𝔞 𝒪 (acyclicOpens.{w} ⟨addPresheaf 𝒪, h𝒪⟩)) ∧
      Equivalence (TwistedData.Rel (𝔞 := 𝔞) (𝒪 := 𝒪)
        (ℬ := acyclicOpens.{w} ⟨addPresheaf 𝒪, h𝒪⟩)) := by
  haveI : ∀ n, Module.Finite (R ⧸ 𝔞) (grPiece 𝔞 (n + 1)) := finite_grPiece hfg
  haveI : ∀ n, Module.Projective (R ⧸ 𝔞) (grPiece 𝔞 (n + 1)) := projective_grPiece
  exact yekutieli_corollary_7_5 h0 h𝒪 hE h1 h2

end QOU.LiftingDescent
