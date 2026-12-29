import MathlibExt.FibredGerbe.CechSplit
import Mathlib.CategoryTheory.Sites.SheafCohomology.Basic
import Mathlib.CategoryTheory.Abelian.GrothendieckAxioms.Sheaf
import Mathlib.CategoryTheory.Abelian.GrothendieckCategory.EnoughInjectives
import Mathlib.CategoryTheory.Adjunction.Whiskering
import Mathlib.Algebra.Category.Grp.AB
import Mathlib.Algebra.Category.Grp.ZModuleEquivalence
import Mathlib.Algebra.Category.ModuleCat.AB
import Mathlib.Algebra.Homology.DerivedCategory.Ext.EnoughInjectives
import Mathlib.Algebra.Homology.DerivedCategory.Ext.ExactSequences

/-!
# Vanishing cohomology splits the cocycles of a cover

`F` is a sheaf of abelian groups on a space `X`, and `Hⁿ(U, F)` is its derived functor cohomology,
Mathlib's `Sheaf.cohomologyPresheaf`. For a cover `V` of `U`:

* `splitOne_of_cohomology`: if `H¹(U, F) = 0`, the 1-cocycles of `V` split.
* `splitTwo_of_cohomology`: if `H²(U, F) = 0`, and `H¹(V k, F) = 0` for every member of `V`, the
  2-cocycles of `V` split.
* `yekutieli_theorem_6_10`: a gerbe with a complete central filtration has an object over `U`, and
  only one up to isomorphism, if `H²` and `H¹` of the quotients vanish on `U`.

**Proof.** Embed `F` in an injective sheaf `I` with quotient `Q`. A 1-cocycle of `F` is the
coboundary of a cochain of `I`, whose image in `Q` is one section over `U`. That section lifts to
`I`, since `H¹(U, F) = 0`, and the difference has values in `F`. For a 2-cocycle, the image in `Q`
of the cochain is a 1-cocycle, and `H¹(U, Q) = H²(U, F) = 0`.

-- Ref: [yekutieli2010] Theorem 6.10, arXiv:0801.0083.
-/

set_option autoImplicit false

universe w₁ w₂ w u

namespace MathlibExt.FibredGerbe

open CategoryTheory Opposite TopologicalSpace Abelian

variable {X : Type u} [TopologicalSpace X]

/-- Abelian groups form a Grothendieck abelian category, as they are the `ℤ`-modules. -/
instance : IsGrothendieckAbelian.{u} AddCommGrpCat.{u} :=
  { hasSeparator := HasSeparator.of_equivalence
      (forget₂ (ModuleCat.{u} ℤ) AddCommGrpCat.{u}).asEquivalence }

/-- The free abelian sheaf on the open set `U`. -/
noncomputable abbrev freeOpen (U : Opens X) : AbSheaf X :=
  (presheafToSheaf (Opens.grothendieckTopology X) AddCommGrpCat.{u}).obj
    (yoneda.obj U ⋙ AddCommGrpCat.free)

/-- The morphisms from the free abelian sheaf on `U` are the sections over `U`. -/
noncomputable def secEquiv (U : Opens X) (F : AbSheaf X) :
    (freeOpen U ⟶ F) ≃ F.obj.obj (op U) :=
  ((sheafificationAdjunction (Opens.grothendieckTopology X) AddCommGrpCat.{u}).homEquiv _ F).trans
    (((AddCommGrpCat.adj.whiskerRight (Opens X)ᵒᵖ).homEquiv (yoneda.obj U) F.obj).trans yonedaEquiv)

theorem secEquiv_comp {U : Opens X} {F G : AbSheaf X} (f : freeOpen U ⟶ F) (g : F ⟶ G) :
    secEquiv U G (f ≫ g) = (g.hom.app (op U)).hom (secEquiv U F f) := by
  simp only [secEquiv, Equiv.trans_apply]
  rw [Adjunction.homEquiv_naturality_right]
  erw [Adjunction.homEquiv_naturality_right]
  rfl

variable [HasExt.{w} (AbSheaf X)]

/-- `Hⁿ(U, F) = 0`. -/
def Vanishes (F : AbSheaf X) (n : ℕ) (U : Opens X) : Prop :=
  Subsingleton ((F.cohomologyPresheaf n).obj (op U))

theorem Vanishes.eq_zero {F : AbSheaf X} {n : ℕ} {U : Opens X} (h : Vanishes F n U)
    (e : Ext (freeOpen U) F n) : e = 0 :=
  haveI : Subsingleton (Ext (freeOpen U) F n) := h
  Subsingleton.elim _ _

section ShortExact

variable {S : ShortComplex (AbSheaf X)} (hS : S.ShortExact) {U : Opens X}

include hS

