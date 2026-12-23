import QOU.Transcendental.MathlibExt.AveragedConeOp.AvgConeApply

/-!
# The average of the cone operators over a compact set of vertices, step 7 of 9: `d_avgCone_apply`

The overview is in `QOU.Transcendental.MathlibExt.AveragedConeOp`.

Archimedean step: T3 `SmoothForms.d_avgCone_apply`
-/

namespace MathlibExt.SmoothForms

open Poincare ManifoldForms Set TopologicalSpace MeasureTheory CompactParameter
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E} {n : ℕ}

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] [MeasurableSpace P] [BorelSpace P]
  (μ : Measure P) [IsFiniteMeasureOnCompacts μ] {K : Set P} (v : P →L[ℝ] E)

theorem d_avgCone_apply (hU : Convex ℝ (U : Set E)) (hK : IsCompact K) (hKU : MapsTo v K U)
    (η : smoothForms F U (n + 1)) {x : E} (hx : x ∈ U) :
    (d (avgCone μ v hU hK hKU η)).1 x = ∫ p in K, extDeriv (cone (v p) η.1) x ∂μ := by
  rw [d_apply _ hx]
  refine (ofFun_eventuallyEq (contDiffOn_integral_cone μ v hU hK hKU η) hx).extDeriv_eq.trans ?_
  exact extDeriv_integral μ hK (U.isOpen.prod (U.isOpen.preimage v.continuous))
    ((contDiffOn_cone_comp v hU η).of_le (by simp)) fun p hp => ⟨hx, hKU hp⟩

end MathlibExt.SmoothForms
