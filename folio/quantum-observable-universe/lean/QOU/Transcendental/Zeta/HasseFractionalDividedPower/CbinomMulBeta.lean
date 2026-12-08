import QOU.Transcendental.Zeta.HasseFractionalDividedPower.DividedPowerMul

/-!
# `HasseFractionalDividedPower`, step 4 of 8: `cbinom_mul_beta`

Split from `QOU.Transcendental.Zeta.HasseFractionalDividedPower` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HasseFractionalDividedPower.lean`.

Archimedean step: T3 cbinom_mul_beta
-/

namespace QOU.Transcendental.Zeta.HasseFractionalDividedPower
open Set MeasureTheory Complex
open QOU.Transcendental.Zeta.HasseConvergence

/-- **`C(a+b, a) = 1/((a+b+1) B(a+1, b+1))`**, Euler's Beta integral. -/
theorem cbinom_mul_beta {a b : ℂ} (ha : -1 < a.re) (hb : -1 < b.re) (hab : -1 < (a + b).re) :
    cbinom a b * ((a + b + 1) * betaIntegral (a + 1) (b + 1)) = 1 := by
  have h1 : 0 < (a + 1).re := by simp; linarith
  have h2 : 0 < (b + 1).re := by simp; linarith
  have hga : Gamma (a + 1) ≠ 0 := Gamma_ne_zero_of_re_pos h1
  have hgb : Gamma (b + 1) ≠ 0 := Gamma_ne_zero_of_re_pos h2
  have hgab : Gamma (a + b + 1) ≠ 0 := Gamma_ne_zero_of_re_pos (by simp at hab ⊢; linarith)
  have hB := Gamma_mul_Gamma_eq_betaIntegral h1 h2
  have hrec : Gamma (a + 1 + (b + 1)) = (a + b + 1) * Gamma (a + b + 1) := by
    rw [show a + 1 + (b + 1) = (a + b + 1) + 1 by ring, Gamma_add_one]
    intro h; rw [h] at hgab; simp at hgab
  rw [hrec] at hB
  rw [cbinom, div_mul_eq_mul_div, div_eq_one_iff_eq (mul_ne_zero hga hgb), hB]
  ring

end QOU.Transcendental.Zeta.HasseFractionalDividedPower
