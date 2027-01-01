import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.InsJ₀

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 32 of 36: `J₀_sq`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.J₀_sq`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

theorem J₀_sq (v : E6) : J₀ (J₀ v) = -v := by
  rw [J₀_apply, ins_J₀, cross7_cross7, e1_dot, ins_zero, e1_dot_e1, zero_smul, one_smul, zero_sub,
    map_neg, tl_ins]

end QOU.Eightfold.ButruilleNK.S6
