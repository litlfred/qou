/-
# Deconfinement root order from `h² = x`

`deconfinement_thresholds_and_tc_ordering` (Category6Cal3PionScaleMap) takes the order
`q_D < q_N` of the two deconfinement points as a hypothesis. Here it is derived: the points
are fixed by `h_D² = x_D`, `h_N² = x_N` with `h = q - q⁻¹`, and `h²` is strictly increasing
on `q > 1`, so `x_D < x_N` (which that file proves from the root equations) forces `q_D < q_N`.

The remaining hypothesis `q₀ < q_D` compares the model point with the substrate value `q₀`
and is left as a hypothesis.

Zero `sorry`, zero custom axioms.

-- Ref: [kassel1995] Kassel, Quantum Groups, Springer GTM 155 (1995), Ch. VI
-/
import QOU.Observations.Category6Cal3PionScaleMap

set_option autoImplicit false

namespace QOU.Observations.DeconfinementRootOrderFromHSq

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- `h = q - q⁻¹` is positive for `q > 1`. -/
theorem h_pos {q qInv : R} (hinv : q * qInv = 1) (hq : 1 < q) : 0 < q - qInv := by
  have hq0 : 0 < q := by linarith
  have hqi : 0 < qInv := by
    by_contra h; push_neg at h; nlinarith
  have : qInv < 1 := by nlinarith
  linarith

/-- `h = q - q⁻¹` is monotone on `q > 1`. -/
theorem h_mono {a aInv b bInv : R} (ha : a * aInv = 1) (hb : b * bInv = 1)
    (ha1 : 1 < a) (hab : a ≤ b) : a - aInv ≤ b - bInv := by
  have ha0 : 0 < a := by linarith
  have hb0 : 0 < b := by linarith
  have hai : 0 < aInv := by by_contra h; push_neg at h; nlinarith
  have hbi : 0 < bInv := by by_contra h; push_neg at h; nlinarith
  -- aInv - bInv = (b - a) * aInv * bInv ≥ 0
  have hkey : aInv - bInv = (b - a) * aInv * bInv := by
    linear_combination bInv * ha - aInv * hb
  have : 0 ≤ (b - a) * aInv * bInv := by
    have : 0 ≤ b - a := by linarith
    positivity
  linarith

/-- **`h²` order gives the point order.** If `h(q_D)² = x_D`, `h(q_N)² = x_N`, both points
exceed `1`, and `x_D < x_N`, then `q_D < q_N`. -/
theorem lt_of_hSq_lt {qD qDInv qN qNInv xD xN : R}
    (hD : qD * qDInv = 1) (hN : qN * qNInv = 1) (hN1 : 1 < qN)
    (hxD : (qD - qDInv) ^ 2 = xD) (hxN : (qN - qNInv) ^ 2 = xN) (hlt : xD < xN) :
    qD < qN := by
  by_contra hle
  push_neg at hle
  have hm := h_mono hN hD hN1 hle
  have hpN := h_pos hN hN1
  have : (qN - qNInv) ^ 2 ≤ (qD - qDInv) ^ 2 := by
    have := mul_le_mul hm hm hpN.le (by linarith)
    nlinarith
  linarith

/-- **Deconfinement thresholds with the root order derived.** Same conclusion as
`deconfinement_thresholds_and_tc_ordering`, with the hypothesis `q_D < q_N` replaced by the
defining equations `h(q_D)² = x_D`, `h(q_N)² = x_N` and `1 < q_N`. -/
theorem deconfinement_thresholds_of_hSq
    (xD xN q0 qD qDInv qN qNInv mPi : R)
    (hxD_pos : 0 < xD) (hxD_eq : (2 * xD + 3) ^ 2 = 19)
    (hxN_pos : 0 < xN) (hxN_eq : (xN + 1) ^ 2 = 3)
    (hq0 : 1 < q0) (hq0D : q0 < qD) (hN1 : 1 < qN)
    (hDinv : qD * qDInv = 1) (hNinv : qN * qNInv = 1)
    (hhD : (qD - qDInv) ^ 2 = xD) (hhN : (qN - qNInv) ^ 2 = xN) (hmPi : 0 < mPi) :
    1 < 2 * xD ∧ xD < xN ∧ xN < 1 ∧ 0 < qD - q0 ∧ qD - q0 < qN - q0 ∧
      (qD + qDInv) * mPi < (qN + qNInv) * mPi := by
  have h2xN_gt3 : 3 < 2 * (xN + 1) := by
    by_contra hle
    push_neg at hle
    have hsq : (2 * (xN + 1)) ^ 2 ≤ 3 ^ 2 := pow_le_pow_left₀ (by linarith) hle 2
    have h12 : (2 * (xN + 1)) ^ 2 = 12 := by linear_combination 4 * hxN_eq
    linarith
  have hsq19 : (2 * xD + 3) ^ 2 < (2 * xN + 3) ^ 2 := by
    have hid : (2 * xN + 3) ^ 2 = 4 * (xN + 1) ^ 2 + 4 * (xN + 1) + 1 := by ring
    rw [hxD_eq, hid, hxN_eq]
    linarith
  have hxDN : xD < xN := by
    by_contra hge
    push_neg at hge
    have hle2 : 2 * xN + 3 ≤ 2 * xD + 3 := by linarith
    have hsq : (2 * xN + 3) ^ 2 ≤ (2 * xD + 3) ^ 2 := pow_le_pow_left₀ (by linarith) hle2 2
    linarith
  exact QOU.Observations.Category6Cal3PionScaleMap.deconfinement_thresholds_and_tc_ordering
    xD xN q0 qD qDInv qN qNInv mPi hxD_pos hxD_eq hxN_pos hxN_eq hq0 hq0D
    (lt_of_hSq_lt hDinv hNinv hN1 hhD hhN hxDN) hDinv hNinv hmPi

end QOU.Observations.DeconfinementRootOrderFromHSq
