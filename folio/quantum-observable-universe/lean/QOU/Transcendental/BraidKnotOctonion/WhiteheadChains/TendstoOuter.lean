import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TendstoWeights
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.ChiMulProfile
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TendstoGaussSum
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.ChiNorm

/-!
# Whitehead chains: `tendsto_outer`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 tendsto_outer
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- The outer sum of the one-belt chains, normalised. -/
theorem tendsto_outer {p : ℕ} (hp : 1 ≤ p) (m : ℤ) :
    Tendsto (fun N : ℕ => (∑ n ∈ Finset.range N,
        chi N n ^ m * ((((2 * n + 1 : ℕ) : ℝ) / N * nrm N n ^ p : ℝ) : ℂ))
          / Complex.exp (((-(m * N * π / 8) : ℝ) : ℂ) * Complex.I) / (Real.sqrt N : ℂ))
      atTop (𝓝 (Complex.exp (((m * π / 4 : ℝ) : ℂ) * Complex.I) / kap p m ^ (1 / 2 : ℂ))) := by
  have h1 := tendsto_gauss_sum hp m
  have h2 : Tendsto (fun N : ℕ => (∑ n ∈ Finset.range N, chi N n ^ m
      * ((((2 * n + 1 : ℕ) : ℝ) / N * nrm N n ^ p - whiteheadGaussianProfile N n ^ p : ℝ) : ℂ))
          / Complex.exp (((-(m * N * π / 8) : ℝ) : ℂ) * Complex.I) / (Real.sqrt N : ℂ))
      atTop (𝓝 0) := by
    refine squeeze_zero_norm (fun N => ?_) (tendsto_weights hp)
    rw [norm_div, norm_div, Complex.norm_exp_ofReal_mul_I, div_one, Complex.norm_real,
      Real.norm_of_nonneg (Real.sqrt_nonneg _)]
    gcongr
    refine (norm_sum_le _ _).trans (le_of_eq (Finset.sum_congr rfl fun n _ => ?_))
    rw [norm_mul, chi_norm, one_mul, Complex.norm_real, Real.norm_eq_abs]
  have h := h1.add h2
  rw [add_zero] at h
  refine h.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with N hN
  have hE := Complex.exp_ne_zero (((-(m * N * π / 8) : ℝ) : ℂ) * Complex.I)
  have hsum : ∑ n ∈ Finset.range N, chi N n ^ m * ((((2 * n + 1 : ℕ) : ℝ) / N * nrm N n ^ p : ℝ) : ℂ)
      = Complex.exp (((-(m * N * π / 8) : ℝ) : ℂ) * Complex.I) * ∑ n ∈ Finset.range N,
          cgaussTerm (par p m N) ((N : ℝ) / 2) ((m : ℝ) / (4 * N)) (n : ℤ)
        + ∑ n ∈ Finset.range N, chi N n ^ m
          * ((((2 * n + 1 : ℕ) : ℝ) / N * nrm N n ^ p - whiteheadGaussianProfile N n ^ p : ℝ) : ℂ) := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [← chi_mul_profile hN]
    push_cast; ring
  rw [hsum]
  field_simp

end QOU.Knot.WhiteheadChain
