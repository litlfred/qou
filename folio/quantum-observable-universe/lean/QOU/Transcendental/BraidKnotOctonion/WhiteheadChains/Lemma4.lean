import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.CentralPow
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.MainTheoremOneBelt
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.ConstOneNeZero

/-!
# Whitehead chains: `lemma_4`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 lemma_4

-- Ref: [vanderveen2008] van der Veen, *Proof of the volume conjecture for Whitehead chains*,
--      AGT 8 (2008) 603–624, arXiv math/0611181: Lemmas 2, 4 and 5
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- **van der Veen, Lemma 4.** For every `a ∈ ℤ` and `c + d ≥ 1` there is a constant `C ≠ 0` with
`J_N(W_{a,1,c,d})(e^{2πi/N}) ∼ C N^{(c+d+3)/2} S̃_N^{c+d} e^{i CS N/(2π)}`. The source leaves out
the factor `N` in the last exponent, which its main theorem has.

Cited result: arxiv-math-0611181v2#lemma:4 -/
theorem lemma_4 (a : ℤ) {c d : ℕ} (hcd : 1 ≤ c + d) :
    ∃ C : ℂ, C ≠ 0 ∧ Tendsto (fun N : ℕ => chainJones (rootPoint N) N a 1 c d
        / ((((N : ℝ) ^ (((c + d : ℕ) + 3 : ℝ) / 2)
            * whiteheadTerm N (N / 2) (N / 4) ^ (c + d) : ℝ) : ℂ)
          * Complex.exp (Complex.I * chainCS a c d * N / (2 * π)))) atTop (𝓝 C) := by
  refine ⟨constOne a c d * (((1 : ℝ) : ℂ) * ((Real.sqrt 2 : ℝ) : ℂ) ^ (c + d)),
    mul_ne_zero (constOne_ne_zero a hcd) (by simp), ?_⟩
  have h := (main_theorem_one_belt a hcd).mul
    (((Complex.continuous_ofReal.tendsto _).comp (tendsto_central_pow c d)).mul_const
      (((Real.sqrt 2 : ℝ) : ℂ) ^ (c + d)))
  refine h.congr' ?_
  filter_upwards [eventually_ge_atTop 4] with N hN
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hs : ((whiteheadTerm N (N / 2) (N / 4) : ℝ) : ℂ) ≠ 0 := by
    exact_mod_cast (whiteheadTerm_pos (by omega)).ne'
  have hn : ((Real.sqrt N : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (Real.sqrt_pos.mpr hNpos).ne'
  have h2 : ((Real.sqrt 2 : ℝ) : ℂ) ≠ 0 := by simp
  have h3 : (((N : ℝ) ^ (3 / 2 : ℝ) : ℝ) : ℂ) ≠ 0 := by
    exact_mod_cast (Real.rpow_pos_of_pos hNpos _).ne'
  have e1 : (N : ℝ) ^ (((c + d : ℕ) + 3 : ℝ) / 2) = N ^ (3 / 2 : ℝ) * Real.sqrt N ^ (c + d) := by
    rw [Real.sqrt_eq_rpow, ← Real.rpow_natCast, ← Real.rpow_mul hNpos.le, ← Real.rpow_add hNpos]
    congr 1; ring
  have e2 : lead N a c d = ((Real.exp (chainVol c d * N / (2 * π)) : ℝ) : ℂ)
      * Complex.exp (Complex.I * chainCS a c d * N / (2 * π)) := by
    rw [lead, Complex.ofReal_exp, ← Complex.exp_add]
    congr 1; push_cast; ring
  have he : ((Real.exp (chainVol c d * N / (2 * π)) : ℝ) : ℂ) ≠ 0 := by
    exact_mod_cast (Real.exp_pos _).ne'
  have hc := Complex.exp_ne_zero (Complex.I * chainCS a c d * N / (2 * π))
  rw [Function.comp_apply, e1, e2, Real.sqrt_mul (by norm_num)]
  generalize Complex.exp (Complex.I * chainCS a c d * N / (2 * π)) = X at *
  generalize Real.exp (chainVol c d * N / (2 * π)) = Y at *
  push_cast
  simp only [mul_pow]
  field_simp

end QOU.Knot.WhiteheadChain
