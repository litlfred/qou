import QOU.Transcendental.MathlibExt.KhesinClosed.LineAngle.DistLower

/-!
# A curve turns around a point by a bounded angle: `cross_upper`

One step towards `exists_angle_le`; see `LineAngle.lean`.

Archimedean step: T3 cross_upper
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- The cross product, near the closest point. -/
lemma cross_upper {K σ : ℝ} {E E₀ v v₀ : E3} (hK : 0 ≤ K)
    (hv : ‖v‖ ≤ K) (hv₀ : ‖v₀‖ ≤ K) (h1 : ‖E - E₀ - σ • v₀‖ ≤ K * σ ^ 2)
    (h2 : ‖v - v₀‖ ≤ K * |σ|) : ‖E ⨯₃ v‖ ≤ 2 * K * ‖E₀‖ + 4 * K ^ 2 * σ ^ 2 := by
  have e : E ⨯₃ v = E₀ ⨯₃ v + (σ • v₀) ⨯₃ (v - v₀) + (E - E₀ - σ • v₀) ⨯₃ v := by
    simp only [map_sub, LinearMap.sub_apply, map_smul, LinearMap.smul_apply, cross_self,
      smul_zero]
    abel
  rw [e]
  refine (norm_add₃_le).trans ?_
  have a1 := norm_cross_le E₀ v
  have a2 := norm_cross_le (σ • v₀) (v - v₀)
  have a3 := norm_cross_le (E - E₀ - σ • v₀) v
  have b1 := mul_le_mul_of_nonneg_left hv (norm_nonneg E₀)
  have b2 : ‖σ • v₀‖ * ‖v - v₀‖ ≤ (|σ| * K) * (K * |σ|) := by
    rw [norm_smul, Real.norm_eq_abs]
    exact mul_le_mul (mul_le_mul_of_nonneg_left hv₀ (abs_nonneg _)) h2 (norm_nonneg _)
      (by positivity)
  have b3 : ‖E - E₀ - σ • v₀‖ * ‖v‖ ≤ (K * σ ^ 2) * K :=
    mul_le_mul h1 hv (norm_nonneg _) (by positivity)
  have b4 : (|σ| * K) * (K * |σ|) = K ^ 2 * σ ^ 2 := by rw [← sq_abs σ]; ring
  nlinarith

end MathlibExt.KhesinClosed
