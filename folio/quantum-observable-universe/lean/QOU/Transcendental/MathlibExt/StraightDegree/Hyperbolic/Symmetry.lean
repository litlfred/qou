import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.Geometry
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeDefs
import MathlibExt.OrderedConeProjective

/-!
# `SL₂(ℂ)` acts by symmetries

Archimedean step: T3 sym

The action of `SL₂(ℂ)` on `H³` preserves volume and degree.

**Why.** In the model `g` acts by a linear map of positive determinant, followed by a positive rescaling. The
degree is invariant under both (`OrderedConeCocycle.deg_smul_map`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree.Hyperbolic

open Set Filter Topology MeasureTheory QOU.FluidDynamics QOU.HyperbolicVolume
  MathlibExt.OrderedConeCocycle

/-- The action of `g ∈ SL₂(ℂ)` as a homeomorphism. -/
def act (g : SL2) : H3 ≃ₜ H3 where
  toFun := smulH g
  invFun := smulH g⁻¹
  left_inv p := by rw [← smulH_mul, inv_mul_cancel, smulH_one]
  right_inv p := by rw [← smulH_mul, mul_inv_cancel, smulH_one]
  continuous_toFun := continuous_smulH g
  continuous_invFun := continuous_smulH g⁻¹

/-- **`SL₂(ℂ)` acts by symmetries**: it preserves volume and degree. -/
theorem sym (g : SL2) : geom.Sym H3.vol (act g) := by
  constructor
  · refine ⟨(act g).continuous.measurable, Measure.ext fun s hs => ?_⟩
    rw [Measure.map_apply (act g).continuous.measurable hs, ← (act g).image_symm]
    exact vol_image_smulH g⁻¹ s
  · intro v y
    choose r hr hv using fun i => liftH_smulH g (v i)
    obtain ⟨s, hs, hy⟩ := liftH_smulH g y
    have h0 := det_lorL_pos g
    have h := deg_smul_map (LinearMap.equivOfDetNeZero _ h0.ne').injective h0
      (compLinearMap_eq_det_smul bV det4 (lorL (ent g))) (fun i => liftH (v i)) (liftH y) hr hs
    refine Eq.trans ?_ h
    show deg det4 (fun i => liftH (smulH g (v i))) (liftH (smulH g y)) = _
    rw [hy]
    congr 1
    funext i
    exact hv i

end MathlibExt.StraightDegree.Hyperbolic
