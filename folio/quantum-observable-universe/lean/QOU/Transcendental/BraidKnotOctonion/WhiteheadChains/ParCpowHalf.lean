import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `par_cpow_half`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 par_cpow_half
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- `(κ/N)^{1/2} √N = κ^{1/2}`. -/
theorem par_cpow_half {N p : ℕ} (hN : 1 ≤ N) (hp : 1 ≤ p) (m : ℤ) :
    par p m N ^ (1 / 2 : ℂ) * (Real.sqrt N : ℂ) = kap p m ^ (1 / 2 : ℂ) := by
  have hNpos : (0:ℝ) < N := by exact_mod_cast hN
  have hκ := kap_ne_zero hp m
  have hpar : par p m N = (((N : ℝ)⁻¹ : ℝ) : ℂ) * kap p m := by
    unfold par; push_cast; ring
  have hne : par p m N ≠ 0 := by
    rw [hpar]; exact mul_ne_zero (by exact_mod_cast (inv_pos.mpr hNpos).ne') hκ
  have hsq : (Real.sqrt N : ℂ) = Complex.exp ((Real.log N / 2 : ℝ) : ℂ) := by
    rw [← Complex.ofReal_exp, ← Real.log_sqrt hNpos.le, Real.exp_log (Real.sqrt_pos.mpr hNpos)]
  rw [Complex.cpow_def_of_ne_zero hne, Complex.cpow_def_of_ne_zero hκ, hsq, ← Complex.exp_add,
    hpar, Complex.log_ofReal_mul (inv_pos.mpr hNpos) hκ, Real.log_inv]
  congr 1
  push_cast
  ring

end QOU.Knot.WhiteheadChain
