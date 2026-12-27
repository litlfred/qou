import QOU.Transcendental.MathlibExt.KhesinClosed.MeanOfSums
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# Three planar integrals

Bounds, uniform in the parameters `d` and `κ`, for the integrals that bound how far two almost
straight curves turn around each other (`lintegral_major_le`).

Archimedean step: T3 lintegral_major_le
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology ENNReal

/-- `∫ m κ / (m + κ |x|)² dx ≤ 2`. -/
theorem lintegral_scale_le {m κ : ℝ} (hm : 0 < m) (hκ : 0 ≤ κ) :
    ∫⁻ x : ℝ, ENNReal.ofReal (m * κ / (m + κ * |x|) ^ 2) ≤ 2 := by
  have hd : ∀ x ∈ Ici (0 : ℝ), HasDerivAt (fun x => -(m / (m + κ * x))) (m * κ / (m + κ * x) ^ 2)
      x :=
    fun x hx => by
      have h0 : m + κ * x ≠ 0 := by
        have : 0 ≤ κ * x := mul_nonneg hκ hx
        positivity
      have h1 : HasDerivAt (fun x => m + κ * x) κ x := by
        simpa using ((hasDerivAt_id x).const_mul κ).const_add m
      refine ((hasDerivAt_const x m).div h1 h0).neg.congr_deriv ?_
      field_simp; ring
  have hhalf : ∫⁻ x in Ioi (0 : ℝ), ENNReal.ofReal (m * κ / (m + κ * |x|) ^ 2) ≤ 1 := by
    rw [setLIntegral_congr_fun (g := fun x => ENNReal.ofReal (m * κ / (m + κ * x) ^ 2))
      measurableSet_Ioi fun x hx => by beta_reduce; rw [abs_of_pos hx]]
    have hb : ∀ b : ℝ, 0 ≤ b → ∫⁻ x in Ioc 0 b, ENNReal.ofReal (m * κ / (m + κ * x) ^ 2) ≤ 1 := by
      intro b hb
      have hc : ContinuousOn (fun x => m * κ / (m + κ * x) ^ 2) (uIcc 0 b) := by
        refine continuousOn_const.div (by fun_prop) fun x hx => ?_
        rw [uIcc_of_le hb] at hx
        have : 0 ≤ κ * x := mul_nonneg hκ hx.1
        positivity
      rw [← ofReal_integral_eq_lintegral_ofReal
        ((intervalIntegrable_iff_integrableOn_Ioc_of_le hb).1 hc.intervalIntegrable)
        (Eventually.of_forall fun x => by positivity), ← intervalIntegral.integral_of_le hb,
        intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x hx => hd x (by
          rw [uIcc_of_le hb] at hx; exact hx.1)) hc.intervalIntegrable]
      refine ENNReal.ofReal_le_one.2 ?_
      have : 0 ≤ κ * b := mul_nonneg hκ hb
      have : 0 ≤ m / (m + κ * b) := by positivity
      simp only [mul_zero, add_zero, div_self hm.ne']
      linarith
    have hU : Ioi (0 : ℝ) = ⋃ n : ℕ, Ioc (0 : ℝ) n := by
      ext x; simp only [mem_Ioi, mem_iUnion, mem_Ioc]
      exact ⟨fun h => (exists_nat_ge x).imp fun n hn => ⟨h, hn⟩, fun ⟨_, h⟩ => h.1⟩
    rw [hU, setLIntegral_iUnion_of_directed _ (Monotone.directed_le fun i j h =>
      Ioc_subset_Ioc_right (by exact_mod_cast h))]
    exact iSup_le fun n => hb n n.cast_nonneg
  have hneg : ∫⁻ x in Iic (0 : ℝ), ENNReal.ofReal (m * κ / (m + κ * |x|) ^ 2) ≤ 1 := by
    rw [setLIntegral_congr Iio_ae_eq_Iic.symm]
    refine le_trans (le_of_eq ?_) hhalf
    have h1 := (Measure.measurePreserving_neg (volume : Measure ℝ)).setLIntegral_comp_preimage_emb
      (MeasurableEquiv.neg ℝ).measurableEmbedding
      (fun x => ENNReal.ofReal (m * κ / (m + κ * |x|) ^ 2)) (Ioi (0 : ℝ))
    simpa using h1
  rw [← lintegral_add_compl _ measurableSet_Ioi, compl_Ioi]
  exact (add_le_add hhalf hneg).trans (le_of_eq one_add_one_eq_two)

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

/-- The function that bounds the density of the linking integral of two almost straight curves:
`d` is their distance, `κ` the difference of their velocities. -/
noncomputable def major (d κ r a : ℝ) : ℝ :=
  1 + κ / (κ * |r| + |a|) + (d + κ * |r|) / (d + κ * |r| + |a|) ^ 2 +
    d * κ / (d + κ * |r| + |a|) ^ 3

lemma measurable_major (d κ : ℝ) : Measurable fun p : ℝ × ℝ => major d κ p.1 p.2 := by
  unfold major; fun_prop

lemma major_nonneg {d κ : ℝ} (hd : 0 ≤ d) (hκ : 0 ≤ κ) (r a : ℝ) : 0 ≤ major d κ r a := by
  unfold major; positivity

/-- The bound for the numerator, divided by the cube of the distance. -/
theorem div_le_major {d κ t x A B N W r a : ℝ} (hd : 0 < d) (hκ : 0 ≤ κ) (ht : t = |r|)
    (hx : x = |a|) (ht1 : t ≤ 1) (hA : 0 ≤ A) (hB : 0 ≤ B)
    (hN : N ≤ A * (d * κ + t * (d + κ) * (d + κ * t) + x * (d + κ * t) + x ^ 2 * (d + κ) + x ^ 3))
    (hW : d + κ * t + x ≤ B * W) : N / W ^ 3 ≤ 3 * A * B ^ 3 * major d κ r a := by
  have t0 : 0 ≤ t := ht ▸ abs_nonneg r
  have x0 : 0 ≤ x := hx ▸ abs_nonneg a
  have hkt : 0 ≤ κ * t := mul_nonneg hκ t0
  set m := d + κ * t with hm
  have m0 : 0 < m := by positivity
  set D := m + x with hD
  have D0 : 0 < D := by positivity
  have hBW : 0 < B * W := D0.trans_le hW
  have W0 : 0 < W := (pos_iff_pos_of_mul_pos hBW).1 (by
    rcases hB.eq_or_lt with h | h
    · rw [← h, zero_mul] at hBW; exact absurd hBW (lt_irrefl _)
    · exact h)
  have hmaj : major d κ r a = 1 + κ / (κ * t + x) + m / D ^ 2 + d * κ / D ^ 3 := by
    rw [major, ← ht, ← hx]
  have c0 : 0 ≤ κ / (κ * t + x) := by positivity
  have c1 : t * (d + κ) * m / D ^ 3 ≤ m / D ^ 2 := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have : t * (d + κ) ≤ D := by nlinarith
    calc t * (d + κ) * m * D ^ 2 ≤ D * m * D ^ 2 := by gcongr
      _ = _ := by ring
  have c2 : x * m / D ^ 3 ≤ m / D ^ 2 := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    calc x * m * D ^ 2 ≤ D * m * D ^ 2 := by gcongr; linarith
      _ = _ := by ring
  have c3 : x ^ 2 * d / D ^ 3 ≤ 1 := by
    rw [div_le_one (by positivity)]
    calc x ^ 2 * d ≤ D ^ 2 * D := by gcongr <;> linarith
      _ = _ := by ring
  have c4 : x ^ 2 * κ / D ^ 3 ≤ κ / (κ * t + x) := by
    rcases x0.eq_or_lt with h | h
    · have : x ^ 2 * κ / D ^ 3 = 0 := by rw [← h]; simp
      rw [this]; exact c0
    · rw [div_le_div_iff₀ (by positivity) (by positivity)]
      calc x ^ 2 * κ * (κ * t + x) ≤ D ^ 2 * κ * D := by gcongr <;> linarith
        _ = _ := by ring
  have c5 : x ^ 3 / D ^ 3 ≤ 1 := by
    rw [div_le_one (by positivity)]
    gcongr; linarith
  have c6 : (d * κ + t * (d + κ) * m + x * m + x ^ 2 * (d + κ) + x ^ 3) / D ^ 3 ≤
      3 * major d κ r a := by
    have : (d * κ + t * (d + κ) * m + x * m + x ^ 2 * (d + κ) + x ^ 3) / D ^ 3 =
        d * κ / D ^ 3 + t * (d + κ) * m / D ^ 3 + x * m / D ^ 3 + x ^ 2 * d / D ^ 3 +
          x ^ 2 * κ / D ^ 3 + x ^ 3 / D ^ 3 := by ring
    rw [this, hmaj]
    have : 0 ≤ d * κ / D ^ 3 := by positivity
    have : 0 ≤ m / D ^ 2 := by positivity
    linarith
  have hP : 0 ≤ d * κ + t * (d + κ) * m + x * m + x ^ 2 * (d + κ) + x ^ 3 := by positivity
  calc N / W ^ 3 ≤ A * (d * κ + t * (d + κ) * m + x * m + x ^ 2 * (d + κ) + x ^ 3) / W ^ 3 := by
        gcongr
    _ ≤ A * (d * κ + t * (d + κ) * m + x * m + x ^ 2 * (d + κ) + x ^ 3) * (B ^ 3 / D ^ 3) := by
        rw [div_eq_mul_inv]
        gcongr
        rw [inv_eq_one_div, div_le_div_iff₀ (by positivity) (by positivity), one_mul, ← mul_pow]
        gcongr
    _ = A * B ^ 3 * ((d * κ + t * (d + κ) * m + x * m + x ^ 2 * (d + κ) + x ^ 3) / D ^ 3) := by
        ring
    _ ≤ A * B ^ 3 * (3 * major d κ r a) := by gcongr
    _ = _ := by ring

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
