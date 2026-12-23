import QOU.Transcendental.Knot.MilnorSmooth.Count
import QOU.Transcendental.Knot.MilnorSmooth.UnitTangent
import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic

/-!
# Flattening a smooth closed curve onto a line

Fourth step of Milnor's theorem for smooth links (`prop:milnor-total-curvature-bridge`). Let `u` be a
unit vector whose height on the curve is Morse. The linear map `flat u ε` keeps the component along
`u` and multiplies the orthogonal part by `ε`. Then `curv_flat_le`: for every `η > 0` and all small
`ε`, the flattened curve has total curvature at most `2π · maxNum v u + η`.

**Proof.** Write the velocity as `f u + w` with `w ⟂ u`. Away from the critical points `|f|` is bounded
below, and the turning speed is `O(ε)`. Near a critical point `w ≠ 0`, and the tangent of the flattened
curve is that of `(h/ε) u + w/‖w‖` with `h = f/‖w‖` strictly monotone, so it turns by at most
`∫ |(arctan (h/ε))'| + ∫ ‖(w/‖w‖)'‖ ≤ π + small`. There are at most `2 · maxNum` critical points.

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- The part of `x` orthogonal to the unit vector `u`. -/
noncomputable def perp (u x : V) : V := x - ⟪u, x⟫ • u

/-- Multiply the part orthogonal to `u` by `ε`. -/
noncomputable def flat (u : V) (ε : ℝ) (x : V) : V := ⟪u, x⟫ • u + ε • perp u x

lemma inner_perp {u : V} (hu : ‖u‖ = 1) (x : V) : ⟪u, perp u x⟫ = 0 := by
  rw [perp, inner_sub_right, inner_smul_right, real_inner_self_eq_norm_sq, hu]; ring

lemma abs_inner_le_norm_flat {u : V} (hu : ‖u‖ = 1) (ε : ℝ) (x : V) : |⟪u, x⟫| ≤ ‖flat u ε x‖ := by
  have h : ⟪u, flat u ε x⟫ = ⟪u, x⟫ := by
    rw [flat, inner_add_right, inner_smul_right, inner_smul_right, inner_perp hu,
      real_inner_self_eq_norm_sq, hu]; ring
  have := abs_real_inner_le_norm u (flat u ε x)
  rwa [h, hu, one_mul] at this

lemma flat_ne_zero {u : V} (hu : ‖u‖ = 1) {ε : ℝ} (hε : ε ≠ 0) {x : V} (hx : x ≠ 0) :
    flat u ε x ≠ 0 := by
  intro h
  have h1 : ⟪u, x⟫ = 0 := by
    have := abs_inner_le_norm_flat hu ε x
    rw [h, norm_zero] at this
    exact abs_eq_zero.1 (le_antisymm this (abs_nonneg _))
  rw [flat, perp, h1, zero_smul, zero_add, sub_zero] at h
  exact hx ((smul_eq_zero.1 h).resolve_left hε)

section Curve

variable {v : ℝ → V} (hv : ContDiff ℝ 1 v) (u : V)

include hv

lemma contDiff_height : ContDiff ℝ 1 fun t => ⟪u, v t⟫ := contDiff_const.inner ℝ hv

lemma contDiff_perp : ContDiff ℝ 1 fun t => perp u (v t) :=
  hv.sub ((contDiff_height hv u).smul contDiff_const)

lemma contDiff_flat (ε : ℝ) : ContDiff ℝ 1 fun t => flat u ε (v t) :=
  ((contDiff_height hv u).smul contDiff_const).add (contDiff_const.smul (contDiff_perp hv u))

