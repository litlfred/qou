import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula.AeReg
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula.CoordNe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula.CoordPos
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula.IntegrableDhf
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula.IntegralDhf
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula.VelEq

/-!
# The linking integral in hyperbolic 3-space: `link_parInt`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula`.

Archimedean step: T2 `link_parInt`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.H3

/-- **The linking integral in hyperbolic 3-space.** -/
theorem link_parInt {a b : ℝ} {γ η : ℝ → H3} (hγ : MathlibExt.GaussLinking.ClosedCurve a fun s => coord (γ s))
    (hη : MathlibExt.GaussLinking.ClosedCurve b fun t => coord (η t)) (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t) :
    link a b γ η = 1 / (4 * π) * parInt (fun α => (sinh α)⁻¹) a b γ η := by
  have hd1 : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, coord (γ s) ≠ coord (η t) := fun s hs t ht => coord_ne (hd s hs t ht)
  have px := fun s => coord_pos (γ s)
  have py := fun t => coord_pos (η t)
  have i1 := integrable_dhf hγ hη hd1 px py
  have e1 := integral_dhf hγ hη hd1 px py
  have i2 : Integrable (fun c : ℝ × ℝ => dhf (coord (η c.2)) (coord (γ c.1)) (deriv (fun t => coord (η t)) c.2)
      (deriv (fun s => coord (γ s)) c.1)) ((volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b))) := (integrable_dhf hη hγ (fun t ht s hs => (hd1 s hs t ht).symm) py px).swap
  have e2 := integral_dhf hη hγ (fun t ht s hs => (hd1 s hs t ht).symm) py px
  rw [← integral_prod_swap] at e2
  have i3 := (integrable_gauss hγ hη hd1).const_mul (4 * π)
  have hv : (volume.restrict (Ioc 0 a ×ˢ Ioc 0 b) : Measure (ℝ × ℝ)) = (volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)) := by
    rw [Measure.volume_eq_prod, Measure.prod_restrict]
  obtain ⟨_, r1⟩ := ae_reg hγ
  obtain ⟨_, r2⟩ := ae_reg hη
  have hm := fun c : ℝ => ae_restrict_mem (μ := volume) (measurableSet_Ioc (a := (0 : ℝ)) (b := c))
  have h1 : parInt (fun α => (sinh α)⁻¹) a b γ η = 4 * π * link a b γ η := by
    have k1 := integral_sub i3 (hv ▸ i1.add i2)
    have k2 := integral_add i1 i2
    rw [hv] at k1
    simp only [Prod.swap] at k1 k2 e2
    rw [e1, e2, add_zero] at k2
    simp only [Pi.add_apply] at k1
    rw [link, gaussInt, ← integral_const_mul, hv]
    refine Eq.trans ?_ (k1.trans (by rw [k2, sub_zero]))
    rw [parInt, hv]
    refine integral_congr_ae ?_
    filter_upwards [Measure.quasiMeasurePreserving_fst.ae r1, Measure.quasiMeasurePreserving_snd.ae r2,
      Measure.quasiMeasurePreserving_fst.ae (hm a), Measure.quasiMeasurePreserving_snd.ae (hm b)] with c h1 h2 h3 h4
    rw [vel_eq h1.1, vel_eq h2.1]
    exact parIntegrand_sub_gauss (hd _ (Ioc_subset_Icc_self h3) _ (Ioc_subset_Icc_self h4)) _ _
  rw [h1]
  field_simp

end QOU.FluidDynamics.H3
