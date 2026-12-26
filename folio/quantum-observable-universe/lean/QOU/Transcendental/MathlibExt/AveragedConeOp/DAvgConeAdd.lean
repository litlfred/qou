import QOU.Transcendental.MathlibExt.AveragedConeOp.DAvgConeApply

/-!
# The average of the cone operators over a compact set of vertices, step 8 of 9: `d_avgCone_add`

The overview is in `QOU.Transcendental.MathlibExt.AveragedConeOp`.

Archimedean step: T3 `SmoothForms.d_avgCone_add`
-/

namespace MathlibExt.SmoothForms

open Poincare ManifoldForms Set TopologicalSpace MeasureTheory CompactParameter
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E} {n : ℕ}

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] [MeasurableSpace P] [BorelSpace P]
  (μ : Measure P) [IsFiniteMeasureOnCompacts μ] {K : Set P} (v : P →L[ℝ] E)

/-- The homotopy formula in positive degree. -/
theorem d_avgCone_add (hμ : μ.real K = 1) (hU : Convex ℝ (U : Set E)) (hK : IsCompact K)
    (hKU : MapsTo v K U) (η : smoothForms F U (n + 1)) :
    d (avgCone μ v hU hK hKU η) + avgCone μ v hU hK hKU (d η) = η := by
  ext1 x hx
  rw [Submodule.coe_add, Pi.add_apply, d_avgCone_apply μ v hU hK hKU η hx,
    avgCone_apply μ v hU hK hKU _ hx, ← eq_sub_iff_add_eq]
  have h₁ : ∫ _ in K, η.1 x ∂μ = η.1 x := by rw [setIntegral_const, hμ, one_smul]
  have h₂ := integral_sub (integrableOn_const (C := η.1 x) hK.measure_lt_top.ne)
    (integrableOn_cone μ v hU hK hKU (d η) hx)
  rw [h₁] at h₂
  rw [← h₂]
  refine setIntegral_congr_fun hK.measurableSet fun p hp => ?_
  have h := congrArg (fun θ => θ.1 x) (d_coneOp_add hU ⟨v p, hKU hp⟩ η)
  change (d (coneOp hU ⟨v p, hKU hp⟩ η)).1 x + (coneOp hU ⟨v p, hKU hp⟩ (d η)).1 x = η.1 x at h
  rw [coneOp_apply _ _ _ hx, d_apply _ hx, show extDeriv (coneOp hU ⟨v p, hKU hp⟩ η).1 x = _ from
    (ofFun_eventuallyEq (contDiffOn_cone U.isOpen (hU.starConvex (hKU hp)) η.2.1) hx).extDeriv_eq]
    at h
  exact eq_sub_of_add_eq h

end MathlibExt.SmoothForms
