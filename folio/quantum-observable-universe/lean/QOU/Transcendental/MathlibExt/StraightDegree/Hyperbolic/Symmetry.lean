import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.Geometry
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeDefs
import MathlibExt.OrderedConeProjective

/-!
# `SL₂(ℂ)` acts by symmetries

Archimedean step: T3 sym

The action of `SL₂(ℂ)` on `H³` preserves volume and degree.

**Why.** In the coordinates `g` acts by a matrix of positive determinant, followed by a positive rescaling. The
degree is invariant under both (`OrderedConeCocycle.deg_smul_vecMul`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree.Hyperbolic

open Set Filter Topology MeasureTheory QOU.FluidDynamics QOU.HyperbolicVolume
  MathlibExt.OrderedConeCocycle

local notation "SL2" => Matrix.SpecialLinearGroup (Fin 2) ℂ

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
    have e : ∀ (r : ℝ) (p : H3), rowV (r • hermAct g (liftH p)) =
        r • Matrix.vecMul (rowV (liftH p)) (lorM g).transpose := fun r p => by
      funext i
      rw [rowV_smul, rowV_hermAct, Pi.smul_apply, smul_eq_mul, Matrix.vecMul, dotProduct]
      simp only [Matrix.transpose_apply, mul_comm]
    have h := deg_smul_vecMul (fun i => rowV (liftH (v i))) (rowV (liftH y))
      (A := (lorM g).transpose) (by rw [Matrix.det_transpose]; exact det_lorM_pos g) hr hs
    refine Eq.trans ?_ h
    show deg (fun i => rowV (liftH (smulH g (v i)))) (rowV (liftH (smulH g y))) = _
    rw [hy, e]
    congr 1
    funext i
    rw [hv, e]

end MathlibExt.StraightDegree.Hyperbolic
