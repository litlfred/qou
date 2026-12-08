import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.DeltaTauMSurrogateHasDerivAt

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 3 of 14: `delta_tau_M_surrogate_deriv_eventuallyEq`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaPerBlockChiClosedFormsReal.lean`.

Archimedean step: T3 delta_tau_M_surrogate_deriv_eventuallyEq
-/

namespace QOU.BraidKnot
open Topology

/-- **Theorem (derivative equality in a neighborhood of 1).** The derivative of
`delta_tau_M_surrogate` eventually equals `delta_tau_M_surrogate_deriv` at `1`. -/
theorem delta_tau_M_surrogate_deriv_eventuallyEq :
    deriv delta_tau_M_surrogate =ᶠ[𝓝 1] delta_tau_M_surrogate_deriv := by
  have h_open : IsOpen (Set.Ioi (0 : ℝ)) := isOpen_Ioi
  have h_mem : (1 : ℝ) ∈ Set.Ioi (0 : ℝ) := (by linarith : (0 : ℝ) < 1)
  have h_nhds : Set.Ioi (0 : ℝ) ∈ 𝓝 1 := h_open.mem_nhds h_mem
  apply Filter.eventuallyEq_of_mem h_nhds
  intro q hq
  have hq_pos : 0 < q := hq
  exact (delta_tau_M_surrogate_hasDerivAt q hq_pos).deriv

end QOU.BraidKnot
