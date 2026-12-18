import QOU.Transcendental.Zeta.HasseFractionalDividedPower
import QOU.Transcendental.Zeta.HasseFractionalDividedPower.HasDerivAtSub

/-!
# `HasseFractionalDividedPower`, step 2 of 5: `gamma_mul_delta_eq_integral`

Split from `QOU.Transcendental.Zeta.HasseFractionalDividedPower` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `HasseFractionalDividedPower.lean`, which holds step 1.

Archimedean step: T3 gamma_mul_delta_eq_integral
-/

namespace QOU.Transcendental.Zeta.HasseFractionalDividedPower
open Set MeasureTheory Complex
open QOU.Transcendental.Zeta.HasseConvergence

/-- **`Γ(s) Δ_n(s) = ∫₀¹ u^n ℓ(u)^{s−1} du`**, by `u = 1 − e^{−t}` in `mellin_kernel`. -/
theorem gamma_mul_delta_eq_integral (n : ℕ) {s : ℂ} (hs : 0 < s.re) :
    Gamma s * delta n s =
      ∫ u in Ioo (0 : ℝ) 1, (u : ℂ) ^ n * ((-Real.log (1 - u) : ℝ) : ℂ) ^ (s - 1) := by
  rw [← mellin_kernel n hs, ← image_sub,
    integral_image_eq_integral_abs_deriv_smul measurableSet_Ioi
      (fun t _ => (hasDerivAt_sub t).hasDerivWithinAt) injOn_sub, mellin]
  refine setIntegral_congr_fun measurableSet_Ioi fun t _ => ?_
  rw [neg_log_one_sub_sub, abs_of_pos (Real.exp_pos _), kernel]
  simp only [sub, smul_eq_mul, Complex.real_smul]
  push_cast
  ring

end QOU.Transcendental.Zeta.HasseFractionalDividedPower
