import QOU.Transcendental.MathlibExt.HelicityManifold.Independence.IsClosedFormIsPotential

/-!
# The helicity does not depend on the potential: `isClosedForm_sub`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `isClosedForm_sub`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The difference of two potentials of one field is closed. -/
lemma isClosedForm_sub {μ : ThreeForm I M} {ξ : Field I M} {α α' : OneForm I M}
    (h : IsPotential μ ξ α) (h' : IsPotential μ ξ α') : IsClosedForm fun x => α x - α' x := by
  refine ⟨fun x₀ v => (h.1 x₀ v).sub (h'.1 x₀ v), fun x₀ u hu v w => ?_⟩
  have hd : ∀ {γ : OneForm I M} (_ : SmoothOne γ) (v : E3),
      DifferentiableWithinAt ℝ (coeff1 γ x₀ v) (range I) u := fun hγ v =>
    ((hγ x₀ v u hu).differentiableWithinAt one_ne_zero).mono_of_mem_nhdsWithin
      (extChartAt_target_mem_nhdsWithin_of_mem hu)
  have hU : UniqueDiffWithinAt ℝ (range I) u :=
    I.uniqueDiffOn u (extChartAt_target_subset_range x₀ hu)
  have e : ∀ v, coeff1 (fun x => α x - α' x) x₀ v = coeff1 α x₀ v - coeff1 α' x₀ v := fun v => rfl
  have h1 := (h.2 x₀ u hu v w).symm.trans (h'.2 x₀ u hu v w)
  unfold dCoeff at h1 ⊢
  rw [e, e, fderivWithin_sub hU (hd h.1 w) (hd h'.1 w), fderivWithin_sub hU (hd h.1 v) (hd h'.1 v)]
  simp only [ContinuousLinearMap.sub_apply]
  linarith

end

end MathlibExt.HelicityManifold
