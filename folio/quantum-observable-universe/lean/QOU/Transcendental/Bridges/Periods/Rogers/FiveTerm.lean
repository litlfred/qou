import QOU.Transcendental.Bridges.Periods.Rogers
import QOU.Transcendental.Bridges.Periods.Rogers.ZetaTwo
import QOU.Transcendental.Realisation.AgreeOfTendsto
import QOU.Transcendental.MathlibExt.Polylog.FiveTerm.RogersLFiveTermAdd

/-!
# Abel's five-term relation on rational cuts

`RogersFiveTerm` of `QOU.Core.DilogAtlas` holds: for rational `0 < x, y < 1` the rational towers
`∑ 2L(x_i)` over the pentagon `x, y, (1 − x)/(1 − xy), 1 − xy, (1 − y)/(1 − xy)` and `6ζ(2)` agree. The
statement is about rational numbers. The proof compares the two real limits, by the real five-term
relation and the reflection.

Archimedean step: T2 rogersFiveTerm

-- Ref: [rogers1907] Rogers, On function sum theorems connected with the series Σ xⁿ/n², Proc. London Math. Soc. (2) 4 (1907) 169-189.
-/

namespace QOU.Transcendental.Bridges.Periods.Rogers

open QOU.Core.DilogAtlas QOU.Transcendental.Realisation.AgreeOfTendsto FiveTwoRogersReflection

/-- **The five-term relation of the Rogers dilogarithm on rational cuts.** -/
theorem rogersFiveTerm : RogersFiveTerm := fun x y hx0 hx1 hy0 hy1 => by
  have hxy : 0 < x * y := mul_pos hx0 hy0
  have hxy1 : x * y < 1 := by nlinarith
  have hu : 0 < 1 - x * y := by linarith
  have ha0 : 0 < (1 - x) / (1 - x * y) := div_pos (by linarith) hu
  have ha1 : (1 - x) / (1 - x * y) < 1 := by rw [div_lt_one hu]; nlinarith
  have hb0 : 0 < (1 - y) / (1 - x * y) := div_pos (by linarith) hu
  have hb1 : (1 - y) / (1 - x * y) < 1 := by rw [div_lt_one hu]; nlinarith
  refine agree_of_tendsto (a := Real.pi ^ 2) ?_ ?_
  · have h := ((((tendsto_twoL hx0 hx1).add (tendsto_twoL hy0 hy1)).add (tendsto_twoL ha0 ha1)).add
      (tendsto_twoL hu (by linarith))).add (tendsto_twoL hb0 hb1)
    have h5 := Polylog.FiveTerm.rogersL_fiveTerm_add (x := (x : ℝ)) (y := (y : ℝ))
      (by exact_mod_cast hx0) (by exact_mod_cast hx1) (by exact_mod_cast hy0) (by exact_mod_cast hy1)
    have hr : ∀ t : ℚ, 0 < t → t < 1 →
        rogersL (t : ℝ) + rogersL (1 - (t : ℝ)) = Real.pi ^ 2 / 6 := fun t h0 h1 =>
      rogersL_reflection (by exact_mod_cast h0) (by exact_mod_cast h1)
    have r1 := hr _ ha0 ha1
    have r2 := hr _ hxy hxy1
    have r3 := hr _ hb0 hb1
    have hu' : (1 : ℝ) - x * y ≠ 0 := by exact_mod_cast hu.ne'
    have e1 : (1 : ℝ) - (((1 - x) / (1 - x * y) : ℚ) : ℝ) = x * (1 - y) / (1 - x * y) := by
      push_cast; rw [eq_div_iff hu', sub_mul, div_mul_cancel₀ _ hu']; ring
    have e3 : (1 : ℝ) - (((1 - y) / (1 - x * y) : ℚ) : ℝ) = y * (1 - x) / (1 - x * y) := by
      push_cast; rw [eq_div_iff hu', sub_mul, div_mul_cancel₀ _ hu']; ring
    rw [e1] at r1
    rw [e3] at r3
    have e : 2 * rogersL (x : ℝ) + 2 * rogersL (y : ℝ) +
        2 * rogersL (((1 - x) / (1 - x * y) : ℚ) : ℝ) + 2 * rogersL ((1 - x * y : ℚ) : ℝ) +
        2 * rogersL (((1 - y) / (1 - x * y) : ℚ) : ℝ) = Real.pi ^ 2 := by
      have e2 : ((1 - x * y : ℚ) : ℝ) = 1 - ((x * y : ℚ) : ℝ) := by push_cast; ring
      have e4 : ((x * y : ℚ) : ℝ) = x * y := by push_cast; ring
      rw [e2]
      rw [← e4] at h5
      rw [e4] at h5 r2 ⊢
      linear_combination 2 * h5 + 2 * r1 + 2 * r2 + 2 * r3
    rw [e] at h
    exact_mod_cast h
  · have h := tendsto_twoZetaTwo.const_mul 3
    rw [show 3 * (Real.pi ^ 2 / 3) = Real.pi ^ 2 by ring] at h
    exact_mod_cast h

end QOU.Transcendental.Bridges.Periods.Rogers
