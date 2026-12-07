import QOU.Transcendental.MassTheory.JetOrderIndependence.NotBoundOfMonodromyNeZero

/-!
# `JetOrderIndependence`, step 5 of 6: `not_bound_of_shadow_ne_zero`

Split from `QOU.Transcendental.MassTheory.JetOrderIndependence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `JetOrderIndependence.lean`.

Archimedean step: T1 not_bound_of_shadow_ne_zero
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint
namespace SurrealParallelTransportBound
variable {E : TransportErrorData}

/-- **Non-vacuity on the total shadow (`qou-ufm1`).**
Because `E.shadow N = E.physical N + E.monodromy N`, any non-zero total shadow
`E.shadow N ≠ 0` refutes `SurrealParallelTransportBound E`. -/
theorem not_bound_of_shadow_ne_zero {N : ℕ} (h : E.shadow N ≠ 0) :
    ¬ Nonempty (SurrealParallelTransportBound E) :=
  fun ⟨PT⟩ => h (@transport_shadow_vanishes E PT N)

end SurrealParallelTransportBound
end QOU.Archimedean
