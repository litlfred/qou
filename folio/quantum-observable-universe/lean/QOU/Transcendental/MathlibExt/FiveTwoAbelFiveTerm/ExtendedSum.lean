import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.ExtendedTargets

/-!
# `FiveTwoAbelFiveTerm`, step 16 of 16: `extended_sum`

Split from `QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm`. Names and namespaces are unchanged.

Archimedean step: `extended_sum`
-/

set_option autoImplicit false

namespace FiveTwoAbelFiveTerm
open QPochhammer DilogReflection FiveTwoRogersReflection
open Filter Topology
variable {x y : ℝ}

open FiveTwoRogersExtend in
/-- **The level-7 sum: `Σₖ (2·L(wₖ) + L(−wₖ)) = π²/2`.**

`17 + 5 - 1 = 21 = 3·7`, so the sevens cancel and the sum is `3·L(1) = π²/2`.

This is the cyclotomic-side identity the 5₂ saddle sum rule reduces to — now a
theorem about the corpus's own dilogarithm, given only that `x` is the root of
`x³ - 2x² - x + 1` in `(1/2, 1)`. -/
theorem extended_sum {x : ℝ} (hx : x ^ 3 - 2 * x ^ 2 - x + 1 = 0)
    (hlo : 1 / 2 < x) (hhi : x < 1) :
    (2 * extend (Real.pi ^ 2 / 6) rogersL (1 / (1 - x))
        + extend (Real.pi ^ 2 / 6) rogersL (-(1 / (1 - x))))
      + (2 * extend (Real.pi ^ 2 / 6) rogersL x + extend (Real.pi ^ 2 / 6) rogersL (-x))
      + (2 * extend (Real.pi ^ 2 / 6) rogersL ((x - 1) / x)
        + extend (Real.pi ^ 2 / 6) rogersL (-((x - 1) / x)))
      = Real.pi ^ 2 / 2 := by
  obtain ⟨h1, h2, h3⟩ := extended_targets hx hlo hhi
  linarith

end FiveTwoAbelFiveTerm


