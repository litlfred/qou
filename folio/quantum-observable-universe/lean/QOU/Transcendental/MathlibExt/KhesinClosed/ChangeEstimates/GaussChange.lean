import QOU.Transcendental.MathlibExt.KhesinClosed.ChangeEstimates.Det3AddThree

/-!
# Estimates under a change of charts: `gauss_change`

One step towards `cross_change`; see `ChangeEstimates.lean`.

Archimedean step: T2 gauss_change
-/

set_option autoImplicit false
open Filter Topology Set
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- **Gauss's density under a change of charts.** -/
theorem gauss_change {C : ℝ} {x y X Y : E3} {A B : E3 →L[ℝ] E3} (h : Change C x y X Y A B)
    (hxy : x ≠ y) (v w : E3) : |gauss X Y (A v) (B w)| ≤
      C ^ 3 * (6 * C ^ 3 + 12 * C ^ 3) * (|det3 (x - y) v w| / ‖x - y‖ ^ 3 +
        ‖v‖ * ‖w‖ / ‖x - y‖) := by
  have hC := h.nonneg
  have h0 : 0 < ‖x - y‖ := norm_pos_iff.2 (sub_ne_zero.2 hxy)
  have h1 : 0 < ‖X - Y‖ := by
    by_contra h2
    have := h.low
    rw [le_antisymm (not_lt.1 h2) (norm_nonneg _), mul_zero] at this
    linarith
  have h2 : |det3 (X - Y) (A v) (B w)| ≤
      18 * C ^ 3 * (|det3 (x - y) v w| + ‖x - y‖ ^ 2 * (‖v‖ * ‖w‖)) := by
    have e : det3 (X - Y) (A v) (B w) = det3 (A (x - y)) (A v) (A w) -
        det3 (A (x - y)) (A v) ((A - B) w) + det3 (X - Y - A (x - y)) (A v) (B w) := by
      have := det3_add₃ (A (x - y)) (X - Y - A (x - y)) (A v) (A w) ((A - B) w)
      rwa [add_sub_cancel, ContinuousLinearMap.sub_apply, sub_sub_cancel] at this
    have b1 := abs_det3_map_le hC A h.dA (x - y) v w
    have hv := A.le_of_opNorm_le h.dA v
    have b2 : ‖A (x - y)‖ * ‖A v‖ * ‖(A - B) w‖ ≤ (C * ‖x - y‖) * (C * ‖v‖) *
        (C * ‖x - y‖ * ‖w‖) := mul_le_mul (mul_le_mul (A.le_of_opNorm_le h.dA _) hv (norm_nonneg _)
      (by positivity)) ((A - B).le_of_opNorm_le h.dAB w) (norm_nonneg _) (by positivity)
    have b3 : ‖X - Y - A (x - y)‖ * ‖A v‖ * ‖B w‖ ≤ (C * ‖x - y‖ ^ 2) * (C * ‖v‖) * (C * ‖w‖) :=
      mul_le_mul (mul_le_mul h.taylor hv (norm_nonneg _) (by positivity))
        (B.le_of_opNorm_le h.dB w) (norm_nonneg _) (by positivity)
    have c2 := abs_det3_le' (A (x - y)) (A v) ((A - B) w)
    have c3 := abs_det3_le' (X - Y - A (x - y)) (A v) (B w)
    have c4 : 0 ≤ C ^ 3 * |det3 (x - y) v w| := by positivity
    have c5 : 0 ≤ C ^ 3 * (‖x - y‖ ^ 2 * (‖v‖ * ‖w‖)) := by positivity
    rw [e]
    refine (abs_add_le _ _).trans ((add_le_add (abs_sub _ _) le_rfl).trans ?_)
    linarith [show (C * ‖x - y‖) * (C * ‖v‖) * (C * ‖x - y‖ * ‖w‖) =
        C ^ 3 * (‖x - y‖ ^ 2 * (‖v‖ * ‖w‖)) by ring,
      show (C * ‖x - y‖ ^ 2) * (C * ‖v‖) * (C * ‖w‖) =
        C ^ 3 * (‖x - y‖ ^ 2 * (‖v‖ * ‖w‖)) by ring]
  have h3 : ‖x - y‖ ^ 3 ≤ C ^ 3 * ‖X - Y‖ ^ 3 := by
    rw [← mul_pow]; exact pow_le_pow_left₀ h0.le h.low 3
  refine (abs_gauss_le_det X Y (A v) (B w)).trans ?_
  set D := |det3 (x - y) v w| + ‖x - y‖ ^ 2 * (‖v‖ * ‖w‖) with hD
  calc |det3 (X - Y) (A v) (B w)| / ‖X - Y‖ ^ 3 ≤ 18 * C ^ 3 * D / ‖X - Y‖ ^ 3 := by gcongr
    _ ≤ C ^ 3 * (18 * C ^ 3 * D) / ‖x - y‖ ^ 3 := by
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        have := mul_le_mul_of_nonneg_left h3 (by positivity : 0 ≤ 18 * C ^ 3 * D)
        linarith
    _ = _ := by rw [hD]; field_simp; ring

end MathlibExt.KhesinClosed
