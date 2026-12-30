import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.RiemannSum.StepFEq

/-!
# Riemann sums with a logarithmic singularity: `riemann_log`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `riemann_log`
-/

set_option autoImplicit false

open Filter Topology Set MeasureTheory

namespace MathlibExt.MurakamiYokota

/-- **The Riemann sums of `log |2 cos b - 2 cos x|`, without the term nearest to the
singularity**, converge to the integral. -/
theorem riemann_log {b y : ℝ} (hb0 : b ≠ 0) (hb : |b| ≤ 1 / 10) (h0 : 0 < y) (hy : y ≤ 11 / 2)
    {h : ℕ → ℝ} (hh : ∀ᶠ N in atTop, 0 < h N) (hlim : Tendsto h atTop (𝓝 0)) {p : ℕ → ℕ}
    (hp : ∀ᶠ N in atTop, |(p N : ℝ) * h N - (|b|)| ≤ h N / 2) {k : ℕ → ℕ}
    (hk : ∀ᶠ N in atTop, ∀ j : ℕ, j ≤ k N ↔ (j : ℝ) * h N ≤ y) :
    Tendsto (fun N => h N * ∑ j ∈ (Finset.Icc 1 (k N)).erase (p N),
      Real.log |cosF b (j * h N)|) atTop (𝓝 (-ClausenFunctionMathlibFiller.Cl_2 (y + b) -
        ClausenFunctionMathlibFiller.Cl_2 (y - b))) := by
  obtain ⟨C, hC, hlog⟩ := abs_log_cosF_le hb0 hb hy
  obtain ⟨c, hc, hlow⟩ := cosF_lower hb0 hb hy
  rw [← integral_log_cosF hb0 hb h0.le hy, intervalIntegral.integral_of_le h0.le,
    ← integral_indicator measurableSet_Ioc]
  set T : ℕ → Finset ℕ := fun N => (Finset.Icc 1 (k N)).erase (p N)
  have key : Tendsto (fun N => ∫ x, stepF b (h N) (T N) x) atTop
      (𝓝 (∫ x, (Ioc 0 y).indicator (fun x => Real.log |cosF b x|) x)) := by
    refine tendsto_integral_filter_of_dominated_convergence
      ((Ioc 0 y).indicator fun x => C + |Real.log (|x - (|b|)| / 3)|) ?_ ?_ ?_ ?_
    · refine Eventually.of_forall fun N => ?_
      unfold stepF
      exact (Finset.measurable_sum _ fun j _ =>
        measurable_const.indicator measurableSet_Ioc).aestronglyMeasurable
    · filter_upwards [hh, hp, hk] with N h1 h2 h3
      have hne : ∀ᵐ x : ℝ, x ≠ |b| := by simp [ae_iff, measure_singleton]
      filter_upwards [hne] with x hx
      have hpos : 0 < |x - (|b|)| := abs_pos.2 (sub_ne_zero.2 hx)
      by_cases hex : ∃ j ∈ T N, x ∈ Ioc (((j : ℝ) - 1) * h N) (j * h N)
      · obtain ⟨j, hj, hjx⟩ := hex
        rw [stepF_eq b hj hjx h1]
        obtain ⟨j1, j2⟩ := Finset.mem_erase.1 hj
        obtain ⟨j3, j4⟩ := Finset.mem_Icc.1 j2
        have j5 := (h3 j).1 j4
        have j3' : (1 : ℝ) ≤ j := by exact_mod_cast j3
        have hx0 : x ∈ Ioc 0 y := ⟨lt_of_le_of_lt (by
          exact mul_nonneg (by linarith) h1.le) hjx.1, hjx.2.trans j5⟩
        rw [indicator_of_mem hx0]
        refine hlog _ ⟨by positivity, j5⟩ _ (by positivity) ?_
        have k1 : 1 ≤ |(j : ℝ) - p N| := by
          have : (1 : ℤ) ≤ |(j : ℤ) - p N| := Int.one_le_abs (by omega)
          exact_mod_cast this
        have k2 : h N ≤ |(j : ℝ) * h N - p N * h N| := by
          rw [← sub_mul, abs_mul, abs_of_pos h1]; nlinarith
        have k3 := abs_sub_le ((j : ℝ) * h N) (|b|) (p N * h N)
        rw [abs_sub_comm (|b|) (p N * h N)] at k3
        have k4 := abs_sub_le x ((j : ℝ) * h N) (|b|)
        have k5 : |x - j * h N| ≤ h N := by
          rw [abs_le]; constructor <;> nlinarith [hjx.1, hjx.2]
        linarith
      · have : stepF b (h N) (T N) x = 0 := Finset.sum_eq_zero fun j hj =>
          indicator_of_notMem (fun hx => hex ⟨j, hj, hx⟩) _
        rw [this, norm_zero]
        exact indicator_nonneg (fun _ _ => by positivity) _
    · have h1 := (intervalIntegrable_const (c := C) (μ := volume) (a := 0) (b := y)).add
        (integrable_log_shift 0 y |b|).abs
      exact (integrable_indicator_iff measurableSet_Ioc).2
        ((intervalIntegrable_iff_integrableOn_Ioc_of_le h0.le).1 h1)
    · have hne : ∀ᵐ x : ℝ, x ∉ ({(|b|), y} : Set ℝ) :=
        (Set.Finite.countable (by simp)).ae_notMem _
      filter_upwards [hne] with x hx
      simp only [mem_insert_iff, mem_singleton_iff, not_or] at hx
      by_cases hx0 : x ∈ Ioc 0 y
      · rw [indicator_of_mem hx0]
        have hxy : x < y := lt_of_le_of_ne hx0.2 hx.2
        have hpos : 0 < |x - (|b|)| := abs_pos.2 (sub_ne_zero.2 hx.1)
        have hcont : ContinuousAt (fun x => Real.log |cosF b x|) x := by
          refine ContinuousAt.log (by unfold cosF; fun_prop) ?_
          exact ((mul_pos hc hpos).trans_le (hlow x ⟨hx0.1.le, hx0.2⟩)).ne'
        have hcl : ∀ᶠ N in atTop, x ∈ Ioc (((⌈x / h N⌉₊ : ℝ) - 1) * h N) (⌈x / h N⌉₊ * h N) := by
          filter_upwards [hh] with N h1
          have a1 := Nat.le_ceil (x / h N)
          have a2 := Nat.ceil_lt_add_one (div_pos hx0.1 h1).le
          have e : x / h N * h N = x := div_mul_cancel₀ _ h1.ne'
          constructor <;> nlinarith
        have hj : Tendsto (fun N => (⌈x / h N⌉₊ : ℝ) * h N) atTop (𝓝 x) := by
          have hu : Tendsto (fun N => x + h N) atTop (𝓝 x) := by simpa using hlim.const_add x
          refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hu ?_ ?_
          · filter_upwards [hcl] with N a using a.2
          · filter_upwards [hcl] with N a
            linarith [a.1]
        refine (hcont.tendsto.comp hj).congr' ?_
        filter_upwards [hh, hp, hk, hcl, hj.eventually (gt_mem_nhds hxy),
          hlim.eventually (gt_mem_nhds (by positivity : 0 < |x - (|b|)| / 2))]
          with N h1 h2 h3 h4 h5 h6
        refine (stepF_eq b (Finset.mem_erase.2 ⟨fun e => ?_, Finset.mem_Icc.2
          ⟨Nat.ceil_pos.2 (div_pos hx0.1 h1), (h3 _).2 h5.le⟩⟩) h4 h1).symm
        rw [e] at h4
        have k4 := abs_sub_le x ((p N : ℝ) * h N) (|b|)
        have k5 : |x - p N * h N| ≤ h N := by
          rw [abs_le]; constructor <;> nlinarith [h4.1, h4.2]
        linarith
      · rw [indicator_of_notMem hx0]
        refine tendsto_const_nhds.congr' ?_
        filter_upwards [hh, hk] with N h1 h3
        refine (Finset.sum_eq_zero fun j hj => indicator_of_notMem (fun hjx => hx0 ?_) _).symm
        obtain ⟨j3, j4⟩ := Finset.mem_Icc.1 (Finset.mem_erase.1 hj).2
        have j3' : (1 : ℝ) ≤ j := by exact_mod_cast j3
        exact ⟨lt_of_le_of_lt (mul_nonneg (by linarith) h1.le) hjx.1, hjx.2.trans ((h3 j).1 j4)⟩
  refine key.congr' ?_
  filter_upwards [hh] with N h1
  rw [integral_stepF b h1]

end MathlibExt.MurakamiYokota
