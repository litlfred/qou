import QOU.Transcendental.MathlibExt.KhesinClosed.PlanarIntegrals.DivLeMajor

/-!
# Three planar integrals

Bounds, uniform in the parameters `d` and `κ`, for the integrals that bound how far two almost
straight curves turn around each other (`lintegral_major_le`).

Archimedean step: T3 lintegral_major_le
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology ENNReal

/-- The integral of `major` over a square is bounded, uniformly in `d > 0` and `κ ≤ K`. -/
theorem lintegral_major_le (K R : ℝ) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ d κ : ℝ, 0 < d → 0 ≤ κ → κ ≤ K →
    ∫⁻ r in Icc (-R) R, ∫⁻ a in Icc (-R) R, ENNReal.ofReal (major d κ r a) ≤ C := by
  obtain ⟨C, hC, h⟩ := exists_lintegral_ratio_le K R
  set V : ℝ≥0∞ := volume (Icc (-R) R) with hV
  have hV' : V ≠ ⊤ := by rw [hV]; exact measure_Icc_lt_top.ne
  refine ⟨V * V + C + 2 * V + 4, by finiteness, fun d κ hd hκ hK => ?_⟩
  have m1 : Measurable fun p : ℝ × ℝ => ENNReal.ofReal (κ / (κ * |p.1| + |p.2|)) := by fun_prop
  have m2 : Measurable fun p : ℝ × ℝ =>
    ENNReal.ofReal ((d + κ * |p.1|) / (d + κ * |p.1| + |p.2|) ^ 2) := by fun_prop
  have m3 : Measurable fun p : ℝ × ℝ => ENNReal.ofReal (d * κ / (d + κ * |p.1| + |p.2|) ^ 3) := by
    fun_prop
  have hm : ∀ r, 0 < d + κ * |r| := fun r => by positivity
  have i2 : ∀ r, ∫⁻ a in Icc (-R) R, ENNReal.ofReal ((d + κ * |r|) / (d + κ * |r| + |a|) ^ 2) ≤ 2 :=
    fun r => (setLIntegral_le_lintegral _ _).trans
      (by simpa using lintegral_scale_le (hm r) zero_le_one)
  have i3 : ∀ r, ∫⁻ a in Icc (-R) R, ENNReal.ofReal (d * κ / (d + κ * |r| + |a|) ^ 3) ≤
      ENNReal.ofReal (d * κ / (d + κ * |r|) ^ 2) * 2 := fun r => by
    calc _ ≤ ∫⁻ a in Icc (-R) R, ENNReal.ofReal (d * κ / (d + κ * |r|) ^ 2) *
          ENNReal.ofReal ((d + κ * |r|) / (d + κ * |r| + |a|) ^ 2) := by
          refine lintegral_mono fun a => ?_
          rw [← ENNReal.ofReal_mul (by positivity)]
          refine ENNReal.ofReal_le_ofReal ?_
          have := hm r
          have ha := abs_nonneg a
          rw [div_mul_div_comm, div_le_div_iff₀ (by positivity) (by positivity)]
          have : (d + κ * |r|) ^ 2 * (d + κ * |r| + |a|) ^ 2 ≤
              (d + κ * |r|) * (d + κ * |r| + |a|) ^ 3 := by
            calc _ = (d + κ * |r|) * ((d + κ * |r|) * (d + κ * |r| + |a|) ^ 2) := by ring
              _ ≤ (d + κ * |r|) * ((d + κ * |r| + |a|) * (d + κ * |r| + |a|) ^ 2) := by
                exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right (by linarith)
                  (by positivity)) (by positivity)
              _ = _ := by ring
          calc _ ≤ d * κ * ((d + κ * |r|) * (d + κ * |r| + |a|) ^ 3) := by gcongr
            _ = _ := by ring
      _ ≤ _ := by
          rw [lintegral_const_mul _ (by fun_prop)]
          gcongr; exact i2 r
  have split : ∀ r a, ENNReal.ofReal (major d κ r a) = 1 + ENNReal.ofReal (κ / (κ * |r| + |a|)) +
      ENNReal.ofReal ((d + κ * |r|) / (d + κ * |r| + |a|) ^ 2) +
        ENNReal.ofReal (d * κ / (d + κ * |r| + |a|) ^ 3) := fun r a => by
    rw [major, ENNReal.ofReal_add (by positivity) (by positivity),
      ENNReal.ofReal_add (by positivity) (by positivity),
      ENNReal.ofReal_add (by positivity) (by positivity), ENNReal.ofReal_one]
  have inner : ∀ r, ∫⁻ a in Icc (-R) R, ENNReal.ofReal (major d κ r a) ≤
      V + (∫⁻ a in Icc (-R) R, ENNReal.ofReal (κ / (κ * |r| + |a|))) + 2 +
        ENNReal.ofReal (d * κ / (d + κ * |r|) ^ 2) * 2 := fun r => by
    simp_rw [split]
    rw [lintegral_add_right _ (by fun_prop), lintegral_add_right _ (by fun_prop),
      lintegral_add_right _ (by fun_prop), setLIntegral_one]
    exact add_le_add (add_le_add le_rfl (i2 r)) (i3 r)
  refine (lintegral_mono inner).trans ?_
  rw [lintegral_add_right _ (by fun_prop), lintegral_add_right _ (by fun_prop),
    lintegral_add_right _ (m1.lintegral_prod_right'), setLIntegral_const, setLIntegral_const,
    lintegral_mul_const _ (by fun_prop)]
  refine add_le_add (add_le_add (add_le_add le_rfl (h κ hκ hK)) le_rfl) ?_
  calc _ ≤ (2 : ℝ≥0∞) * 2 := by
        gcongr
        exact (setLIntegral_le_lintegral _ _).trans (lintegral_scale_le hd hκ)
    _ = 4 := by norm_num

end MathlibExt.KhesinClosed
