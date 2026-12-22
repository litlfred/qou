import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.CotQuadraticPos
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-!
# `RivinConcavity`, step 3 of 10: `hasDerivAt_Lob`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_Lob
-/

namespace QOU.Knot.Rivin

open Real

/-- **`Λ′(t) = −log(2 sin t)` on `(0, π)`.**

Chain rule on `Λ(t) = Cl₂(2t)/2` through `hasDerivAt_Cl_2_series`: the factor `2`
from the inner derivative cancels the `/2` in the normalisation, which is exactly
why this normalisation of the Lobachevsky function is the standard one. -/
theorem hasDerivAt_Lob {t : ℝ} (h0 : 0 < t) (h1 : t < π) :
    HasDerivAt BlochWignerLobachevsky.Lob (-Real.log (2 * Real.sin t)) t := by
  have hinner : HasDerivAt (fun s : ℝ => 2 * s) 2 t := by
    simpa using (hasDerivAt_id t).const_mul (2 : ℝ)
  have hout := QOU.Knot.hasDerivAt_Cl_2_series (θ := 2 * t)
    (by linarith) (by linarith)
  have hcomp : HasDerivAt (fun s : ℝ => ClausenFunctionMathlibFiller.Cl_2 (2 * s))
      (-Real.log (2 * Real.sin (2 * t / 2)) * 2) t := hout.comp t hinner
  rw [show 2 * t / 2 = t by ring] at hcomp
  have h2 := hcomp.div_const 2
  rw [show -Real.log (2 * Real.sin t) * 2 / 2 = -Real.log (2 * Real.sin t) by ring] at h2
  show HasDerivAt (fun s : ℝ => ClausenFunctionMathlibFiller.Cl_2 (2 * s) / 2) _ t
  exact h2

end QOU.Knot.Rivin
