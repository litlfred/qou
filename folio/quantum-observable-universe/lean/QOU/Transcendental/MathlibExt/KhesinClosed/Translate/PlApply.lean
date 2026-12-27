import QOU.Transcendental.MathlibExt.KhesinClosed.LineIntegral
import QOU.Transcendental.MathlibExt.KhesinClosed.LinkSums

/-!
# The two ways to write the linking number: `pl_apply`

One step towards `isLinkingNumber_iff`; see `Translate.lean`.

Archimedean step: T1 pl_apply
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- The plane, in the two ways. -/
def pl : ℂ ≃ₗᵢ[ℝ] KhesinCorrected.E2 := Complex.orthonormalBasisOneI.repr

lemma pl_apply (w : ℂ) : pl w = !₂[w.re, w.im] := by
  have h : (pl w : Fin 2 → ℝ) = ![w.re, w.im] := Complex.orthonormalBasisOneI_repr_apply w
  ext i
  rw [h]
  fin_cases i <;> rfl

end

end MathlibExt.KhesinClosed
