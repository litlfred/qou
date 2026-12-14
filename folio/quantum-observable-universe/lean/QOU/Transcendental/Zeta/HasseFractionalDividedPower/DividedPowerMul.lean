import QOU.Transcendental.Zeta.HasseFractionalDividedPower.CbinomNatCast

/-!
# `HasseFractionalDividedPower`, step 3 of 8: `dividedPower_mul`

Split from `QOU.Transcendental.Zeta.HasseFractionalDividedPower` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HasseFractionalDividedPower.lean`.

Archimedean step: T3 dividedPower_mul
-/

namespace QOU.Transcendental.Zeta.HasseFractionalDividedPower
open Set MeasureTheory Complex
open QOU.Transcendental.Zeta.HasseConvergence

/-- **The divided-power law at complex index**: `γ_a(x) γ_b(x) = C(a+b, a) γ_{a+b}(x)` for
`x > 0` and `Re a, Re b, Re (a+b) > −1`. -/
theorem dividedPower_mul {a b : ℂ} (ha : -1 < a.re) (hb : -1 < b.re) (hab : -1 < (a + b).re)
    {x : ℝ} (hx : 0 < x) :
    dividedPower a x * dividedPower b x = cbinom a b * dividedPower (a + b) x := by
  have hga : Gamma (a + 1) ≠ 0 := Gamma_ne_zero_of_re_pos (by simp; linarith)
  have hgb : Gamma (b + 1) ≠ 0 := Gamma_ne_zero_of_re_pos (by simp; linarith)
  have hgab : Gamma (a + b + 1) ≠ 0 := Gamma_ne_zero_of_re_pos (by simp at hab ⊢; linarith)
  have hx0 : (x : ℂ) ≠ 0 := by exact_mod_cast hx.ne'
  rw [dividedPower, dividedPower, dividedPower, cbinom, cpow_add _ _ hx0]
  field_simp

end QOU.Transcendental.Zeta.HasseFractionalDividedPower
