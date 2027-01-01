import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.CpxMv

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 20 of 36: `continuous_dot`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.continuous_dot`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

instance : TopologicalSpace Sphere := instTopologicalSpaceSubtype

instance : T2Space Sphere := inferInstanceAs (T2Space {x : V7 ℝ // x ⬝ᵥ x = 1})

theorem continuous_dot : Continuous fun x : V7 ℝ => x ⬝ᵥ x := by
  simp only [dotProduct]; fun_prop

end QOU.Eightfold.ButruilleNK.S6
