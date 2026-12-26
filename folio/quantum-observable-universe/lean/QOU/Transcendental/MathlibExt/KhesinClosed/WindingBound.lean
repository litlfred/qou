import QOU.Transcendental.MathlibExt.KhesinClosed.LinkSymmetry
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# A bound for the winding number

Let the closed curve `η` lie in the ball of radius `ρ` of the chart `k`. The winding number of `η`
along a loop `a` is at most four times the integral of `|gauss|` over `η` and the part of `a` in a larger
ball of the chart (`windingNo_bound`). Off that ball the circle map of `η` stays in the right half
plane. The angle is composed with a map `flat` that is constant where the cosine is positive.

Archimedean step: T2 a function whose local variation is bounded by an integral
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

/-! ### The flat angle -/

/-- The density of `flat`. It vanishes where the cosine is not negative, and it is of class `C¹`. -/
noncomputable def flatDens (u : ℝ) : ℝ := 4 * max 0 (-Real.cos u) ^ 2

lemma continuous_flatDens : Continuous flatDens := by unfold flatDens; fun_prop

lemma flatDens_mem (u : ℝ) : 0 ≤ flatDens u ∧ flatDens u ≤ 4 := by
  have h1 : 0 ≤ max 0 (-Real.cos u) := le_max_left _ _
  have h2 : max 0 (-Real.cos u) ≤ 1 := max_le zero_le_one (by linarith [Real.neg_one_le_cos u])
  unfold flatDens
  constructor
  · positivity
  · nlinarith

lemma flatDens_eq_zero {u : ℝ} (h : 0 ≤ Real.cos u) : flatDens u = 0 := by
  rw [flatDens, max_eq_left (by linarith)]; ring

lemma intervalIntegrable_flatDens (x y : ℝ) : IntervalIntegrable flatDens volume x y :=
  continuous_flatDens.intervalIntegrable x y

/-- A map of the line of degree one that is constant where the cosine is not negative. -/
noncomputable def flat (x : ℝ) : ℝ := ∫ u in (0 : ℝ)..x, flatDens u

lemma hasDerivAt_flat (x : ℝ) : HasDerivAt flat (flatDens x) x :=
  intervalIntegral.integral_hasDerivAt_right (intervalIntegrable_flatDens _ _)
    (continuous_flatDens.stronglyMeasurableAtFilter _ _) continuous_flatDens.continuousAt

lemma flat_sub (x y : ℝ) : flat y - flat x = ∫ u in x..y, flatDens u :=
  intervalIntegral.integral_interval_sub_left (intervalIntegrable_flatDens _ _)
    (intervalIntegrable_flatDens _ _)

lemma abs_flat_sub_le (x y : ℝ) : |flat y - flat x| ≤ 4 * |y - x| := by
  rw [flat_sub]
  exact intervalIntegral.norm_integral_le_of_norm_le_const fun u _ => by
    rw [Real.norm_of_nonneg (flatDens_mem u).1]; exact (flatDens_mem u).2

lemma flat_eq {x y : ℝ} (h : ∀ u ∈ uIcc x y, 0 ≤ Real.cos u) : flat y = flat x := by
  rw [← sub_eq_zero, flat_sub]
  refine intervalIntegral.integral_zero_ae (Eventually.of_forall fun u hu => ?_)
  exact flatDens_eq_zero (h u (uIoc_subset_uIcc hu))

