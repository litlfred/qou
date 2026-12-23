/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import HeckeTemperleyLieb.SkeinModuleFree
import QOU.BraidsAndKnots.GenBraid.SkeinBackward
import QOU.BraidsAndKnots.ConnectedSum.Unknot

set_option autoImplicit false

/-!
# The HOMFLYPT skein module of links in space is free on the unknot

Let `R` be a commutative ring with units `a`, `q` and `q - q⁻¹`. The skein module of links in space is the
free module on the link types, modulo `a [P] - a⁻¹ [N] = (q - q⁻¹) [O]` for every three links that differ
only at one crossing, positive in `P`, negative in `N`, smoothed in `O` (`SkeinTriple`).

* `skeinTypes_iff`: the skein triples of link types are the triples `β σ_i γ`, `β σ_i⁻¹ γ`, `β γ` of closed
  braids.
* `skeinModuleEquiv`: so the skein module of links is the skein module of closed braids.
* `link_skein_module_free_on_unknot`: it is free of rank one on the unknot, `[L] = P_L [U]`, and the HOMFLYPT
  polynomial `P` is the only function with the skein relation and `P_U = 1`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.BraidKnot QOU.LinkCarrier PolygonalLink

/-- The types of links with a component. -/
abbrev LinkType : Type := linkTypes.carrier

lemma braidClosureEquiv_val (c : BraidClosure) : (braidClosureEquiv c).1 = closureClass c := by
  induction c using Quot.ind with
  | mk a => rfl

/-- **Three link types that have links which differ only at one crossing.** -/
def SkeinTypes (x y z : LinkType) : Prop :=
  ∃ P N O : PolygonalLink ℝ (Fin 3 → ℝ), SkeinTriple P N O ∧ x.1 = ⟦P⟧ ∧ y.1 = ⟦N⟧ ∧ z.1 = ⟦O⟧

lemma close_swap {m : ℕ} (x y : Braid m) : close ⟨m, x * y⟩ = close ⟨m, y * x⟩ := by
  obtain ⟨u, rfl⟩ := QuotientGroup.mk_surjective x
  obtain ⟨v, rfl⟩ := QuotientGroup.mk_surjective y
  have := close_wordBraid_rotate u.toWord v.toWord
  unfold wordBraid at this
  rwa [← FreeGroup.mul_mk, ← FreeGroup.mul_mk, FreeGroup.mk_toWord, FreeGroup.mk_toWord,
    QuotientGroup.mk_mul, QuotientGroup.mk_mul] at this

lemma wordBraid_append {m : ℕ} (u v : List (Fin m × Bool)) :
    wordBraid (u ++ v) = ⟨m, (QuotientGroup.mk (FreeGroup.mk u) : Braid m) * QuotientGroup.mk (FreeGroup.mk v)⟩ := by
  unfold wordBraid; rw [← FreeGroup.mul_mk, QuotientGroup.mk_mul]

lemma mk_pos {m : ℕ} (i : Fin m) : (QuotientGroup.mk (FreeGroup.mk [(i, true)]) : Braid m) = σ i := rfl

lemma mk_neg {m : ℕ} (i : Fin m) : (QuotientGroup.mk (FreeGroup.mk [(i, false)]) : Braid m) = (σ i)⁻¹ := rfl

/-- **The skein triples of link types are those of closed braids.** -/
theorem skeinTypes_iff (x y z : LinkType) : SkeinTypes x y z ↔ ∃ (m : ℕ) (β γ : Braid m) (i : Fin m),
    x = braidClosureEquiv (close ⟨m, β * σ i * γ⟩) ∧ y = braidClosureEquiv (close ⟨m, β * (σ i)⁻¹ * γ⟩) ∧
      z = braidClosureEquiv (close ⟨m, β * γ⟩) := by
  constructor
  · rintro ⟨P, N, O, h, hx, hy, hz⟩
    obtain ⟨m, w, i, hP, hN, hO⟩ := h.exists_word
    refine ⟨m, QuotientGroup.mk (FreeGroup.mk w), 1, i, Subtype.ext ?_, Subtype.ext ?_, Subtype.ext ?_⟩
    · rw [hx, hP, braidClosureEquiv_val, wordBraid_append, mk_pos, mul_one]
    · rw [hy, hN, braidClosureEquiv_val, wordBraid_append, mk_neg, mul_one]
    · rw [hz, hO, braidClosureEquiv_val, mul_one]; rfl
  · rintro ⟨m, β, γ, i, rfl, rfl, rfl⟩
    obtain ⟨g, hg⟩ := QuotientGroup.mk_surjective (γ * β)
    obtain ⟨P, N, O, h, hP, hN, hO⟩ := SkeinTriple.of_word g.toWord i
    rw [wordBraid_append, FreeGroup.mk_toWord, hg] at hP hN
    refine ⟨P, N, O, h, ?_, ?_, ?_⟩
    · rw [hP, braidClosureEquiv_val, mk_pos, mul_assoc γ, close_swap γ]
    · rw [hN, braidClosureEquiv_val, mk_neg, mul_assoc γ, close_swap γ]
    · rw [hO, braidClosureEquiv_val, close_swap β, ← hg]
      unfold wordBraid; rw [FreeGroup.mk_toWord]

