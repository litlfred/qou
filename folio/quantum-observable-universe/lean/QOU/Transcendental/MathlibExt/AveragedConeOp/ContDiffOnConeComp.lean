import QOU.Transcendental.MathlibExt.AveragedConeOp.ContDiffOnConeProd

/-!
# The average of the cone operators over a compact set of vertices, step 3 of 9: `contDiffOn_cone_comp`

The overview is in `QOU.Transcendental.MathlibExt.AveragedConeOp`.

Archimedean step: T3 `SmoothForms.contDiffOn_cone_comp`
-/

namespace MathlibExt.SmoothForms

open Poincare ManifoldForms Set TopologicalSpace MeasureTheory CompactParameter
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E} {n : ℕ}

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] [MeasurableSpace P] [BorelSpace P]
  (μ : Measure P) [IsFiniteMeasureOnCompacts μ] {K : Set P} (v : P →L[ℝ] E)

omit [CompleteSpace F] [MeasurableSpace P] [BorelSpace P] in
theorem contDiffOn_cone_comp (hU : Convex ℝ (U : Set E)) (η : smoothForms F U (n + 1)) :
    ContDiffOn ℝ ∞ (fun z : E × P => cone (v z.2) η.1 z.1) ((U : Set E) ×ˢ (v ⁻¹' U)) :=
  (contDiffOn_cone_prod hU η).comp (f := fun z : E × P => (z.1, v z.2))
    (contDiff_fst.prodMk (v.contDiff.comp contDiff_snd)).contDiffOn fun _ h => h

end MathlibExt.SmoothForms
