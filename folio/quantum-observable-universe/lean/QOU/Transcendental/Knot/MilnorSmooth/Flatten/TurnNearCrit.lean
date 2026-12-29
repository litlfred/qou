import QOU.Transcendental.Knot.MilnorSmooth.Flatten.FlatNeZero
import QOU.Transcendental.Knot.MilnorSmooth.Flatten.Defs

/-!
# Flattening a smooth closed curve onto a line: `turn_near_crit`

Part of `QOU.Transcendental.Knot.MilnorSmooth.Flatten`.

Archimedean step: T3 `turn_near_crit`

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

/-- **The turn near a critical point** is at most `π`, up to an arbitrarily small error. -/
lemma turn_near_crit [FiniteDimensional ℝ V] (hv0 : ∀ t, v t ≠ 0) (hu : ‖u‖ = 1) (hm : Morse v u)
    {c : ℝ} (hc : ⟪u, v c⟫ = 0) {η : ℝ} (hη : 0 < η) :
    ∃ r₀ > 0, ∀ r, 0 < r → r ≤ r₀ → ∀ ε, 0 < ε →
      ∫ t in (c - r)..(c + r), ‖deriv (unitT fun s => flat u ε (v s)) t‖ ≤ Real.pi + η := by
  haveI := FiniteDimensional.complete ℝ V
  let w : ℝ → V := fun t => perp u (v t)
  have hf : ContDiff ℝ 1 fun t => ⟪u, v t⟫ := contDiff_const.inner ℝ hv
  have hw : ContDiff ℝ 1 w := hv.sub (hf.smul contDiff_const)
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
    ⟨((hh.differentiableOn one_ne_zero).differentiableAt (hU.mem_nhds ht)).hasDerivAt,
      ((he.differentiableOn one_ne_zero).differentiableAt (hU.mem_nhds ht)).hasDerivAt⟩
  have hdc : deriv h c ≠ 0 := by
    have h1 : HasDerivAt h (deriv (fun t => ‖w t‖⁻¹) c * ⟪u, v c⟫ + ‖w c‖⁻¹ * ⟪u, deriv v c⟫) c :=
      ((hnw.differentiableOn one_ne_zero).differentiableAt (hU.mem_nhds hcU)).hasDerivAt.mul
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
  have hT := contDiff_unitT ((hf.smul contDiff_const).add (contDiff_const.smul hw)) fun t => flat_ne_zero hu hε.ne' (hv0 t)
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

end Curve

end QOU.Transcendental.Knot.MilnorSmooth
