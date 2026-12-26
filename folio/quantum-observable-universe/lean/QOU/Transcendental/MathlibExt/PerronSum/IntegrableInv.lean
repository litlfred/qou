import QOU.Transcendental.MathlibExt.PerronSum.IntegrableLine
import QOU.Transcendental.MathlibExt.PerronSum.NormInvLe

/-!
# Integrability of the Perron weight

Step of `QOU.Transcendental.MathlibExt.PerronSum`; bean qou-pddf.

Archimedean step: T2 integrable_inv
-/

set_option autoImplicit false

namespace PerronSum

open Filter Topology Asymptotics Set Complex MeasureTheory

/-- `1/(s (s + 1))` is integrable on every line `Re s = c > 0`. -/
theorem integrable_inv {c : ℝ} (hc : 0 < c) :
    MeasureTheory.Integrable fun t : ℝ => (((c : ℂ) + t * I) * ((c : ℂ) + t * I + 1))⁻¹ := by
  refine integrable_line (H := fun s => (s * (s + 1))⁻¹) (one_lt_two) ?_
    fun s hs => norm_inv_le hc hs.ge
  refine Continuous.inv₀ (by fun_prop) fun t => ?_
  have := ne_zero_of_re hc (s := c + t * I) (by simp)
  exact mul_ne_zero this.1 this.2

end PerronSum