/-- **The turn near a critical point** is at most `π`, up to an arbitrarily small error. -/
lemma turn_near_crit [FiniteDimensional ℝ V] (hv0 : ∀ t, v t ≠ 0) (hu : ‖u‖ = 1) (hm : Morse v u)
    {c : ℝ} (hc : ⟪u, v c⟫ = 0) {η : ℝ} (hη : 0 < η) :
    ∃ r₀ > 0, ∀ r, 0 < r → r ≤ r₀ → ∀ ε, 0 < ε →
      ∫ t in (c - r)..(c + r), ‖deriv (unitT fun s => flat u ε (v s)) t‖ ≤ Real.pi + η := by
  haveI := FiniteDimensional.complete ℝ V
  let w : ℝ → V := fun t => perp u (v t)
  have hw : ContDiff ℝ 1 w := contDiff_perp hv u
  have hf : ContDiff ℝ 1 fun t => ⟪u, v t⟫ := contDiff_height hv u
  let U : Set ℝ := {t | w t ≠ 0}
  have hU : IsOpen U := isOpen_ne_fun hw.continuous continuous_const
  have hcU : c ∈ U := by
    change perp u (v c) ≠ 0
    rw [perp, hc, zero_smul, sub_zero]; exact hv0 c
  have hnw : ContDiffOn ℝ 1 (fun t => ‖w t‖⁻¹) U :=
    (hw.contDiffOn.norm ℝ fun t ht => ht).inv fun t ht => norm_ne_zero_iff.2 ht
  let e : ℝ → V := fun t => ‖w t‖⁻¹ • w t
  let h : ℝ → ℝ := fun t => ‖w t‖⁻¹ * ⟪u, v t⟫
  have he : ContDiffOn ℝ 1 e U := hnw.smul hw.contDiffOn
  have hh : ContDiffOn ℝ 1 h U := hnw.mul hf.contDiffOn
  have hde : ContinuousOn (deriv e) U := he.continuousOn_deriv_of_isOpen hU le_rfl
  have hdh : ContinuousOn (deriv h) U := hh.continuousOn_deriv_of_isOpen hU le_rfl
  have hd : ∀ t ∈ U, HasDerivAt h (deriv h t) t ∧ HasDerivAt e (deriv e t) t := fun t ht =>
    ⟨((hh.differentiableOn le_rfl).differentiableAt (hU.mem_nhds ht)).hasDerivAt,
      ((he.differentiableOn le_rfl).differentiableAt (hU.mem_nhds ht)).hasDerivAt⟩
  have hdc : deriv h c ≠ 0 := by
    have h1 : HasDerivAt h (deriv (fun t => ‖w t‖⁻¹) c * ⟪u, v c⟫ + ‖w c‖⁻¹ * ⟪u, deriv v c⟫) c :=
      ((hnw.differentiableOn le_rfl).differentiableAt (hU.mem_nhds hcU)).hasDerivAt.mul
        (hasDerivAt_height hv u c)
    rw [h1.deriv, hc, mul_zero, zero_add]
    exact mul_ne_zero (inv_ne_zero (norm_ne_zero_iff.2 hcU)) (hm c hc)
  -- a neighbourhood where `h'` has constant sign and `e'` is bounded
  obtain ⟨σ, hσ, hσc⟩ : ∃ σ : ℝ, |σ| = 1 ∧ 0 < σ * deriv h c := by
    rcases lt_or_gt_of_ne hdc with h1 | h1
    · exact ⟨-1, by simp, by linarith⟩
    · exact ⟨1, by simp, by linarith⟩
  set C := ‖deriv e c‖ + 1
  have hC : 0 < C := by positivity
  have hnear : ∀ᶠ t in 𝓝 c, t ∈ U ∧ 0 < σ * deriv h t ∧ ‖deriv e t‖ < C := by
    have n1 : ∀ᶠ t in 𝓝 c, t ∈ U := hU.mem_nhds hcU
    have n2 : ∀ᶠ t in 𝓝 c, 0 < σ * deriv h t :=
      (continuousAt_const.mul (hdh.continuousAt (hU.mem_nhds hcU))).eventually (lt_mem_nhds hσc)
    have n3 : ∀ᶠ t in 𝓝 c, ‖deriv e t‖ < C :=
      (hde.continuousAt (hU.mem_nhds hcU)).norm.eventually (gt_mem_nhds (lt_add_one _))
    exact n1.and (n2.and n3)
  obtain ⟨δ, hδ, hball⟩ := Metric.eventually_nhds_iff.1 hnear
  refine ⟨min (δ / 2) (η / (2 * C)), by positivity, fun r hr hr0 ε hε => ?_⟩
  have hrδ : r < δ := lt_of_le_of_lt (hr0.trans (min_le_left _ _)) (by linarith)
  have hrη : 2 * r * C ≤ η := by
    have := hr0.trans (min_le_right _ _)
    rw [le_div_iff₀ (by positivity)] at this; linarith
  have hI : ∀ t ∈ uIcc (c - r) (c + r), t ∈ U ∧ 0 < σ * deriv h t ∧ ‖deriv e t‖ < C := by
    intro t ht
    rw [uIcc_of_le (by linarith)] at ht
    refine hball ?_
    rw [Real.dist_eq, abs_lt]; constructor <;> linarith [ht.1, ht.2]
  have hIU : uIcc (c - r) (c + r) ⊆ U := fun t ht => (hI t ht).1
  let φ : ℝ → ℝ := fun t => ε⁻¹ * h t
  let G : ℝ → ℝ := fun t => 1 / (1 + φ t ^ 2) * (ε⁻¹ * deriv h t)
  have hφ : ∀ t ∈ U, HasDerivAt φ (ε⁻¹ * deriv h t) t := fun t ht => (hd t ht).1.const_mul _
  have hGc : ContinuousOn G U := by
    have h1 : ContinuousOn φ U := continuousOn_const.mul hh.continuousOn
    refine ContinuousOn.mul (continuousOn_const.div (continuousOn_const.add (h1.pow 2)) fun t _ => ?_)
      (continuousOn_const.mul hdh)
    positivity
  have hbound : ∀ t ∈ Icc (c - r) (c + r),
      ‖deriv (unitT fun s => flat u ε (v s)) t‖ ≤ σ * G t + C := by
    intro t ht
    rw [← uIcc_of_le (by linarith)] at ht
    obtain ⟨htU, hsg, hCt⟩ := hI t ht
    have h1 : (unitT fun s => flat u ε (v s)) =ᶠ[𝓝 t] unitT fun s => φ s • u + e s := by
      filter_upwards [hU.mem_nhds htU] with s hs
      have hws : 0 < ‖w s‖ := norm_pos_iff.2 hs
      have h2 := unitT_smul (a := fun s => ε⁻¹ * ‖w s‖⁻¹) (g := fun s => flat u ε (v s)) (t := s)
        (by positivity)
      rw [← h2]
      have h3 : (ε⁻¹ * ‖w s‖⁻¹) • flat u ε (v s) = φ s • u + e s := by
        rw [flat, smul_add, smul_smul, smul_smul]
        congr 1
        · simp only [φ, h]; congr 1; ring
        · change _ • w s = ‖w s‖⁻¹ • w s
          congr 1
          rw [mul_right_comm, inv_mul_cancel₀ hε.ne', one_mul]
      simp only [unitT, h3]
    rw [h1.deriv_eq]
    have hw0 : ‖w t‖ ≠ 0 := norm_ne_zero_iff.2 htU
    have he1 : ‖e t‖ = 1 := by
      rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hw0]
    have hue : ⟪u, e t⟫ = 0 := by
      rw [inner_smul_right]; exact mul_eq_zero_of_right _ (inner_perp hu _)
    refine (norm_deriv_unitT_graph_le hu he1 hue (hφ t htU) (hd t htU).2).trans ?_
    have h4 : |ε⁻¹ * deriv h t| = σ * (ε⁻¹ * deriv h t) := by
      have h5 : 0 < σ * (ε⁻¹ * deriv h t) := by
        have : σ * (ε⁻¹ * deriv h t) = ε⁻¹ * (σ * deriv h t) := by ring
        rw [this]; positivity
      rw [← abs_of_pos h5, abs_mul σ, hσ, one_mul]
    rw [h4]
    refine add_le_add (le_of_eq ?_) hCt.le
    simp only [G]; ring
  have hint1 : IntervalIntegrable G volume (c - r) (c + r) := (hGc.mono hIU).intervalIntegrable
  have hT := contDiff_unitT (contDiff_flat hv u ε) fun t => flat_ne_zero hu hε.ne' (hv0 t)
  calc ∫ t in (c - r)..(c + r), ‖deriv (unitT fun s => flat u ε (v s)) t‖
      ≤ ∫ t in (c - r)..(c + r), (σ * G t + C) :=
        intervalIntegral.integral_mono_on (by linarith)
          ((hT.continuous_deriv le_rfl).norm.intervalIntegrable _ _)
          ((hint1.const_mul σ).add (continuous_const.intervalIntegrable _ _)) hbound
    _ = σ * (Real.arctan (φ (c + r)) - Real.arctan (φ (c - r))) + 2 * r * C := by
        rw [intervalIntegral.integral_add (hint1.const_mul σ)
          (continuous_const.intervalIntegrable _ _), intervalIntegral.integral_const_mul,
          intervalIntegral.integral_eq_sub_of_hasDerivAt
            (fun t ht => (hφ t (hIU ht)).arctan) hint1, intervalIntegral.integral_const, smul_eq_mul]
        ring
    _ ≤ Real.pi + η := by
        refine add_le_add ?_ hrη
        refine (le_abs_self _).trans ?_
        rw [abs_mul, hσ, one_mul, abs_le]
        have a1 := Real.arctan_lt_pi_div_two (φ (c + r))
        have a2 := Real.neg_pi_div_two_lt_arctan (φ (c + r))
        have a3 := Real.arctan_lt_pi_div_two (φ (c - r))
        have a4 := Real.neg_pi_div_two_lt_arctan (φ (c - r))
        constructor <;> linarith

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
  have hw : ContDiff ℝ 1 fun t => perp u (v t) := contDiff_perp hv u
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
  have hT := contDiff_unitT (contDiff_flat hv u ε) fun t => flat_ne_zero hu hε.ne' (hv0 t)
  have hFc : Continuous F := (hT.continuous_deriv le_rfl).norm
  have hFZ : ∀ t ∈ Z, F t ≤ ε * |M| := by
    intro t ht
    have hg : HasDerivAt (fun s => flat u ε (v s))
        (⟪u, deriv v t⟫ • u + ε • deriv (fun s => perp u (v s)) t) t :=
      ((hasDerivAt_height hv u t).smul_const u).add
        (((hw.differentiable le_rfl) t).hasDerivAt.const_smul ε)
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
