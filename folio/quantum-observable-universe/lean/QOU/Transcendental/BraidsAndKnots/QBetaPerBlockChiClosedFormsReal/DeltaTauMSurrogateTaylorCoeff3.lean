import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.DeltaTauMSurrogateDeriv2HasDerivAtOne

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 9 of 14: `delta_tau_M_surrogate_taylor_coeff_3`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaPerBlockChiClosedFormsReal.lean`.

Archimedean step: T3 delta_tau_M_surrogate_taylor_coeff_3
-/

namespace QOU.BraidKnot
open Topology

/-- **Theorem (order-3 Taylor coefficient = −23/9).** The third Taylor
coefficient at `q = 1` of `delta_tau_M_surrogate` is `−23/9`
(`= g'''(1)/3!`) in the canonical (borromean) frame, matching the regenerated
`qbeta-c3-multiblock-recursion-attack.witness.json`. Its `−41/9` is the
grouped-frame value, now kept there under `grouped_frame_superseded`. -/
theorem delta_tau_M_surrogate_taylor_coeff_3 :
    deriv (deriv (deriv delta_tau_M_surrogate)) 1 / 6 = -23/9 := by
  have h3 : deriv (deriv (deriv delta_tau_M_surrogate)) 1 = -46/3 := by
    have chain : deriv (deriv (deriv delta_tau_M_surrogate)) =ᶠ[𝓝 1]
        deriv delta_tau_M_surrogate_deriv2 :=
      (delta_tau_M_surrogate_deriv_eventuallyEq.deriv.deriv).trans
        delta_tau_M_surrogate_deriv2_eventuallyEq.deriv
    rw [chain.eq_of_nhds]
    exact delta_tau_M_surrogate_deriv2_hasDerivAt_one.deriv
  rw [h3]; norm_num

end QOU.BraidKnot