/-- If `H¹(U, F) = 0`, the sections over `U` of a quotient by `F` lift. -/
theorem exists_lift (h : Vanishes S.X₁ 1 U) (s : S.X₃.obj.obj (op U)) :
    ∃ t : S.X₂.obj.obj (op U), (S.g.hom.app (op U)).hom t = s := by
  obtain ⟨x, hx⟩ := Ext.covariant_sequence_exact₃ (freeOpen U) hS
    (Ext.mk₀ ((secEquiv U S.X₃).symm s)) (zero_add 1) (h.eq_zero _)
  obtain ⟨f, rfl⟩ := (Ext.mk₀_bijective _ _).2 x
  rw [Ext.mk₀_comp_mk₀] at hx
  refine ⟨secEquiv U S.X₂ f, ?_⟩
  rw [← secEquiv_comp, (Ext.mk₀_bijective _ _).1 hx, Equiv.apply_symm_apply]

/-- If `S.X₂` is injective, `H²(U, S.X₁) = 0` gives `H¹(U, S.X₃) = 0`. -/
theorem vanishes_quotient [Injective S.X₂] (h : Vanishes S.X₁ 2 U) : Vanishes S.X₃ 1 U := by
  refine ⟨fun a b => ?_⟩
  have key : ∀ e : Ext (freeOpen U) S.X₃ 1, e = 0 := fun e => by
    obtain ⟨x, hx⟩ := Ext.covariant_sequence_exact₃ (freeOpen U) hS e (by rfl : 1 + 1 = 2)
      (h.eq_zero _)
    rw [← hx, Ext.eq_zero_of_injective x, Ext.zero_comp]
  exact (key a).trans (key b).symm

omit [HasExt.{w} (AbSheaf X)] in
/-- A section of `S.X₂` that vanishes in `S.X₃` comes from `S.X₁`. -/
theorem exists_kernel (s : S.X₂.obj.obj (op U)) (h : (S.g.hom.app (op U)).hom s = 0) :
    ∃ t : S.X₁.obj.obj (op U), (S.f.hom.app (op U)).hom t = s := by
  haveI := hS.mono_f
  have h0 : secEquiv U S.X₃ 0 = 0 := by
    have := secEquiv_comp (0 : freeOpen U ⟶ S.X₂) (0 : S.X₂ ⟶ S.X₃)
    rw [Limits.comp_zero] at this
    exact this
  have e : (secEquiv U S.X₂).symm s ≫ S.g = 0 := (secEquiv U S.X₃).injective (by
    rw [secEquiv_comp, Equiv.apply_symm_apply, h, h0])
  refine ⟨secEquiv U S.X₁ (hS.exact.lift _ e), ?_⟩
  rw [← secEquiv_comp, hS.exact.lift_f, Equiv.apply_symm_apply]

omit [HasExt.{w} (AbSheaf X)] in
theorem injective_sections : Function.Injective (S.f.hom.app (op U)).hom := by
  haveI := hS.mono_f
  intro s t h
  refine (secEquiv U S.X₁).symm.injective ((cancel_mono S.f).1 ((secEquiv U S.X₂).injective ?_))
  rw [secEquiv_comp, secEquiv_comp, Equiv.apply_symm_apply, Equiv.apply_symm_apply, h]

omit [HasExt.{w} (AbSheaf X)] hS in
theorem comp_sections (s : S.X₁.obj.obj (op U)) :
    (S.g.hom.app (op U)).hom ((S.f.hom.app (op U)).hom s) = 0 := by
  have h : S.f.hom ≫ S.g.hom = 0 := congrArg InducedCategory.Hom.hom S.zero
  rw [← AddCommGrpCat.comp_apply, ← NatTrans.comp_app, h]
  rfl

end ShortExact

section Split

variable (F : AbSheaf X) {U : Opens X} {ι : Type u} {V : ι → Opens X}

omit [HasExt.{w} (AbSheaf X)] in
/-- Every abelian sheaf embeds in an injective one. -/
theorem exists_shortExact : ∃ (S : ShortComplex (AbSheaf X)) (_ : S.X₁ = F),
    S.ShortExact ∧ Injective S.X₂ := by
  obtain ⟨⟨I, hI, f, hf⟩⟩ := EnoughInjectives.presentation F
  exact ⟨ShortComplex.mk f (Limits.cokernel.π f) (Limits.cokernel.condition f), rfl,
    { exact := ShortComplex.exact_of_g_is_cokernel _ (Limits.cokernelIsCokernel f)
      mono_f := hf
      epi_g := inferInstance }, hI⟩

