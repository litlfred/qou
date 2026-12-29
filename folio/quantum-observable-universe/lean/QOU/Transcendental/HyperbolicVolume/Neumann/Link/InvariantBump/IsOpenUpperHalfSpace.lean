import QOU.Transcendental.HyperbolicVolume.Neumann.Discrete
import QOU.Transcendental.HyperbolicVolume.Neumann.SmulCoordPt
import QOU.Transcendental.HyperbolicVolume.Neumann.StokesQuotient

/-!
# `isOpen_upperHalfSpace`

Archimedean step: T1 isOpen_upperHalfSpace
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

theorem isOpen_upperHalfSpace : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)

end QOU.HyperbolicVolume.Neumann
