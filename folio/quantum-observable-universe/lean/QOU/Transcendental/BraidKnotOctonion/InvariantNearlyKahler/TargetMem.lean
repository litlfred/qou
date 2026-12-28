import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.EndoChart

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 22 of 30: `target_mem`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantHermitian.target_mem`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace InvariantHermitian

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantHermitian C)

theorem target_mem : C.φ.target ∈ 𝓝 (0 : E6) := C.φ.open_target.mem_nhds C.zero_mem

end InvariantHermitian

end QOU.Eightfold.ButruilleNK
