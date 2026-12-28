import QOU.Transcendental.MathlibExt.PowerStateIntegral.ResSerMajorant

/-!
# The series of residues tends to one

One step of `PowerStateIntegral.lean`.

Every term but the first contains `X`.

Archimedean step: T3 resSer_sub_one
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- The series is `1 + O(X)`, uniformly near `z = 1`, and holomorphic there. -/
theorem resSer_sub_one {a : ℕ} (ha : a ≠ 0) {q : ℂ} (hq : ‖q‖ < 1) {R : ℝ} (hR : 0 < R) : ∃ r > 0, ∃ C ≥ 0,
    (∀ X, DifferentiableOn ℂ (resSer a q X) (Metric.ball 1 r)) ∧
    ∀ X z : ℂ, ‖X‖ ≤ R → z ∈ Metric.ball (1 : ℂ) r → ‖resSer a q X z - 1‖ ≤ C * ‖X‖ := by
  obtain ⟨r, r0, nz, maj⟩ := resSer_majorant ha hq
  obtain ⟨u, hu, hb⟩ := maj R
  have u0 : ∀ m, 0 ≤ u m := fun m => (norm_nonneg _).trans (hb q 0 1 le_rfl (by simpa using hR.le) (Metric.mem_ball_self r0) m)
  refine ⟨r, r0, (∑' m, u m) / R, div_nonneg (tsum_nonneg u0) hR.le, fun X => ?_, fun X z hX hz => ?_⟩
  · obtain ⟨v, hv, hw⟩ := maj ‖X‖
    refine differentiableOn_tsum_of_summable_norm hv (fun m => ?_) Metric.isOpen_ball
      fun m z hz => hw q X z le_rfl le_rfl hz m
    refine DifferentiableOn.const_mul ?_ _
    unfold resCoef
    refine DifferentiableOn.fun_finset_prod fun j _ => ?_
    exact DifferentiableOn.div (by fun_prop) (by fun_prop) fun z hz => pow_ne_zero 3 (nz q le_rfl z hz j)
  have s : Summable fun m => X ^ m * resCoef a q z m := hu.of_norm_bounded (hb q X z le_rfl hX hz)
  have e : resSer a q X z - 1 = ∑' m, X ^ (m + 1) * resCoef a q z (m + 1) := by
    rw [resSer, s.tsum_eq_zero_add]; simp [resCoef]
  rw [e]
  have su : Summable fun m => u (m + 1) * (‖X‖ / R) := ((summable_nat_add_iff 1).2 hu).mul_right _
  refine (tsum_of_norm_bounded su.hasSum fun m => ?_).trans ?_
  · have h := hb q R z le_rfl (by simp [abs_of_pos hR]) hz (m + 1)
    rw [norm_mul, norm_pow] at h ⊢
    have n : ‖(R : ℂ)‖ = R := by simp [abs_of_pos hR]
    rw [n] at h
    have x1 : (‖X‖ / R) ^ (m + 1) ≤ ‖X‖ / R :=
      pow_le_of_le_one (by positivity) ((div_le_one hR).2 hX) m.succ_ne_zero
    calc ‖X‖ ^ (m + 1) * ‖resCoef a q z (m + 1)‖
        = (R ^ (m + 1) * ‖resCoef a q z (m + 1)‖) * (‖X‖ / R) ^ (m + 1) := by
          rw [div_pow]; field_simp
      _ ≤ u (m + 1) * (‖X‖ / R) := mul_le_mul h x1 (by positivity) (u0 _)
  · rw [tsum_mul_right, div_mul_eq_mul_div, mul_div_assoc]
    refine mul_le_mul_of_nonneg_right ?_ (by positivity)
    rw [hu.tsum_eq_zero_add]
    linarith [u0 0]

end Complex.Faddeev
