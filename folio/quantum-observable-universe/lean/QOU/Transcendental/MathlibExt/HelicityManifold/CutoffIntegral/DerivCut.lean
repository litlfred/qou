import QOU.Transcendental.MathlibExt.HelicityManifold.CutoffIntegral.ContDiffCut

/-!
# Cutoffs near the wall of a half space: `deriv_cut`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `deriv_cut`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff

namespace MathlibExt.HelicityManifold

local notation "V3" => EuclideanSpace ℝ (Fin 3)

lemma deriv_cut (n : ℕ) (t : ℝ) :
    deriv (cut n) t = (n + 1) * deriv Real.smoothTransition ((n + 1) * t - 1) := by
  have h1 : HasDerivAt (fun t : ℝ => ((n : ℝ) + 1) * t - 1) ((n : ℝ) + 1) t := by
    simpa using ((hasDerivAt_id t).const_mul ((n : ℝ) + 1)).sub_const 1
  have h2 : DifferentiableAt ℝ Real.smoothTransition ((n + 1) * t - 1) :=
    (Real.smoothTransition.contDiff (n := 1)).differentiable (by simp) _
  exact (h2.hasDerivAt.comp t h1).deriv.trans (mul_comm _ _)

end MathlibExt.HelicityManifold
