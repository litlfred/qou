import QOU.Transcendental.MathlibExt.KhesinClosed.PlanarIntegrals.LintegralScaleLe

/-!
# Three planar integrals: `exists_lintegral_ratio_le`

One step towards `lintegral_major_le`; see `PlanarIntegrals.lean`.

Archimedean step: T3 exists_lintegral_ratio_le
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology ENNReal

/-- `∫∫ κ / (κ |x| + |y|)` over a square is bounded for `κ ≤ K`. -/
theorem exists_lintegral_ratio_le (K R : ℝ) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ κ : ℝ, 0 ≤ κ → κ ≤ K →
    ∫⁻ x in Icc (-R) R, ∫⁻ y in Icc (-R) R, ENNReal.ofReal (κ / (κ * |x| + |y|)) ≤ C := by
  let f : ℝ → ℝ≥0∞ := fun x => ENNReal.ofReal (|x| ^ (-(1 / 2) : ℝ))
  have hf : Measurable f := by fun_prop
  have hfin : ∫⁻ x in Icc (-R) R, f x ≠ ⊤ := by
    have h1 : IntervalIntegrable (fun x : ℝ => |x| ^ (-(1 / 2) : ℝ)) volume (-R) R := by
      have h2 : IntervalIntegrable (fun x : ℝ => |x| ^ (-(1 / 2) : ℝ)) volume 0 |R| := by
        refine (intervalIntegral.intervalIntegrable_rpow' (r := -(1 / 2)) (by norm_num)).congr ?_
        intro x hx
        rw [uIoc_of_le (abs_nonneg R)] at hx
        beta_reduce
        rw [abs_of_pos hx.1]
      have h3 : IntervalIntegrable (fun x : ℝ => |x| ^ (-(1 / 2) : ℝ)) volume (-|R|) 0 := by
        rw [IntervalIntegrable.iff_comp_neg]; simpa using h2.symm
      refine (h3.trans h2).mono_set ?_
      rw [uIcc_of_le (by linarith [abs_nonneg R] : -|R| ≤ |R|)]
      exact uIcc_subset_Icc ⟨neg_le_neg (le_abs_self R), neg_le_abs R⟩
        ⟨neg_abs_le R, le_abs_self R⟩
    refine ne_top_of_le_ne_top ?_ (lintegral_mono' (Measure.restrict_mono
      (Icc_subset_uIcc) le_rfl) le_rfl)
    have h2 := (intervalIntegrable_iff' (by simp)).1 h1
    exact (h2.lintegral_lt_top).ne
  refine ⟨ENNReal.ofReal (K ^ (1 / 2 : ℝ)) * ((∫⁻ x in Icc (-R) R, f x) * ∫⁻ x in Icc (-R) R, f x),
    ENNReal.mul_ne_top ENNReal.ofReal_ne_top (ENNReal.mul_ne_top hfin hfin), fun κ h0 hK => ?_⟩
  have hK0 : 0 ≤ K := h0.trans hK
  have key : ∀ x y : ℝ, x ≠ 0 → y ≠ 0 → ENNReal.ofReal (κ / (κ * |x| + |y|)) ≤
      ENNReal.ofReal (K ^ (1 / 2 : ℝ)) * (f x * f y) := fun x y x0 y0 => by
    rw [← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity)]
    refine ENNReal.ofReal_le_ofReal ?_
    have hx := (abs_pos.2 x0).le
    have hy := (abs_pos.2 y0).le
    have hx0 := abs_pos.2 x0
    have hy0 := abs_pos.2 y0
    rcases h0.eq_or_lt with h | h
    · rw [← h, zero_div]; positivity
    rw [Real.rpow_neg hx, Real.rpow_neg hy, ← Real.sqrt_eq_rpow, ← Real.sqrt_eq_rpow,
      ← Real.sqrt_eq_rpow, ← mul_inv, ← Real.sqrt_mul hx, div_le_iff₀ (by positivity),
      ← div_eq_mul_inv, div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
    have h1 : √κ ≤ √K := Real.sqrt_le_sqrt hK
    have h2 : √κ * √(|x| * |y|) ≤ κ * |x| + |y| := by
      rw [← Real.sqrt_mul h0, Real.sqrt_le_left (by positivity)]
      nlinarith [mul_nonneg h0 hx, mul_nonneg (mul_nonneg h0 hx) hy, sq_nonneg (κ * |x| - |y|)]
    calc κ * √(|x| * |y|) = √κ * (√κ * √(|x| * |y|)) := by
          rw [← mul_assoc, Real.mul_self_sqrt h0]
      _ ≤ √K * (κ * |x| + |y|) := by gcongr
  have hne : ∀ᵐ x : ℝ, x ≠ 0 := (countable_singleton (0 : ℝ)).ae_notMem _
  calc _ ≤ ∫⁻ x in Icc (-R) R, ∫⁻ y in Icc (-R) R,
        ENNReal.ofReal (K ^ (1 / 2 : ℝ)) * (f x * f y) :=
        lintegral_mono_ae ((ae_restrict_of_ae hne).mono fun x hx =>
          lintegral_mono_ae ((ae_restrict_of_ae hne).mono fun y hy => key x y hx hy))
    _ = _ := by
      simp_rw [lintegral_const_mul _ (hf.const_mul _), lintegral_const_mul _ hf]
      rw [lintegral_const_mul _ (hf.mul_const _), lintegral_mul_const _ hf]

end MathlibExt.KhesinClosed
