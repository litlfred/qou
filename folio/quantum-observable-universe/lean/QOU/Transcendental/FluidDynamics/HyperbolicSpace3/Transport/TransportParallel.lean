import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.AxisNeZero
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.GradCosh
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.FrameVelNormSq
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.CovDeriv
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.TransportApply

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space: `transport_parallel`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport`.

Archimedean step: T3 `transport_parallel`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

local notation "⟪" x ", " y "⟫" => inner ℝ x y
variable {γ : ℝ → H3} {u : T3} {s : ℝ}

/-- **The transported vector is parallel** along every curve whose velocity is a multiple of the
gradient of the distance from `x`, in particular along the geodesics from `x`. -/
theorem transport_parallel (x : H3) (v : T3) {c : ℝ}
    (h : FrameVel γ (c • gradCosh x (γ s)) s) :
    ∃ w', HasDerivAt (fun r => transport (γ r) x v) w' s ∧
      covDeriv (c • gradCosh x (γ s)) (transport (γ s) x v) w' = 0 := by
  have hx := x.pos
  have hy := (γ s).pos
  set m := H3.axis x (γ s) with hm
  set τ := (γ s).t
  set N := ‖m‖ ^ 2 with hN
  have hNpos : 0 < N := by
    have := norm_pos_iff.2 (axis_ne_zero x (γ s)); positivity
  set f := flip v
  have hu : c • gradCosh x (γ s) = (c / x.t) • (m - (N / (2 * τ)) • e) := by
    rw [gradCosh, smul_smul, div_eq_mul_inv c]
  have hem : ⟪e, m⟫ = x.t + τ := inner_e_axis x (γ s)
  have hmm : ⟪m, m⟫ = N := real_inner_self_eq_norm_sq m
  have h1 := h.axis x
  have h2 := h.normSq x
  have h3 : HasDerivAt (fun r => ⟪H3.axis x (γ r), f⟫) ⟪τ • (c • gradCosh x (γ s)), f⟫ s := by
    simpa using h1.inner ℝ (hasDerivAt_const s f)
  have h4 := ((((h3.const_mul 2).div h2 hNpos.ne').smul h1).sub_const f)
  simp only [transport_apply]
  refine ⟨_, h4, ?_⟩
  change covDeriv _ _ ((2 * ⟪m, f⟫ / N) • τ • (c • gradCosh x (γ s)) + ((2 * ⟪τ • (c • gradCosh x (γ s)), f⟫ * N
    - 2 * ⟪m, f⟫ * (2 * τ * ⟪m, c • gradCosh x (γ s)⟫)) / N ^ 2) • m) = 0
  rw [covDeriv, hu]
  simp only [← hm, ← hN, inner_sub_right, inner_smul_right, real_inner_smul_left, inner_sub_left, hmm, hem]
  have h5 : ⟪m, e⟫ = x.t + τ := by rw [real_inner_comm]; exact hem
  simp only [h5]
  generalize ⟪m, f⟫ = μ
  generalize ⟪e, f⟫ = β
  match_scalars <;> field_simp <;> ring

end QOU.FluidDynamics.H3
