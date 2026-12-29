import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `chi_mul_profile`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 chi_mul_profile
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- One term of the outer sum: `χ^m g^p` is a constant phase times a chirped Gaussian. -/
theorem chi_mul_profile {N : ℕ} (hN : 1 ≤ N) (p : ℕ) (m : ℤ) (n : ℕ) :
    chi N n ^ m * ((whiteheadGaussianProfile N n ^ p : ℝ) : ℂ)
      = Complex.exp (((-(m * N * π / 8) : ℝ) : ℂ) * Complex.I)
        * cgaussTerm (par p m N) ((N : ℝ) / 2) ((m : ℝ) / (4 * N)) (n : ℤ) := by
  have hN' : (N : ℂ) ≠ 0 := by exact_mod_cast (show N ≠ 0 by omega)
  unfold chi whiteheadGaussianProfile cgaussTerm par kap
  rw [← Real.exp_nat_mul, Complex.ofReal_exp, ← Complex.exp_int_mul, ← Complex.exp_add,
    ← Complex.exp_add]
  congr 1
  push_cast
  field_simp
  ring

end QOU.Knot.WhiteheadChain
