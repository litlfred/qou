import QOU.Core.Cech.DominantCover

/-!
# A cofinal cover computes the colimit `Ȟ²`

If one admissible cover `𝒰₀` refines every admissible cover, pulling back to
`𝒰₀` is a bijection `Ȟ² ≃ H²(𝒰₀)` for any commutative presheaf of groups on any
category, inverse to `H2.toCech`. Well defined because two refinements give
cohomologous pullbacks. Pure algebra: no topology, no analysis.

Extracted from `QOU.Transcendental.BraidKnotOctonion.CechCofinalCover` by the
per-theorem transcendental strangler (owner 2026-12-04, bean `qou-tnz4`). Names
and namespace (`QOU.CentralExtension.CechGerbe`) are unchanged. The topological
instance (minimal open neighbourhoods of an Alexandrov-discrete space) stays in
the source file.

* `toCofinalAux`, `pull_class_eq`, `toCofinal`, `toCofinal_toCech`,
  `toCech_toCofinal`, `cechH2EquivCofinal`.

No `sorry`, no axiom, no empirical input.
-/

universe w' w v u

namespace QOU.CentralExtension.CechGerbe

open CategoryTheory Opposite

variable {C : Type u} [Category.{v} C] {X : C} {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}}
  {Cov : Cover.{w'} X → Prop}
  (hcomm : ∀ (T : Cᵒᵖ) (x y : 𝒜.obj T), x * y = y * x)
  (𝒰₀ : Cover.{w'} X) (h₀ : Cov 𝒰₀) (cof : ∀ 𝒱, Cov 𝒱 → Nonempty (𝒰₀.Refines 𝒱))

/-- Pull a cover-cocycle back to the cofinal cover, along a chosen refinement. -/
noncomputable def toCofinalAux (x : CoverCocycle 𝒜 Cov) : H2 𝒰₀.obj 𝒜 :=
  let ρ := (cof x.cov x.adm).some
  (x.c.pull ρ.r ρ.f).class

include hcomm in
/-- The class pulled back to `𝒰₀` does not depend on the refinement. -/
theorem pull_class_eq {𝒱 : Cover.{w'} X} (c : TwoCocycle 𝒱.obj 𝒜) (ρ ρ' : 𝒰₀.Refines 𝒱) :
    (c.pull ρ.r ρ.f).class = (c.pull ρ'.r ρ'.f).class :=
  (TwoCocycle.class_eq_iff hcomm _ _).2 (pullTwoCocycle_rel_of_two_refinements hcomm c _ _ _ _)

include hcomm in
theorem toCofinalAux_step {x y : CoverCocycle 𝒜 Cov} (h : CoverCocycle.Step x y) :
    toCofinalAux 𝒰₀ cof x = toCofinalAux 𝒰₀ cof y := by
  cases h with
  | refine x 𝒱 h𝒱 ρ =>
    unfold toCofinalAux
    dsimp only
    set σ := (cof 𝒱 h𝒱).some
    rw [pull_class_eq hcomm 𝒰₀ x.c (cof x.cov x.adm).some (Cover.Refines.comp σ ρ)]
    congr 1
    apply TwoCocycle.ext_cochain
    ext j k l T a b d
    exact (TwoCocycle.pull_pull_ev σ ρ x.c j k l a b d).symm
  | coh 𝒰 h𝒰 c₁ c₂ hr =>
    unfold toCofinalAux
    exact (TwoCocycle.class_eq_iff hcomm _ _).2 (hr.pull _ _)

/-- **The map `Ȟ² → H²(𝒰₀)`** to a cofinal admissible cover. -/
noncomputable def toCofinal : CechH2 𝒜 Cov → H2 𝒰₀.obj 𝒜 :=
  Quot.lift (toCofinalAux 𝒰₀ cof) (fun _ _ h => toCofinalAux_step hcomm 𝒰₀ cof h)

include hcomm in
theorem toCofinal_toCech (z : H2 𝒰₀.obj 𝒜) :
    toCofinal hcomm 𝒰₀ cof (H2.toCech 𝒰₀ h₀ z) = z := by
  induction z using Quot.ind with
  | mk c =>
    show toCofinalAux 𝒰₀ cof ⟨𝒰₀, h₀, c⟩ = c.class
    unfold toCofinalAux
    dsimp only
    rw [pull_class_eq hcomm 𝒰₀ c _ (Cover.Refines.id 𝒰₀)]
    congr 1
    apply TwoCocycle.ext_cochain
    ext j k l T a b d
    simp [Cover.Refines.id]

include hcomm h₀ in
theorem toCech_toCofinal (x : CechH2 𝒜 Cov) :
    H2.toCech 𝒰₀ h₀ (toCofinal hcomm 𝒰₀ cof x) = x := by
  induction x using Quot.ind with
  | mk y =>
    obtain ⟨𝒱, h𝒱, c⟩ := y
    exact cechClass_pull 𝒱 𝒰₀ h𝒱 h₀ _ c

/-- **`Ȟ²` is `H²` of a cofinal cover.** If an admissible cover `𝒰₀` refines every
admissible cover, the colimit `Ȟ²` is in bijection with `H²(𝒰₀)`. -/
noncomputable def cechH2EquivCofinal : CechH2 𝒜 Cov ≃ H2 𝒰₀.obj 𝒜 where
  toFun := toCofinal hcomm 𝒰₀ cof
  invFun := H2.toCech 𝒰₀ h₀
  left_inv := toCech_toCofinal hcomm 𝒰₀ h₀ cof
  right_inv := toCofinal_toCech hcomm 𝒰₀ h₀ cof

end QOU.CentralExtension.CechGerbe
