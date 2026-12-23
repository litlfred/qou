import QOU.Transcendental.Knot.MilnorSmooth.AeMorse
import QOU.Transcendental.Knot.MilnorCrofton.LuneVolEq
import QOU.Transcendental.Knot.MilnorCrofton.VolumeBall1LtTop
import QOU.Transcendental.Knot.MilnorCrofton.IsOpenLune
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.Lebesgue.Add
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.InnerProductSpace.Calculus

/-!
# Milnor's lower bound for smooth closed curves

Second step of Milnor's theorem for smooth links (`prop:milnor-total-curvature-bridge`). Let
`v : ℝ → V` be the velocity of a `C²` regular closed curve of period `1`. Its total curvature is the
length of the closed curve of unit tangents, `curv v = ∫₀¹ ‖(v/‖v‖)'‖`. For a direction `u`,
`maxNum v u` is the number of local maxima of the height in one period. Then
`mul_le_sum_curv`: if finitely many closed curves together have at least `b` maxima in almost every
direction, their total curvatures add up to at least `2πb`.

**Proof.** Take the unit tangents at the times `i/n`. The angles between consecutive ones add up to at
most `curv v + o(1)` (`angle_sum_le`), since the angle of two unit vectors is their distance up to a
cubic error. A direction `u` lies in the lune of two consecutive tangents when its height goes from
rising to falling between them, and a lune fills the fraction `θ/2π` of the ball
(`MilnorCrofton.luneVol_eq`). For almost every `u` and large `n` each maximum is seen
(`eventually_maxNum_le`), and Fatou's lemma finishes the proof.

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set InnerProductGeometry Filter Topology
open QOU.Transcendental.Knot.MilnorCrofton

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- The unit tangent of a velocity. -/
noncomputable def unitT (v : ℝ → V) (t : ℝ) : V := ‖v t‖⁻¹ • v t

/-- **The total curvature** of one period: the length of the curve of unit tangents. -/
noncomputable def curv (v : ℝ → V) : ℝ := ∫ t in (0 : ℝ)..1, ‖deriv (unitT v) t‖

/-- The times in one period at which the height in the direction `u` has a nondegenerate maximum. -/
def maxSet (v : ℝ → V) (u : V) : Set ℝ := {t | t ∈ Ico (0 : ℝ) 1 ∧ ⟪u, v t⟫ = 0 ∧ ⟪u, deriv v t⟫ < 0}

/-- The number of local maxima of the height in the direction `u`. -/
noncomputable def maxNum (v : ℝ → V) (u : V) : ℕ := (maxSet v u).ncard

section Tangent

variable [FiniteDimensional ℝ V]

variable {v : ℝ → V} (hv : ContDiff ℝ 1 v) (hv0 : ∀ t, v t ≠ 0)

include hv hv0

omit [FiniteDimensional ℝ V] in
lemma contDiff_unitT : ContDiff ℝ 1 (unitT v) :=
  ((hv.norm ℝ hv0).inv fun t => norm_ne_zero_iff.2 (hv0 t)).smul hv

omit [FiniteDimensional ℝ V] hv in
lemma norm_unitT (t : ℝ) : ‖unitT v t‖ = 1 := by
  rw [unitT, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.2 (hv0 t))]

lemma norm_unitT_sub_le {a b : ℝ} (hab : a ≤ b) :
    ‖unitT v b - unitT v a‖ ≤ ∫ t in a..b, ‖deriv (unitT v) t‖ := by
  haveI := FiniteDimensional.complete ℝ V
  have hT := contDiff_unitT hv hv0
  rw [← intervalIntegral.integral_deriv_eq_sub (fun t _ => (hT.differentiable le_rfl) t)
    ((hT.continuous_deriv le_rfl).intervalIntegrable _ _)]
  exact intervalIntegral.norm_integral_le_integral_norm hab

end Tangent

