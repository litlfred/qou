import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas.QuadNe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas.Dot4LtOne
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas.IntegrableMixedF
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas.MixedFEq

/-!
# The linking integrals on the 3-sphere: `integral_mixed`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas`.

Archimedean step: T2 `integral_mixed`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology

namespace QOU.FluidDynamics.S3

section Curves

variable {a b : ℝ} {γ η : ℝ → S3} (hγ : ClosedCurve a γ) (hη : ClosedCurve b η) (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t)

include hγ hη hd

/-- The integral of the mixed derivative over two closed curves vanishes. -/
lemma integral_mixed : IntegrableOn (mixed γ η) (Ioc 0 a ×ˢ Ioc 0 b) ∧ ∫ c in Ioc 0 a ×ˢ Ioc 0 b, mixed γ η c = 0 := by
  have hi := integrable_mixedF hγ hη hd
  have hms : MeasurableSet (Ioc (0 : ℝ) a ×ˢ Ioc (0 : ℝ) b) := measurableSet_Ioc.prod measurableSet_Ioc
  have e : ∀ᵐ c ∂volume.restrict (Ioc 0 a ×ˢ Ioc 0 b),
      ∫ ρ in (0 : ℝ)..1, mixedF γ η ((ρ, c), deriv (fun s => (γ s).v) c.1, deriv (fun t => (η t).v) c.2) = mixed γ η c := by
    filter_upwards [ae_restrict_mem hms] with c hc using mixedF_eq hd ⟨Ioc_subset_Icc_self hc.1, Ioc_subset_Icc_self hc.2⟩
  refine ⟨(integrable_rho hi).congr e, ?_⟩
  rw [← integral_congr_ae e]
  refine (integral_cone hi).symm.trans ?_
  refine integral_zero_snd hi ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with ρ hρ hi
  refine integral_zero_fst hi ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with t ht hi
  replace hρ := Ioc_subset_Icc_self hρ
  replace ht := Ioc_subset_Icc_self ht
  have hx := hγ.closed4
  have cd : ∀ w : E4, ContinuousOn (fun s => dot4 (γ s).v w) (Icc 0 a) := fun w =>
    continuous_dot4.comp_continuousOn (f := fun s => ((γ s).v, w)) (hx.cont.prodMk continuousOn_const)
  have n : ∀ s ∈ Icc 0 a, quad (dot4 (γ s).v (η t).v) ρ ≠ 0 := fun s hs => quad_ne (dot4_lt_one (hd _ hs _ ht)) hρ
  refine hx.integral_deriv (F := fun s => dot4 (γ s).v (deriv (fun t => (η t).v) t) / quad (dot4 (γ s).v (η t).v) ρ) ?_ ?_ (fun s hs h1 => ?_) hi
  · exact (cd _).div (continuousOn_const.sub (continuousOn_const.mul (cd _))) n
  · simp only [hγ.closed]
  · have dd : ∀ w : E4, HasDerivAt (fun s => dot4 (γ s).v w) (dot4 (deriv (fun s => (γ s).v) s) w) s := fun w =>
      (hasDerivAt_dot4 h1 (hasDerivAt_const s w)).congr_deriv (by simp [dot4])
    have n1 := n s (Ioo_subset_Icc_self hs)
    refine ((dd _).div (((dd (η t).v).const_mul (2 * ρ * (1 - ρ))).const_sub (ρ ^ 2 + (1 - ρ) ^ 2)) n1).congr_deriv ?_
    simp only [mixedF]
    change _ / quad _ ρ ^ 2 = _
    change (_ * quad _ ρ - _) / _ = _
    field_simp
    ring

end Curves

end QOU.FluidDynamics.S3
