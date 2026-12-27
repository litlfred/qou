import QOU.Transcendental.MathlibExt.KhesinClosed.LineAngle.CrossUpper

/-!
# A curve turns around a point by a bounded angle: `angle_upper`

One step towards `exists_angle_le`; see `LineAngle.lean`.

Archimedean step: T3 angle_upper
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- The bound for the integrand. -/
lemma angle_upper {K c d σ N e : ℝ} (hc : 0 < c) (hd : 0 < d) (hK : 0 ≤ K)
    (he : (2 * d + c * |σ|) / 4 ≤ e) (hN : N ≤ 2 * K * d + 4 * K ^ 2 * σ ^ 2) :
    N / e ^ 2 ≤ (16 * K / c) * (2 * d * c / (2 * d + c * |σ|) ^ 2) + 64 * K ^ 2 / c ^ 2 := by
  have hσ := abs_nonneg σ
  have h0 : 0 < 2 * d + c * |σ| := by positivity
  have h1 : 0 < e := lt_of_lt_of_le (by positivity) he
  have h2 : ((2 * d + c * |σ|) / 4) ^ 2 ≤ e ^ 2 := pow_le_pow_left₀ (by positivity) he 2
  calc N / e ^ 2 ≤ (2 * K * d + 4 * K ^ 2 * σ ^ 2) / ((2 * d + c * |σ|) / 4) ^ 2 :=
        div_le_div₀ (by positivity) hN (by positivity) h2
    _ = (16 * K / c) * (2 * d * c / (2 * d + c * |σ|) ^ 2) +
          64 * K ^ 2 * (σ ^ 2 / (2 * d + c * |σ|) ^ 2) := by field_simp; ring
    _ ≤ _ := by
        have h3 : σ ^ 2 / (2 * d + c * |σ|) ^ 2 ≤ (c ^ 2)⁻¹ := by
          rw [div_le_iff₀ (by positivity), inv_mul_eq_div, le_div_iff₀ (by positivity),
            ← sq_abs σ, ← mul_pow]
          exact pow_le_pow_left₀ (by positivity) (by linarith) 2
        have := mul_le_mul_of_nonneg_left h3 (by positivity : 0 ≤ 64 * K ^ 2)
        rw [div_eq_mul_inv (64 * K ^ 2)]
        linarith

end MathlibExt.KhesinClosed
