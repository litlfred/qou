import QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor.LgTaylor

/-!
# `WhiteheadWindowTaylor`, step 10 of 16: `rho_h_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadWindowTaylor.lean`.

Archimedean step: T3 rho_h_le
-/

namespace QOU.Knot.WhiteheadInner
open Real
open QOU.Knot.FigureEightVolume

theorem rho_h_le {N : ℕ} (hN : 0 < N) {ρ : ℝ} (hρ : 24 * ρ ≤ N) :
    ρ * (π / N) ≤ π / 24 := by
  have hNpos : (0 : ℝ) < N := by exact_mod_cast hN
  rw [← mul_div_assoc, div_le_div_iff₀ hNpos (by norm_num)]
  nlinarith [Real.pi_pos]

end QOU.Knot.WhiteheadInner
