import QOU.Transcendental.MathlibExt.KhesinClosed.ChangeEstimates.GaussChange

/-!
# Estimates under a change of charts

A map of class `C²` near a compact set satisfies the second order Taylor estimate for all pairs of
points of the set (`exists_pair_estimates`). So a change of charts changes Gauss's density at most
by a constant factor and by a term of order `1/r` (`gauss_change`), and the same is true for the
cross product of a difference and a velocity (`cross_change`).

Archimedean step: T2 cross_change
-/

set_option autoImplicit false
open Filter Topology Set
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- **The cross product under a change of charts.** -/
theorem cross_change {C : ℝ} {x y X Y : E3} {A B : E3 →L[ℝ] E3} (h : Change C x y X Y A B)
    (hxy : x ≠ y) (v : E3) : ‖(X - Y) ⨯₃ A v‖ / ‖X - Y‖ ^ 2 ≤
      C ^ 2 * (6 * C ^ 2) * (‖(x - y) ⨯₃ v‖ / ‖x - y‖ ^ 2 + ‖v‖) := by
  have hC := h.nonneg
  have h0 : 0 < ‖x - y‖ := norm_pos_iff.2 (sub_ne_zero.2 hxy)
  have h1 : 0 < ‖X - Y‖ := by
    by_contra h2
    have := h.low
    rw [le_antisymm (not_lt.1 h2) (norm_nonneg _), mul_zero] at this
    linarith
  have h2 : ‖(X - Y) ⨯₃ A v‖ ≤ 6 * C ^ 2 * (‖(x - y) ⨯₃ v‖ + ‖x - y‖ ^ 2 * ‖v‖) := by
    have e : (X - Y) ⨯₃ A v = A (x - y) ⨯₃ A v + (X - Y - A (x - y)) ⨯₃ A v := by
      simp only [map_sub, LinearMap.sub_apply]; abel
    rw [e]
    refine (norm_add_le _ _).trans ?_
    have a1 := norm_cross_map_le hC A h.dA (x - y) v
    have a2 := norm_cross_le (X - Y - A (x - y)) (A v)
    have a3 : ‖X - Y - A (x - y)‖ * ‖A v‖ ≤ (C * ‖x - y‖ ^ 2) * (C * ‖v‖) :=
      mul_le_mul h.taylor (A.le_of_opNorm_le h.dA v) (norm_nonneg _) (by positivity)
    have a4 : 0 ≤ C ^ 2 * (‖x - y‖ ^ 2 * ‖v‖) := by positivity
    linarith [show (C * ‖x - y‖ ^ 2) * (C * ‖v‖) = C ^ 2 * (‖x - y‖ ^ 2 * ‖v‖) by ring]
  have h3 : ‖x - y‖ ^ 2 ≤ C ^ 2 * ‖X - Y‖ ^ 2 := by
    rw [← mul_pow]; exact pow_le_pow_left₀ h0.le h.low 2
  calc ‖(X - Y) ⨯₃ A v‖ / ‖X - Y‖ ^ 2
      ≤ 6 * C ^ 2 * (‖(x - y) ⨯₃ v‖ + ‖x - y‖ ^ 2 * ‖v‖) / ‖X - Y‖ ^ 2 := by gcongr
    _ ≤ C ^ 2 * (6 * C ^ 2 * (‖(x - y) ⨯₃ v‖ + ‖x - y‖ ^ 2 * ‖v‖)) / ‖x - y‖ ^ 2 := by
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        have := mul_le_mul_of_nonneg_left h3
          (by positivity : 0 ≤ 6 * C ^ 2 * (‖(x - y) ⨯₃ v‖ + ‖x - y‖ ^ 2 * ‖v‖))
        linarith
    _ = _ := by field_simp

end MathlibExt.KhesinClosed
