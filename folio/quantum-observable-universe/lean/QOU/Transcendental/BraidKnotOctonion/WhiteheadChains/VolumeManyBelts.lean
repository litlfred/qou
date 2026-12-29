import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.ConstManyNeZero
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.MainTheoremManyBelts
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.GrowthOfExpansion

/-!
# Whitehead chains: `volume_many_belts`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 volume_many_belts
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- **The volume conjecture for the Whitehead chains with at least two belts, along odd `N`.** For
even `N` the invariant is zero, so the conjecture fails there and holds in its `lim sup` form. -/
theorem volume_many_belts (a : ℤ) {b : ℕ} (hb : 2 ≤ b) (c d : ℕ) :
    Tendsto (fun M : ℕ => 2 * π / (2 * M + 1 : ℕ)
        * Real.log ‖chainJones (rootPoint (2 * M + 1)) (2 * M + 1) a b c d‖) atTop
      (𝓝 (chainVol c d)) := by
  refine growth_of_expansion (N := fun M => 2 * M + 1)
    (tendsto_atTop_mono (fun M => (by omega : M ≤ 2 * M + 1)) tendsto_id) (constMany_ne_zero a c d) b a c d ?_
  refine (main_theorem_many_belts a hb c d).congr fun M => ?_
  rw [Real.rpow_natCast]
  push_cast
  rfl

end QOU.Knot.WhiteheadChain
