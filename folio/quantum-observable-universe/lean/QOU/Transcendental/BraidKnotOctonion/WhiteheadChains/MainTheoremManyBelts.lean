import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.Lemma1Odd
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TendstoEps
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TendstoTau
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.NrmNear
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.LeadEq
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TendstoPhase
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TendstoAmplitudePow
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.InnerSumEqNrm

/-!
# Whitehead chains: `main_theorem_many_belts`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 main_theorem_many_belts
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- **van der Veen, Lemma 5 and the main theorem for at least two belts.** For `b ≥ 2`, every
`a ∈ ℤ` and `c, d ≥ 0`, along the odd numbers `N = 2M + 1`,
`J_N(W_{a,b,c,d})(e^{2πi/N}) = E' N^b exp((Vol + i CS) N/(2π)) (1 + o(1))` with the constant
`E' = constMany a c d ≠ 0`. For even `N` the value is zero (`lemma_1_even`).

Cited result: arxiv-math-0611181v2#theorem:1 -/
theorem main_theorem_many_belts (a : ℤ) {b : ℕ} (hb : 2 ≤ b) (c d : ℕ) :
    Tendsto (fun M : ℕ => chainJones (rootPoint (2 * M + 1)) (2 * M + 1) a b c d
        / (((2 * M + 1 : ℕ) : ℂ) ^ b * lead (2 * M + 1) a c d))
      atTop (𝓝 (constMany a c d)) := by
  have hodd : Tendsto (fun M : ℕ => 2 * M + 1) atTop atTop :=
    tendsto_atTop_mono (fun M => (by omega : M ≤ 2 * M + 1)) tendsto_id
  have hinv : Tendsto (fun M : ℕ => (((2 * M + 1 : ℕ) : ℝ))⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp (tendsto_natCast_atTop_atTop.comp hodd)
  -- the inner sum at the centre
  have hu : Tendsto (fun M : ℕ => nrm (2 * M + 1) M) atTop (𝓝 1) := by
    have hg : Tendsto (fun M : ℕ => whiteheadGaussianProfile (2 * M + 1) M) atTop (𝓝 1) := by
      have h1 := (Real.continuous_exp.tendsto _).comp (hinv.const_mul (-(π / 8)))
      rw [mul_zero, Real.exp_zero] at h1
      refine h1.congr fun M => ?_
      simp only [Function.comp, whiteheadGaussianProfile]
      congr 1
      push_cast
      field_simp
      ring
    have h2 : Tendsto (fun M : ℕ => nrm (2 * M + 1) M - whiteheadGaussianProfile (2 * M + 1) M)
        atTop (𝓝 0) := by
      have h3 := ((tendsto_eps.comp hodd).mul hg).add (tendsto_tau.comp hodd)
      simp only [zero_mul, add_zero] at h3
      refine squeeze_zero_norm' ?_ h3
      filter_upwards [hodd.eventually nrm_near] with M h
      exact h M (by omega)
    simpa using h2.add hg
  have hu' := (Complex.continuous_ofReal.tendsto _).comp (hu.pow (c + d))
  rw [one_pow, Complex.ofReal_one] at hu'
  -- the phase at the centre
  have hχ : Tendsto (fun M : ℕ => chi (2 * M + 1) M ^ (4 * a - c + d : ℤ)
      / Complex.exp (((-(((4 * a - c + d : ℤ) : ℝ) * (2 * M + 1 : ℕ) * π / 8) : ℝ) : ℂ) * Complex.I))
      atTop (𝓝 (Complex.exp ((((4 * a - c + d : ℤ) : ℝ) * π / 4 : ℝ) * Complex.I))) := by
    have h1 : Tendsto (fun M : ℕ => ((((4 * a - c + d : ℤ) : ℝ) * π / 4
        + -(((4 * a - c + d : ℤ) : ℝ) * π / 8) * (((2 * M + 1 : ℕ) : ℝ))⁻¹ : ℝ) : ℂ) * Complex.I)
        atTop (𝓝 ((((4 * a - c + d : ℤ) : ℝ) * π / 4 : ℝ) * Complex.I)) := by
      have h2 := (hinv.const_mul (-(((4 * a - c + d : ℤ) : ℝ) * π / 8))).const_add
        (((4 * a - c + d : ℤ) : ℝ) * π / 4)
      rw [mul_zero, add_zero] at h2
      exact ((Complex.continuous_ofReal.tendsto _).comp h2).mul_const _
    refine ((Complex.continuous_exp.tendsto _).comp h1).congr fun M => ?_
    have hN' : ((2 : ℂ) * M + 1) ≠ 0 := by exact_mod_cast (show 2 * M + 1 ≠ 0 by omega)
    simp only [Function.comp, chi]
    rw [← Complex.exp_int_mul, ← Complex.exp_sub]
    congr 1
    push_cast
    field_simp
    ring
  have h := (((tendsto_phase a c d).comp hodd).mul ((tendsto_amplitude_pow (c + d)).comp hodd)).mul
    (hχ.mul hu')
  rw [mul_one] at h
  refine h.congr fun M => ?_
  have hN : 1 ≤ 2 * M + 1 := by omega
  have hN' : ((2 * M + 1 : ℕ) : ℂ) ≠ 0 := by exact_mod_cast (show 2 * M + 1 ≠ 0 by omega)
  rw [lemma_1_odd M a hb, lead_eq]
  have hW : whiteheadKashaev (2 * M + 1) M
      = ampB (2 * M + 1) * wid (2 * M + 1) * nrm (2 * M + 1) M := by
    rw [← innerSum_eq_nrm hN]
    unfold innerSum whiteheadKashaev
    rw [show 2 * M + 1 - M = M + 1 by omega]
  rw [hW]
  simp only [Function.comp]
  have hE1 := Complex.exp_ne_zero
    (((-(((4 * a - c + d : ℤ) : ℝ) * (2 * M + 1 : ℕ) * π / 8) : ℝ) : ℂ) * Complex.I)
  have hE2 := Complex.exp_ne_zero (((chainCS a c d * (2 * M + 1 : ℕ) / (2 * π) : ℝ) : ℂ) * Complex.I)
  have hE3 : ((Real.exp (2 * (2 * M + 1 : ℕ) / π * Cl_2 (π / 2)) : ℝ) : ℂ) ≠ 0 := by
    exact_mod_cast (Real.exp_pos _).ne'
  generalize Complex.exp (((-(((4 * a - c + d : ℤ) : ℝ) * (2 * M + 1 : ℕ) * π / 8) : ℝ) : ℂ)
    * Complex.I) = E1 at *
  generalize Complex.exp (((chainCS a c d * (2 * M + 1 : ℕ) / (2 * π) : ℝ) : ℂ) * Complex.I) = E2 at *
  generalize Real.exp (2 * (2 * M + 1 : ℕ) / π * Cl_2 (π / 2)) = E3 at *
  generalize ((2 * M + 1 : ℕ) : ℂ) = N at *
  push_cast
  field_simp
  ring

end QOU.Knot.WhiteheadChain
