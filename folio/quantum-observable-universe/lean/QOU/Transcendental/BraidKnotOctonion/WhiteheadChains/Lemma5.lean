import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.CentralPow
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.MainTheoremManyBelts

/-!
# Whitehead chains: `lemma_5`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 lemma_5

-- Ref: [vanderveen2008] van der Veen, *Proof of the volume conjecture for Whitehead chains*,
--      AGT 8 (2008) 603–624, arXiv math/0611181: Lemmas 2, 4 and 5
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- **van der Veen, Lemma 5.** For `b ≥ 2` and odd `N`, `J_N(W_{a,b,c,d})(e^{2πi/N}) ∼ exp(−(c+d)
log √2 + (4a+3c−3d)πi/4) N^{(c+d+2b)/2} S̃_N^{c+d} e^{i CS N/(2π)}`. The source leaves out the
factor `N` in the last exponent, which its main theorem has.

Cited result: arxiv-math-0611181v2#lemma:5 -/
theorem lemma_5 (a : ℤ) {b : ℕ} (hb : 2 ≤ b) (c d : ℕ) :
    Tendsto (fun M : ℕ => chainJones (rootPoint (2 * M + 1)) (2 * M + 1) a b c d
        / (Complex.exp (-((c + d : ℕ) : ℂ) * (Real.log (Real.sqrt 2) : ℝ)
              + (4 * a + 3 * c - 3 * d) * π * Complex.I / 4)
          * (((((2 * M + 1 : ℕ) : ℝ) ^ (((c + d : ℕ) + 2 * b : ℝ) / 2)
            * whiteheadTerm (2 * M + 1) ((2 * M + 1) / 2) ((2 * M + 1) / 4) ^ (c + d) : ℝ) : ℂ)
          * Complex.exp (Complex.I * chainCS a c d * (2 * M + 1 : ℕ) / (2 * π))))) atTop (𝓝 1) := by
  have h2 : ((Real.sqrt 2 : ℝ) : ℂ) ≠ 0 := by simp
  have hs2 : ((Real.sqrt 2 : ℝ) : ℂ) * ((Real.sqrt 2 : ℝ) : ℂ) = 2 := by
    rw [← Complex.ofReal_mul, Real.mul_self_sqrt (by norm_num)]; norm_num
  have hodd : Tendsto (fun M : ℕ => 2 * M + 1) atTop atTop :=
    tendsto_atTop_mono (fun M => show M ≤ 2 * M + 1 by omega) tendsto_id
  set C : ℂ := Complex.exp (-((c + d : ℕ) : ℂ) * (Real.log (Real.sqrt 2) : ℝ)
    + (4 * a + 3 * c - 3 * d) * π * Complex.I / 4) with hC
  have hC0 : C ≠ 0 := Complex.exp_ne_zero _
  have hconst : constMany a c d * (((1 : ℝ) : ℂ) * ((Real.sqrt 2 : ℝ) : ℂ) ^ (c + d)) / C = 1 := by
    rw [div_eq_one_iff_eq hC0, hC, Complex.exp_add]
    have e1 : Complex.exp (-((c + d : ℕ) : ℂ) * (Real.log (Real.sqrt 2) : ℝ))
        = (((Real.sqrt 2 : ℝ) : ℂ) ^ (c + d))⁻¹ := by
      rw [neg_mul, Complex.exp_neg, Complex.exp_nat_mul, ← Complex.ofReal_exp,
        Real.exp_log (Real.sqrt_pos.mpr two_pos)]
    have e2 : Complex.exp ((4 * a + 3 * c - 3 * d) * π * Complex.I / 4)
        = (-1) ^ (c + d) * Complex.exp ((((4 * a - c + d : ℤ) : ℝ) * π / 4 : ℝ) * Complex.I) := by
      have e3 : ((-1 : ℂ)) ^ (c + d) = Complex.exp (c * (π * Complex.I) - d * (π * Complex.I)) := by
        rw [Complex.exp_sub, Complex.exp_nat_mul, Complex.exp_nat_mul, Complex.exp_pi_mul_I, pow_add,
          div_eq_mul_inv, ← inv_pow]
        norm_num
      rw [e3, ← Complex.exp_add]
      congr 1; push_cast; ring
    rw [e1, e2, constMany]
    have e4 : (1 / 2 : ℂ) ^ (c + d) * ((Real.sqrt 2 : ℝ) : ℂ) ^ (c + d)
        = (((Real.sqrt 2 : ℝ) : ℂ) ^ (c + d))⁻¹ := by
      rw [← mul_pow, ← inv_pow]
      congr 1
      field_simp
      linear_combination hs2
    rw [Complex.ofReal_one]
    linear_combination (-1) ^ (c + d)
      * Complex.exp ((((4 * a - c + d : ℤ) : ℝ) * π / 4 : ℝ) * Complex.I) * e4
  have h := ((main_theorem_many_belts a hb c d).mul
    (((Complex.continuous_ofReal.tendsto _).comp ((tendsto_central_pow c d).comp hodd)).mul_const
      (((Real.sqrt 2 : ℝ) : ℂ) ^ (c + d)))).div_const C
  rw [hconst] at h
  refine h.congr' ?_
  filter_upwards [eventually_ge_atTop 2] with M hM
  have key : ∀ N : ℕ, 4 ≤ N → chainJones (rootPoint N) N a b c d / ((N : ℂ) ^ b * lead N a c d)
      * (((Real.exp (chainVol c d * N / (2 * π))
        / (whiteheadTerm N (N / 2) (N / 4) * Real.sqrt (2 * N)) ^ (c + d) : ℝ) : ℂ)
        * ((Real.sqrt 2 : ℝ) : ℂ) ^ (c + d)) / C
      = chainJones (rootPoint N) N a b c d / (C * ((((N : ℝ) ^ (((c + d : ℕ) + 2 * b : ℝ) / 2)
            * whiteheadTerm N (N / 2) (N / 4) ^ (c + d) : ℝ) : ℂ)
          * Complex.exp (Complex.I * chainCS a c d * N / (2 * π)))) := by
    intro N hN
    have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have hN0 : (N : ℂ) ≠ 0 := by exact_mod_cast hNpos.ne'
    have hs : ((whiteheadTerm N (N / 2) (N / 4) : ℝ) : ℂ) ≠ 0 := by
      exact_mod_cast (whiteheadTerm_pos (by omega)).ne'
    have hn : ((Real.sqrt N : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (Real.sqrt_pos.mpr hNpos).ne'
    have e1 : (N : ℝ) ^ (((c + d : ℕ) + 2 * b : ℝ) / 2) = N ^ b * Real.sqrt N ^ (c + d) := by
      have s1 : Real.sqrt N ^ (c + d) = (N : ℝ) ^ ((1 / 2 : ℝ) * (c + d : ℕ)) := by
        rw [Real.sqrt_eq_rpow, ← Real.rpow_natCast, ← Real.rpow_mul hNpos.le]
      rw [s1, ← Real.rpow_natCast (N : ℝ) b, ← Real.rpow_add hNpos]
      congr 1; ring
    have e2 : lead N a c d = ((Real.exp (chainVol c d * N / (2 * π)) : ℝ) : ℂ)
        * Complex.exp (Complex.I * chainCS a c d * N / (2 * π)) := by
      rw [lead, Complex.ofReal_exp, ← Complex.exp_add]
      congr 1; push_cast; ring
    have he : ((Real.exp (chainVol c d * N / (2 * π)) : ℝ) : ℂ) ≠ 0 := by
      exact_mod_cast (Real.exp_pos _).ne'
    have hc := Complex.exp_ne_zero (Complex.I * chainCS a c d * N / (2 * π))
    rw [e1, e2, Real.sqrt_mul (by norm_num)]
    generalize Complex.exp (Complex.I * chainCS a c d * N / (2 * π)) = X at *
    generalize Real.exp (chainVol c d * N / (2 * π)) = Y at *
    push_cast
    simp only [mul_pow]
    field_simp
  exact key (2 * M + 1) (by omega)

end QOU.Knot.WhiteheadChain
