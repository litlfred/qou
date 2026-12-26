import QOU.Core.HyperbolicVolume.TruncatedCorners
import QOU.Core.HyperbolicVolume.SixJSymbol
import QOU.Core.HyperbolicVolume.TruncatedGram
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The signs of the cofactors: `neg_sin_mul_sin_lt`

A step of `GramSign.lean`.

Archimedean step: T3 neg_sin_mul_sin_lt
-/

set_option autoImplicit false

open Real

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

theorem neg_sin_mul_sin_lt {b c d : ℝ} (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d) (h : b + c + d < π) :
    -(sin b * sin c) < cos b * cos c + cos d := by
  have h1 : cos (π - d) < cos (b - c) := by
    rw [← cos_abs (b - c)]
    refine cos_lt_cos_of_nonneg_of_le_pi (abs_nonneg _) (by linarith) ?_
    rw [abs_lt]; constructor <;> linarith
  rw [cos_pi_sub, cos_sub] at h1
  linarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
