import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.MetApply

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 11 of 36: `cpx_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.cpx_apply`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

theorem cpx_apply (u v : E6) : cpxE u v = facE u • dproj (aff u) (cross7 (aff u) (ins v)) := by
  have h1 : cross7 (aff u) (ins v) = cross7 e1 (ins v) + cross7 (ins u) (ins v) := by
    rw [aff, map_add, LinearMap.add_apply]
  change facE u • (J₀ v + crossE u v - omE u v • u) = _
  rw [dproj_apply, aff_zero, inv_one, one_smul, mul_one, tl_aff, h1, map_add, Pi.add_apply,
    cross7_e1_zero, zero_add]
  rfl

end QOU.Eightfold.ButruilleNK.S6
