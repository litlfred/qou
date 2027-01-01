import QOU.Transcendental.Bridges.Periods.Rogers
import QOU.Transcendental.Bridges.Periods.Rogers.ZetaTwo
import QOU.Transcendental.Realisation.AgreeOfTendsto

/-!
# The Rogers reflection on rational cuts

`RogersReflection` of `QOU.Core.DilogAtlas` holds: for rational `0 < x < 1` the rational towers
`2L(x) + 2L(1 − x)` and `2ζ(2)` agree. The statement is about rational numbers. The proof compares the two
real limits, by the real reflection `L(x) + L(1 − x) = π²/6`.

Archimedean step: T2 rogersReflection

-- Ref: [rogers1907] Rogers, On function sum theorems connected with the series Σ xⁿ/n², Proc. London Math. Soc. (2) 4 (1907) 169-189.
-/

namespace QOU.Transcendental.Bridges.Periods.Rogers

open QOU.Core.DilogAtlas QOU.Transcendental.Realisation.AgreeOfTendsto FiveTwoRogersReflection

/-- **The Rogers reflection on rational cuts.** -/
theorem rogersReflection : RogersReflection := fun x h0 h1 => by
  refine agree_of_tendsto ?_ tendsto_twoZetaTwo
  have h := (tendsto_twoL h0 h1).add (tendsto_twoL (x := 1 - x) (by linarith) (by linarith))
  have hr := rogersL_reflection (x := (x : ℝ)) (by exact_mod_cast h0) (by exact_mod_cast h1)
  have e : 2 * rogersL (x : ℝ) + 2 * rogersL ((1 - x : ℚ) : ℝ) = Real.pi ^ 2 / 3 := by
    push_cast
    linear_combination 2 * hr
  rw [e] at h
  exact_mod_cast h

end QOU.Transcendental.Bridges.Periods.Rogers
