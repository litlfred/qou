import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.MarkovParameterSymmetricForm

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 11 of 14: `delta_tau_M_canonical_explicit_eq`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaPerBlockChiClosedFormsReal.lean`.

Archimedean step: T1 delta_tau_M_canonical_explicit_eq
-/

namespace QOU.BraidKnot
open Topology

/-- **Explicit √q-bearing instance of `CanonicalMarkovWeightsH3`** (convention C,
demoted to `def` per bean `qou-6u92`; see `QBetaCanonicalMarkovWeightsInstance`). -/
noncomputable def CanonicalMarkovWeightsH3.explicitInstance :
    CanonicalMarkovWeightsH3 :=
  CanonicalMarkovWeightsH3.explicitInstanceOfZ markov_parameter

/-- **Lemma (explicit-instance unfolding).** -/
theorem delta_tau_M_canonical_explicit_eq (q : ℝ) :
    @delta_tau_M_canonical CanonicalMarkovWeightsH3.explicitInstance q
      = markov_parameter q * chi_block_3 q
      + (1 / 2 - markov_parameter q) * chi_block_21 q
      + markov_parameter q * chi_block_111 q :=
  rfl

end QOU.BraidKnot
