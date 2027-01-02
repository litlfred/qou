import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq.AeRegPair
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq.CombNe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq.IntegralAngCone
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq.IntegralAngFlat
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq.IntegralCone
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq.IntegralConeFormVertex
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula

/-!
# The linking number on the 3-sphere as the integral of the kernel `coneK`: `link_eq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq`.

Archimedean step: T2 `link_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.S3

local infixl:74 " ⨯₃ " => crossProduct

/-- **The linking number of two closed curves in `S³` as an integral over the two curves.** -/
theorem link_eq {a b : ℝ} {γ η : ℝ → S3} (hγ : ClosedCurve a γ) (hη : ClosedCurve b η) (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t)
    {p : S3} (hpγ : ∀ s ∈ Icc 0 a, γ s ≠ p) (hpη : ∀ t ∈ Icc 0 b, η t ≠ p) :
    2 * π ^ 2 * link p a b γ η = ∫ c in Ioc 0 a ×ˢ Ioc 0 b, coneK (γ c.1).v (η c.2).v *
      -det4 (γ c.1).v (η c.2).v (deriv (fun s => (γ s).v) c.1) (deriv (fun t => (η t).v) c.2) := by
  have hx := hγ.closed4
  have hy := hη.closed4
  have hX := hγ.flat hpγ
  have hY := hη.flat hpη
  have pp := dot4_v p
  have hz : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have ho : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
  have ec' : ∀ ρ s t, comb (fun s => flat p.v (γ s).v) (fun t => flat p.v (η t).v) p.v cA'.f cB'.f cD'.f 0 ρ s t =
      ρ • (flat p.v (γ s).v - p.v) - (1 - ρ) • (flat p.v (η t).v - p.v) := fun ρ s t => by simp only [comb, cA', cB', cD']; module
  have hflat : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, flat p.v (γ s).v ≠ flat p.v (η t).v := fun s hs t ht e => by
    have h1 := sub_eq_flat pp (dot4_v (γ s)) (v_ne (hpγ s hs))
    have h2 := sub_eq_flat pp (dot4_v (η t)) (v_ne (hpη t ht))
    refine ray_ne (ρ := (1 - dot4 p.v (η t).v) / ((1 - dot4 p.v (γ s).v) + (1 - dot4 p.v (η t).v))) (dot4_v (γ s)) (dot4_v (η t)) pp
      (v_ne (hd s hs t ht)) (v_ne (hpγ s hs)) (v_ne (hpη t ht)) ho ?_ ?_
    all_goals
      have p1 := one_sub_pos pp (dot4_v (γ s)) (v_ne (hpγ s hs))
      have p2 := one_sub_pos pp (dot4_v (η t)) (v_ne (hpη t ht))
    · exact ⟨by positivity, (div_le_one (by positivity)).2 (by linarith)⟩
    · rw [one_smul, h1, h2, e, smul_smul, smul_smul, ← sub_smul]
      have : (1 - dot4 p.v (η t).v) / ((1 - dot4 p.v (γ s).v) + (1 - dot4 p.v (η t).v)) * (1 - dot4 p.v (γ s).v) -
          (1 - (1 - dot4 p.v (η t).v) / ((1 - dot4 p.v (γ s).v) + (1 - dot4 p.v (η t).v))) * (1 - dot4 p.v (η t).v) = 0 := by
        field_simp; ring
      rw [this, zero_smul]
  have n1 := comb_ne hd hpγ hpη
  have n2 : ∀ σ ∈ Icc (0 : ℝ) 1, ∀ ρ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b,
      comb (fun s => flat p.v (γ s).v) (fun t => flat p.v (η t).v) p.v cA'.f cB'.f cD'.f σ ρ s t ≠ 0 := fun σ hσ ρ hρ s hs t ht h => by
    have h1 : cD'.f σ ρ = 0 := by
      have h2 := congrArg (fun z => dot4 z p.v) h
      have h3 : dot4 (comb (fun s => flat p.v (γ s).v) (fun t => flat p.v (η t).v) p.v cA'.f cB'.f cD'.f σ ρ s t) p.v =
          cA'.f σ ρ * dot4 (flat p.v (γ s).v) p.v - cB'.f σ ρ * dot4 (flat p.v (η t).v) p.v + cD'.f σ ρ * dot4 p.v p.v := by
        simp only [comb, dot4, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul]; ring
      (try simp only at h2)
      rw [h3, dot4_flat pp, dot4_flat pp, pp] at h2
      simpa [dot4] using h2
    have h4 : ρ = 1 / 2 := by simp only [cD'] at h1; linarith
    rw [comb, h1, zero_smul, add_zero] at h
    simp only [cA', cB', h4] at h
    have h5 : (1 / 2 : ℝ) • (flat p.v (γ s).v - flat p.v (η t).v) = 0 := by rw [← h]; module
    exact hflat s hs t ht (sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero h5).resolve_left (by norm_num)))
  have d1 := coneInt_deform hx hy (fun _ => rfl) (fun _ => sub_self 1) n1
  have d2 := coneInt_deform hX hY (fun σ => by simp [cA']) (fun σ => by simp [cB']) n2
  rw [integral_cone (integrable_coneForm hx hy n1 hz), integral_cone (integrable_coneForm hx hy n1 ho)] at d1
  rw [integral_cone (integrable_coneForm hX hY n2 hz), integral_cone (integrable_coneForm hX hY n2 ho)] at d2
  obtain ⟨_, hreg⟩ := ae_reg_pair hx hy
  have e0 : ∀ c : ℝ × ℝ, ∫ ρ in (0 : ℝ)..1, coneForm (fun s => flat p.v (γ s).v) (fun t => flat p.v (η t).v) p.v cA' cB' cD' 0 (ρ, c) =
      coneK (flat p.v (γ c.1).v - p.v) (flat p.v (η c.2).v - p.v) * -det4 (flat p.v (γ c.1).v - p.v) (flat p.v (η c.2).v - p.v)
        (deriv (fun s => flat p.v (γ s).v) c.1) (deriv (fun t => flat p.v (η t).v) c.2) := fun c => by
    rw [← integral_ang_cone]
    refine intervalIntegral.integral_congr fun ρ _ => ?_
    simp only [coneForm, ec']
    congr 1
    · simp only [comb, cA', cB', cD']; module
    · simp only [cA']; congr 1; ring
    · simp only [cB']; congr 1; ring
  have l1 : ∫ c in Ioc 0 a ×ˢ Ioc 0 b, ∫ ρ in (0 : ℝ)..1, coneForm (fun s => (γ s).v) (fun t => (η t).v) p.v cA cB cD 1 (ρ, c) =
      ∫ c in Ioc 0 a ×ˢ Ioc 0 b, ∫ ρ in (0 : ℝ)..1,
        coneForm (fun s => flat p.v (γ s).v) (fun t => flat p.v (η t).v) p.v cA' cB' cD' 0 (ρ, c) := by
    refine integral_congr_ae ?_
    filter_upwards [hreg] with c hc
    obtain ⟨⟨hs, ht⟩, ⟨h1, h2⟩, _⟩ := hc
    have p1 := one_sub_pos pp (dot4_v (γ c.1)) (v_ne (hpγ _ hs))
    have p2 := one_sub_pos pp (dot4_v (η c.2)) (v_ne (hpη _ ht))
    have q1 := vel_eq_flat pp (dot4_v (γ c.1)) (v_ne (hpγ _ hs)) (deriv (fun s => (γ s).v) c.1)
    have q2 := vel_eq_flat pp (dot4_v (η c.2)) (v_ne (hpη _ ht)) (deriv (fun t => (η t).v) c.2)
    rw [integral_coneForm_vertex, e0, (hasDerivAt_flat h1 p1.ne').deriv, (hasDerivAt_flat h2 p2.ne').deriv, one_smul,
      sub_eq_flat pp (dot4_v (γ c.1)) (v_ne (hpγ _ hs)), sub_eq_flat pp (dot4_v (η c.2)) (v_ne (hpη _ ht))]
    have q3 := coneK_smul p1 p2 (A := flat p.v (γ c.1).v - p.v) (B := flat p.v (η c.2).v - p.v)
      fun ρ hρ => ec' ρ c.1 c.2 ▸ n2 0 hz ρ hρ _ hs _ ht
    rw [← q3]
    conv_lhs => rw [q1, q2, det4_scale]
    ring
  have l2 : ∫ c in Ioc 0 a ×ˢ Ioc 0 b, ∫ ρ in (0 : ℝ)..1,
      coneForm (fun s => flat p.v (γ s).v) (fun t => flat p.v (η t).v) p.v cA' cB' cD' 1 (ρ, c) = 2 * π ^ 2 * link p a b γ η := by
    rw [link, gaussInt, ← integral_const_mul]
    refine integral_congr_ae ?_
    filter_upwards [hreg] with c hc
    obtain ⟨⟨hs, ht⟩, ⟨h1, h2⟩, _⟩ := hc
    have p1 := one_sub_pos pp (dot4_v (γ c.1)) (v_ne (hpγ _ hs))
    have p2 := one_sub_pos pp (dot4_v (η c.2)) (v_ne (hpη _ ht))
    have k1 := hasDerivAt_flat h1 p1.ne'
    have k2 := hasDerivAt_flat h2 p2.ne'
    have o : ∀ x u : E4, dot4 u p.v = dot4 p.v u → dot4 (dflat p.v x u) p.v = 0 := fun x u hu => by
      have : dot4 (dflat p.v x u) p.v = (1 - dot4 p.v x)⁻¹ * (dot4 u p.v + dot4 p.v u * (dot4 (flat p.v x) p.v - dot4 p.v p.v)) := by
        simp only [dflat, dot4, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul]; ring
      rw [this, dot4_flat pp, pp, hu]; ring
    have oc : ∀ u : E4, dot4 u p.v = dot4 p.v u := fun u => by unfold dot4; ring
    rw [(hasDerivAt_stereo k1).deriv, (hasDerivAt_stereo k2).deriv]
    have hne : WithLp.toLp 2 (stereo p (γ c.1)) ≠ WithLp.toLp 2 (stereo p (η c.2)) := fun e => hflat _ hs _ ht (by
      rw [flat_eq_frame, flat_eq_frame, e])
    refine Eq.trans ?_ (integral_ang_flat (p := p) (WithLp.toLp 2 (stereo p (γ c.1))) (WithLp.toLp 2 (stereo p (η c.2))) (WithLp.toLp 2 (coordL p.v _)) (WithLp.toLp 2 (coordL p.v _)) hne)
    refine intervalIntegral.integral_congr fun ρ _ => ?_
    rw [frame_coordL (o _ _ (oc _)), frame_coordL (o _ _ (oc _)), ← flat_eq_frame, ← flat_eq_frame]
    simp only [coneForm, k1.deriv, k2.deriv]
    congr 1
    · simp only [comb, cA', cB', cD']; module
    · simp only [comb, cA', cB', cD']; module
    · simp only [cA']; congr 1; ring
    · simp only [cB']; congr 1; ring
  rw [← l2, ← d2, ← l1, ← d1]
  refine integral_congr_ae (Filter.Eventually.of_forall fun c => ?_)
  simp only [integral_coneForm_vertex, zero_smul, sub_zero]

end QOU.FluidDynamics.S3
