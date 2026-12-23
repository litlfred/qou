import QOU.Transcendental.MathlibExt.AveragedConeOp.ContDiffOnConeComp

/-!
# The average of the cone operators over a compact set of vertices, step 4 of 9: `integrableOn_cone`

The overview is in `QOU.Transcendental.MathlibExt.AveragedConeOp`.

Archimedean step: T3 `SmoothForms.integrableOn_cone`
-/

namespace MathlibExt.SmoothForms

open Poincare ManifoldForms Set TopologicalSpace MeasureTheory CompactParameter
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E} {n : ℕ}

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] [MeasurableSpace P] [BorelSpace P]
  (μ : Measure P) [IsFiniteMeasureOnCompacts μ] {K : Set P} (v : P →L[ℝ] E)

omit [CompleteSpace F] in
theorem integrableOn_cone (hU : Convex ℝ (U : Set E)) (hK : IsCompact K) (hKU : MapsTo v K U)
    (η : smoothForms F U (n + 1)) {x : E} (hx : x ∈ U) :
    IntegrableOn (fun p => cone (v p) η.1 x) K μ :=
  ((contDiffOn_cone_comp v hU η).continuousOn.comp (Continuous.prodMk_right x).continuousOn
    fun _ hp => ⟨hx, hKU hp⟩).integrableOn_compact hK

end MathlibExt.SmoothForms
