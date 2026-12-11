import QOU.Transcendental.MassTheory.JetOrderIndependence.NotBoundOfPhysicalNeZero

/-!
# `JetOrderIndependence`, step 4 of 6: `not_bound_of_monodromy_ne_zero`

Split from `QOU.Transcendental.MassTheory.JetOrderIndependence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `JetOrderIndependence.lean`.

Archimedean step: T1 not_bound_of_monodromy_ne_zero
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint
namespace SurrealParallelTransportBound
variable {E : TransportErrorData}

/-- **Non-vacuity on the monodromy channel (`qou-ufm1`).**
Any non-zero monodromy shadow `E.monodromy N ≠ 0` refutes
`SurrealParallelTransportBound E`. -/
theorem not_bound_of_monodromy_ne_zero {N : ℕ} (h : E.monodromy N ≠ 0) :
    ¬ Nonempty (SurrealParallelTransportBound E) :=
  fun ⟨PT⟩ => h (PT.monodromy_archimedean_zero N)

end SurrealParallelTransportBound
end QOU.Archimedean
