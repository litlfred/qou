import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.NormTsumCgaussDualSubLe
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.NormTsumSubWindowLe
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.ParCpowHalf

/-!
# Whitehead chains: `tendsto_gauss_sum`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 tendsto_gauss_sum
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- **The chirped Gaussian sum of the outer variable**, `p ≥ 1`:
`N^{-1/2} Σ_{n<N} G(n) → e^{iπm/4} κ^{-1/2}`, `κ = (p − im)/2`. -/
theorem tendsto_gauss_sum {p : ℕ} (hp : 1 ≤ p) (m : ℤ) :
    Tendsto (fun N : ℕ => (∑ n ∈ Finset.range N,
        cgaussTerm (par p m N) ((N : ℝ) / 2) ((m : ℝ) / (4 * N)) (n : ℤ)) / (Real.sqrt N : ℂ))
      atTop (𝓝 (Complex.exp (((m * π / 4 : ℝ) : ℂ) * Complex.I) / kap p m ^ (1 / 2 : ℂ))) := by
  have hκ := kap_ne_zero hp m
  have hκre : 0 < (kap p m).re := by
    rw [kap_re]; have : (1 : ℝ) ≤ p := by exact_mod_cast hp
    linarith
  have hκi := inv_re_pos hκre
  set c := ((kap p m)⁻¹).re
  have hcast : Tendsto (fun N : ℕ => (N : ℝ)) atTop atTop := tendsto_natCast_atTop_atTop
  -- the central dual term
  have h0 : Tendsto (fun N : ℕ => cgaussDual (par p m N) ((N : ℝ) / 2) ((m : ℝ) / (4 * N)) 0) atTop
      (𝓝 (Complex.exp (((m * π / 4 : ℝ) : ℂ) * Complex.I))) := by
    have h1 : Tendsto (fun N : ℕ => (((N : ℝ)⁻¹ : ℝ) : ℂ)) atTop (𝓝 0) := by
      have := (Complex.continuous_ofReal.tendsto 0).comp (tendsto_inv_atTop_zero.comp hcast)
      rw [Complex.ofReal_zero] at this
      exact this
    have h2 := (h1.const_mul (-(π : ℂ) * m ^ 2 / (16 * kap p m))).add_const
      (((m * π / 4 : ℝ) : ℂ) * Complex.I)
    rw [mul_zero, zero_add] at h2
    refine ((Complex.continuous_exp.tendsto _).comp h2).congr' ?_
    filter_upwards [eventually_ge_atTop 1] with N hN
    have hN' : (N : ℂ) ≠ 0 := by exact_mod_cast (show N ≠ 0 by omega)
    simp only [Function.comp]
    unfold cgaussDual par
    congr 1
    push_cast
    field_simp
    ring
  -- the other dual terms
  have h3 : Tendsto (fun N : ℕ => (∑' j : ℤ, cgaussDual (par p m N) ((N : ℝ) / 2)
      ((m : ℝ) / (4 * N)) j) - cgaussDual (par p m N) ((N : ℝ) / 2) ((m : ℝ) / (4 * N)) 0)
      atTop (𝓝 0) := by
    have hq : Tendsto (fun N : ℕ => Real.exp (-(π * (N * c)) / 4)) atTop (𝓝 0) := by
      have := Real.tendsto_exp_neg_atTop_nhds_zero.comp
        (hcast.const_mul_atTop (by positivity : 0 < π * c / 4))
      refine this.congr fun N => ?_
      simp only [Function.comp]; congr 1; ring
    have hq2 : Tendsto (fun N : ℕ => 2 * Real.exp (-(π * (N * c)) / 4)
        / (1 - Real.exp (-(π * (N * c)) / 4))) atTop (𝓝 0) := by
      have := (hq.const_mul 2).div (hq.const_sub 1) (by norm_num)
      simp only [Pi.div_def] at this
      simpa using this
    refine squeeze_zero_norm' ?_ hq2
    have hξ : Tendsto (fun N : ℕ => |(m : ℝ) / (4 * N)|) atTop (𝓝 0) := by
      have := ((tendsto_inv_atTop_zero.comp hcast).const_mul ((m : ℝ) / 4)).abs
      rw [mul_zero, abs_zero] at this
      refine this.congr fun N => ?_
      simp only [Function.comp]; congr 1
      rw [div_mul_eq_div_div, div_eq_mul_inv (_ / 4)]
    filter_upwards [hξ.eventually (Iic_mem_nhds (show (0 : ℝ) < 1 / 2 by norm_num)),
      eventually_ge_atTop 1] with N hx hN
    have hNpos : (0:ℝ) < N := by exact_mod_cast hN
    have hre : 0 < (par p m N).re := by
      rw [par_re]; have : (1 : ℝ) ≤ p := by exact_mod_cast hp
      positivity
    have := norm_tsum_cgaussDual_sub_le hre ((N : ℝ) / 2) _ hx
    rwa [par_inv_re] at this
  -- the points outside the window
  have h4 : Tendsto (fun N : ℕ => ((∑' n : ℤ, cgaussTerm (par p m N) ((N : ℝ) / 2)
        ((m : ℝ) / (4 * N)) n) - ∑ n ∈ Finset.range N,
          cgaussTerm (par p m N) ((N : ℝ) / 2) ((m : ℝ) / (4 * N)) (n : ℤ)) / (Real.sqrt N : ℂ))
      atTop (𝓝 0) := by
    set K := 1 + 2 * Real.exp (-(π / 16)) / (1 - Real.exp (-(π / 16)))
    have hq : Tendsto (fun N : ℕ => Real.exp (-(π * N / 16)) * K) atTop (𝓝 0) := by
      have := (Real.tendsto_exp_neg_atTop_nhds_zero.comp
        (hcast.const_mul_atTop (by positivity : 0 < π / 16))).mul_const K
      rw [zero_mul] at this
      refine this.congr fun N => ?_
      simp only [Function.comp]; congr 2; ring
    refine squeeze_zero_norm' ?_ hq
    filter_upwards [eventually_ge_atTop 1] with N hN
    have h1 : (1 : ℝ) ≤ Real.sqrt N := by
      rw [Real.one_le_sqrt]; exact_mod_cast hN
    rw [norm_div, Complex.norm_real, Real.norm_of_nonneg (by linarith)]
    exact (div_le_self (norm_nonneg _) h1).trans (norm_tsum_sub_window_le hN hp m _)
  have h5 := ((h3.add h0).div_const (kap p m ^ (1 / 2 : ℂ))).sub h4
  rw [zero_add, sub_zero] at h5
  refine h5.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with N hN
  have hNpos : (0:ℝ) < N := by exact_mod_cast hN
  have hre : 0 < (par p m N).re := by
    rw [par_re]; have : (1 : ℝ) ≤ p := by exact_mod_cast hp
    positivity
  have hs : (Real.sqrt N : ℂ) ≠ 0 := by exact_mod_cast (Real.sqrt_pos.mpr hNpos).ne'
  have hP := tsum_cgaussTerm_eq hre ((N : ℝ) / 2) ((m : ℝ) / (4 * N))
  have hc := par_cpow_half hN hp m
  have hk : kap p m ^ (1 / 2 : ℂ) ≠ 0 := by
    rw [Ne, Complex.cpow_eq_zero_iff]; tauto
  have ha : par p m N ^ (1 / 2 : ℂ) ≠ 0 := fun h => hk (by rw [← hc, h, zero_mul])
  rw [hP, ← hc]
  field_simp
  ring

end QOU.Knot.WhiteheadChain