lemma flat_period (x : ℝ) (n : ℤ) : flat (x + n * (2 * Real.pi)) - flat x = n * (2 * Real.pi) := by
  have hper : Function.Periodic flatDens (2 * Real.pi) := fun u => by
    unfold flatDens; rw [Real.cos_add_two_pi]
  have h1 : ∫ u in (0 : ℝ)..(2 * Real.pi), flatDens u = 2 * Real.pi := by
    have hp := Real.pi_pos
    have e1 : ∫ u in (0 : ℝ)..(Real.pi / 2), flatDens u = 0 := by
      refine intervalIntegral.integral_zero_ae (Eventually.of_forall fun u hu => ?_)
      rw [uIoc_of_le (by linarith)] at hu
      exact flatDens_eq_zero (Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith [hu.1]) hu.2)
    have e2 : ∫ u in (Real.pi / 2)..(3 * Real.pi / 2), flatDens u = 2 * Real.pi := by
      have h2 : ∫ u in (Real.pi / 2)..(3 * Real.pi / 2), flatDens u =
          ∫ u in (Real.pi / 2)..(3 * Real.pi / 2), 4 * Real.cos u ^ 2 := by
        refine intervalIntegral.integral_congr fun u hu => ?_
        rw [uIcc_of_le (by linarith)] at hu
        have h3 : Real.cos u ≤ 0 := by
          have := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (x := u - Real.pi)
            (by linarith [hu.1]) (by linarith [hu.2])
          rw [Real.cos_sub_pi] at this; linarith
        change 4 * max 0 (-Real.cos u) ^ 2 = 4 * Real.cos u ^ 2
        rw [max_eq_right (by linarith), neg_sq]
      rw [h2, intervalIntegral.integral_const_mul, integral_cos_sq]
      have h4 : (3 * Real.pi / 2) = Real.pi / 2 + Real.pi := by ring
      rw [h4, Real.cos_add_pi, Real.cos_pi_div_two]; ring
    have e3 : ∫ u in (3 * Real.pi / 2)..(2 * Real.pi), flatDens u = 0 := by
      refine intervalIntegral.integral_zero_ae (Eventually.of_forall fun u hu => ?_)
      rw [uIoc_of_le (by linarith)] at hu
      refine flatDens_eq_zero ?_
      rw [← Real.cos_sub_two_pi]
      exact Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith [hu.1]) (by linarith [hu.2])
    have e4 := intervalIntegral.integral_add_adjacent_intervals
      (intervalIntegrable_flatDens 0 (Real.pi / 2))
      (intervalIntegrable_flatDens (Real.pi / 2) (3 * Real.pi / 2))
    have e5 := intervalIntegral.integral_add_adjacent_intervals
      (intervalIntegrable_flatDens 0 (3 * Real.pi / 2))
      (intervalIntegrable_flatDens (3 * Real.pi / 2) (2 * Real.pi))
    linarith
  rw [flat_sub]
  have h2 := hper.intervalIntegral_add_zsmul_eq n x intervalIntegrable_flatDens
  rw [hper.intervalIntegral_add_eq x 0, zero_add, zsmul_eq_mul, zsmul_eq_mul, h1] at h2
  exact h2

/-! ### Local bounds -/

