import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.HasDerivAtDerivLob
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-!
# `RivinConcavity`, step 6 of 10: `deriv_deriv_Lob`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 deriv_deriv_Lob
-/

namespace QOU.Knot.Rivin

open Real

/-- The Hessian entry, in the form `cot_quadratic_pos` consumes: the second
derivative of `Λ` at an angle is `−cot`, so `−Λ″ = cot`. -/
theorem deriv_deriv_Lob {t : ℝ} (h0 : 0 < t) (h1 : t < π) :
    deriv (deriv BlochWignerLobachevsky.Lob) t = -Real.cot t :=
  (hasDerivAt_deriv_Lob h0 h1).deriv

end QOU.Knot.Rivin
