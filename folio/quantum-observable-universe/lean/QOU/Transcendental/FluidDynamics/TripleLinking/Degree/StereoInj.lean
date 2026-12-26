import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.Defs

/-!
# The degrees of the characteristic map of a three-component link: `stereo_inj`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

Archimedean step: T2 `stereo_inj`

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma stereo_inj {p y z : S3} (hy : y ≠ p) (hz : z ≠ p) (h : stereo p y = stereo p z) : y = z := by
  by_contra hyz
  have pp := dot4_v p
  have e : flat p.v y.v = flat p.v z.v := by rw [flat_eq_frame, flat_eq_frame, h]
  have h1 := sub_eq_flat pp (dot4_v y) (v_ne hy)
  have h2 := sub_eq_flat pp (dot4_v z) (v_ne hz)
  have p1 := one_sub_pos pp (dot4_v y) (v_ne hy)
  have p2 := one_sub_pos pp (dot4_v z) (v_ne hz)
  refine ray_ne (ρ := (1 - dot4 p.v z.v) / ((1 - dot4 p.v y.v) + (1 - dot4 p.v z.v))) (dot4_v y) (dot4_v z) pp
    (v_ne hyz) (v_ne hy) (v_ne hz) (σ := 1) ⟨zero_le_one, le_rfl⟩ ?_ ?_
  · exact ⟨by positivity, (div_le_one (by positivity)).2 (by linarith)⟩
  · rw [one_smul, h1, h2, e, smul_smul, smul_smul, ← sub_smul]
    refine smul_eq_zero_of_left ?_ _
    field_simp; ring

end QOU.TripleLinking
