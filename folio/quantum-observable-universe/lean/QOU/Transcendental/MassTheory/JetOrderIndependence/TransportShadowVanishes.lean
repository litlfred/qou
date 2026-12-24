import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.Notation
import QOU.Transcendental.MassTheory.HyperbolicVolumeIndependence
import QOU.Core.JetOrderIndependenceAlgebra

/-!
# `JetOrderIndependence`, step 1 of 6: `transport_shadow_vanishes`

Split from `QOU.Transcendental.MassTheory.JetOrderIndependence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `JetOrderIndependence.lean`.

Archimedean step: T1 transport_shadow_vanishes
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

/-- **Transport-error data — the shadows as *given* data (2026-08-09).**

    `shadow N` is the archimedean (`τ`) realification of the fibre-level
    surreal parallel-transport error on the projective state fibre `ℂP¹` at
    jet order `N`, as `q` deforms toward the volume-conjecture limit, split
    into its physical-holonomy (`→ Vol`) and cusp/modular-monodromy parts.

    **Why a structure and not class fields.**  The conjecture is about *one
    specific* object — the transport error of the categorical connection.
    When the shadows are *fields of the class*, an instance gets to **choose**
    the very functions it is supposed to constrain, and the constant-zero
    choice satisfies everything by `rfl`.  That is precisely how the previous
    encoding was discharged for free.  Carrying them as data, and taking that
    data as a **class parameter** below, forces every consumer to name the
    error it is assuming about. -/
structure TransportErrorData where
  /-- Archimedean (`τ`) shadow of the surreal transport error at order `N`. -/
  shadow : ℕ → ℝ
  /-- Physical-holonomy part of the shadow (the `→ Vol` contribution). -/
  physical : ℕ → ℝ
  /-- Cusp/modular-monodromy part of the shadow (the limit-only artifact). -/
  monodromy : ℕ → ℝ
  /-- **(I3) Monodromy separation.**  The shadow splits into its physical and
      monodromy parts.  This is a *structural* property of the supplied data,
      not a conjectural input. -/
  decomposes : ∀ N, shadow N = physical N + monodromy N

/-- **Surreal parallel-transport bound (the bridge), as a predicate ON given
    error data.**

    The two conjectural inputs (I2) and (I3-second) are asserted *about the
    supplied* `E`; the class can no longer manufacture its own shadow.
    (I1 uniformity and the composition are derived below.) -/
class SurrealParallelTransportBound (E : TransportErrorData) : Prop where
  /-- **(I2) Archimedean projection (fibre-vs-observable wall).**  The
      physical part is a fibre-level surreal infinitesimal, so its
      archimedean shadow `τ`-projects to `0`.  *Conjectural input.* -/
  physical_archimedean_zero : ∀ N, E.physical N = 0
  /-- **(I3, second half) Monodromy is fibre-level.**  The cusp/modular
      monodromy carries `Im(q)` structure but no real shadow.
      *Conjectural input.* -/
  monodromy_archimedean_zero : ∀ N, E.monodromy N = 0

namespace SurrealParallelTransportBound

variable {E : TransportErrorData}

/-- **(I3 ∘ I2 composition — PROVED).**  The total transport shadow of `E`
    vanishes at every order, from `E`'s structural decomposition together with
    both parts' archimedean shadows vanishing. -/
theorem transport_shadow_vanishes [PT : SurrealParallelTransportBound E]
    (N : ℕ) : E.shadow N = 0 := by
  rw [E.decomposes N, PT.physical_archimedean_zero N,
      PT.monodromy_archimedean_zero N]
  norm_num

end SurrealParallelTransportBound
end QOU.Archimedean
