import QOU.Transcendental.QCalculus.FigureEightResurgence.RatioDecay
import QOU.Transcendental.QCalculus.FigureEightResurgence.SinhLeMulCosh

/-!
# The hyperbolic quotients at the saddle

One step of the chain in `FigureEightResurgence.lean`.

The decay estimate with `x = 2/3`, and `sinh r ≤ r cosh r`.

Archimedean step: T3 ratio_bounds
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- The two hyperbolic quotients at the saddle are compared, and decay exponentially. -/
theorem ratio_bounds {s p c : ℝ} (hs : 0 < s) (hp : p = Real.sinh (2 / 3 * s) / Real.sinh s)
    (hc : c = s * Real.cosh (2 / 3 * s) / Real.sinh s) :
    c * (1 + s) ≤ 300 * Real.exp (-(1 / 6) * s) ∧ p ≤ c ∧ p * s ≤ c := by
  have S := Real.sinh_pos_iff.2 hs
  constructor
  · have r := ratio_decay (x := 2 / 3) hs (by norm_num)
    have e1 : c = s / Real.sinh s * Real.cosh (2 / 3 * s) := by rw [hc]; ring
    have e2 : 1 + s ≤ 12 * Real.exp (1 / 12 * s) := by linarith [Real.add_one_le_exp (1 / 12 * s)]
    calc _ ≤ (1 + 2 * s) * Real.exp (-((1 - 2 / 3) * s)) * (1 + s) := by rw [e1]; gcongr
      _ ≤ 2 * (1 + s) * Real.exp (-((1 - 2 / 3) * s)) * (1 + s) := by gcongr; linarith
      _ ≤ 2 * (12 * Real.exp (1 / 12 * s)) * Real.exp (-((1 - 2 / 3) * s)) * (12 * Real.exp (1 / 12 * s)) := by gcongr
      _ = 288 * (Real.exp (1 / 12 * s) * Real.exp (1 / 12 * s) * Real.exp (-((1 - 2 / 3) * s))) := by ring
      _ = 288 * Real.exp (-(1 / 6) * s) := by rw [← Real.exp_add, ← Real.exp_add]; ring_nf
      _ ≤ _ := by gcongr; norm_num
  · have h1 : Real.sinh (2 / 3 * s) ≤ Real.cosh (2 / 3 * s) := (Real.sinh_lt_cosh _).le
    have h2 : p * s ≤ c := by rw [hp, hc, div_mul_eq_mul_div, mul_comm]; gcongr
    have h3 : Real.sinh (2 / 3 * s) ≤ 2 / 3 * s * Real.cosh (2 / 3 * s) := by
      have := sinh_le_mul_cosh (r := 2 / 3 * s) (by positivity)
      exact this
    refine ⟨?_, h2⟩
    rw [hp, hc]
    gcongr
    refine h3.trans ?_
    have := mul_pos hs (Real.cosh_pos (2 / 3 * s))
    linarith

end QOU.QCalculus.FigureEightResurgence
