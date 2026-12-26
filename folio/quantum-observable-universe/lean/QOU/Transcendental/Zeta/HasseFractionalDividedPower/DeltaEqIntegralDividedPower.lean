import QOU.Transcendental.Zeta.HasseFractionalDividedPower.GammaMulDeltaEqIntegral
import QOU.Transcendental.Zeta.HasseFractionalDividedPower
import QOU.Transcendental.Zeta.HasseFractionalDividedPower.HasDerivAtSub

/-!
# `HasseFractionalDividedPower`, step 3 of 5: `delta_eq_integral_dividedPower`

Split from `QOU.Transcendental.Zeta.HasseFractionalDividedPower` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `HasseFractionalDividedPower.lean`, which holds step 1.

Archimedean step: T3 delta_eq_integral_dividedPower
-/

namespace QOU.Transcendental.Zeta.HasseFractionalDividedPower
open Set MeasureTheory Complex
open QOU.Transcendental.Zeta.HasseConvergence

/-- **The Hasse term is the `n`-th moment of a divided power**:
`Δ_n(s) = ∫₀¹ u^n γ_{s−1}(ℓ(u)) du` for `Re s > 0`. -/
theorem delta_eq_integral_dividedPower (n : ℕ) {s : ℂ} (hs : 0 < s.re) :
    delta n s = ∫ u in Ioo (0 : ℝ) 1, (u : ℂ) ^ n * dividedPower (s - 1) (-Real.log (1 - u)) := by
  have hg : Gamma s ≠ 0 := Gamma_ne_zero_of_re_pos hs
  have h := gamma_mul_delta_eq_integral n hs
  simp only [dividedPower, sub_add_cancel, ← mul_div_assoc]
  rw [integral_div, ← h]
  field_simp

end QOU.Transcendental.Zeta.HasseFractionalDividedPower
