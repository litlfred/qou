import QOU.Transcendental.Topology.CirclePowCovering

/-!
# `CirclePowCovering`, step 2 of 3: `powMap_isCoveringMap`

Split from `QOU.Transcendental.Topology.CirclePowCovering` so that each module carries
one archimedean step (strangler ratchet `transcendental-per-theorem`). The overview is
in the root file.

Archimedean step: T3 powMap_isCoveringMap
-/

namespace QOU.Transcendental.Topology.CirclePowCovering

/-- The `d`-th power map of the circle is a covering map. -/
theorem powMap_isCoveringMap (d : ℕ) (hd : 0 < d) : IsCoveringMap (powMap d) := fun x =>
  (powMap_isEvenlyCovered d hd x).to_isEvenlyCovered_preimage

end QOU.Transcendental.Topology.CirclePowCovering
