import QOU.Transcendental.Knot.MilnorSmooth.Flatten.TurnNearCrit

/-!
# Flattening a smooth closed curve onto a line: `curv_flat_le`

Part of `QOU.Transcendental.Knot.MilnorSmooth.Flatten`.

Archimedean step: T3 `curv_flat_le`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

section Curve

variable {v : ℝ → V} (hv : ContDiff ℝ 1 v) (u : V)
include hv

/-- **Flattening**: the total curvature of the flattened curve comes down to `2π · maxNum v u`. -/
theorem curv_flat_le [FiniteDimensional ℝ V] (hper : Function.Periodic v 1) (hv0 : ∀ t, v t ≠ 0)
    (hu : ‖u‖ = 1) (hm : Morse v u) {η : ℝ} (hη : 0 < η) :
    ∃ ε₀ > 0, ∀ ε, 0 < ε → ε ≤ ε₀ →
      curv (fun t => flat u ε (v t)) ≤ 2 * Real.pi * maxNum v u + η := by
  haveI := FiniteDimensional.complete ℝ V
  obtain ⟨a, ha, hfin, hcard⟩ := critNum_le hv hper hm
  have hfc : Continuous fun t => ⟪u, v t⟫ := continuous_height hv u
  set D : Finset ℝ := hfin.toFinset
  have hD : ∀ c, c ∈ D ↔ c ∈ Ico a (a + 1) ∧ ⟪u, v c⟫ = 0 := fun c => hfin.mem_toFinset
  have hDc : (D.card : ℝ) ≤ 2 * maxNum v u := by
    have : D.card ≤ 2 * maxNum v u := by rw [← Set.ncard_eq_toFinset_card _ hfin]; exact hcard
    exact_mod_cast this
  set η' := η / (2 * (D.card + 1))
  have hη' : 0 < η' := by positivity
  -- a common radius
  have hr : ∃ r > 0, ∀ c ∈ D, (a < c - r ∧ c + r < a + 1) ∧ ∀ ε, 0 < ε →
      ∫ t in (c - r)..(c + r), ‖deriv (unitT fun s => flat u ε (v s)) t‖ ≤ Real.pi + η' := by
    have h1 : ∀ c ∈ D, ∀ᶠ r in 𝓝[>] (0 : ℝ), (a < c - r ∧ c + r < a + 1) ∧ ∀ ε, 0 < ε →
        ∫ t in (c - r)..(c + r), ‖deriv (unitT fun s => flat u ε (v s)) t‖ ≤ Real.pi + η' := by
      intro c hc
      obtain ⟨hc1, hc2⟩ := (hD c).1 hc
      have hac : a < c := lt_of_le_of_ne hc1.1 fun h => ha (h ▸ hc2)
      obtain ⟨r₀, hr₀, h⟩ := turn_near_crit hv u hv0 hu hm hc2 hη'
      have hpos : 0 < min r₀ (min ((c - a) / 2) ((a + 1 - c) / 2)) := by
        have := hc1.2
        refine lt_min hr₀ (lt_min ?_ ?_) <;> linarith
      filter_upwards [Ioc_mem_nhdsGT hpos] with r hr
      have h2 := hr.2.trans (min_le_right _ _)
      have h3 := h2.trans (min_le_left _ _)
      have h4 := h2.trans (min_le_right _ _)
      refine ⟨⟨by linarith, by have := hc1.2; linarith⟩, h r hr.1 (hr.2.trans (min_le_left _ _))⟩
    obtain ⟨r, hr1, hr2⟩ := (((eventually_all_finset D).2 h1).and self_mem_nhdsWithin).exists
    exact ⟨r, hr2, hr1⟩
  obtain ⟨r, hr0, hr⟩ := hr
  -- away from the critical points
  let I : ℝ → Set ℝ := fun c => Ioo (c - r) (c + r)
  let Z : Set ℝ := Icc a (a + 1) \ ⋃ c ∈ D, I c
  have hZ : IsCompact Z := isCompact_Icc.diff (isOpen_biUnion fun c _ => isOpen_Ioo)
  have hZ0 : ∀ t ∈ Z, ⟪u, v t⟫ ≠ 0 := by
    rintro t ⟨ht1, ht2⟩ h0
    have hta : t ≠ a + 1 := fun h => ha (by rw [← hper a, ← h]; exact h0)
    refine ht2 (Set.mem_iUnion₂.2 ⟨t, (hD t).2 ⟨⟨ht1.1, lt_of_le_of_ne ht1.2 hta⟩, h0⟩, ?_⟩)
    constructor <;> linarith
  have hf : ContDiff ℝ 1 fun t => ⟪u, v t⟫ := contDiff_const.inner ℝ hv
  have hw : ContDiff ℝ 1 fun t => perp u (v t) := hv.sub (hf.smul contDiff_const)
  let B : ℝ → ℝ := fun t => ‖deriv (fun s => perp u (v s)) t
    - (⟪u, deriv v t⟫ / ⟪u, v t⟫) • perp u (v t)‖ / |⟪u, v t⟫|
  have hBc : ContinuousOn B Z := by
    have h1 : ContinuousOn (fun t => ⟪u, deriv v t⟫ / ⟪u, v t⟫) Z :=
      (continuous_const.inner (hv.continuous_deriv le_rfl)).continuousOn.div hfc.continuousOn hZ0
    exact (((hw.continuous_deriv le_rfl).continuousOn).sub (h1.smul hw.continuous.continuousOn)).norm.div
      hfc.abs.continuousOn fun t ht => abs_ne_zero.2 (hZ0 t ht)
  obtain ⟨M, hM⟩ := hZ.bddAbove_image hBc
  refine ⟨η / (2 * (|M| + 1)), by positivity, fun ε hε hε0 => ?_⟩
  have hεM : ε * |M| ≤ η / 2 := by
    rw [le_div_iff₀ (by positivity)] at hε0
    nlinarith [abs_nonneg M]
  set F : ℝ → ℝ := fun t => ‖deriv (unitT fun s => flat u ε (v s)) t‖
  have hT := contDiff_unitT ((hf.smul contDiff_const).add (contDiff_const.smul hw)) fun t => flat_ne_zero hu hε.ne' (hv0 t)
  have hFc : Continuous F := (hT.continuous_deriv le_rfl).norm
  have hFZ : ∀ t ∈ Z, F t ≤ ε * |M| := by
    intro t ht
    have hg : HasDerivAt (fun s => flat u ε (v s))
        (⟪u, deriv v t⟫ • u + ε • deriv (fun s => perp u (v s)) t) t :=
      ((hasDerivAt_height hv u t).smul_const u).add
        (((hw.differentiable one_ne_zero) t).hasDerivAt.const_smul ε)
    refine (norm_deriv_unitT_le hg (flat_ne_zero hu hε.ne' (hv0 t))
      (⟪u, deriv v t⟫ / ⟪u, v t⟫)).trans ?_
    have h1 : ⟪u, deriv v t⟫ • u + ε • deriv (fun s => perp u (v s)) t
        - (⟪u, deriv v t⟫ / ⟪u, v t⟫) • flat u ε (v t)
        = ε • (deriv (fun s => perp u (v s)) t
          - (⟪u, deriv v t⟫ / ⟪u, v t⟫) • perp u (v t)) := by
      rw [flat, smul_add, smul_smul, div_mul_cancel₀ _ (hZ0 t ht)]
      module
    rw [h1, norm_smul, Real.norm_of_nonneg hε.le, mul_div_assoc]
    refine mul_le_mul_of_nonneg_left ?_ hε.le
    refine le_trans ?_ ((hM ⟨t, ht, rfl⟩).trans (le_abs_self M))
    exact div_le_div_of_nonneg_left (norm_nonneg _) (abs_pos.2 (hZ0 t ht))
      (abs_inner_le_norm_flat hu ε _)
  have hFp : ∀ t, F t ≤ ∑ c ∈ D, (I c).indicator F t + ε * |M| ∨ t ∉ Ioc a (a + 1) := by
    intro t
    by_cases ht : t ∈ Ioc a (a + 1)
    · left
      have hnn : ∀ c ∈ D, 0 ≤ (I c).indicator F t := fun c _ =>
        Set.indicator_nonneg (fun _ _ => norm_nonneg _) _
      by_cases htI : ∃ c ∈ D, t ∈ I c
      · obtain ⟨c, hc, htc⟩ := htI
        have := Finset.single_le_sum hnn hc
        rw [Set.indicator_of_mem htc] at this
        have : 0 ≤ ε * |M| := by positivity
        linarith
      · push_neg at htI
        have h1 := hFZ t ⟨⟨ht.1.le, ht.2⟩, by simpa using htI⟩
        have := Finset.sum_nonneg hnn
        linarith
    · exact Or.inr ht
  have hcurv : curv (fun t => flat u ε (v t)) = ∫ t in Ioc a (a + 1), F t := by
    have hFper : Function.Periodic F 1 := by
      have h1 : Function.Periodic (unitT fun s => flat u ε (v s)) 1 := fun t => by
        simp only [unitT, hper t]
      intro t
      simp only [F, periodic_deriv h1 t]
    rw [curv, ← intervalIntegral.integral_of_le (by linarith)]
    have := hFper.intervalIntegral_add_eq 0 a
    rwa [zero_add] at this
  have hFi : IntegrableOn F (Ioc a (a + 1)) := hFc.integrableOn_Ioc
  rw [hcurv]
  calc ∫ t in Ioc a (a + 1), F t
      ≤ ∫ t in Ioc a (a + 1), (∑ c ∈ D, (I c).indicator F t + ε * |M|) := by
        refine setIntegral_mono_on hFi ?_ measurableSet_Ioc fun t ht =>
          (hFp t).resolve_right (not_not.2 ht)
        exact (integrable_finset_sum _ fun c _ => hFi.integrable.indicator measurableSet_Ioo).add
          (integrable_const _)
    _ = ∑ c ∈ D, (∫ t in (c - r)..(c + r), F t) + ε * |M| := by
        rw [integral_add (integrable_finset_sum _ fun c _ =>
            hFi.integrable.indicator measurableSet_Ioo) (integrable_const _),
          integral_finset_sum _ fun c _ => hFi.integrable.indicator measurableSet_Ioo]
        congr 1
        · refine Finset.sum_congr rfl fun c hc => ?_
          have hsub : I c ⊆ Ioc a (a + 1) := fun t ht =>
            ⟨(hr c hc).1.1.trans ht.1, (ht.2.trans (hr c hc).1.2).le⟩
          rw [setIntegral_indicator measurableSet_Ioo, Set.inter_eq_self_of_subset_right hsub,
            intervalIntegral.integral_of_le (by linarith), integral_Ioc_eq_integral_Ioo]
        · simp
    _ ≤ ∑ _c ∈ D, (Real.pi + η') + η / 2 :=
        add_le_add (Finset.sum_le_sum fun c hc => (hr c hc).2 ε hε) hεM
    _ ≤ 2 * Real.pi * maxNum v u + η := by
        rw [Finset.sum_const, nsmul_eq_mul]
        have h1 : D.card * η' ≤ η / 2 := by
          have : (D.card + 1) * η' = η / 2 := by simp only [η']; field_simp
          nlinarith
        have := mul_le_mul_of_nonneg_right hDc Real.pi_pos.le
        nlinarith

end Curve

end QOU.Transcendental.Knot.MilnorSmooth
