import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.DeltaTauMCanonicalExplicitVanishAtOne

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 13 of 14: `delta_tau_M_canonical_explicit_has_q2_minus_1_factor`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaPerBlockChiClosedFormsReal.lean`.

Archimedean step: T3 delta_tau_M_canonical_explicit_has_q2_minus_1_factor
-/

namespace QOU.BraidKnot
open Topology

/-- **Theorem (explicit-instance `(q² − 1)` factor).** -/
theorem delta_tau_M_canonical_explicit_has_q2_minus_1_factor
    (q : ℝ) (hq : 0 < q) :
    ∃ P : ℝ, @delta_tau_M_canonical CanonicalMarkovWeightsH3.explicitInstance q
      = (q ^ 2 - 1) * P := by
  obtain ⟨P3, P21, P111, h3, h21, h111⟩ := chi_blocks_have_q2_minus_1_factor q hq
  refine ⟨markov_parameter q * P3 q
          + (1 / 2 - markov_parameter q) * P21 q
          + markov_parameter q * P111 q, ?_⟩
  rw [delta_tau_M_canonical_explicit_eq, h3, h21, h111]
  ring

end QOU.BraidKnot
