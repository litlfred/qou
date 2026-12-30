import QOU.Transcendental.MathlibExt.HelicityManifold.SmallNearWall
import QOU.Transcendental.MathlibExt.HelicityManifold.StripVolume
import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace

/-!
# Cutoffs near the wall of a half space: `contDiff_cut`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `contDiff_cut`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff

namespace MathlibExt.HelicityManifold

local notation "V3" => EuclideanSpace ℝ (Fin 3)

/-- A smooth function of `t` that is `0` for `t ≤ 1/(n+1)` and `1` for `2/(n+1) ≤ t`. -/
noncomputable def cut (n : ℕ) (t : ℝ) : ℝ := Real.smoothTransition ((n + 1) * t - 1)

lemma contDiff_cut (n : ℕ) : ContDiff ℝ 2 (cut n) :=
  (Real.smoothTransition.contDiff (n := 2)).comp
    ((contDiff_const.mul contDiff_id).sub contDiff_const)

end MathlibExt.HelicityManifold
