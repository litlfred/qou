import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.PuncturedZerosFinite
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.PuncturedNeBot
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.DichotomyOfMeromorphic

/-!
# `LiWangRegulatorPeriods`, Proposition 3.2 on the surface: `zeros_finite_of_meromorphic`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 zeros_finite_of_meromorphic
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Set

/-- **a meromorphic function on a compact connected surface, not identically zero near some point,
has finitely many zeros** -/
theorem zeros_finite_of_meromorphic {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M] [T2Space M]
    [ConnectedSpace M] [CompactSpace M] {f : M → ℂ}
    (hf : ∀ y, MeromorphicAt (inChart y f) (chartPoint y)) (y0 : M)
    (h0 : ¬ Filter.Eventually (fun z => f z = 0) (𝓝[≠] y0)) : {z | f z = 0}.Finite :=
  zeros_finite_of_dichotomy punctured_neBot f (dichotomy_of_meromorphic hf) y0 h0

end QOU.MassTheory.LiWangRegulatorPeriods
