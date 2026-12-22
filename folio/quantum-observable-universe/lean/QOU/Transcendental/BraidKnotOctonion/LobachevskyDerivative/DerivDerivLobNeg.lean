import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative.DerivDerivLob
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative

/-!
# `LobachevskyDerivative`, step 7 of 8: `deriv_deriv_Lob_neg`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 deriv_deriv_Lob_neg
-/

namespace QOU.Archimedean

open _root_.ClausenFunctionMathlibFiller

open _root_.BlochWignerLobachevsky

open Real

/-- **`Λ` is strictly concave-ish pointwise: `Λ'' < 0` on `(0, π/2)`.**

`−cot t < 0` exactly when `cos t > 0`, i.e. on `(0, π/2)`.  Recorded because it
is the sign that drives the diagonal entries `f_αα = −(cot α + cot γ) < 0`; note
`Λ''` is *positive* on `(π/2, π)`, so `Λ` alone is NOT concave on `(0, π)` —
concavity of the tetrahedron volume comes from the SUM, via
`cot_add_cot_pos`, not from `Λ` termwise.  Stating this guards against the
plausible-but-false reading that `Λ` is concave. -/
theorem deriv_deriv_Lob_neg {t : ℝ} (h0 : 0 < t) (hπ : t < π / 2) :
    deriv (deriv Lob) t < 0 := by
  have hπ' : t < π := by linarith [Real.pi_pos]
  rw [deriv_deriv_Lob h0 hπ']
  have hs : 0 < Real.sin t := Real.sin_pos_of_pos_of_lt_pi h0 hπ'
  have hc : 0 < Real.cos t := Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos], hπ⟩
  have : 0 < Real.cos t / Real.sin t := div_pos hc hs
  linarith

end QOU.Archimedean
