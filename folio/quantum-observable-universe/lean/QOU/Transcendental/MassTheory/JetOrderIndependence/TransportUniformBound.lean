import QOU.Transcendental.MassTheory.JetOrderIndependence.TransportShadowVanishes

/-!
# `JetOrderIndependence`, step 2 of 6: `transport_uniform_bound`

Split from `QOU.Transcendental.MassTheory.JetOrderIndependence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `JetOrderIndependence.lean`.

Archimedean step: T3 transport_uniform_bound
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint
namespace SurrealParallelTransportBound
variable {E : TransportErrorData}

/-- **(I1) Uniformity in jet order — PROVED (derived).**  With the per-order
    shadow vanishing, the transport error is uniformly bounded across all jet
    orders (with constant `0`); no `N`-dependent blow-up can corrupt the limit
    transfer. -/
theorem transport_uniform_bound [SurrealParallelTransportBound E] :
    ∃ C : ℝ, ∀ N, |E.shadow N| ≤ C :=
  ⟨0, fun N => by simp [transport_shadow_vanishes (E := E) N]⟩

end SurrealParallelTransportBound
end QOU.Archimedean
