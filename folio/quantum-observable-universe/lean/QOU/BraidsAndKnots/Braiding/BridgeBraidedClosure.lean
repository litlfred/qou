/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.BridgeBraided
import QOU.BraidsAndKnots.Braiding.BridgePhaseClosure

set_option autoImplicit false

/-!
# A generic braid closure is Δ-equivalent to a braided link

The closure of a generic braid `B` with a strip piece and strands at `y > -x K / 2` is
Δ-equivalent to the angular closed braid `angVert (dirS B) (datS B)`
(`Bridge.genClosure_deltaEquiv_angS`). Its projective data are positive (`Bridge.datS_pos`) and
its directions turn positively (`Bridge.dirS_det`), so it is braided
(`Bridge.isBraided_angVert`).

## What is a THEOREM here

* `Bridge.exists_braided_genClosure` — **the closure of a generic braid with `Good B` is
  Δ-equivalent to a braided link.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace Bridge

variable {n K : ℕ}

/-- **The closure of a generic braid with `Good B` is Δ-equivalent to a braided link.** -/
theorem exists_braided_genClosure (B : GenBraid n K) (hG : Good B) (hB : B.Distinct) :
    ∃ L : PolygonalLink ℝ (Fin 3 → ℝ), DeltaEquiv (B.genClosure hB) L ∧ L.IsBraided :=
  ⟨_, genClosure_deltaEquiv_angS B hG hB,
    isBraided_angVert (K + 5) B.perm (dirS B) (datS B) (by omega)
      (fun p k _ => datS_pos hG p k) (dirS_det hG) (angS_passInjective hG hB)⟩

end Bridge

end QOU.MathlibExt.PL
