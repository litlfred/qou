/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import Mathlib.Tactic

/-!
# The linear binding form is not extensive: the ring half

The algebraic half of `QOU.Transcendental.Nuclear.LogFormUniqueness` (same namespace, same
declaration name). The linear form `B r = a (1 - r)` sends products of bond ratios to sums
only when `a = 0`: compare at `r₁ = r₂ = 2`, where extensivity reads `-3a = -2a`. Nothing
here needs `log` or continuity, so it holds over any ordered commutative ring.
-/

namespace QOU.Nuclear.LogFormUniqueness

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The linear form `B r = a (1 - r)` is extensive over positive ratios only if `a = 0`:
at `r₁ = r₂ = 2` extensivity says `a·(1 - 4) = 2·a·(1 - 2)`, that is `-3a = -2a`. -/
theorem linear_form_not_extensive_unless_zero (a : K)
    (hext : ∀ r₁ r₂ : K, 0 < r₁ → 0 < r₂ →
      a * (1 - r₁ * r₂) = a * (1 - r₁) + a * (1 - r₂)) :
    a = 0 := by
  have h := hext 2 2 (by norm_num) (by norm_num)
  linear_combination -h

end QOU.Nuclear.LogFormUniqueness
