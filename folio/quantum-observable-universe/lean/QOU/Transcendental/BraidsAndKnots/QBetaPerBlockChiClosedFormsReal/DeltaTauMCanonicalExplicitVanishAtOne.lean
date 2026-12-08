import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.DeltaTauMCanonicalExplicitEq

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 12 of 14: `delta_tau_M_canonical_explicit_vanish_at_one`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaPerBlockChiClosedFormsReal.lean`.

Archimedean step: T1 delta_tau_M_canonical_explicit_vanish_at_one
-/

namespace QOU.BraidKnot
open Topology

/-- **Theorem (explicit-instance vanishing at `q = 1`).** -/
theorem delta_tau_M_canonical_explicit_vanish_at_one :
    @delta_tau_M_canonical CanonicalMarkovWeightsH3.explicitInstance 1 = 0 :=
  @delta_tau_M_canonical_vanish_at_one CanonicalMarkovWeightsH3.explicitInstance

end QOU.BraidKnot
