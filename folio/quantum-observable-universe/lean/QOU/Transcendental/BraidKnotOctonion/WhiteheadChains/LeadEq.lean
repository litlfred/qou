import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.ChainVolEq

/-!
# Whitehead chains: `lead_eq`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 lead_eq
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- `lead` splits into the real exponential and the phase. -/
theorem lead_eq (N : ℕ) (a : ℤ) (c d : ℕ) :
    lead N a c d = ((Real.exp (2 * N / π * Cl_2 (π / 2)) ^ (c + d) : ℝ) : ℂ)
      * Complex.exp (((chainCS a c d * N / (2 * π) : ℝ) : ℂ) * Complex.I) := by
  unfold lead
  rw [chainVol_eq, ← Real.exp_nat_mul, Complex.ofReal_exp, ← Complex.exp_add]
  congr 1
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  push_cast
  field_simp
  ring

end QOU.Knot.WhiteheadChain
