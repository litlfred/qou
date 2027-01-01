import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas.IntegralMixed
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas.AeFrame

/-!
# The linking integrals on the 3-sphere: `link_leftInt`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas`.

Archimedean step: T2 `link_leftInt`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology

namespace QOU.FluidDynamics.S3

section Curves

variable {a b : ℝ} {γ η : ℝ → S3} (hγ : ClosedCurve a γ) (hη : ClosedCurve b η) (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t)

include hγ hη hd

variable {p : S3} (hpγ : ∀ s ∈ Icc 0 a, γ s ≠ p) (hpη : ∀ t ∈ Icc 0 b, η t ≠ p)

include hpγ hpη

/-- **The linking integral on `S³` with left translation.** -/
theorem link_leftInt : link p a b γ η =
    1 / (4 * π ^ 2) * leftInt (fun α => (π - α) * cot α) a b γ η - 1 / (4 * π ^ 2) * leftDot a b γ η := by
  obtain ⟨i1, e1⟩ := integral_mixed hγ hη hd
  have i2 := (integrable_coneK hγ hη hd hpγ hpη).const_mul 2
  have i3 : IntegrableOn (fun c : ℝ × ℝ => (inner ℝ (vel γ c.1) (vel η c.2) : ℝ)) (Ioc 0 a ×ˢ Ioc 0 b) := by
    obtain ⟨B, hB⟩ := ae_reg_pair hγ.closed4 hη.closed4
    have c0 : Continuous fun q : E4 × E4 × E4 × E4 => (inner ℝ (comp q.1 q.2.2.1) (comp q.2.1 q.2.2.2) : ℝ) := by
      simp only [inner3]; simp only [comp, LinearMap.coe_mk, AddHom.coe_mk]; simp; fun_prop
    haveI : IsFiniteMeasure (volume.restrict (Ioc 0 a ×ˢ Ioc 0 b)) := by
      rw [Measure.volume_eq_prod, ← Measure.prod_restrict]; infer_instance
    refine integrable_vel (isCompact_Icc.prod isCompact_Icc) (hB.mono fun c h => h.1) (U := fun c => deriv (fun s => (γ s).v) c.1)
      (V := fun c => deriv (fun t => (η t).v) c.2) ((measurable_deriv _).comp measurable_fst) ((measurable_deriv _).comp measurable_snd)
      (hB.mono fun c h => h.2.2) (G := fun m => inner ℝ (comp (γ m.1.1).v m.2.1) (comp (η m.1.2).v m.2.2)) ?_
    refine c0.comp_continuousOn (f := fun m : (ℝ × ℝ) × E4 × E4 => ((γ m.1.1).v, (η m.1.2).v, m.2.1, m.2.2)) ?_
    exact (hγ.cont.comp (by fun_prop) fun m hm => hm.1.1).prodMk ((hη.cont.comp (by fun_prop) fun m hm => hm.1.2).prodMk (by fun_prop))
  have h1 : leftInt (fun α => (π - α) * cot α) a b γ η = leftDot a b γ η + 2 * (2 * π ^ 2 * link p a b γ η) := by
    have k1 := integral_add (i3.add i2) i1
    have k2 := integral_add i3 i2
    rw [e1, add_zero] at k1
    rw [link_eq hγ hη hd hpγ hpη, leftDot, ← integral_const_mul]
    refine Eq.trans ?_ (k1.trans k2)
    rw [leftInt]
    refine integral_congr_ae ?_
    filter_upwards [ae_frame hγ hη] with c hc
    obtain ⟨⟨hs, ht⟩, e1, e2, e3⟩ := hc
    simp only [Pi.add_apply]
    rw [coneK_eq, mixed, ← e1, ← e2]
    by_cases h : (η c.2).v = -(γ c.1).v
    · rw [e3 h, map_zero]; simp [triple, det4, dot4]
    · exact leftIntegrand_eq (hd _ hs _ ht) h _ _
  rw [h1]
  field_simp
  ring

end Curves

end QOU.FluidDynamics.S3
