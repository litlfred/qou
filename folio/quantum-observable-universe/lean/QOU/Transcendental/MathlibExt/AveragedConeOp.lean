import QOU.Transcendental.MathlibExt.AveragedConeOp.DAvgConeAdd

/-!
# The average of the cone operators over a compact set of vertices

Let `U` be a convex open subset of a real normed space, let `K` be a compact set of measure `1` in a
normed space `P` with a measure, and let `v` be a continuous linear map from `P` that maps `K` to
`U`.  The average over `p ∈ K` of the cone operators with vertex `v(p)` maps smooth forms to smooth
forms, and it satisfies the homotopy formula of a cone operator, with the evaluation of a function
at the vertex replaced by the average of its values at the points `v(p)`.

* `SmoothForms.avgCone`: the average of the cone operators.
* `SmoothForms.d_avgCone_add`: the homotopy formula in positive degree.
* `SmoothForms.avgCone_d_zero`: the homotopy formula in degree zero.

Archimedean step: T3 `SmoothForms.avgCone_d_zero`
-/

namespace MathlibExt.SmoothForms

open Poincare ManifoldForms Set TopologicalSpace MeasureTheory CompactParameter
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E} {n : ℕ}

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] [MeasurableSpace P] [BorelSpace P]
  (μ : Measure P) [IsFiniteMeasureOnCompacts μ] {K : Set P} (v : P →L[ℝ] E)

/-- The homotopy formula in degree zero. -/
theorem avgCone_d_zero (hμ : μ.real K = 1) (hU : Convex ℝ (U : Set E)) (hK : IsCompact K)
    (hKU : MapsTo v K U) (η : smoothForms F U 0) {x : E} (hx : x ∈ U) :
    (avgCone μ v hU hK hKU (d η)).1 x = η.1 x - ∫ p in K, η.1 (v p) ∂μ := by
  rw [avgCone_apply μ v hU hK hKU _ hx]
  have h₁ : ∫ _ in K, η.1 x ∂μ = η.1 x := by rw [setIntegral_const, hμ, one_smul]
  have h₂ := integral_sub (integrableOn_const (C := η.1 x) hK.measure_lt_top.ne)
    ((η.2.1.continuousOn.comp v.continuous.continuousOn hKU).integrableOn_compact (μ := μ) hK)
  rw [h₁] at h₂
  refine Eq.trans ?_ h₂
  refine setIntegral_congr_fun hK.measurableSet fun p hp => ?_
  exact (coneOp_apply hU ⟨v p, hKU hp⟩ (d η) hx).symm.trans (coneOp_d_zero hU ⟨v p, hKU hp⟩ η hx)

end MathlibExt.SmoothForms