/-- The unknot in space. -/
noncomputable def unknotType : LinkType := braidClosureEquiv QOU.LinkCarrier.unknot

/-- **It is the type of a flat polygon.** -/
theorem unknotType_val : unknotType.1 = ⟦QOU.MathlibExt.PL.unknot⟧ := by
  refine (?_ : _ = (⟦closureLink ([] : BraidWord 1)⟧ : LinkClass)).trans
    (Quotient.sound closureLink_one_deltaEquiv_unknot)
  exact braidLink_mk (m := 0) []

variable {R : Type*} [CommRing R] (q qi zinv : R) (a : Rˣ)

/-- **A function with the skein relation** at every crossing of links in space. -/
def IsLinkSkein {M : Type*} [AddCommGroup M] [Module R M] (f : LinkType → M) : Prop :=
  ∀ x y z, SkeinTypes x y z → a • f x - a⁻¹ • f y = (q - qi) • f z

/-- **The skein relation of links in space is that of closed braids.** -/
theorem isLinkSkein_iff {M : Type*} [AddCommGroup M] [Module R M] (f : LinkType → M) :
    IsLinkSkein q qi a f ↔ IsSkein q qi a (f ∘ braidClosureEquiv) := by
  constructor
  · intro h m β γ i
    exact h _ _ _ ((skeinTypes_iff _ _ _).2 ⟨m, β, γ, i, rfl, rfl, rfl⟩)
  · intro h x y z hs
    obtain ⟨m, β, γ, i, rfl, rfl, rfl⟩ := (skeinTypes_iff _ _ _).1 hs
    exact h m β γ i

/-- The skein relations in the free module on the link types. -/
def linkSkeinRelations : Submodule R (LinkType →₀ R) :=
  Submodule.span R {r | ∃ x y z, SkeinTypes x y z ∧
    r = a • Finsupp.single x 1 - a⁻¹ • Finsupp.single y 1 - (q - qi) • Finsupp.single z 1}

/-- **The HOMFLYPT skein module of links in space.** -/
abbrev LinkSkeinModule : Type _ := (LinkType →₀ R) ⧸ linkSkeinRelations q qi a

/-- The class of a link type in the skein module. -/
noncomputable def linkSkeinClass (x : LinkType) : LinkSkeinModule q qi a :=
  Submodule.Quotient.mk (Finsupp.single x 1)

lemma domLCongr_rel (x y z : BraidClosure) :
    (Finsupp.domLCongr braidClosureEquiv : (BraidClosure →₀ R) ≃ₗ[R] (LinkType →₀ R))
      (a • Finsupp.single x 1 - a⁻¹ • Finsupp.single y 1 - (q - qi) • Finsupp.single z 1) =
    a • Finsupp.single (braidClosureEquiv x) 1 - a⁻¹ • Finsupp.single (braidClosureEquiv y) 1 -
      (q - qi) • Finsupp.single (braidClosureEquiv z) 1 := by
  rw [map_sub, map_sub, Units.smul_def, Units.smul_def, map_smul, map_smul, map_smul,
    Finsupp.domLCongr_single, Finsupp.domLCongr_single, Finsupp.domLCongr_single]
  rfl

