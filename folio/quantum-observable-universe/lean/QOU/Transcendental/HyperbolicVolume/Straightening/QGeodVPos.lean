import QOU.Transcendental.HyperbolicVolume.Straightening.CausalGeodV

set_option autoImplicit false

/-!
# Straightening of singular simplices: `Q_geodV_pos`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `Q_geodV_pos`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

theorem Q_geodV_pos (p q : H3) (s : unitInterval) : 0 < Q (geodV p q s) := by
  have h0 := unitInterval.nonneg s
  have h1 := unitInterval.le_one s
  have hA := (causal_hyp p).smul (sub_nonneg.2 h1)
  have hB := (causal_hyp q).smul h0
  rcases lt_or_le (s : ℝ) 1 with hs | hs
  · have := Q_add_ge hA hB
    rw [Q_smul, Q_hyp, mul_one] at this
    exact lt_of_lt_of_le (pow_pos (by linarith) 2) this
  · have := Q_add_ge hB hA
    rw [Q_smul, Q_hyp, mul_one, add_comm] at this
    exact lt_of_lt_of_le (pow_pos (by linarith) 2) this

end QOU.HyperbolicVolume
