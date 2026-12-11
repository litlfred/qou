import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.DeltaTauMSurrogateDerivHasDerivAt2

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 7 of 14: `delta_tau_M_surrogate_deriv2_eventuallyEq`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaPerBlockChiClosedFormsReal.lean`.

Archimedean step: T3 delta_tau_M_surrogate_deriv2_eventuallyEq
-/

namespace QOU.BraidKnot
open Topology

/-- **Theorem (derivative-of-`deriv` equality near 1).** The derivative of
`delta_tau_M_surrogate_deriv` eventually equals `delta_tau_M_surrogate_deriv2`
at `1`. -/
theorem delta_tau_M_surrogate_deriv2_eventuallyEq :
    deriv delta_tau_M_surrogate_deriv =ᶠ[𝓝 1] delta_tau_M_surrogate_deriv2 := by
  have h_open : IsOpen (Set.Ioi (0 : ℝ)) := isOpen_Ioi
  have h_mem : (1 : ℝ) ∈ Set.Ioi (0 : ℝ) := (by linarith : (0 : ℝ) < 1)
  have h_nhds : Set.Ioi (0 : ℝ) ∈ 𝓝 1 := h_open.mem_nhds h_mem
  apply Filter.eventuallyEq_of_mem h_nhds
  intro q hq
  exact (delta_tau_M_surrogate_deriv_hasDerivAt2 q hq).deriv

end QOU.BraidKnot