lemma map_skeinRelations : (skeinRelations q qi a).map
    (Finsupp.domLCongr braidClosureEquiv : (BraidClosure →₀ R) ≃ₗ[R] (LinkType →₀ R)).toLinearMap =
      linkSkeinRelations q qi a := by
  rw [skeinRelations, linkSkeinRelations, Submodule.map_span]
  congr 1; ext r
  constructor
  · rintro ⟨_, ⟨m, β, γ, i, rfl⟩, rfl⟩
    exact ⟨_, _, _, (skeinTypes_iff _ _ _).2 ⟨m, β, γ, i, rfl, rfl, rfl⟩,
      domLCongr_rel q qi a _ _ _⟩
  · rintro ⟨x, y, z, hs, rfl⟩
    obtain ⟨m, β, γ, i, rfl, rfl, rfl⟩ := (skeinTypes_iff _ _ _).1 hs
    exact ⟨_, ⟨m, β, γ, i, rfl⟩, domLCongr_rel q qi a _ _ _⟩

/-- **The skein module of links in space is the skein module of closed braids.** -/
noncomputable def skeinModuleEquiv : SkeinModule q qi a ≃ₗ[R] LinkSkeinModule q qi a :=
  Submodule.Quotient.equiv _ _ (Finsupp.domLCongr braidClosureEquiv) (map_skeinRelations q qi a)

lemma skeinModuleEquiv_class (c : BraidClosure) :
    skeinModuleEquiv q qi a (skeinClass q qi a c) = linkSkeinClass q qi a (braidClosureEquiv c) := by
  unfold skeinModuleEquiv skeinClass linkSkeinClass
  rw [Submodule.Quotient.equiv_apply]
  simp [Submodule.mapQ_apply]

variable (hqi : q * qi = 1) (hz : (q - qi) * zinv = 1)

/-- **The HOMFLYPT polynomial of a link in space**, with values in `R`. -/
noncomputable def homflyLink (x : LinkType) : R := homflyAt q qi zinv a hqi hz (braidClosureEquiv.symm x)

/-- **The HOMFLYPT skein module of links in space is free of rank one on the unknot.** `[L] = P_L [U]`, where
`P` is the only function with the skein relation and `P_U = 1`. -/
theorem link_skein_module_free_on_unknot :
    (∃ b : Module.Basis Unit R (LinkSkeinModule q qi a), b () = linkSkeinClass q qi a unknotType) ∧
    (∀ x, linkSkeinClass q qi a x = homflyLink q qi zinv a hqi hz x • linkSkeinClass q qi a unknotType) ∧
    IsLinkSkein q qi a (homflyLink q qi zinv a hqi hz) ∧
    homflyLink q qi zinv a hqi hz unknotType = 1 ∧
    ∀ P : LinkType → R, IsLinkSkein q qi a P → P unknotType = 1 → P = homflyLink q qi zinv a hqi hz := by
  obtain ⟨⟨b, hb⟩, h1, h2, h3, h4⟩ := skein_module_free_on_unknot q qi zinv a hqi hz
  have e : homflyLink q qi zinv a hqi hz ∘ braidClosureEquiv = homflyAt q qi zinv a hqi hz := by
    funext c; simp [homflyLink]
  refine ⟨⟨b.map (skeinModuleEquiv q qi a), ?_⟩, fun x => ?_, (isLinkSkein_iff _ _ _ _).2 (e ▸ h2), ?_,
    fun P hP hU => ?_⟩
  · rw [Module.Basis.map_apply, hb, skeinModuleEquiv_class]; rfl
  · have := congrArg (skeinModuleEquiv q qi a) (h1 (braidClosureEquiv.symm x))
    rwa [map_smul, skeinModuleEquiv_class, skeinModuleEquiv_class, Equiv.apply_symm_apply] at this
  · exact (congrFun e _).trans h3
  · have := h4 _ ((isLinkSkein_iff _ _ _ _).1 hP) hU
    funext x
    have := congrFun this (braidClosureEquiv.symm x)
    rwa [Function.comp_apply, Equiv.apply_symm_apply] at this

/-- The skein module over `ℚ(a, q)` with `a L₊ - a⁻¹ L₋ = (q - q⁻¹) L₀` is free of rank one on the unknot. -/
theorem link_skein_module_free_on_unknot_Qaq :
    ∃ b : Module.Basis Unit Qaq
        (LinkSkeinModule (qaqVar 1) (qaqVar 1)⁻¹ (Units.mk0 _ (qaqVar_ne_zero 0))),
      b () = linkSkeinClass _ _ _ unknotType :=
  (link_skein_module_free_on_unknot (qaqVar 1) (qaqVar 1)⁻¹ (qaqVar 1 - (qaqVar 1)⁻¹)⁻¹ _
    (mul_inv_cancel₀ (qaqVar_ne_zero 1)) (mul_inv_cancel₀ qaq_z_ne_zero)).1

end QOU.MathlibExt.PL.GeomBraid
