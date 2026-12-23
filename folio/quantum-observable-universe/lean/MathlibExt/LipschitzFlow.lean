import Mathlib.Analysis.Calculus.ContDiff.RCLike

/-!
# A smooth field with compact support is Lipschitz

Used for the global flow in `QOU/Transcendental/MathlibExt/ReebFlow/Flow/`.
-/

set_option autoImplicit false

open Set Topology
open scoped ContDiff NNReal

namespace MathlibExt.LipschitzFlow

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {v : E → E}

theorem exists_lipschitz (hv : ContDiff ℝ ∞ v) (hc : HasCompactSupport v) :
    ∃ C : ℝ≥0, LipschitzWith C v := hv.lipschitzWith_of_hasCompactSupport hc (by simp)

end MathlibExt.LipschitzFlow
