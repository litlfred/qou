import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart.GfacSq

/-!
# The gnomonic chart of `S³ = SU(2)`, step 6 of 19: `continuous_dot`

The overview is in `QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.continuous_dot`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.DotCross

theorem continuous_dot {X : Type*} [TopologicalSpace X] {f g : X → V3} (hf : Continuous f)
    (hg : Continuous g) : Continuous fun x => dotProduct (f x) (g x) :=
  continuous_finset_sum _ fun i _ =>
    ((continuous_apply i).comp hf).mul ((continuous_apply i).comp hg)

end QOU.Eightfold.ButruilleNK.SU2
