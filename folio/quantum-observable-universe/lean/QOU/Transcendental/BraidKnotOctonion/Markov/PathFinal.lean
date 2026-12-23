/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.Markov.PathDelta
import QOU.Transcendental.BraidKnotOctonion.Markov.PathMove
import BraidKnotOctonion.Topology.PL.Markov.IndepCommon
import QOU.BraidsAndKnots.GenBraid.MarkovHard

set_option autoImplicit false

/-!
# Markov's theorem

The three inputs of `isotopyInvariant_of` are proved: the one-vertex move theorem
(`moveVertexAll`, from `move_vertex`), independence of the angular structure (`independent`) and
transport across a positive-turn Δ-move (`deltaTransport`). So words read along an isotopy through
closed braids have the same closed braid (`isotopyInvariant`), and two braids have isotopic closures
exactly when they are Markov equivalent (`GeomBraid.markov`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open QOU.LinkCarrier

/-- **Words read along an isotopy through closed braids have the same class.** -/
theorem isotopyInvariant : IsotopyInvariant := fun _ _ _ _ _ _ h hl hl' =>
  isotopyInvariant_of moveVertexAll (independent moveVertexAll)
    (deltaTransport moveVertexAll (independent moveVertexAll)) h hl hl'

/-- **Markov's theorem**: two braids have the same closed link exactly when they are Markov
equivalent. -/
theorem GeomBraid.markov (a b : AnyBraid) :
    braidLink a.1 a.2 = braidLink b.1 b.2 ↔ QOU.LinkCarrier.MarkovEquiv a b :=
  GeomBraid.markov_of_isotopyInvariant isotopyInvariant a b

end QOU.MathlibExt.PL
