import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.ConstOneNeZero
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.MainTheoremOneBelt
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.GrowthOfExpansion

/-!
# Whitehead chains: `volume_one_belt`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 volume_one_belt
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- **The volume conjecture for the Whitehead chains with one belt**: for `c + d ≥ 1`,
`(2π/N) log|J_N(W_{a,1,c,d})(e^{2πi/N})| → 8(c+d) Λ(π/4)`. -/
theorem volume_one_belt (a : ℤ) {c d : ℕ} (hcd : 1 ≤ c + d) :
    Tendsto (fun N : ℕ => 2 * π / N * Real.log ‖chainJones (rootPoint N) N a 1 c d‖) atTop
      (𝓝 (chainVol c d)) :=
  growth_of_expansion tendsto_id (constOne_ne_zero a hcd) (3 / 2) a c d (main_theorem_one_belt a hcd)

end QOU.Knot.WhiteheadChain
