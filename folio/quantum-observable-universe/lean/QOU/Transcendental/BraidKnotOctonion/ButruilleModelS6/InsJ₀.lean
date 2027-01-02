import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.CpxZero

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 31 of 36: `ins_J₀`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.ins_J₀`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

theorem ins_J₀ (v : E6) : ins (J₀ v) = cross7 e1 (ins v) := by
  rw [J₀_apply, ins_tl, cross7_e1_zero, zero_smul, sub_zero]

end QOU.Eightfold.ButruilleNK.S6
