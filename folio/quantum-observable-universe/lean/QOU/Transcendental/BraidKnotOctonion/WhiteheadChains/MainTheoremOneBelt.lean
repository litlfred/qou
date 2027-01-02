import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.Lemma1OneBelt
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.LeadEq
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TendstoPhase
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TendstoAmplitudePow
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TendstoOuter
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.InnerSumEqNrm

/-!
# Whitehead chains: `main_theorem_one_belt`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 main_theorem_one_belt
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- **van der Veen, Lemma 4 and the main theorem for one belt.** For every `a ∈ ℤ` and `c + d ≥ 1`,
`J_N(W_{a,1,c,d})(e^{2πi/N}) = E' N^{3/2} exp((Vol + i CS) N/(2π)) (1 + o(1))` with the constant
`E' = constOne a c d ≠ 0`.

Cited result: arxiv-math-0611181v2#theorem:1 -/
theorem main_theorem_one_belt (a : ℤ) {c d : ℕ} (hcd : 1 ≤ c + d) :
    Tendsto (fun N : ℕ => chainJones (rootPoint N) N a 1 c d
        / ((((N : ℝ) ^ (3 / 2 : ℝ) : ℝ) : ℂ) * lead N a c d))
      atTop (𝓝 (constOne a c d)) := by
  have h := ((tendsto_phase a c d).mul (tendsto_amplitude_pow (c + d))).mul
    (tendsto_outer hcd (4 * a - c + d))
  refine h.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with N hN
  have hNpos : (0:ℝ) < N := by exact_mod_cast hN
  have hN' : (N : ℂ) ≠ 0 := by exact_mod_cast hNpos.ne'
  have hs : (Real.sqrt N : ℂ) ≠ 0 := by exact_mod_cast (Real.sqrt_pos.mpr hNpos).ne'
  have h32 : (N : ℝ) ^ (3 / 2 : ℝ) = N * Real.sqrt N := by
    rw [show (3 / 2 : ℝ) = 1 + 1 / 2 by norm_num, Real.rpow_add hNpos, Real.rpow_one,
      Real.sqrt_eq_rpow]
  rw [lemma_1_one_belt hN, lead_eq, h32]
  have hsum : ∑ n ∈ Finset.range N, ((2 * n + 1 : ℕ) : ℂ) * chi N n ^ (4 * a - c + d : ℤ)
        * (innerSum N n : ℂ) ^ (c + d)
      = N * (((ampB N * wid N) ^ (c + d) : ℝ) : ℂ) * ∑ n ∈ Finset.range N,
        chi N n ^ (4 * a - c + d : ℤ)
          * ((((2 * n + 1 : ℕ) : ℝ) / N * nrm N n ^ (c + d) : ℝ) : ℂ) := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [innerSum_eq_nrm hN n]
    push_cast
    field_simp
    ring
  rw [hsum]
  have hE1 := Complex.exp_ne_zero (((-(((4 * a - c + d : ℤ) : ℝ) * N * π / 8) : ℝ) : ℂ) * Complex.I)
  have hE2 := Complex.exp_ne_zero (((chainCS a c d * N / (2 * π) : ℝ) : ℂ) * Complex.I)
  have hE3 : ((Real.exp (2 * N / π * Cl_2 (π / 2)) : ℝ) : ℂ) ≠ 0 := by
    exact_mod_cast (Real.exp_pos _).ne'
  generalize Complex.exp (((-(((4 * a - c + d : ℤ) : ℝ) * N * π / 8) : ℝ) : ℂ) * Complex.I) = E1 at *
  generalize Complex.exp (((chainCS a c d * N / (2 * π) : ℝ) : ℂ) * Complex.I) = E2 at *
  generalize ∑ n ∈ Finset.range N, chi N n ^ (4 * a - c + d : ℤ)
          * ((((2 * n + 1 : ℕ) : ℝ) / N * nrm N n ^ (c + d) : ℝ) : ℂ) = S
  push_cast
  field_simp

end QOU.Knot.WhiteheadChain
