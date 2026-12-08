import QOU.Transcendental.MassTheory.JetOrderIndependence.TransportUniformBound

/-!
# `JetOrderIndependence`, step 3 of 6: `not_bound_of_physical_ne_zero`

Split from `QOU.Transcendental.MassTheory.JetOrderIndependence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `JetOrderIndependence.lean`.

Archimedean step: T1 not_bound_of_physical_ne_zero
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint
namespace SurrealParallelTransportBound
variable {E : TransportErrorData}

/-! ### The residual vacuity, stated as a theorem rather than left as a trap

Parameterising stops the class from *choosing* its shadow, but it cannot stop
a consumer from instantiating at the zero error.  Rather than leave that as a
latent trap — the shape that let the previous encoding pass every audit — it
is recorded below as a pair of theorems.  Read together they say exactly what
an instance is worth: **`[SurrealParallelTransportBound E]` carries no
information until `E` is pinned down**, and it carries real information as
soon as it is. -/

/-- The identically-zero transport error. -/
def trivialError : TransportErrorData where
  shadow := fun _ => 0
  physical := fun _ => 0
  monodromy := fun _ => 0
  decomposes := fun _ => by norm_num

/-- **The bound is vacuous at the zero error (PROVED).**  So an instance
    `[SurrealParallelTransportBound E]` for an *unspecified* `E` asserts
    nothing: it is satisfiable.  Any downstream result must say which `E`. -/
instance trivialError_bound : SurrealParallelTransportBound trivialError where
  physical_archimedean_zero := fun _ => rfl
  monodromy_archimedean_zero := fun _ => rfl

/-- **…and non-vacuous at any error with a non-zero physical shadow
    (PROVED).**  This is the content the parameterisation buys: for a
    *specific* `E` coming from the actual connection, the bound is a real
    constraint that can fail. -/
theorem not_bound_of_physical_ne_zero {N : ℕ} (h : E.physical N ≠ 0) :
    ¬ Nonempty (SurrealParallelTransportBound E) :=
  fun ⟨PT⟩ => h (PT.physical_archimedean_zero N)

end SurrealParallelTransportBound
end QOU.Archimedean
