import QOU.Transcendental.MathlibExt.AveragedConeOp.IntegrableOnCone

/-!
# The average of the cone operators over a compact set of vertices, step 5 of 9: `contDiffOn_integral_cone`

The overview is in `QOU.Transcendental.MathlibExt.AveragedConeOp`.

Archimedean step: T3 `SmoothForms.contDiffOn_integral_cone`
-/

namespace MathlibExt.SmoothForms

open Poincare ManifoldForms Set TopologicalSpace MeasureTheory CompactParameter
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E} {n : ℕ}

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] [MeasurableSpace P] [BorelSpace P]
  (μ : Measure P) [IsFiniteMeasureOnCompacts μ] {K : Set P} (v : P →L[ℝ] E)

omit [CompleteSpace F] in
theorem contDiffOn_integral_cone (hU : Convex ℝ (U : Set E)) (hK : IsCompact K) (hKU : MapsTo v K U)
    (η : smoothForms F U (n + 1)) : ContDiffOn ℝ ∞ (fun x => ∫ p in K, cone (v p) η.1 x ∂μ) U :=
  contDiffOn_integral hK (U.isOpen.prod (U.isOpen.preimage v.continuous)) U.isOpen (fun _ hx _ hp => ⟨hx, hKU hp⟩)
    (contDiffOn_cone_comp v hU η)

end MathlibExt.SmoothForms