/-- The angle of two unit vectors is their distance, up to a cubic error. -/
lemma angle_le_of_unit {x y : V} (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) :
    angle x y ≤ ‖x - y‖ + ‖x - y‖ ^ 3 := by
  set θ := angle x y
  have h0 : 0 ≤ θ := angle_nonneg _ _
  have hπ : θ ≤ Real.pi := angle_le_pi _ _
  have hd : ‖x - y‖ = 2 * Real.sin (θ / 2) := by
    have h1 : ‖x - y‖ ^ 2 = (2 * Real.sin (θ / 2)) ^ 2 := by
      have h2 : ⟪x, y⟫ = Real.cos θ := by rw [cos_angle, hx, hy]; simp
      rw [@norm_sub_sq_real, hx, hy, h2]
      have h3 : Real.cos θ = 1 - 2 * Real.sin (θ / 2) ^ 2 := by
        have := Real.cos_two_mul (θ / 2)
        rw [show 2 * (θ / 2) = θ by ring] at this
        rw [this, Real.cos_sq']; ring
      rw [h3]; ring
    have hs : 0 ≤ Real.sin (θ / 2) := Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
    exact (pow_left_inj₀ (norm_nonneg _) (by linarith) two_ne_zero).1 h1
  have hJ : 2 / Real.pi * (θ / 2) ≤ Real.sin (θ / 2) :=
    Real.mul_le_sin (by linarith) (by linarith)
  have hp4 := Real.pi_le_four
  rcases eq_or_lt_of_le h0 with h | h
  · rw [← h]; positivity
  have h3 : θ / 4 ≤ Real.sin (θ / 2) := by
    refine le_trans ?_ hJ
    rw [div_mul_div_comm, div_le_div_iff₀ (by norm_num) (by positivity)]
    nlinarith
  have h4 : (θ / 4) ^ 3 ≤ Real.sin (θ / 2) ^ 3 := pow_le_pow_left₀ (by linarith) h3 3
  rw [hd]
  by_cases h1 : θ / 2 ≤ 1
  · have h2 := Real.sin_gt_sub_cube (by linarith : 0 < θ / 2) h1
    have h5 : 2 * Real.sin (θ / 2) > θ - θ ^ 3 / 16 := by nlinarith
    have h6 : (2 * Real.sin (θ / 2)) ^ 3 ≥ θ ^ 3 / 8 := by nlinarith
    have h7 : 0 < θ ^ 3 := pow_pos h 3
    linarith
  · push_neg at h1
    have h5 : 4 * θ ≤ θ ^ 3 := by nlinarith [mul_pos h h]
    nlinarith

section Sums

variable [FiniteDimensional ℝ V] {v : ℝ → V} (hv : ContDiff ℝ 1 v) (hv0 : ∀ t, v t ≠ 0)

omit [FiniteDimensional ℝ V] in
include hv0 in
lemma angle_unitT (s t : ℝ) : angle (v s) (v t) = angle (unitT v s) (unitT v t) := by
  rw [unitT, unitT, angle_smul_left_of_pos _ _ (inv_pos.2 (norm_pos_iff.2 (hv0 s))),
    angle_smul_right_of_pos _ _ (inv_pos.2 (norm_pos_iff.2 (hv0 t)))]

include hv hv0 in
/-- **The turning angles of the sampled tangents** add up to at most the total curvature, up to an
error of order `1/n²`. -/
lemma angle_sum_le : ∃ L : ℝ, ∀ n : ℕ, 0 < n →
    ∑ i ∈ Finset.range n, angle (v ((i : ℝ) / n)) (v (((i + 1 : ℕ) : ℝ) / n))
      ≤ curv v * (1 + (L / n) ^ 2) := by
  have hT := contDiff_unitT hv hv0
  have hTc : Continuous fun t => ‖deriv (unitT v) t‖ := (hT.continuous_deriv le_rfl).norm
  obtain ⟨L, hL⟩ := isCompact_Icc.bddAbove_image (hTc.continuousOn (s := Icc (0 : ℝ) 1))
  refine ⟨L, fun n hn => ?_⟩
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hL0 : 0 ≤ L := (norm_nonneg _).trans (hL ⟨0, ⟨le_rfl, zero_le_one⟩, rfl⟩)
  let I : ℕ → ℝ := fun i => ∫ t in ((i : ℝ) / n)..(((i + 1 : ℕ) : ℝ) / n), ‖deriv (unitT v) t‖
  have hle : ∀ i : ℕ, (i : ℝ) / n ≤ ((i + 1 : ℕ) : ℝ) / n := fun i => by
    rw [div_le_div_iff_of_pos_right hn0]; push_cast; linarith
  have hI0 : ∀ i, 0 ≤ I i := fun i =>
    intervalIntegral.integral_nonneg (hle i) fun _ _ => norm_nonneg _
  have hIL : ∀ i ∈ Finset.range n, I i ≤ L / n := by
    intro i hi
    have hi' : ((i + 1 : ℕ) : ℝ) ≤ n := by exact_mod_cast Finset.mem_range.1 hi
    have h1 : I i ≤ ∫ _ in ((i : ℝ) / n)..(((i + 1 : ℕ) : ℝ) / n), L :=
      intervalIntegral.integral_mono_on (hle i) (hTc.intervalIntegrable _ _)
        (continuous_const.intervalIntegrable _ _) fun t ht => hL ⟨t, ⟨le_trans (by positivity) ht.1,
          ht.2.trans (by rw [div_le_one hn0]; exact hi')⟩, rfl⟩
    rw [intervalIntegral.integral_const, smul_eq_mul] at h1
    refine h1.trans (le_of_eq ?_)
    push_cast; field_simp; ring
  have hsum : ∑ i ∈ Finset.range n, I i = curv v := by
    have := intervalIntegral.sum_integral_adjacent_intervals (μ := volume) (n := n)
      (f := fun t => ‖deriv (unitT v) t‖) (a := fun i : ℕ => (i : ℝ) / n)
      (fun i _ => hTc.intervalIntegrable _ _)
    simp only [I]
    refine this.trans ?_
    simp only [curv, div_self hn0.ne', Nat.cast_zero, zero_div]
  calc ∑ i ∈ Finset.range n, angle (v ((i : ℝ) / n)) (v (((i + 1 : ℕ) : ℝ) / n))
      ≤ ∑ i ∈ Finset.range n, I i * (1 + (L / n) ^ 2) := by
        refine Finset.sum_le_sum fun i hi => ?_
        rw [angle_unitT hv0]
        refine (angle_le_of_unit (norm_unitT hv0 _) (norm_unitT hv0 _)).trans ?_
        have h1 : ‖unitT v ((i : ℝ) / n) - unitT v (((i + 1 : ℕ) : ℝ) / n)‖ ≤ I i := by
          rw [norm_sub_rev]; exact norm_unitT_sub_le hv hv0 (hle i)
        have h2 := hIL i hi
        have h3 : (I i) ^ 2 ≤ (L / n) ^ 2 := pow_le_pow_left₀ (hI0 i) h2 2
        calc _ ≤ I i + I i ^ 3 := add_le_add h1 (pow_le_pow_left₀ (norm_nonneg _) h1 3)
          _ = I i * (1 + I i ^ 2) := by ring
          _ ≤ _ := mul_le_mul_of_nonneg_left (by linarith) (hI0 i)
    _ = _ := by rw [← Finset.sum_mul, hsum]

end Sums

/-! ### Counting maxima on a sample -/

section Count

variable {v : ℝ → V} {u : V}

lemma hasDerivAt_height (hv : ContDiff ℝ 1 v) (u : V) (t : ℝ) :
    HasDerivAt (fun s => ⟪u, v s⟫) ⟪u, deriv v t⟫ t := by
  have := (hasDerivAt_const t u).inner ℝ ((hv.differentiable le_rfl) t).hasDerivAt
  simpa using this

/-- A Morse height has finitely many critical points in a bounded interval. -/
lemma finite_crit (hv : ContDiff ℝ 1 v) (hu : Morse v u) (a b : ℝ) :
    {t | t ∈ Icc a b ∧ ⟪u, v t⟫ = 0}.Finite := by
  by_contra hinf
  obtain ⟨t, _, ht⟩ := Set.Infinite.exists_accPt_of_subset_isCompact hinf isCompact_Icc
    fun t ht => ht.1
  rw [accPt_iff_frequently_nhdsNE] at ht
  have hcont : Continuous fun s => ⟪u, v s⟫ := continuous_const.inner hv.continuous
  have h0 : ⟪u, v t⟫ = 0 := by
    have hcl : IsClosed {s | ⟪u, v s⟫ = 0} := isClosed_eq hcont continuous_const
    exact hcl.mem_of_frequently_of_tendsto (ht.mono fun s hs => hs.2) (tendsto_id.mono_left inf_le_left)
  exact ht (((hasDerivAt_height hv u t).eventually_ne (c := 0) (hu t h0)).mono
    fun s hs h => hs h.2)

lemma finite_maxSet (hv : ContDiff ℝ 1 v) (hu : Morse v u) : (maxSet v u).Finite :=
  (finite_crit hv hu 0 1).subset fun _ ht => ⟨⟨ht.1.1, ht.1.2.le⟩, ht.2.1⟩

/-- Near a nondegenerate maximum the height rises before and falls after. -/
lemma sign_near_max (hv : ContDiff ℝ 1 v) {t : ℝ} (h0 : ⟪u, v t⟫ = 0) (h1 : ⟪u, deriv v t⟫ < 0) :
    ∃ δ > 0, (∀ s, t - δ < s → s < t → 0 < ⟪u, v s⟫) ∧ ∀ s, t < s → s < t + δ → ⟪u, v s⟫ < 0 := by
  have h := (hasDerivAt_iff_tendsto_slope.1 (hasDerivAt_height hv u t)).eventually
    (gt_mem_nhds h1)
  rw [eventually_nhdsWithin_iff, Metric.eventually_nhds_iff] at h
  obtain ⟨δ, hδ, h⟩ := h
  refine ⟨δ, hδ, fun s hs1 hs2 => ?_, fun s hs1 hs2 => ?_⟩
  · have := h (y := s) (by rw [Real.dist_eq, abs_lt]; constructor <;> linarith) hs2.ne
    rw [slope_def_field, h0, sub_zero, div_neg_iff] at this
    rcases this with h2 | h2
    · exact h2.1
    · linarith [h2.2]
  · have := h (y := s) (by rw [Real.dist_eq, abs_lt]; constructor <;> linarith) hs1.ne'
    rw [slope_def_field, h0, sub_zero, div_neg_iff] at this
    rcases this with h2 | h2
    · linarith [h2.2]
    · exact h2.1

/-- The number of maxima that the sample `i/n` sees. -/
noncomputable def cnt (v : ℝ → V) (n : ℕ) (u : V) : ℕ :=
  ((Finset.range n).filter fun i : ℕ =>
    u ∈ lune (v ((i : ℝ) / n)) (v (((i + 1 : ℕ) : ℝ) / n))).card

/-- **A fine sample sees every maximum.** -/
lemma eventually_maxNum_le (hv : ContDiff ℝ 1 v) (hu : Morse v u)
    (hq : ∀ q : ℚ, ⟪u, v q⟫ ≠ 0) : ∀ᶠ n : ℕ in atTop, maxNum v u ≤ cnt v n u := by
  have hfin := finite_maxSet hv hu
  have hsmall : ∀ δ > (0 : ℝ), ∀ᶠ n : ℕ in atTop, 0 < (n : ℝ) ∧ 1 / (n : ℝ) < δ := by
    intro δ hδ
    filter_upwards [eventually_gt_atTop 0, tendsto_one_div_atTop_nhds_zero_nat.eventually
      (gt_mem_nhds hδ)] with n h1 h2
    exact ⟨by exact_mod_cast h1, h2⟩
  have h1 : ∀ᶠ n : ℕ in atTop, ∀ t ∈ maxSet v u, 0 < (n : ℝ) ∧ ⌊t * n⌋₊ < n ∧
      u ∈ lune (v ((⌊t * n⌋₊ : ℝ) / n)) (v (((⌊t * n⌋₊ + 1 : ℕ) : ℝ) / n)) := by
    rw [eventually_all_finite hfin]
    intro t ht
    obtain ⟨δ, hδ, hb, ha⟩ := sign_near_max hv ht.2.1 ht.2.2
    filter_upwards [hsmall δ hδ] with n hn
    obtain ⟨hn0, hn1⟩ := hn
    have a1 := Nat.floor_le (mul_nonneg ht.1.1 hn0.le)
    have a2 := Nat.lt_floor_add_one (t * n)
    have e1 : (⌊t * n⌋₊ : ℝ) / n ≤ t := by rw [div_le_iff₀ hn0]; exact a1
    have e2 : t < ((⌊t * n⌋₊ + 1 : ℕ) : ℝ) / n := by rw [lt_div_iff₀ hn0]; push_cast; exact a2
    have e3 : ((⌊t * n⌋₊ + 1 : ℕ) : ℝ) / n = (⌊t * n⌋₊ : ℝ) / n + 1 / n := by push_cast; ring
    have e4 : (⌊t * n⌋₊ : ℝ) / n ≠ t := fun h => by
      refine hq ((⌊t * n⌋₊ : ℚ) / n) ?_
      push_cast; rw [h]; exact ht.2.1
    refine ⟨hn0, ?_, hb _ (by linarith) (lt_of_le_of_ne e1 e4), ha _ e2 (by linarith)⟩
    rw [Nat.floor_lt (mul_nonneg ht.1.1 hn0.le)]
    nlinarith [ht.1.2]
  have h2 : ∀ᶠ n : ℕ in atTop, ∀ t ∈ maxSet v u, ∀ t' ∈ maxSet v u, t < t' →
      ⌊t * n⌋₊ ≠ ⌊t' * n⌋₊ := by
    rw [eventually_all_finite hfin]
    intro t ht
    rw [eventually_all_finite hfin]
    intro t' ht'
    by_cases htt : t < t'
    · filter_upwards [hsmall (t' - t) (by linarith)] with n hn _ he
      obtain ⟨hn0, hn1⟩ := hn
      rw [div_lt_iff₀ hn0] at hn1
      have a1 := Nat.floor_le (mul_nonneg ht.1.1 hn0.le)
      have a2 := Nat.lt_floor_add_one (t' * n)
      rw [← he] at a2
      nlinarith
    · exact Eventually.of_forall fun _ h => absurd h htt
  filter_upwards [h1, h2] with n h1 h2
  rw [maxNum, cnt, ← Set.ncard_coe_finset]
  refine Set.ncard_le_ncard_of_injOn (fun t => ⌊t * n⌋₊) (fun t ht => ?_) (fun t ht t' ht' h => ?_)
    (Finset.finite_toSet _)
  · have := h1 t ht
    exact Finset.mem_coe.2 (Finset.mem_filter.2 ⟨Finset.mem_range.2 this.2.1, this.2.2⟩)
  · rcases lt_trichotomy t t' with h3 | h3 | h3
    · exact absurd h (h2 t ht t' ht' h3)
    · exact h3
    · exact absurd h.symm (h2 t' ht' t ht h3)

end Count

/-! ### The bound -/

section Bound

variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]

lemma ae_rat {v : ℝ → V} (hv0 : ∀ t, v t ≠ 0) :
    ∀ᵐ u ∂(volume : Measure V), ∀ q : ℚ, ⟪u, v q⟫ ≠ 0 := by
  rw [ae_all_iff]
  intro q
  rw [ae_iff]
  simpa only [not_not] using volume_hyperplane (hv0 q)

lemma lintegral_cnt {v : ℝ → V} (hv0 : ∀ t, v t ≠ 0) (n : ℕ) :
    ∫⁻ u in (ball1 : Set V), (cnt v n u : ENNReal)
      = ENNReal.ofReal ((∑ i ∈ Finset.range n,
          angle (v ((i : ℝ) / n)) (v (((i + 1 : ℕ) : ℝ) / n))) / (2 * Real.pi)
            * (volume (ball1 : Set V)).toReal) := by
  have hmeas : ∀ x y : V, MeasurableSet (lune x y) := fun x y => (isOpen_lune x y).measurableSet
  have h1 : ∀ u, (cnt v n u : ENNReal) = ∑ i ∈ Finset.range n,
      (lune (v ((i : ℝ) / n)) (v (((i + 1 : ℕ) : ℝ) / n))).indicator (1 : V → ENNReal) u := by
    intro u
    simp only [cnt, Set.indicator_apply, Pi.one_apply]
    rw [Finset.sum_boole]
  simp only [h1]
  rw [lintegral_finset_sum _ fun i _ => measurable_one.indicator (hmeas _ _), Finset.sum_div,
    Finset.sum_mul, ENNReal.ofReal_sum_of_nonneg fun i _ => by
      have := angle_nonneg (v ((i : ℝ) / n)) (v (((i + 1 : ℕ) : ℝ) / n))
      have := Real.pi_pos
      positivity]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [lintegral_indicator_one (hmeas _ _), Measure.restrict_apply (hmeas _ _), Set.inter_comm,
    ← luneVol_eq (hv0 _) (hv0 _), luneVol, ENNReal.ofReal_toReal]
  exact ((measure_mono Set.inter_subset_left).trans_lt volume_ball1_lt_top).ne

/-- **Milnor's lower bound** for finitely many smooth closed curves: if together they have at least
`b` maxima in almost every direction, their total curvatures add up to at least `2πb`. -/
theorem mul_le_sum_curv {J : Type*} [Fintype J] {v : J → ℝ → V} (hv : ∀ c, ContDiff ℝ 1 (v c))
    (hper : ∀ c, Function.Periodic (v c) 1) (hv0 : ∀ c t, v c t ≠ 0) (b : ℕ)
    (hb : ∀ᵐ u ∂(volume : Measure V), (∀ c, Morse (v c) u) → b ≤ ∑ c, maxNum (v c) u) :
    2 * Real.pi * b ≤ ∑ c, curv (v c) := by
  set W := (volume (ball1 : Set V)).toReal
  have hW : 0 < W := ENNReal.toReal_pos (Metric.measure_ball_pos _ _ one_pos).ne'
    volume_ball1_lt_top.ne
  have hWe : volume (ball1 : Set V) = ENNReal.ofReal W :=
    (ENNReal.ofReal_toReal volume_ball1_lt_top.ne).symm
  have hπ := Real.pi_pos
  choose L hL using fun c => angle_sum_le (hv c) (hv0 c)
  let F : ℕ → V → ENNReal := fun n u => ∑ c, (cnt (v c) n u : ENNReal)
  let G : ℕ → ℝ := fun n => (∑ c, curv (v c) * (1 + (L c / n) ^ 2)) / (2 * Real.pi) * W
  have hcm : ∀ c n, Measurable fun u => (cnt (v c) n u : ENNReal) := by
    intro c n
    have h1 : (fun u => (cnt (v c) n u : ENNReal)) = fun u => ∑ i ∈ Finset.range n,
        (lune (v c ((i : ℝ) / n)) (v c (((i + 1 : ℕ) : ℝ) / n))).indicator (1 : V → ENNReal) u := by
      funext u
      simp only [cnt, Set.indicator_apply, Pi.one_apply]
      rw [Finset.sum_boole]
    rw [h1]
    exact Finset.measurable_sum _ fun i _ =>
      measurable_one.indicator (isOpen_lune _ _).measurableSet
  have hFm : ∀ n, Measurable (F n) := fun n => Finset.measurable_sum _ fun c _ => hcm c n
  have hFG : ∀ n, 0 < n → ∫⁻ u in (ball1 : Set V), F n u ≤ ENNReal.ofReal (G n) := by
    intro n hn
    rw [lintegral_finset_sum' _ fun c _ => (hcm c n).aemeasurable]
    · simp only [lintegral_cnt (hv0 _)]
      rw [← ENNReal.ofReal_sum_of_nonneg]
      · refine ENNReal.ofReal_le_ofReal ?_
        simp only [G, Finset.sum_div, Finset.sum_mul]
        refine Finset.sum_le_sum fun c _ => ?_
        rw [← Finset.sum_mul, ← Finset.sum_div]
        have := hL c n hn
        gcongr
      · intro c _
        have : 0 ≤ ∑ i ∈ Finset.range n,
          angle (v c ((i : ℝ) / n)) (v c (((i + 1 : ℕ) : ℝ) / n)) :=
            Finset.sum_nonneg fun _ _ => angle_nonneg _ _
        positivity
  have hG : Tendsto (fun n => ENNReal.ofReal (G n)) atTop
      (𝓝 (ENNReal.ofReal ((∑ c, curv (v c)) / (2 * Real.pi) * W))) := by
    refine (ENNReal.continuous_ofReal.tendsto _).comp ?_
    refine Tendsto.mul_const _ (Tendsto.div_const (tendsto_finset_sum _ fun c _ => ?_) _)
    have h1 : Tendsto (fun n : ℕ => (L c / n) ^ 2) atTop (𝓝 (0 ^ 2)) :=
      (tendsto_const_div_atTop_nhds_zero_nat (L c)).pow 2
    have h2 := (h1.const_add 1).const_mul (curv (v c))
    simpa using h2
  have hae : ∀ᵐ u ∂(volume : Measure V), (b : ENNReal) ≤ liminf (fun n => F n u) atTop := by
    have hM : ∀ᵐ u ∂(volume : Measure V), ∀ c, Morse (v c) u :=
      ae_all_iff.2 fun c => ae_morse (hv c) (hper c) (hv0 c)
    have hQ : ∀ᵐ u ∂(volume : Measure V), ∀ c, ∀ q : ℚ, ⟪u, v c q⟫ ≠ 0 :=
      ae_all_iff.2 fun c => ae_rat (hv0 c)
    filter_upwards [hM, hQ, hb] with u h1 h2 h3
    refine le_liminf_of_le (by isBoundedDefault) ?_
    have h4 : ∀ᶠ n : ℕ in atTop, ∀ c, maxNum (v c) u ≤ cnt (v c) n u :=
      eventually_all.2 fun c => eventually_maxNum_le (hv c) (h1 c) (h2 c)
    filter_upwards [h4] with n hn
    calc (b : ENNReal) ≤ ((∑ c, maxNum (v c) u : ℕ) : ENNReal) := by exact_mod_cast h3 h1
      _ ≤ F n u := by
        push_cast
        exact Finset.sum_le_sum fun c _ => by exact_mod_cast hn c
  have hfinal : ENNReal.ofReal (b * W) ≤ ENNReal.ofReal ((∑ c, curv (v c)) / (2 * Real.pi) * W) := by
    calc ENNReal.ofReal (b * W) = b * volume (ball1 : Set V) := by
          rw [ENNReal.ofReal_mul (Nat.cast_nonneg b), ENNReal.ofReal_natCast, hWe]
      _ = ∫⁻ _ in (ball1 : Set V), (b : ENNReal) := (setLIntegral_const _ _).symm
      _ ≤ ∫⁻ u in (ball1 : Set V), liminf (fun n => F n u) atTop :=
          lintegral_mono_ae (ae_restrict_of_ae hae)
      _ ≤ liminf (fun n => ∫⁻ u in (ball1 : Set V), F n u) atTop := lintegral_liminf_le hFm
      _ ≤ liminf (fun n => ENNReal.ofReal (G n)) atTop :=
          liminf_le_liminf ((eventually_gt_atTop 0).mono hFG)
      _ = _ := hG.liminf_eq
  have hκ : 0 ≤ ∑ c, curv (v c) := Finset.sum_nonneg fun c _ =>
    intervalIntegral.integral_nonneg zero_le_one fun _ _ => norm_nonneg _
  rw [ENNReal.ofReal_le_ofReal_iff (by positivity)] at hfinal
  have h := le_of_mul_le_mul_right hfinal hW
  rw [le_div_iff₀ (by positivity)] at h
  linarith

end Bound

end QOU.Transcendental.Knot.MilnorSmooth
