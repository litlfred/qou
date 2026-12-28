import QOU.Transcendental.MathlibExt.KhesinClosed.Families.FamComp

/-!
# Families of curves that start at the points of the manifold: `IsCurve.contMDiff`

One step towards `fam_orbit`; see `Families.lean`.

Archimedean step: T1 IsCurve.contMDiff
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] {ν : Measure M} {P : Type*}
variable {m : M} {a b : P → M → ℝ → M}
variable [IsManifold I ∞ M]

omit [MeasurableSpace M] in
/-- An integral curve of a smooth field is of class `C¹`. -/
lemma IsCurve.contMDiff {ξ : Field I M} (hξ : SmoothField ∞ ξ)
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {c : ℝ → M} (h : IsCurve ξ c) :
    ContMDiff 𝓘(ℝ, ℝ) I 1 c := fun t => by
  refine contMDiffAt_iff_target.2 ⟨h.continuous.continuousAt, contMDiffAt_iff_contDiffAt.2 ?_⟩
  let e := extChartAt I (c t)
  have h1 : ∀ᶠ s in 𝓝 t, c s ∈ e.source ∧ e.target ∈ 𝓝 (e (c s)) := by
    have h2 : ∀ᶠ y in 𝓝 (c t), y ∈ e.source ∧ e.target ∈ 𝓝 (e y) :=
      inter_mem (extChartAt_source_mem_nhds (I := I) (c t))
        ((continuousAt_extChartAt (I := I) (c t)).eventually
          (eventually_mem_nhds_iff.2 (target_mem_nhds (hI (c t)))))
    exact h.continuous.continuousAt.eventually h2
  refine contDiffAt_one_iff.2 ⟨fun s => (1 : ℝ →L[ℝ] ℝ).smulRight (coord ξ (c t) (e (c s))), _, h1,
    fun s hs => ?_, fun s hs => (h.hasDerivAt hs.1).hasFDerivAt⟩
  have h2 : ContinuousAt (coord ξ (c t)) (e (c s)) := (hξ (c t)).continuousOn.continuousAt hs.2
  have h3 : ContinuousAt (fun s => e (c s)) s := (h.hasDerivAt hs.1).continuousAt
  have h4 : ContinuousAt (fun s => coord ξ (c t) (e (c s))) s :=
    ContinuousAt.comp (g := coord ξ (c t)) (f := fun s => e (c s)) h2 h3
  exact ((ContinuousLinearMap.smulRightL ℝ ℝ _ (1 : ℝ →L[ℝ] ℝ)).continuous.continuousAt.comp
    h4).continuousWithinAt

end

end MathlibExt.KhesinClosed
