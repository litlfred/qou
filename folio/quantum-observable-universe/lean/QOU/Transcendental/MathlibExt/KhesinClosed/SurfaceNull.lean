import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Geometry.Manifold.MFDeriv.Atlas

/-!
# The image of a surface in a 3-manifold is a null set

`f` is a differentiable map from a set of the plane to a `3`-manifold `M`, and `ν` is a measure
on `M` that has a density in every chart. Then `ν` of the image is zero (`measure_image_eq_zero`).

So the points whose orbit meets a given curve form a null set: they are the points
`g_{-s} (γ t)`, and these depend on the two numbers `s` and `t`.

Archimedean step: T2 the image of a set under a map with zero determinant is a null set
-/

set_option autoImplicit false

open MeasureTheory Set
open scoped Manifold

namespace MathlibExt.KhesinClosed

abbrev E3 := EuclideanSpace ℝ (Fin 3)
abbrev E2 := EuclideanSpace ℝ (Fin 2)

/-- The first two coordinates. -/
noncomputable def proj2 : E3 →L[ℝ] E2 :=
  LinearMap.toContinuousLinearMap
    { toFun := fun x => !₂[x 0, x 1]
      map_add' := fun x y => by ext i; fin_cases i <;> simp
      map_smul' := fun c x => by ext i; fin_cases i <;> simp }

lemma proj2_surjective : Function.Surjective proj2 := fun y => by
  refine ⟨!₂[y 0, y 1, 0], ?_⟩
  ext i
  fin_cases i <;> simp [proj2]

/-- In `ℝ³` the image of a set of the plane under a differentiable map is a null set. -/
lemma volume_image_eq_zero {f : E2 → E3} {s : Set E2} (hf : DifferentiableOn ℝ f s) :
    volume (f '' s) = 0 := by
  have e : f '' s = (f ∘ proj2) '' (proj2 ⁻¹' s) := by
    rw [image_comp, image_preimage_eq s proj2_surjective]
  rw [e]
  refine addHaar_image_eq_zero_of_det_fderivWithin_eq_zero volume
    (f' := fun x => (fderivWithin ℝ f s (proj2 x)).comp proj2) (fun x hx => ?_) fun x _ => ?_
  · exact (hf (proj2 x) hx).hasFDerivWithinAt.comp x proj2.hasFDerivAt.hasFDerivWithinAt
      (mapsTo_preimage _ _)
  · by_contra h
    have h1 := LinearMap.bot_lt_ker_of_det_eq_zero (f := (((fderivWithin ℝ f s (proj2 x)).comp
      proj2 : E3 →L[ℝ] E3) : E3 →ₗ[ℝ] E3))
    have h2 : Module.finrank ℝ E3 ≤ Module.finrank ℝ E2 := by
      refine LinearMap.finrank_le_finrank_of_injective (f := (proj2 : E3 →ₗ[ℝ] E2)) ?_
      have h3 := (LinearMap.equivOfDetNeZero _ h).injective
      exact Function.Injective.of_comp (f := (fderivWithin ℝ f s (proj2 x))) h3
    simp at h2

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I 1 M] [MeasurableSpace M]

/-- **The image of a surface is a null set.** -/
theorem measure_image_eq_zero [OpensMeasurableSpace M] [SecondCountableTopology M]
    {ν : Measure M}
    (hν : ∀ x₀ : M, (ν.restrict (extChartAt I x₀).source).map (extChartAt I x₀) ≪ volume)
    {f : E2 → M} {s : Set E2} (hf : MDifferentiableOn 𝓘(ℝ, E2) I f s) : ν (f '' s) = 0 := by
  refine measure_null_of_locally_null _ fun x _ => ?_
  set e := extChartAt I x
  have ho : IsOpen e.source := isOpen_extChartAt_source x
  refine ⟨f '' s ∩ e.source, inter_mem_nhdsWithin _ (extChartAt_source_mem_nhds x), ?_⟩
  set A : Set E3 := (e ∘ f) '' (s ∩ f ⁻¹' e.source)
  have hA : volume A = 0 := by
    refine volume_image_eq_zero fun z hz => ?_
    have h1 : MDifferentiableAt I 𝓘(ℝ, E3) e (f z) :=
      mdifferentiableAt_extChartAt (by simpa [e] using hz.2)
    exact (h1.comp_mdifferentiableWithinAt z
      ((hf z hz.1).mono inter_subset_left)).differentiableWithinAt
  have hm : AEMeasurable e (ν.restrict e.source) :=
    (continuousOn_extChartAt x).aemeasurable ho.measurableSet
  have h2 : ν.restrict e.source (e ⁻¹' A) = 0 :=
    le_antisymm ((Measure.le_map_apply hm A).trans (hν x hA).le) (zero_le _)
  refine measure_mono_null ?_ (le_antisymm ((Measure.le_restrict_apply _ _).trans h2.le)
    (zero_le _))
  rintro _ ⟨⟨z, hz, rfl⟩, h3⟩
  exact ⟨⟨z, ⟨hz, h3⟩, rfl⟩, h3⟩

end MathlibExt.KhesinClosed
