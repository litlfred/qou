import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateTheorem.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateTheorem.StateEqNear

/-!
# `GaroufalidisWheelerStateTheorem`, step 4 of 7: `state_eq_residueSeries`

One archimedean step per module; the overview is in `GaroufalidisWheelerStateTheorem.lean`.

Archimedean step: T2 state_eq_residueSeries
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology Filter MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash
open Complex.Faddeev MathlibExt.QPochhammerTheta

/-- **The state integral is the residue series** for `Re b, Im b > 0`. -/
theorem state_eq_residueSeries {G : ℂ → ℂ → ℂ}
    (ha : ∀ ζ b, 0 < b.re → AnalyticAt ℂ (fun p : ℂ × ℂ => G p.1 p.2) (ζ, b))
    (hG : ∀ ζ b, 0 < b.re → |ζ.re| < stripWidth b → G ζ b = stateWide ζ b)
    {b : ℂ} (hb : 0 < b.re) (hi : 0 < b.im) (ζ : ℂ) : G ζ b = residueSeries ζ b := by
  let Q : Set ℂ := {b | 0 < b.re} ∩ {b | 0 < b.im}
  have oQ : IsOpen Q := (isOpen_lt continuous_const continuous_re).inter
    (isOpen_lt continuous_const continuous_im)
  have cQ : IsPreconnected Q :=
    ((convex_halfSpace_re_gt 0).inter (convex_halfSpace_im_gt 0)).isPreconnected
  have nz : ∀ b ∈ Q, b ≠ 0 := fun b hb h => by
    have h1 : 0 < b.re := hb.1
    rw [h] at h1; simp at h1
  -- analyticity of the residue series in each variable
  have pole : ∀ ζ b, 0 < b.re → AnalyticAt ℂ (fun p : ℂ × ℂ => deriv (stateNumer p.2 p.1) 0)
      (ζ, b) := by
    intro ζ b hb
    have hb0 : b ≠ 0 := by rintro rfl; simp at hb
    have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
    have hQ : (b + b⁻¹).re = b.re + b⁻¹.re := add_re _ _
    have hm : 0 < min b.re b⁻¹.re := lt_min hb hbi
    have m1 := min_le_left b.re b⁻¹.re
    have m2 := min_le_right b.re b⁻¹.re
    have key : ∀ ζ₀ : ℂ, |ζ₀.re| < (b + b⁻¹).re / 2 →
        AnalyticAt ℂ (fun p : ℂ × ℂ => deriv (stateNumer p.2 p.1) 0) (ζ₀, b) := by
      intro ζ₀ h0
      have adm : Admissible (-(min b.re b⁻¹.re / 2)) b ζ₀ :=
        ⟨by linarith, by linarith, by linarith, by linarith⟩
      have a1 := analyticAt_stateStrip hb adm
      have a2 := analyticAt_lineState hb (goodLine_left hb adm.1 adm.2.1 adm.2.2.1) adm.2.2.2
      have h2 : (2 * Real.pi : ℂ) ≠ 0 := by
        exact_mod_cast (Real.two_pi_pos).ne'
      refine ((a1.sub a2).const_smul (c := (2 * Real.pi : ℂ)⁻¹)).congr
        (Eventually.of_forall fun p => ?_)
      simp only [Pi.smul_apply, Pi.sub_apply, stateStrip, smul_eq_mul]
      field_simp; ring
    -- the function is affine in `ζ`
    have hk : ∀ s : ℂ, |s.re| < (b + b⁻¹).re / 2 →
        AnalyticAt ℂ (fun p : ℂ × ℂ => deriv (stateNumer p.2 s) 0) (ζ, b) := fun s hs =>
      AnalyticAt.comp' (g := fun p : ℂ × ℂ => deriv (stateNumer p.2 p.1) 0)
        (f := fun p : ℂ × ℂ => (s, p.2)) (key s hs) (analyticAt_const.prod analyticAt_snd)
    have a0 := hk 0 (by rw [zero_re, abs_zero]; linarith)
    have aI := hk I (by rw [I_re, abs_zero]; linarith)
    refine (a0.add ((analyticAt_fst.mul (analyticAt_const (v := (-I : ℂ)))).mul (aI.sub a0))).congr ?_
    have cr : ContinuousAt (fun p : ℂ × ℂ => p.2.re) (ζ, b) := by fun_prop
    filter_upwards [cr.eventually (lt_mem_nhds hb)] with p hp
    simp only [Pi.add_apply, Pi.mul_apply, Pi.sub_apply, deriv_stateNumer hp]
    linear_combination (-2 * p.1 * regExtension p.2 0 ^ 2 * Real.pi * I) * I_sq
  have kapA : DifferentiableOn ℂ kap Q := by
    intro b hb
    have hne : ∀ m n : ℕ, b * b ≠ -(m + n * (b * b)) := by
      have hb0 := nz b hb
      have h1 : 0 < b.re := hb.1
      have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
      exact not_pole h1 (by linarith) (by linarith) h1.ne'
    have hE : AnalyticAt ℂ (fun b => extension b b) b :=
      AnalyticAt.comp' (g := fun p : ℂ × ℂ => extension p.2 p.1) (f := fun b => (b, b))
        (analyticAt_extension hb.1 hne) (analyticAt_id.prod analyticAt_id)
    exact (((hE.differentiableAt.pow 2).const_mul I).div differentiableAt_id
      (nz b hb)).differentiableWithinAt
  have rb : ∀ ζ, DifferentiableOn ℂ (fun b => residueSeries ζ b) Q := by
    intro ζ
    have de : Differentiable ℂ e := by unfold e; fun_prop
    have d2 : DifferentiableOn ℂ (fun b : ℂ => b ^ 2) Q := by fun_prop
    have i2 : DifferentiableOn ℂ (fun b : ℂ => (b ^ 2)⁻¹) Q := d2.inv fun b hb =>
      pow_ne_zero 2 (nz b hb)
    have q1 : DifferentiableOn ℂ (fun b => e (b ^ 2)) Q := de.comp_differentiableOn d2
    have q2 : DifferentiableOn ℂ (fun b => e (-1 / b ^ 2)) Q := de.comp_differentiableOn
      ((differentiableOn_const _).div d2 fun b hb => pow_ne_zero 2 (nz b hb))
    have y1 : DifferentiableOn ℂ (fun b => e (-(ζ * b))) Q :=
      de.comp_differentiableOn (by fun_prop)
    have y2 : DifferentiableOn ℂ (fun b => e (-(ζ / b))) Q := de.comp_differentiableOn
      ((differentiableOn_const _).div differentiableOn_id nz).neg
    obtain ⟨A, B⟩ := differentiableOn_gA_gB oQ q1 y1 fun b hb => (norm_q_lt hb.1 hb.2).1
    obtain ⟨A', B'⟩ := differentiableOn_gA_gB oQ q2 y2 fun b hb => (norm_q_lt hb.1 hb.2).2
    have P : DifferentiableOn ℂ (fun b => deriv (stateNumer b ζ) 0) Q := fun b hb =>
      (AnalyticAt.comp' (g := fun p : ℂ × ℂ => deriv (stateNumer p.2 p.1) 0) (f := fun b => (ζ, b))
        (pole ζ b hb.1) (analyticAt_const.prod analyticAt_id)).differentiableAt.differentiableWithinAt
    exact (kapA.mul ((A'.mul B).sub (i2.mul (B'.mul A)))).add ((P.const_mul _).mul (A'.mul A))
  have rz : DifferentiableOn ℂ (fun ζ => residueSeries ζ b) Set.univ := by
    have de : Differentiable ℂ e := by unfold e; fun_prop
    have y1 : DifferentiableOn ℂ (fun ζ => e (-(ζ * b))) Set.univ :=
      de.comp_differentiableOn (by fun_prop)
    have y2 : DifferentiableOn ℂ (fun ζ => e (-(ζ / b))) Set.univ :=
      de.comp_differentiableOn (by fun_prop)
    obtain ⟨hq, hq'⟩ := norm_q_lt hb hi
    obtain ⟨A, B⟩ := differentiableOn_gA_gB isOpen_univ (α := fun _ => e (b ^ 2))
      (differentiableOn_const _) y1 fun _ _ => hq
    obtain ⟨A', B'⟩ := differentiableOn_gA_gB isOpen_univ (α := fun _ => e (-1 / b ^ 2))
      (differentiableOn_const _) y2 fun _ _ => hq'
    have P : DifferentiableOn ℂ (fun ζ => deriv (stateNumer b ζ) 0) Set.univ := fun ζ _ =>
      (AnalyticAt.comp' (g := fun p : ℂ × ℂ => deriv (stateNumer p.2 p.1) 0) (f := fun ζ => (ζ, b))
        (pole ζ b hb) (analyticAt_id.prod analyticAt_const)).differentiableAt.differentiableWithinAt
    exact (((A'.mul B).sub ((B'.mul A).const_mul _)).const_mul _).add
      ((P.const_mul _).mul (A'.mul A))
  -- the point `e^{iπ/4}` is a limit of points of the arc
  let γ : ℝ → ℂ := fun t => exp (t * I)
  have γr : ∀ t, (γ t).re = Real.cos t ∧ (γ t).im = Real.sin t := fun t =>
    ⟨exp_ofReal_mul_I_re t, exp_ofReal_mul_I_im t⟩
  have near : ∀ᶠ t : ℝ in 𝓝 (Real.pi / 4), NearI (γ t) := by
    have c1 : ContinuousAt Real.cos (Real.pi / 4) := Real.continuous_cos.continuousAt
    have c2 : ContinuousAt Real.sin (Real.pi / 4) := Real.continuous_sin.continuousAt
    have s2 : (0 : ℝ) < √2 := Real.sqrt_pos.2 two_pos
    have s3 : √2 * √2 = 2 := Real.mul_self_sqrt two_pos.le
    filter_upwards [c1.eventually (lt_mem_nhds (by rw [Real.cos_pi_div_four]; positivity :
        0 < Real.cos (Real.pi / 4))),
      c2.eventually (lt_mem_nhds (by rw [Real.sin_pi_div_four]; positivity :
        0 < Real.sin (Real.pi / 4))),
      (c1.mul c2).eventually (lt_mem_nhds (by
        rw [Real.cos_pi_div_four, Real.sin_pi_div_four]; nlinarith :
          2 / 5 < Real.cos (Real.pi / 4) * Real.sin (Real.pi / 4)))] with t h1 h2 h3
    unfold NearI
    rw [(γr t).1, (γr t).2]
    exact ⟨h1, h2, Real.cos_sq_add_sin_sq t, h3⟩
  have small : ∀ ζ : ℂ, |ζ.re| < 1 / 5 → ∀ b ∈ Q, G ζ b = residueSeries ζ b := by
    intro ζ hζ b hb
    have h1 : AnalyticOnNhd ℂ (fun b => G ζ b) Q := fun b hb =>
      AnalyticAt.comp' (g := fun p : ℂ × ℂ => G p.1 p.2) (f := fun b => (ζ, b)) (ha ζ b hb.1)
        (analyticAt_const.prod analyticAt_id)
    have h0 : γ (Real.pi / 4) ∈ Q := ⟨near.self_of_nhds.1, near.self_of_nhds.2.1⟩
    refine h1.eqOn_of_preconnected_of_frequently_eq ((rb ζ).analyticOnNhd oQ) cQ h0 ?_ hb
    have dγ : HasDerivAt γ (exp ((Real.pi / 4 : ℝ) * I) * I) (Real.pi / 4) := by
      have := ((hasDerivAt_id (Real.pi / 4)).ofReal_comp.mul_const I).cexp
      simpa [γ] using this
    have tγ := dγ.tendsto_nhdsNE (mul_ne_zero (exp_ne_zero _) I_ne_zero)
    exact tγ.frequently (((near.filter_mono nhdsWithin_le_nhds).mono fun t ht =>
      state_eq_near ha hG ht hζ).frequently)
  have h1 : AnalyticOnNhd ℂ (fun ζ => G ζ b) Set.univ := fun ζ _ =>
    AnalyticAt.comp' (g := fun p : ℂ × ℂ => G p.1 p.2) (f := fun ζ => (ζ, b)) (ha ζ b hb)
      (analyticAt_id.prod analyticAt_const)
  refine h1.eqOn_of_preconnected_of_eventuallyEq (rz.analyticOnNhd isOpen_univ)
    isPreconnected_univ (Set.mem_univ 0) ?_ (Set.mem_univ ζ)
  have c0 : ContinuousAt (fun z : ℂ => |z.re|) 0 := by fun_prop
  filter_upwards [c0.eventually (gt_mem_nhds (by simp : |(0 : ℂ).re| < 1 / 5))] with z hz
  exact small z hz b ⟨hb, hi⟩

end QOU.QCalculus.GaroufalidisWheelerFigureEight
