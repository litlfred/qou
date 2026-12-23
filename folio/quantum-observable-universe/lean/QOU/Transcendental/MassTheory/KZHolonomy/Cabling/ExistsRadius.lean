import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzFormOfPath
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ExistsSep

/-!
# The KZ coefficient is holomorphic in the size of the clusters

`Mover.coef` is jointly continuous on `[0,1] × {|ε| ≤ r}` and holomorphic in `ε`, for some `r > 0`: down to
cluster size `0`, where the points collide.

Archimedean step: T3 `Mover.exists_radius`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology Metric

variable {N n : ℕ} {b : Fin N → Fin n} {ζ : Fin N → ℝ}
  {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- **The coefficient is holomorphic in the size of the clusters**, down to size `0`. -/
theorem Mover.exists_radius (μ : Mover b ζ) (Ω : Fin N → Fin N → A) (κ : ℂ) : ∃ r > 0,
    ContinuousOn (fun p : ℝ × ℂ => μ.coef Ω κ p.1 p.2) (Icc 0 1 ×ˢ closedBall 0 r) ∧
      ∀ t ∈ Icc (0 : ℝ) 1, DifferentiableOn ℂ (μ.coef Ω κ t) (ball 0 r) := by
  have hw : Continuous μ.w := continuous_iff_continuousAt.2 fun t => (μ.hw t).continuousAt
  have hw' := μ.cw'
  obtain ⟨r, hr, hsep⟩ := μ.exists_sep
  refine ⟨r, hr, ?_, fun t ht => ?_⟩
  · refine ContinuousOn.const_smul (continuousOn_finset_sum _ fun x _ =>
      continuousOn_finset_sum _ fun y _ => ContinuousOn.smul ?_ continuousOn_const) κ
    by_cases h : b x = b y
    · simp only [dlog, h, if_true]
      by_cases hxy : x = y
      · simp only [hxy, sub_self, div_zero]; exact continuousOn_const
      · refine ContinuousOn.div (by fun_prop) (by fun_prop) fun p hp =>
          sub_ne_zero.2 (μ.w_sep _ hp.1 x y h hxy)
    · simp only [dlog, h, if_false]
      refine ContinuousOn.div
        ((μ.continuous_path x).2.sub (μ.continuous_path y).2).continuousOn
        ((μ.continuous_path x).1.sub (μ.continuous_path y).1).continuousOn fun p hp =>
        hsep _ hp.1 _ hp.2 x y h
  · refine DifferentiableOn.const_smul (DifferentiableOn.fun_sum fun x _ =>
      DifferentiableOn.fun_sum fun y _ => DifferentiableOn.smul_const ?_ _) κ
    by_cases h : b x = b y
    · simp only [dlog, h, if_true]; exact differentiableOn_const _
    · simp only [dlog, h, if_false]
      refine DifferentiableOn.div (by unfold path'; fun_prop) (by unfold path; fun_prop)
        fun ε hε => hsep _ ht _ (ball_subset_closedBall hε) x y h

end KZHolonomy.Cabling
