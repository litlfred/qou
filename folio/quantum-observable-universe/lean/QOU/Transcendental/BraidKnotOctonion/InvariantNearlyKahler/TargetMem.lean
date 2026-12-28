import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.EndoChart

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 22 of 30: `target_mem`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantNK.target_mem`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace InvariantNK

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantNK C)

theorem target_mem : C.φ.target ∈ 𝓝 (0 : E6) := C.φ.open_target.mem_nhds C.zero_mem

end InvariantNK

end QOU.Eightfold.ButruilleNK
