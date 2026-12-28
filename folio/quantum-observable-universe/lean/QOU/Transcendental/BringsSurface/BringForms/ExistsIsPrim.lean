/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Complex.HasPrimitives
import QOU.Transcendental.BringsSurface.ReyesCaroccaCorrected
import QOU.Transcendental.MathlibExt.FormPrimitive.SubConst

/-!
# A holomorphic form has a primitive near each point

**Why.** In a chart the form is `f(z) dz` with `f` holomorphic on a disc, and a holomorphic function
on a disc has a primitive.

Archimedean step: T3 `exists_isPrim`
-/

set_option autoImplicit false

open Filter Topology

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace MathlibExt.FormPrimitive

theorem exists_isPrim {X : CompactRiemannSurface}
    {ω : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} (hω : ω ∈ holomorphicForms X) (p : X.X) :
    ∃ W, IsPrim ω W p := by
  set c := chartAt ℂ p with hc
  have hp : p ∈ c.source := mem_chart_source ℂ p
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.1 (c.open_target.mem_nhds (c.map_source hp))
  obtain ⟨g, hg⟩ := ((hω p).mono hb).isExactOn_ball
  refine ⟨fun x => g (c x), ?_⟩
  filter_upwards [c.open_source.mem_nhds hp,
    (c.continuousAt hp).eventually (Metric.ball_mem_nhds (c p) hr)] with x hx hx1
  have h1 := ((mdifferentiable_chart (I := 𝓘(ℂ)) p).mdifferentiableAt hx).hasMFDerivAt
  have h2 := (hg (c x) hx1).hasFDerivAt.hasMFDerivAt.comp x h1
  refine h2.congr_mfderiv ?_
  have h3 := (mdifferentiable_chart (I := 𝓘(ℂ)) p).symm_comp_deriv hx
  have h4 : ∀ T S C : ℂ →L[ℂ] ℂ, S.comp C = ContinuousLinearMap.id ℂ ℂ →
      (ContinuousLinearMap.toSpanSingleton ℂ (T (S 1))).comp C = T := fun T S C h => by
    refine ContinuousLinearMap.ext fun v => ?_
    have h5 : S (C v) = v := congrArg (fun A : ℂ →L[ℂ] ℂ => A v) h
    have h6 : S (C v) = C v * S 1 := by
      have := S.map_smul (C v) 1
      rwa [smul_eq_mul, mul_one, smul_eq_mul] at this
    have h7 : T (S (C v)) = C v * T (S 1) := by
      have := T.map_smul (C v) (S 1)
      rwa [smul_eq_mul, smul_eq_mul, ← h6] at this
    show C v * T (S 1) = T v
    rw [← h7, h5]
  have h5 : coeff X ω p (c x) =
      (show ℂ →L[ℂ] ℂ from ω x) (mfderiv 𝓘(ℂ) 𝓘(ℂ) c.symm (c x) (1 : ℂ)) :=
    congrArg (fun y => (show ℂ →L[ℂ] ℂ from ω y) (mfderiv 𝓘(ℂ) 𝓘(ℂ) c.symm (c x) (1 : ℂ)))
      (c.left_inv hx)
  rw [h5]
  exact h4 _ _ _ h3

end MathlibExt.FormPrimitive
