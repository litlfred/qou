import QOU.BraidsAndKnots.MarkovToCox
import QOU.BraidsAndKnots.GenBraid.BraidLink
import BraidKnotOctonion.WhiteheadBraidClosure

/-!
# The Whitehead link as a link class

The Whitehead braid `σ₁⁻² σ₂ σ₁⁻¹ σ₂` in the link carrier's braid group `Braid 2` (three
strands), its image under `toCox`, and the Δ-class of its closure, `whiteheadLink`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.LinkCarrier

open QOU.IwahoriHecke.BraidGroup (BraidGroupN braidGen)
open QOU.IwahoriHecke.TensorEmbed (coxA)

/-- The Whitehead braid `σ₁⁻² σ₂ σ₁⁻¹ σ₂` in the link carrier. -/
def whiteheadBraid : Braid 2 := (σ 0)⁻¹ * (σ 0)⁻¹ * σ 1 * (σ 0)⁻¹ * σ 1

/-- Read in the Artin tower, it is the Whitehead word of the trace computations. -/
theorem toCox_whiteheadBraid : toCox 2 whiteheadBraid = QOU.Knot.FigureEightVolume.whiteheadWord := by
  simp [whiteheadBraid, QOU.Knot.FigureEightVolume.whiteheadWord]

/-- **The Whitehead link**: the Δ-class of the closure of the Whitehead braid. -/
noncomputable def whiteheadLink : QOU.MathlibExt.PL.GeomBraid.LinkClass := QOU.MathlibExt.PL.GeomBraid.braidLink 2 whiteheadBraid

end QOU.LinkCarrier
