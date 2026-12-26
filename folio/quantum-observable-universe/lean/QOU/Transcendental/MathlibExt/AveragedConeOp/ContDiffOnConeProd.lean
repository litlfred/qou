import QOU.Transcendental.MathlibExt.AveragedConeOp.ExtDerivIntegral

/-!
# The average of the cone operators over a compact set of vertices, step 2 of 9: `contDiffOn_cone_prod`

The overview is in `QOU.Transcendental.MathlibExt.AveragedConeOp`.

Archimedean step: T3 `SmoothForms.contDiffOn_cone_prod`
-/

namespace MathlibExt.SmoothForms

open Poincare ManifoldForms Set TopologicalSpace MeasureTheory CompactParameter
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E} {n : ℕ}

omit [CompleteSpace F] in
/-- The cone of a smooth form is a smooth function of the point and the vertex. -/
theorem contDiffOn_cone_prod (hU : Convex ℝ (U : Set E)) (η : smoothForms F U (n + 1)) :
    ContDiffOn ℝ ∞ (fun z : E × E => cone z.2 η.1 z.1) ((U : Set E) ×ˢ (U : Set E)) := by
  have hr : ContDiff ℝ ∞ (fun w : (E × E) × ℝ => ray w.1.2 (w.1.1, w.2)) :=
    (contDiff_snd.comp contDiff_fst).add (contDiff_snd.smul
      ((contDiff_fst.comp contDiff_fst).sub (contDiff_snd.comp contDiff_fst)))
  have hW : IsOpen ((fun w : (E × E) × ℝ => ray w.1.2 (w.1.1, w.2)) ⁻¹' (U : Set E)) :=
    U.isOpen.preimage hr.continuous
  have h₁ : ContDiffOn ℝ ∞ (fun w : (E × E) × ℝ => η.1 (ray w.1.2 (w.1.1, w.2)))
      ((fun w : (E × E) × ℝ => ray w.1.2 (w.1.1, w.2)) ⁻¹' (U : Set E)) :=
    η.2.1.comp hr.contDiffOn fun _ h => h
  have h₂ : ContDiff ℝ ∞ (fun w : (E × E) × ℝ => w.1.1 - w.1.2) :=
    (contDiff_fst.comp contDiff_fst).sub (contDiff_snd.comp contDiff_fst)
  have h₃ : ContDiff ℝ ∞ (fun w : (E × E) × ℝ => w.2 ^ n) := contDiff_snd.pow n
  exact contDiffOn_integral_unitInterval hW (U.isOpen.prod U.isOpen)
    (fun z hz t ht => ray_mem (hU.starConvex hz.2) hz.1 ht)
    (h₃.contDiffOn.smul (contDiffOn_curryLeft h₁ h₂.contDiffOn))

end MathlibExt.SmoothForms
