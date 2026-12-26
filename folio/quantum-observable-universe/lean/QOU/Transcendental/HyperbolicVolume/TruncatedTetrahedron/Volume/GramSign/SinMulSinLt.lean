import QOU.Core.HyperbolicVolume.TruncatedCorners
import QOU.Core.HyperbolicVolume.SixJSymbol
import QOU.Core.HyperbolicVolume.TruncatedGram
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The signs of the cofactors: `sin_mul_sin_lt`

A step of `GramSign.lean`.

Archimedean step: T3 sin_mul_sin_lt
-/

set_option autoImplicit false

open Real

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

theorem sin_mul_sin_lt {a b g : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hg : 0 ≤ g) (h : a + b + g < π) :
    sin b * sin g < cos a + cos g * cos b := by
  have h1 : cos (π - (b + g)) < cos a :=
    cos_lt_cos_of_nonneg_of_le_pi ha (by linarith) (by linarith)
  rw [cos_pi_sub, cos_add] at h1
  linarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
