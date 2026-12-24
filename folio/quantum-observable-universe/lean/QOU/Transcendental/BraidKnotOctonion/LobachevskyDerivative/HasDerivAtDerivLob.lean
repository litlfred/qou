import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative.HasDerivAtNegLogTwoSin
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative

/-!
# `LobachevskyDerivative`, step 5 of 8: `hasDerivAt_deriv_Lob`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_deriv_Lob
-/

namespace QOU.Archimedean

open _root_.ClausenFunctionMathlibFiller

open _root_.BlochWignerLobachevsky

open Real

/-- **`Λ''(t) = −cot t` on `(0, π)`.**

This is the identity `IdealTetrahedronConcavity` states in prose and uses to
write the ideal-tetrahedron Hessian

    f_αα = −(cot α + cot γ),  f_αβ = −cot γ,  f_ββ = −(cot β + cot γ)

for `f(α,β) = Λ(α) + Λ(β) + Λ(π−α−β)`.  Proving it here is what makes that
Hessian the Hessian **of the Lobachevsky volume sum**, rather than of an
unnamed function with the right second derivatives.

Stated via `EqOn` on the open interval so that `deriv (deriv Lob)` may be
rewritten along it: `deriv Λ` agrees with `−log(2 sin ·)` throughout `(0, π)`,
and differentiating that gives `−cot`. -/
theorem hasDerivAt_deriv_Lob {t : ℝ} (h0 : 0 < t) (hπ : t < π) :
    HasDerivAt (deriv Lob) (-(Real.cos t / Real.sin t)) t := by
  have hEq : Set.EqOn (deriv Lob) (fun s : ℝ => -Real.log (2 * Real.sin s))
      (Set.Ioo 0 π) := fun s hs => deriv_Lob hs.1 hs.2
  exact (hasDerivAt_neg_log_two_sin h0 hπ).congr_of_eventuallyEq
    (Filter.eventuallyEq_of_mem (isOpen_Ioo.mem_nhds ⟨h0, hπ⟩) hEq)

end QOU.Archimedean
