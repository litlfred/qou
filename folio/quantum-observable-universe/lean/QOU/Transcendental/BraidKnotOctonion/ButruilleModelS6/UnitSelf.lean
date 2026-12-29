import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.UnitVal

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 22 of 36: `unit_self`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.unit_self`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

theorem unit_self (x : Sphere) : unit x.1 (by rw [x.2]; exact one_pos) = x :=
  Subtype.ext (by rw [unit_val, x.2, Real.sqrt_one, inv_one, one_smul])

end QOU.Eightfold.ButruilleNK.S6