/-- **`H¹(U, F) = 0` splits the 1-cocycles of a cover of `U`.** -/
theorem splitOne_of_cohomology (hU : ⨆ k, V k = U) (h1 : Vanishes F 1 U) :
    CentralFiltration.SplitOne F.obj V := by
  obtain ⟨S, rfl, hS, hI⟩ := exists_shortExact F
  have hV : ∀ k, V k ≤ U := fun k => (le_iSup V k).trans hU.le
  intro c hc
  obtain ⟨e, he⟩ := splitOne_of_injective (V := V) S.X₂
    (fun k l => (S.f.hom.app _).hom (c k l)) fun k l m => by
      rw [rsL_app, rsL_app, rsL_app, ← map_add, hc]
  obtain ⟨q, hq⟩ := S.X₃.exists_glue hV hU.ge (fun k => (S.g.hom.app _).hom (e k)) fun k l => by
    have := comp_sections (S := S) (c k l)
    rw [he, map_sub, sub_eq_zero] at this
    rw [rsL_app, rsL_app, this]
  obtain ⟨d, rfl⟩ := exists_lift hS h1 q
  choose f hf using fun k => exists_kernel hS (e k - rsL S.X₂.obj (hV k) d) (by
    rw [map_sub, ← hq k, rsL_app, sub_self])
  refine ⟨f, fun k l => injective_sections hS ?_⟩
  rw [map_sub, ← rsL_app, ← rsL_app, hf, hf, he]
  simp only [map_sub, rsL_rsL]
  abel

/-- **`H²(U, F) = 0` splits the 2-cocycles of a cover of `U`** by open sets with
`H¹(V k, F) = 0`. -/
theorem splitTwo_of_cohomology (hU : ⨆ k, V k = U) (h2 : Vanishes F 2 U)
    (h1 : ∀ k, Vanishes F 1 (V k)) : SplitTwo F.obj V := by
  obtain ⟨S, rfl, hS, hI⟩ := exists_shortExact F
  intro c hc
  obtain ⟨b, hb⟩ := splitTwo_of_injective (V := V) S.X₂
    (fun k l m => (S.f.hom.app _).hom (c k l m)) fun k l m p T hk hl hm hp hT => by
      rw [rsL_app, rsL_app, rsL_app, rsL_app, ← map_add, ← map_add, hc k l m p T hk hl hm hp hT]
  obtain ⟨e', he'⟩ := splitOne_of_cohomology S.X₃ hU (vanishes_quotient hS h2)
    (fun k l => (S.g.hom.app _).hom (b k l)) fun k l m => by
      have := comp_sections (S := S) (c k l m)
      rw [hb, map_sub, map_add, sub_eq_zero] at this
      rw [rsL_app, rsL_app, rsL_app, this]
  choose e he using fun k => exists_lift hS (h1 k) (e' k)
  choose f hf using fun k l => exists_kernel hS
    (b k l - (rsL S.X₂.obj inf_le_right (e l) - rsL S.X₂.obj inf_le_left (e k))) (by
      rw [map_sub, map_sub, he' k l, ← rsL_app, ← rsL_app, he, he, sub_self])
  refine ⟨f, fun k l m => injective_sections hS ?_⟩
  rw [map_sub, map_add, ← rsL_app, ← rsL_app, ← rsL_app, hf, hf, hf, hb]
  simp only [map_sub, rsL_rsL]
  abel

end Split

/-- **A pronilpotent gerbe is trivial if the cohomology of the quotients vanishes** (Yekutieli,
Theorem 6.10). `𝒢` is a gerbe with a complete central filtration with quotients the sheaves `F n`,
over a set `B` of open sets with `H¹(T, F n) = 0` for `T` in `B`, and there are enough open sets in
`B`. For every open set `U`: if `H¹(U, F n) = 0` for all `n`, the groupoid `𝒢(U)` is connected; if
`H²(U, F n) = 0` for all `n`, it is nonempty.

The acyclic open sets of the source form such a set `B`. The source asks also that `Hⁱ(T, F n) = 0`
for `i > 1`, and that `𝒢(T)` is nonempty, for `T` in `B`; this is not used.

Cited result: arxiv-0801.0083v4#theorem:6.10 -/
theorem yekutieli_theorem_6_10 {𝒢 : FibredGroupoid.{w₁, w₂} (Opens X)} {F : ℕ → AbSheaf X}
    {B : Set (Opens X)} (Λ : CentralFiltration 𝒢 (fun n => (F n).obj) B)
    (h𝒢 : FibredGroupoid.IsGerbe.{u} 𝒢 (Opens.grothendieckTopology X)) (hE : Enough B)
    (hB : ∀ T ∈ B, ∀ n, Vanishes (F n) 1 T) (U : Opens X) :
    ((∀ n, Vanishes (F n) 1 U) → ∀ x y : 𝒢.Obj U, Nonempty (𝒢.Hom (𝟙 U) x y)) ∧
      ((∀ n, Vanishes (F n) 2 U) → Nonempty (𝒢.Obj U)) := by
  refine ⟨fun h1 x y => ?_, fun h2 => ?_⟩
  · obtain ⟨f⟩ := Λ.nonempty_isom h𝒢 hE.enoughCovers
      (fun n _ V hV => splitOne_of_cohomology (F n) hV (h1 n)) x y
    exact Isom.nonempty_hom f
  · exact Λ.nonempty_obj h𝒢 hE.enoughCovers
      (fun T hT n _ V hV => splitOne_of_cohomology (F n) hV (hB T hT n))
      fun n _ V hV hk => splitTwo_of_cohomology (F n) hV (h2 n) fun k => hB _ (hk k) n

end MathlibExt.FibredGerbe
