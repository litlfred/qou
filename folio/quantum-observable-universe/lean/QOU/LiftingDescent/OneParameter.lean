/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.AdicDeformationOneParameter
import QOU.LiftingDescent.DeformationClasses

/-!
# The undeformed sheaf deformation

For a sheaf `𝒪` of flat commutative algebras over a Noetherian ring `k`, power series with coefficients in `𝒪` are
a sheaf deformation of `𝒪` over `k[[X]]` (`SheafDeformation.series`), so the definitions of
`QOU.LiftingDescent.DeformationClasses` are inhabited for every such `𝒪`. Flatness
is necessary, since `𝒪 = 𝒪[[X]]/(X)`, and it is automatic over a field.

No `sorry`, no axiom, no empirical input.

-- Ref: [yekutieli2015-twisted-dq] §1 (bean qou-glgn)
-/

set_option autoImplicit false

universe w u

namespace QOU.LiftingDescent

open CategoryTheory Opposite TopologicalSpace MathlibExt.AdicDeformation

variable {X : Type u} [TopologicalSpace X] {k : Type w} [CommRing k]

/-- `𝒪` as a presheaf of algebras over `k[[X]]` on which `X` acts as zero. -/
noncomputable def atZero (𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{w} k) :
    (Opens X)ᵒᵖ ⥤ CommAlgCat.{w} (PowerSeries k) where
  obj T := CommAlgCat.of _ (AtZero k (𝒪.obj T))
  map f := CommAlgCat.ofHom (AtZero.map k (𝒪.map f).hom)
  map_id T := CommAlgCat.hom_ext <| AlgHom.ext fun (x : 𝒪.obj T) =>
    congrArg (fun F => F.hom x) (𝒪.map_id T)
  map_comp {T _ _} f g := CommAlgCat.hom_ext <| AlgHom.ext fun (x : 𝒪.obj T) =>
    congrArg (fun F => F.hom x) (𝒪.map_comp f g)

/-- Power series with coefficients in `𝒪`. -/
noncomputable def series (𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{w} k) :
    (Opens X)ᵒᵖ ⥤ AlgCat.{w} (PowerSeries k) where
  obj T := AlgCat.of _ (Series k (𝒪.obj T))
  map f := AlgCat.ofHom (Series.map k (𝒪.map f).hom)
  map_id T := AlgCat.hom_ext _ <| AlgHom.ext fun (x : Series k (𝒪.obj T)) =>
    PowerSeries.ext fun n => (Series.coeff_map k _ x n).trans
      (congrArg (fun F => F.hom (PowerSeries.coeff n (x : PowerSeries (𝒪.obj T)))) (𝒪.map_id T))
  map_comp {T _ _} f g := AlgCat.hom_ext _ <| AlgHom.ext fun (x : Series k (𝒪.obj T)) =>
    PowerSeries.ext fun n => (Series.coeff_map k _ x n).trans
      ((congrArg (fun F => F.hom (PowerSeries.coeff n (x : PowerSeries (𝒪.obj T))))
        (𝒪.map_comp f g)).trans (((Series.coeff_map k _ _ n).trans
          (congrArg _ (Series.coeff_map k _ x n))).symm))

/-- Power series glue coefficient by coefficient. -/
theorem series_hasGluing {𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{w} k} (h : HasGluing ⊤ (asAlg 𝒪)) :
    HasGluing ⊤ (series 𝒪) := by
  intro K T hT V hV hc s hs
  let σ : ∀ j, PowerSeries (𝒪.obj (op (V j))) := s
  let κ : ∀ (_ : ℕ) j, 𝒪.obj (op (V j)) := fun n j =>
    PowerSeries.coeff (R := 𝒪.obj (op (V j))) n (σ j)
  have hκ : ∀ (n : ℕ) (i j : K) ⦃W : Opens X⦄ (a : W ⟶ V i) (b : W ⟶ V j),
      (𝒪.map a.op).hom (κ n i) = (𝒪.map b.op).hom (κ n j) := fun n i j W a b => by
    have e : (Series.map k (𝒪.map a.op).hom (σ i) : PowerSeries (𝒪.obj (op W))) =
        Series.map k (𝒪.map b.op).hom (σ j) := hs i j a b
    have e' := congrArg (PowerSeries.coeff n) e
    erw [Series.coeff_map, Series.coeff_map] at e'
    exact e'
  have glue := fun n => h T hT V hV hc (fun j => κ n j) (hκ n)
  choose t ht hu using glue
  let t' : ℕ → 𝒪.obj (op T) := t
  refine ⟨(PowerSeries.mk t' : PowerSeries (𝒪.obj (op T))), fun j => ?_, fun y hy => ?_⟩
  · refine PowerSeries.ext fun n => (Series.coeff_map k _ _ n).trans ?_
    rw [PowerSeries.coeff_mk]
    exact ht n j
  · refine PowerSeries.ext fun n => Eq.trans ?_ (PowerSeries.coeff_mk n t').symm
    refine hu n _ fun j => ?_
    have e : (Series.map k (𝒪.map (homOfLE (hV j)).op).hom y : PowerSeries (𝒪.obj (op (V j)))) =
        σ j := hy j
    have e' := congrArg (PowerSeries.coeff n) e
    erw [Series.coeff_map] at e'
    exact e'

/-- **The undeformed sheaf deformation** `𝒪[[X]]`. -/
noncomputable def SheafDeformation.series [IsNoetherianRing k]
    (𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{w} k) (h𝒪 : IsFlatPresheaf k 𝒪)
    (h : HasGluing ⊤ (asAlg 𝒪)) :
    SheafDeformation (Ideal.span {(PowerSeries.X : PowerSeries k)}) (atZero 𝒪) where
  A := LiftingDescent.series 𝒪
  π T := Series.eval k (𝒪.obj T)
  π_map _ x := Series.eval_map k _ _ x
  gluing := series_hasGluing h
  locally_formal := ⟨PUnit, fun _ => ⊤, iSup_const, fun _ T _ _ =>
    h𝒪.isAdicDeformation_series (op T)⟩

end QOU.LiftingDescent
