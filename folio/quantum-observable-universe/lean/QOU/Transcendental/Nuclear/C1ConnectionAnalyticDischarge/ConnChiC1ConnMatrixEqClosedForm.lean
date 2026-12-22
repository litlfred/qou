import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.C1ConnEntryModelAnalyticAtOffPoles

/-!
# `C1ConnectionAnalyticDischarge`, step 33 of 33: `connChi_c1ConnMatrix_eq_closedForm`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 connChi_c1ConnMatrix_eq_closedForm
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- **THE HEADLINE THEOREM (`qou-c1ln` Row 6 — Exact Closed Form of `χ` Derived Analytically):**
For `1 < P` with `P ^ 4 < 5`, conjugate `0`-side exponents `t₁, t₂` (`t₂ = conj t₁`), real
canonical `∞`-side parameter `T` (`T² P⁶ = P⁴ - 1`), and `α := t₂ / T`, the analytic connection
cross-ratio `connChi (c1ConnMatrix P t₁ t₂ T z)` equals `c1ChiClosedForm P α z` **with constant
`C = 1` identically** on `Metric.ball 0 (P ^ 2)⁻¹ \ {0}` off the discrete zero/pole orbits. -/
theorem connChi_c1ConnMatrix_eq_closedForm {P : ℝ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5)
    {t₁ t₂ T : ℂ}
    (hfac : ∀ t : ℂ, C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = (t - t₁) * (t - t₂))
    (hconj : (starRingEnd ℂ) t₂ = t₁)
    (hT_real : T.im = 0)
    (hT : T ^ 2 * (((P ^ 2 : ℝ) : ℂ)) ^ 3 = (((P ^ 2 : ℝ) : ℂ)) ^ 2 - 1) :
    let α : ℂ := t₂ / T
    ∀ z ∈ Metric.ball (0 : ℂ) (P ^ 2)⁻¹ \ {(0 : ℂ)},
      qThetaC P z ≠ 0 →
      qThetaC P (z / t₁) ≠ 0 → qThetaC P (z / t₂) ≠ 0 →
      qThetaC P (z / T) ≠ 0 → qThetaC P (z / (-T)) ≠ 0 →
      qThetaC P (-z / α) ≠ 0 → qThetaC P (z / (starRingEnd ℂ) α) ≠ 0 →
      connChi (c1ConnMatrix P t₁ t₂ T z) = c1ChiClosedForm P α z := by
  intro α
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
  have ht₁_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₁ = 0 := by rw [hfac t₁]; ring
  have ht₂_ind : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₂ = 0 := by rw [hfac t₂]; ring
  obtain ⟨-, ht₁_im, ht₁_norm⟩ := zeroSideIndicial_root_structure hq1 hP5 ht₁_ind
  obtain ⟨-, -, ht₂_norm⟩ := zeroSideIndicial_root_structure hq1 hP5 ht₂_ind
  have ht₁_ne : t₁ ≠ 0 := by intro h0; rw [h0, norm_zero] at ht₁_norm; nlinarith
  have ht₂_ne : t₂ ≠ 0 := by intro h0; rw [h0, norm_zero] at ht₂_norm; nlinarith
  have hne : t₁ ≠ t₂ := by
    intro heq
    have him := congrArg Complex.im hconj
    rw [Complex.conj_im, heq] at him
    exact ht₁_im (by rw [heq]; linarith)
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hp_ne : p ≠ 0 := by rw [hpdef]; exact_mod_cast (pow_pos hP0 2).ne'
  have hT_ne : T ≠ 0 := by
    intro h0; rw [h0, sq, zero_mul, zero_mul] at hT
    have : p ^ 2 - 1 = (((P ^ 4 - 1 : ℝ)) : ℂ) := by rw [hpdef]; push_cast; ring
    rw [this] at hT
    exact (sub_pos.mpr hq1).ne' (by exact_mod_cast hT.symm)
  have hT_conj : (starRingEnd ℂ) T = T := by
    apply Complex.ext <;> simp [hT_real]
  have hα_conj : (starRingEnd ℂ) α = t₁ / T := by
    dsimp only [α]
    rw [map_div₀, hconj, hT_conj]
  have hα_ne : α ≠ 0 := div_ne_zero ht₂_ne hT_ne
  have hαb_ne : (starRingEnd ℂ) α ≠ 0 := by rw [hα_conj]; exact div_ne_zero ht₁_ne hT_ne
  have hprod : t₁ * t₂ = T ^ 2 * p ^ 3 := by
    have hv := ((C1ZeroSide.vieta ((P ^ 4 : ℝ) : ℂ) t₁ t₂).mp hfac).2
    have hqp : ((P ^ 4 : ℝ) : ℂ) = p ^ 2 := by rw [hpdef]; push_cast; ring
    rw [hqp, ← hT] at hv
    exact hv
  have hrel1 : t₁ / T = p ^ 3 / α := by
    dsimp only [α]
    rw [div_div_eq_mul_div, div_eq_div_iff hT_ne ht₂_ne]
    linear_combination hprod
  have hrel2 : t₂ / T = p ^ 3 / (starRingEnd ℂ) α := by
    rw [hα_conj, div_div_eq_mul_div, div_eq_div_iff hT_ne ht₁_ne]
    linear_combination hprod
  obtain ⟨c₀₀, c₁₀, hc₀₀_ne, hc₁₀_ne, hcf⟩ :=
    c1ConnMatrix_theta_closedForm hP1 hP5 hfac hne hT_real hT
  intro z hzD hθz hθ₁ hθ₂ hθTp hθTm hθmα hθpαb
  have hz0 : z ≠ 0 := by simpa using hzD.2
  obtain ⟨h00, h01, h10, h11⟩ := hcf z hzD hθz hθ₁ hθ₂
  unfold connChi c1ChiClosedForm
  rw [Ring.inverse_eq_inv, ← div_eq_mul_inv, h00, h01, h10, h11]
  have ha1 : (t₁ / T) * z = p ^ 3 * (z / α) := by rw [hrel1]; ring
  have ha2 : -(t₁ / T) * z = p ^ 3 * (-z / α) := by rw [hrel1]; ring
  have hb1 : t₂ / T * z = p ^ 3 * (z / (starRingEnd ℂ) α) := by rw [hrel2]; ring
  have hb2 : -(t₂ / T) * z = p ^ 3 * (-z / (starRingEnd ℂ) α) := by rw [hrel2]; ring
  rw [ha1, ha2, hb1, hb2,
    qThetaC_three_steps hP1 (div_ne_zero hz0 hα_ne),
    qThetaC_three_steps hP1 (div_ne_zero (neg_ne_zero.mpr hz0) hα_ne),
    qThetaC_three_steps hP1 (div_ne_zero hz0 hαb_ne),
    qThetaC_three_steps hP1 (div_ne_zero (neg_ne_zero.mpr hz0) hαb_ne)]
  have hp_raw : ((P ^ 2 : ℝ) : ℂ) ≠ 0 := hpdef ▸ hp_ne
  set A1 := qThetaC P (z / t₁)
  set A2 := qThetaC P (z / t₂)
  set Bz := qThetaC P z
  set BTp := qThetaC P (z / T)
  set BTm := qThetaC P (z / (-T))
  set N1 := qThetaC P (z / α)
  set N2 := qThetaC P (-z / (starRingEnd ℂ) α)
  set D1 := qThetaC P (-z / α)
  set D2 := qThetaC P (z / (starRingEnd ℂ) α)
  set u1 := z / α
  set u2 := z / (starRingEnd ℂ) α
  have hu1_0 : u1 ≠ 0 := div_ne_zero hz0 hα_ne
  have hu2_0 : u2 ≠ 0 := div_ne_zero hz0 hαb_ne
  have hneg1 : (-z / α) ^ 3 = -u1 ^ 3 := by dsimp [u1]; ring
  have hneg2 : (-z / (starRingEnd ℂ) α) ^ 3 = -u2 ^ 3 := by dsimp [u2]; ring
  rw [hneg1, hneg2]
  field_simp

end QOU.QBeta.C1Analytic
