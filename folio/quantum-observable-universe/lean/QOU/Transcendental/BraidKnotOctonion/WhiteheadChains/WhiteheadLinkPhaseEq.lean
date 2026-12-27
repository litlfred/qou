import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `whiteheadLinkPhase_eq`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 whiteheadLinkPhase_eq
-/

namespace QOU.Knot.WhiteheadChain

open Real Complex QOU.Knot.FigureEightVolume

theorem whiteheadLinkPhase_eq (N n : ℕ) : whiteheadLinkPhase N n = (chi N n)⁻¹ := by
  unfold whiteheadLinkPhase chi
  rw [← Complex.exp_neg]
  push_cast
  ring_nf

end QOU.Knot.WhiteheadChain