/-- A function whose variation is locally bounded by the integral of `g`. -/
lemma abs_sub_le_of_local {h g : ℝ → ℝ} (hh : ContinuousOn h (Icc 0 1))
    (hg : IntervalIntegrable g volume 0 1) (hg0 : ∀ s, 0 ≤ g s)
    (hloc : ∀ s ∈ Icc (0 : ℝ) 1, ∀ᶠ t in 𝓝[Icc 0 1] s, |h t - h s| ≤ |∫ u in s..t, g u|) :
    |h 1 - h 0| ≤ ∫ u in (0 : ℝ)..1, g u := by
  have hgi : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, IntervalIntegrable g volume s t :=
    fun s hs t ht => hg.mono_set (by
      rw [uIcc_of_le zero_le_one]
      exact ordConnected_Icc.uIcc_subset hs ht)
  have hG : ContinuousOn (fun t => ∫ u in (0 : ℝ)..t, g u) (Icc 0 1) := by
    have := intervalIntegral.continuousOn_primitive_interval (a := 0) (b := 1) (μ := volume)
      (f := g) (by
        rw [uIcc_of_le zero_le_one, integrableOn_Icc_iff_integrableOn_Ioc]
        exact (intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one).1 hg)
    rwa [uIcc_of_le zero_le_one] at this
  let S : Set ℝ := {t | |h t - h 0| ≤ ∫ u in (0 : ℝ)..t, g u}
  have hcl : IsClosed (S ∩ Icc 0 1) := by
    have h0 : ContinuousOn (fun t => (|h t - h 0|, ∫ u in (0 : ℝ)..t, g u)) (Icc 0 1) :=
      ((hh.sub continuousOn_const).abs).prodMk hG
    have h1 := h0.preimage_isClosed_of_isClosed
      isClosed_Icc (t := {p : ℝ × ℝ | p.1 ≤ p.2}) (isClosed_le continuous_fst continuous_snd)
    rwa [inter_comm] at h1
  have key := hcl.Icc_subset_of_forall_exists_gt (a := 0) (b := 1) (by simp [S]) ?_
  · exact key ⟨zero_le_one, le_rfl⟩
  rintro s ⟨hsS, hs⟩ y hy
  have hs' : s ∈ Icc (0 : ℝ) 1 := ⟨hs.1, hs.2.le⟩
  have h1 : Ioc s (min y 1) ∈ 𝓝[>] s :=
    Ioc_mem_nhdsGT (lt_min hy hs.2)
  have h2 : ∀ᶠ t in 𝓝[>] s, t ∈ Icc (0 : ℝ) 1 → |h t - h s| ≤ |∫ u in s..t, g u| :=
    nhdsWithin_le_nhds (eventually_nhdsWithin_iff.1 (hloc s hs'))
  obtain ⟨t, ht, ht'⟩ := ((eventually_mem_set.2 h1).and h2).exists
  have htI : t ∈ Icc (0 : ℝ) 1 := ⟨hs.1.trans ht.1.le, ht.2.trans (min_le_right _ _)⟩
  refine ⟨t, ?_, ht.1, ht.2.trans (min_le_left _ _)⟩
  have h3 := ht' htI
  rw [abs_of_nonneg (intervalIntegral.integral_nonneg ht.1.le fun u _ => hg0 u)] at h3
  change |h t - h 0| ≤ ∫ u in (0 : ℝ)..t, g u
  rw [← intervalIntegral.integral_add_adjacent_intervals (hgi 0 ⟨le_rfl, zero_le_one⟩ s hs')
    (hgi s hs' t htI)]
  have h4 : |h s - h 0| ≤ ∫ u in (0 : ℝ)..s, g u := hsS
  have h5 := abs_add_le (h t - h s) (h s - h 0)
  rw [sub_add_sub_cancel] at h5
  linarith

/-- The angle of the circle map along a curve that need not be closed. -/
lemma phase_along_open {L : ℝ} (hL : 0 < L) {γ η : ℝ → R3} (hγ : Reg L γ) (hη : ClosedCurve 1 η)
    (hd : ∀ s ∈ Icc 0 L, ∀ t ∈ Icc (0 : ℝ) 1, γ s ≠ η t) {s : ℝ} (hs : s ∈ Icc 0 L) :
    IntervalIntegrable (lineDens 1 γ η) volume 0 L ∧ ∀ᶠ t in 𝓝[Icc 0 L] s,
      phase 1 η (γ t) = phase 1 η (γ s) *
        Circle.exp (∫ u in s..t, 2 * Real.pi * lineDens 1 γ η u) := by
  let γ' := cat L γ (rev L γ)
  have he : γ L = rev L γ 0 := by rw [rev, sub_zero]
  have hγ' : ClosedCurve (L + L) γ' := (Reg.cat hL.le hL.le hγ hγ.rev he).closedCurve (by linarith)
    (by
      change cat L γ (rev L γ) (L + L) = cat L γ (rev L γ) 0
      rw [cat_of_ge (by linarith), cat_of_lt hL, rev]; congr 1; ring)
  have e1 : ∀ t ≤ L, γ' t = γ t := fun t ht => cat_of_le he ht
  have hd' : ∀ s ∈ Icc 0 (L + L), ∀ t ∈ Icc (0 : ℝ) 1, γ' s ≠ η t := fun s hs t ht => by
    rcases le_total s L with h | h
    · rw [e1 s h]; exact hd s ⟨hs.1, h⟩ t ht
    · change cat L γ (rev L γ) s ≠ _
      rw [cat_of_ge h, rev]; exact hd _ ⟨by linarith [hs.2], by linarith⟩ t ht
  have e2 : ∀ u < L, lineDens 1 γ' η u = lineDens 1 γ η u := fun u hu => by
    have h1 : γ' =ᶠ[𝓝 u] γ := cat_eventuallyEq_left hu
    unfold lineDens
    rw [h1.deriv_eq, e1 u hu.le]
  have hI := (lineDens_data hγ' hη hd').1
  have hLm : L ∈ uIcc 0 (L + L) := by rw [uIcc_of_le (by linarith)]; exact ⟨hL.le, by linarith⟩
  have hae : ∀ᵐ u : ℝ, u ∈ Iic L → lineDens 1 γ' η u = lineDens 1 γ η u := by
    filter_upwards [compl_mem_ae_iff.2 (measure_singleton L (μ := volume))] with u hu hu'
    exact e2 u (lt_of_le_of_ne hu' hu)
  refine ⟨?_, ?_⟩
  · refine (hI.mono_set (uIcc_subset_uIcc_left hLm)).congr_ae ?_
    rw [uIoc_of_le hL.le]
    refine (ae_restrict_iff' measurableSet_Ioc).2 ?_
    filter_upwards [hae] with u hu hu' using hu hu'.2
  · have h1 := phase_along hγ' hη hd' (s := s) ⟨hs.1, by linarith [hs.2]⟩
    have h2 := h1.filter_mono (nhdsWithin_mono s (Icc_subset_Icc_right (by linarith :
      L ≤ L + L)))
    filter_upwards [h2, self_mem_nhdsWithin] with t ht htI
    rw [e1 t htI.2, e1 s hs.2] at ht
    rw [ht]
    congr 2
    refine intervalIntegral.integral_congr_ae ?_
    filter_upwards [hae] with u hu hu'
    rw [hu (hu'.2.trans (max_le hs.2 htI.2))]

/-! ### The bound -/

/-- `flat` is constant along a curve near a time at which the cosine is positive. -/
lemma eventually_flat_eq {θ : ℝ → ℝ} {A : Set ℝ} {s : ℝ} (h : ContinuousWithinAt θ A s)
    (hs : 0 < Real.cos (θ s)) : ∀ᶠ t in 𝓝[A] s, flat (θ t) = flat (θ s) := by
  obtain ⟨ε, hε, h1⟩ := Metric.mem_nhds_iff.1
    (Real.continuous_cos.continuousAt.eventually (lt_mem_nhds hs))
  filter_upwards [h.eventually (Metric.ball_mem_nhds _ hε)] with t ht
  refine flat_eq fun u hu => (h1 ?_ : 0 < Real.cos u).le
  exact (convex_ball (θ s) ε).ordConnected.uIcc_subset (Metric.mem_ball_self hε) ht hu

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]

/-- The set of times at which the curve is in the ball of radius `R` of the chart. -/
def inBall (k : OpenPartialHomeomorph M R3) (R : ℝ) (a : ℝ → M) : Set ℝ :=
  {s | s ∈ Icc (0 : ℝ) 1 ∧ a s ∈ k.source ∧ nrm (k (a s)) < R}

omit [ChartedSpace H M] [T2Space M] in
lemma measurableSet_inBall (k : OpenPartialHomeomorph M R3) (R : ℝ) {a : ℝ → M}
    (ha : ContinuousOn a (Icc 0 1)) : MeasurableSet (inBall k R a) := by
  have h1 : IsOpen (k.source ∩ k ⁻¹' {z | nrm z < R}) :=
    k.isOpen_inter_preimage (isOpen_lt continuous_nrm continuous_const)
  obtain ⟨U, hU, h2⟩ := (continuousOn_iff'.1 ha) _ h1
  have h3 : inBall k R a = U ∩ Icc 0 1 := by
    rw [← h2]; ext s; exact ⟨fun h => ⟨h.2, h.1⟩, fun h => ⟨h.2, h.1⟩⟩
  rw [h3]; exact hU.measurableSet.inter measurableSet_Icc

omit [T2Space M] in
/-- Near a time at which the curve is in the chart, the angle changes by the integral of Gauss's
density. -/
theorem circleMap_along {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {η : ℝ → R3}
    (hη : ClosedCurve 1 η) {a : ℝ → M} (ha : PiecewiseC1 I a 1)
    (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, a s ≠ k.symm (η t)) {s : ℝ}
    (hs : s ∈ Icc (0 : ℝ) 1) (hsk : a s ∈ k.source) :
    ∃ u v : ℝ, Icc u v ∈ 𝓝[Icc 0 1] s ∧ Icc u v ⊆ Icc 0 1 ∧ (∀ t ∈ Icc u v, a t ∈ k.source) ∧
      IntervalIntegrable (lineDens 1 (fun t => k (a t)) η) volume u v ∧
      ∀ᶠ t in 𝓝[Icc 0 1] s, t ∈ Icc u v ∧ circleMap k 1 η (a t) = circleMap k 1 η (a s) *
        Circle.exp (∫ r in s..t, 2 * Real.pi * lineDens 1 (fun t => k (a t)) η r) := by
  have hac := continuousOn_of_piecewise ha
  obtain ⟨ε, hε, h1⟩ := Metric.mem_nhdsWithin_iff.1
    ((hac s hs).preimage_mem_nhdsWithin (k.open_source.mem_nhds hsk))
  let u := max 0 (s - ε / 2)
  let v := min 1 (s + ε / 2)
  have hu0 : 0 ≤ u := le_max_left _ _
  have hv1 : v ≤ 1 := min_le_left _ _
  have hus : u ≤ s := max_le hs.1 (by linarith)
  have hsv : s ≤ v := le_min hs.2 (by linarith)
  have huv : u < v := by
    refine max_lt (lt_min zero_lt_one (by linarith [hs.1])) (lt_min ?_ (by linarith))
    linarith [hs.2]
  have hsub : Icc u v ⊆ Icc 0 1 := Icc_subset_Icc hu0 hv1
  have hsrc : ∀ t ∈ Icc u v, a t ∈ k.source := fun t ht => h1 ⟨by
    have h2 : s - ε / 2 ≤ u := le_max_right _ _
    have h3 : v ≤ s + ε / 2 := min_le_right _ _
    rw [Real.ball_eq_Ioo]
    exact ⟨by linarith [ht.1], by linarith [ht.2]⟩, hsub ht⟩
  have hnhds : Icc u v ∈ 𝓝[Icc 0 1] s := by
    refine Metric.mem_nhdsWithin_iff.2 ⟨ε / 2, by linarith, fun t ht => ?_⟩
    have h2 := ht.1
    rw [Real.ball_eq_Ioo] at h2
    exact ⟨max_le ht.2.1 h2.1.le, le_min ht.2.2 h2.2.le⟩
  let w := v - u
  have hw : 0 < w := sub_pos.2 huv
  let b : ℝ → R3 := fun t => k (a t)
  let γ : ℝ → R3 := fun r => b (w * r + u)
  have hγe : (fun r => k (piece a u v r)) = γ := funext fun r => by
    change k (a (u + r * (v - u))) = k (a ((v - u) * r + u)); congr 2; ring
  have hm : ∀ r ∈ Icc (0 : ℝ) 1, w * r + u ∈ Icc u v := fun r hr =>
    ⟨by linarith [mul_nonneg hw.le hr.1], by
      have := mul_le_mul_of_nonneg_left hr.2 hw.le
      change (v - u) * r + u ≤ v
      change (v - u) * r ≤ (v - u) * 1 at this
      linarith⟩
  have hγ : Reg 1 γ := by
    rw [← hγe]
    refine preg_of_piecewise ha u v hu0 huv hv1 k hk fun r hr => hsrc _ ?_
    exact piece_mem huv.le hr
  have hdγ : ∀ r ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, γ r ≠ η t := fun r hr t ht =>
    ne_of_ne_symm (hsrc _ (hm r hr)) (hd _ (hsub (hm r hr)) t ht)
  have hdens : ∀ r, lineDens 1 γ η r = w * lineDens 1 b η (w * r + u) := fun r => by
    have h2 : deriv γ r = w • deriv b (w * r + u) := by
      have h3 := deriv_comp_mul_left w (fun x => b (x + u)) r
      rw [deriv_comp_add_const] at h3
      exact h3
    unfold lineDens
    rw [← integral_const_mul, h2]
    refine integral_congr_ae (Eventually.of_forall fun t => ?_)
    simp only [gauss, LinearMap.map_smul, LinearMap.smul_apply, dotProduct_smul, smul_eq_mul]
    rfl
  let r₀ := (s - u) / w
  have hr₀ : r₀ ∈ Icc (0 : ℝ) 1 :=
    ⟨div_nonneg (by linarith) hw.le, (div_le_one hw).2 (by change s - u ≤ v - u; linarith)⟩
  have hback : ∀ t, w * ((t - u) / w) + u = t := fun t => by
    rw [mul_div_cancel₀ _ hw.ne']; ring
  obtain ⟨hI1, hI2⟩ := phase_along_open one_pos hγ hη hdγ hr₀
  refine ⟨u, v, hnhds, hsub, hsrc, ?_, ?_⟩
  · have h2 := (hI1.comp_mul_left (c := w⁻¹)).comp_sub_right u
    have h3 := h2.const_mul w⁻¹
    have e1 : 0 / w⁻¹ + u = u := by simp
    have e2 : 1 / w⁻¹ + u = v := by rw [one_div, inv_inv]; change v - u + u = v; ring
    rw [e1, e2] at h3
    refine h3.congr fun t _ => ?_
    beta_reduce
    rw [hdens, ← mul_assoc, inv_mul_cancel₀ hw.ne', one_mul, ← mul_assoc,
      mul_inv_cancel₀ hw.ne', one_mul, sub_add_cancel]
  · have hcont : ContinuousWithinAt (fun t => (t - u) / w) (Icc 0 1) s :=
      ((continuous_id.sub continuous_const).div_const w).continuousWithinAt
    have h2 : Tendsto (fun t => (t - u) / w) (𝓝[Icc 0 1] s) (𝓝[Icc 0 1] r₀) := by
      refine tendsto_nhdsWithin_iff.2 ⟨hcont, ?_⟩
      filter_upwards [hnhds] with t ht
      exact ⟨div_nonneg (by linarith [ht.1]) hw.le,
        (div_le_one hw).2 (by change t - u ≤ v - u; linarith [ht.2])⟩
    filter_upwards [h2.eventually hI2, hnhds] with t ht htI
    refine ⟨htI, ?_⟩
    have e1 : γ ((t - u) / w) = k (a t) := by change k (a (w * _ + u)) = _; rw [hback]
    have e2 : γ r₀ = k (a s) := by change k (a (w * _ + u)) = _; rw [hback]
    rw [e1, e2] at ht
    rw [circleMap_of_mem (hsrc t htI), circleMap_of_mem hsk, ht]
    congr 2
    have h3 := intervalIntegral.smul_integral_comp_mul_add
      (fun r => 2 * Real.pi * lineDens 1 b η r) (a := r₀) (b := (t - u) / w) w u
    rw [hback, hback] at h3
    rw [← h3, smul_eq_mul, ← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun r _ => ?_
    beta_reduce
    rw [hdens]; ring

omit [T2Space M] [ChartedSpace H M] in
/-- Off the ball of radius `R` of the chart, the circle map of the curve has a positive real part. -/
lemma circleMap_far {k : OpenPartialHomeomorph M R3} {η : ℝ → R3} (hη : ClosedCurve 1 η) {ρ B R : ℝ}
    (hρ : ∀ t ∈ Icc (0 : ℝ) 1, nrm (η t) ≤ ρ) (hB0 : 0 ≤ B)
    (hB : ∀ᵐ t ∂volume.restrict (Ioc 0 1), nrm (deriv η t) ≤ B) (hR : ρ + B < R) {x : M}
    (hx : x ∈ k.source → R ≤ nrm (k x)) : 0 < (circleMap k 1 η x : ℂ).re := by
  by_cases hxs : x ∈ k.source
  · obtain ⟨c, hc, h1⟩ := phase_far hη hB0 hρ hB (x := k x) (by linarith [hx hxs])
    rw [circleMap_of_mem hxs, h1, Circle.coe_exp, Complex.exp_ofReal_mul_I_re]
    have h2 : |c| ≤ 1 := hc.trans (by
      rw [mul_one]; exact div_le_one_of_le₀ (by linarith [hx hxs]) (by linarith [hx hxs]))
    have := Real.pi_gt_three
    exact Real.cos_pos_of_mem_Ioo ⟨by linarith [(abs_le.1 h2).1], by linarith [(abs_le.1 h2).2]⟩
  · rw [circleMap_of_notMem hxs]; simp

section bound

variable {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {η : ℝ → R3}
  (hη : ClosedCurve 1 η) {a : ℝ → M} (ha : PiecewiseC1 I a 1)
  (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, a s ≠ k.symm (η t))

include hk hη ha hd

/-- Gauss's density is integrable over the part of the curve in a ball of the chart. -/
theorem integrableOn_inBall (R : ℝ) :
    IntegrableOn (lineDens 1 (fun t => k (a t)) η) (inBall k R a) := by
  have hac := continuousOn_of_piecewise ha
  have h1 : IsCompact {z : R3 | nrm z ≤ R} := by
    refine Metric.isCompact_of_isClosed_isBounded
      (isClosed_le continuous_nrm continuous_const) ?_
    refine (Metric.isBounded_closedBall (x := (0 : R3)) (r := max R 0)).subset fun z hz => ?_
    rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg (le_max_right _ _)]
    exact fun i => (abs_apply_le_nrm z i).trans (le_trans hz (le_max_left _ _))
  have h2 : IsClosed (k.symm '' {z : R3 | nrm z ≤ R}) :=
    (h1.image hk.smooth_symm.continuous).isClosed
  let C : Set ℝ := Icc 0 1 ∩ a ⁻¹' (k.symm '' {z : R3 | nrm z ≤ R})
  have hC : IsCompact C := isCompact_Icc.of_isClosed_subset
    (hac.preimage_isClosed_of_isClosed isClosed_Icc h2) inter_subset_left
  have hsub : inBall k R a ⊆ C := fun s hs =>
    ⟨hs.1, k (a s), hs.2.2.le, k.left_inv hs.2.1⟩
  refine IntegrableOn.mono_set (LocallyIntegrableOn.integrableOn_isCompact (fun s hs => ?_) hC) hsub
  have hsk : a s ∈ k.source := by
    obtain ⟨z, -, hz⟩ := hs.2
    rw [← hz]; exact k.map_target (by rw [hk.target]; trivial)
  obtain ⟨u, v, h3, -, -, h4, -⟩ := circleMap_along hk hη ha hd hs.1 hsk
  have huv : u ≤ v := by
    have h5 := mem_of_mem_nhdsWithin hs.1 h3
    exact h5.1.trans h5.2
  exact ⟨Icc u v, nhdsWithin_mono s inter_subset_left h3,
    (integrableOn_Icc_iff_integrableOn_Ioc (by simp)).2
      ((intervalIntegrable_iff_integrableOn_Ioc_of_le huv).1 h4)⟩

variable {ρ B R : ℝ} (hρ : ∀ t ∈ Icc (0 : ℝ) 1, nrm (η t) ≤ ρ) (hB0 : 0 ≤ B)
  (hB : ∀ᵐ t ∂volume.restrict (Ioc 0 1), nrm (deriv η t) ≤ B) (hR : ρ + B < R)

include hρ hB0 hB hR

/-- **The flat angle along a curve.** -/
theorem flat_lift_bound {θ : ℝ → ℝ} (hθ : ContinuousOn θ (Icc 0 1))
    (hl : ∀ s ∈ Icc (0 : ℝ) 1, circleMap k 1 η (a s) = Circle.exp (θ s)) :
    |flat (θ 1) - flat (θ 0)| ≤ 8 * Real.pi *
      ∫ s in inBall k R a, |lineDens 1 (fun t => k (a t)) η s| := by
  have hac := continuousOn_of_piecewise ha
  have hint := integrableOn_inBall hk hη ha hd R
  have hms := measurableSet_inBall k R hac
  let f : ℝ → ℝ := lineDens 1 (fun t => k (a t)) η
  let g : ℝ → ℝ := (inBall k R a).indicator fun s => 8 * Real.pi * |f s|
  have hg : Integrable g := IntegrableOn.integrable_indicator (hint.abs.const_mul (8 * Real.pi)) hms
  have hflat : Continuous flat := continuous_iff_continuousAt.2 fun x =>
    (hasDerivAt_flat x).continuousAt
  have key := abs_sub_le_of_local (h := fun s => flat (θ s)) (g := g)
    (hflat.comp_continuousOn hθ) hg.intervalIntegrable
    (fun s => indicator_nonneg (fun s _ =>
      mul_nonneg (mul_nonneg (by norm_num) Real.pi_pos.le) (abs_nonneg _)) s) fun s hs => ?_
  · refine key.trans (le_of_eq ?_)
    rw [intervalIntegral.integral_of_le zero_le_one, ← integral_Icc_eq_integral_Ioc,
      setIntegral_indicator hms, inter_eq_right.2 fun s hs => hs.1, integral_const_mul]
  by_cases hsB : s ∈ inBall k R a
  · obtain ⟨u, v, h3, h4, h5, h6, h7⟩ := circleMap_along hk hη ha hd hs hsB.2.1
    have hopen : ∀ᶠ t in 𝓝[Icc 0 1] s, t ∈ inBall k R a := by
      have h1 : IsOpen (k.source ∩ k ⁻¹' {z | nrm z < R}) :=
        k.isOpen_inter_preimage (isOpen_lt continuous_nrm continuous_const)
      filter_upwards [(hac s hs).preimage_mem_nhdsWithin (h1.mem_nhds hsB.2), self_mem_nhdsWithin]
        with t ht htI using ⟨htI, ht⟩
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhdsWithin_iff.1 (hopen.and h7)
    have hθs := (hθ s hs).eventually (Metric.ball_mem_nhds (θ s) one_pos)
    -- the primitive of the density is continuous at `s`
    have huv : s ∈ Icc u v := mem_of_mem_nhdsWithin hs h3
    have hprim : ContinuousWithinAt (fun t => ∫ r in s..t, 2 * Real.pi * f r) (Icc 0 1) s := by
      have h8 := intervalIntegral.continuousOn_primitive_interval' (a := s)
        (h6.const_mul (2 * Real.pi)) (by rw [uIcc_of_le (huv.1.trans huv.2)]; exact huv)
      rw [uIcc_of_le (huv.1.trans huv.2)] at h8
      exact (h8 s huv).mono_of_mem_nhdsWithin h3
    have hsm := hprim.eventually (Metric.ball_mem_nhds _ one_pos)
    filter_upwards [hθs, hsm, self_mem_nhdsWithin,
      inter_mem_nhdsWithin (Icc 0 1) (Metric.ball_mem_nhds s hε)] with t h8 h9 htI h10
    have h11 := (hball ⟨h10.2, h10.1⟩).2
    rw [hl t htI, hl s hs, ← Circle.exp_add] at h11
    obtain ⟨n, hn⟩ := Circle.exp_eq_exp.1 h11.2
    have h12 : θ t - θ s = ∫ r in s..t, 2 * Real.pi * f r := by
      rw [Real.dist_eq] at h8 h9
      rw [intervalIntegral.integral_same, sub_zero] at h9
      have h13 : |(n : ℝ) * (2 * Real.pi)| < 2 := by
        have h14 : (n : ℝ) * (2 * Real.pi) = (θ t - θ s) - ∫ r in s..t, 2 * Real.pi * f r := by
          change θ t = θ s + (∫ r in s..t, 2 * Real.pi * f r) + _ at hn
          linarith
        rw [h14]
        exact (abs_sub _ _).trans_lt (by linarith)
      have h15 : n = 0 := by
        by_contra h16
        have h17 : (1 : ℝ) ≤ |(n : ℝ)| := by exact_mod_cast Int.one_le_abs h16
        rw [abs_mul, abs_of_pos Real.two_pi_pos] at h13
        nlinarith [Real.pi_gt_three]
      rw [h15] at hn
      change θ t = θ s + (∫ r in s..t, 2 * Real.pi * f r) + _ at hn
      push_cast at hn
      linarith
    refine (abs_flat_sub_le _ _).trans ?_
    rw [h12, intervalIntegral.abs_integral_eq_abs_integral_uIoc,
      intervalIntegral.abs_integral_eq_abs_integral_uIoc (fun u => g u)]
    have hsub : uIoc s t ⊆ inBall k R a := fun r hr => by
      refine (hball ⟨?_, ?_⟩).1
      · exact (convex_ball s ε).ordConnected.uIcc_subset (Metric.mem_ball_self hε) h10.2
          (uIoc_subset_uIcc hr)
      · exact ordConnected_Icc.uIcc_subset hs htI (uIoc_subset_uIcc hr)
    have h18 : ∫ r in uIoc s t, g r = ∫ r in uIoc s t, 8 * Real.pi * |f r| :=
      setIntegral_congr_fun measurableSet_uIoc fun r hr => indicator_of_mem (hsub hr) _
    rw [h18, abs_of_nonneg (integral_nonneg fun r =>
      mul_nonneg (mul_nonneg (by norm_num) Real.pi_pos.le) (abs_nonneg _))]
    have h19 : |∫ r in uIoc s t, f r| ≤ ∫ r in uIoc s t, |f r| := abs_integral_le_integral_abs
    rw [integral_const_mul, integral_const_mul, abs_mul, abs_of_pos Real.two_pi_pos]
    have h20 := mul_le_mul_of_nonneg_left h19 Real.two_pi_pos.le
    linarith
  · have h1 : 0 < Real.cos (θ s) := by
      have h2 := circleMap_far (k := k) hη hρ hB0 hB hR (x := a s) fun h => by
        by_contra h3; exact hsB ⟨hs, h, not_le.1 h3⟩
      rwa [hl s hs, Circle.coe_exp, Complex.exp_ofReal_mul_I_re] at h2
    filter_upwards [eventually_flat_eq (hθ s hs) h1] with t ht
    rw [ht, sub_self, abs_zero]
    exact abs_nonneg _

/-- **The winding number of a loop is bounded by an integral over the part of the loop in a ball of
the chart.** -/
theorem windingNo_bound (hc : a 1 = a 0) :
    |windingNo k 1 η a 1| ≤ 4 * ∫ s in inBall k R a, |lineDens 1 (fun t => k (a t)) η s| := by
  obtain ⟨θ, h1, h2, h3⟩ := isVar_windingNo hk.target hη (continuousOn_of_piecewise ha) hd
  have h4 := flat_lift_bound hk hη ha hd hρ hB0 hB hR h1 h2
  obtain ⟨n, hn⟩ := exists_int_windingNo hk.target hη zero_le_one (continuousOn_of_piecewise ha)
    hc hd
  have h5 : θ 1 = θ 0 + n * (2 * Real.pi) := by rw [← hn]; linarith
  rw [h5, flat_period, abs_mul, abs_of_pos Real.two_pi_pos] at h4
  rw [hn]
  have := Real.pi_pos
  refine le_of_mul_le_mul_right (a := 2 * Real.pi) ?_ Real.two_pi_pos
  linarith

end bound

end

end MathlibExt.KhesinClosed
