import QOU.Transcendental.Zeta.HasseFractionalDividedPower.DividedPowerNatCast

/-!
# `HasseFractionalDividedPower`, step 2 of 8: `cbinom_natCast`

Split from `QOU.Transcendental.Zeta.HasseFractionalDividedPower` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HasseFractionalDividedPower.lean`.

Archimedean step: T1 cbinom_natCast
-/

namespace QOU.Transcendental.Zeta.HasseFractionalDividedPower
open Set MeasureTheory Complex
open QOU.Transcendental.Zeta.HasseConvergence

/-- The complex binomial coefficient `C(a+b, a) = Γ(a+b+1)/(Γ(a+1)Γ(b+1))`. -/
noncomputable def cbinom (a b : ℂ) : ℂ := Gamma (a + b + 1) / (Gamma (a + 1) * Gamma (b + 1))

theorem cbinom_natCast (a b : ℕ) : cbinom a b = ((a + b).choose a : ℂ) := by
  rw [cbinom, show (a : ℂ) + b + 1 = ((a + b : ℕ) : ℂ) + 1 by push_cast; ring,
    Gamma_nat_eq_factorial, Gamma_nat_eq_factorial, Gamma_nat_eq_factorial]
  have h := Nat.choose_mul_factorial_mul_factorial (Nat.le_add_right a b)
  rw [Nat.add_sub_cancel_left] at h
  have ha : (a.factorial : ℂ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos a).ne'
  have hb : (b.factorial : ℂ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos b).ne'
  rw [div_eq_iff (mul_ne_zero ha hb)]
  rw [← h]; push_cast; ring

end QOU.Transcendental.Zeta.HasseFractionalDividedPower
