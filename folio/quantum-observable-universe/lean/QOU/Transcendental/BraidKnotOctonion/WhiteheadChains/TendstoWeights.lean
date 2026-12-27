import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.EpsNonneg
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TendstoEps
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TendstoSqrtMulTau
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TendstoTau
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.NrmNear

/-!
# Whitehead chains: `tendsto_weights`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 tendsto_weights
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- **The outer weights in the mean**: for `p ≥ 1`,
`N^{-1/2} Σ_{n<N} |((2n+1)/N) u_n^p − g_n^p| → 0`, where `u_n` is the normalised inner sum and
`g_n = exp(−π(n−N/2)²/(2N))`. -/
theorem tendsto_weights {p : ℕ} (hp : 1 ≤ p) :
    Tendsto (fun N : ℕ => (∑ n ∈ Finset.range N,
      |((2 * n + 1 : ℕ) : ℝ) / N * nrm N n ^ p - whiteheadGaussianProfile N n ^ p|) / Real.sqrt N)
      atTop (𝓝 0) := by
  set K : ℝ := 2 * (p * 2 ^ (p - 1))
  have hK : 0 ≤ K := by positivity
  have hlim : Tendsto (fun N : ℕ => K * (eps N * (2 * Real.sqrt 2) + Real.sqrt N * tau N)
      + 20 * (Real.sqrt N)⁻¹) atTop (𝓝 0) := by
    have hs : Tendsto (fun N : ℕ => (Real.sqrt N)⁻¹) atTop (𝓝 0) :=
      by
      refine tendsto_inv_atTop_zero.comp ?_
      have := (tendsto_rpow_atTop (show (0 : ℝ) < 1 / 2 by norm_num)).comp
        (tendsto_natCast_atTop_atTop (R := ℝ))
      exact this.congr fun N => (Real.sqrt_eq_rpow _).symm
    have := (((tendsto_eps.mul_const (2 * Real.sqrt 2)).add tendsto_sqrt_mul_tau).const_mul K).add
      (hs.const_mul 20)
    simpa using this
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hlim
    (Eventually.of_forall fun N => by positivity) ?_
  filter_upwards [nrm_near, eventually_ge_atTop 1,
    tendsto_eps.eventually (Iic_mem_nhds (show (0 : ℝ) < 1 / 2 by norm_num)),
    tendsto_tau.eventually (Iic_mem_nhds (show (0 : ℝ) < 1 / 2 by norm_num))] with N h hN he ht
  have hNpos : (0 : ℝ) < N := by exact_mod_cast hN
  have hN1 : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hs : 0 < Real.sqrt N := Real.sqrt_pos.mpr hNpos
  have hs2 : Real.sqrt N ^ 2 = N := Real.sq_sqrt hNpos.le
  have he' : eps N ≤ 1 / 2 := he
  have ht' : tau N ≤ 1 / 2 := ht
  have hpt : ∀ n ∈ Finset.range N,
      |((2 * n + 1 : ℕ) : ℝ) / N * nrm N n ^ p - whiteheadGaussianProfile N n ^ p|
        ≤ K * (eps N * whiteheadGaussianProfile N n + tau N)
          + (2 * (|(n : ℝ) - N / 2| * whiteheadGaussianProfile N n)
              + whiteheadGaussianProfile N n) / N := by
    intro n hn
    have hn' := Finset.mem_range.mp hn
    have hb := h n hn'
    set g := whiteheadGaussianProfile N n
    have hg0 : 0 ≤ g := (Real.exp_pos _).le
    have hg1 : g ≤ 1 := whiteheadGaussianProfile_le_one N n
    have hbd : eps N * g + tau N ≤ 1 := by
      have := mul_le_mul_of_nonneg_left hg1 (eps_nonneg N)
      linarith
    have hx : |nrm N n| ≤ 2 := by
      have h1 := abs_sub_abs_le_abs_sub (nrm N n) g
      rw [abs_of_nonneg hg0] at h1
      linarith
    have hy : |g| ≤ 2 := by rw [abs_of_nonneg hg0]; linarith
    set w := ((2 * n + 1 : ℕ) : ℝ) / N with hw
    have hw0 : 0 ≤ w := by positivity
    have hw2 : w ≤ 2 := by
      rw [hw, div_le_iff₀ hNpos]
      exact_mod_cast (show 2 * n + 1 ≤ 2 * N by omega)
    have hw1 : |w - 1| ≤ (2 * |(n : ℝ) - N / 2| + 1) / N := by
      have : w - 1 = (2 * ((n : ℝ) - N / 2) + 1) / N := by
        rw [hw]; push_cast; field_simp; ring
      rw [this, abs_div, abs_of_pos hNpos]
      gcongr
      refine (abs_add_le _ _).trans ?_
      rw [abs_mul]; norm_num
    have hdec : w * nrm N n ^ p - g ^ p = w * (nrm N n ^ p - g ^ p) + (w - 1) * g ^ p := by ring
    rw [hdec]
    refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
    · rw [abs_mul, abs_of_nonneg hw0]
      have h1 := (pow_sub_pow_le hx hy p).trans
        (mul_le_mul_of_nonneg_left hb (by positivity : (0 : ℝ) ≤ p * 2 ^ (p - 1)))
      have h2 := mul_le_mul hw2 h1 (abs_nonneg _) (by norm_num)
      refine h2.trans (le_of_eq ?_)
      ring
    · rw [abs_mul, abs_of_nonneg (pow_nonneg hg0 p)]
      have h1 : g ^ p ≤ g := by
        calc g ^ p ≤ g ^ 1 := pow_le_pow_of_le_one hg0 hg1 hp
          _ = g := pow_one g
      calc |w - 1| * g ^ p ≤ (2 * |(n : ℝ) - N / 2| + 1) / N * g :=
            mul_le_mul hw1 h1 (pow_nonneg hg0 p) (by positivity)
        _ = _ := by ring
  have hS := Finset.sum_le_sum hpt
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_add_distrib, ← Finset.mul_sum,
    ← Finset.sum_div, Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_const, Finset.card_range,
    nsmul_eq_mul] at hS
  have h1 := sum_whiteheadGaussianProfile_le hN
  have h2 := sum_abs_mul_whiteheadGaussianProfile_le hN
  have h3 : Real.sqrt (2 * N) = Real.sqrt 2 * Real.sqrt N := Real.sqrt_mul (by norm_num) _
  rw [h3] at h1
  set G := ∑ n ∈ Finset.range N, whiteheadGaussianProfile N n
  have h22 : Real.sqrt 2 ≤ 2 := by
    rw [Real.sqrt_le_left (by norm_num)]; norm_num
  have hsN : Real.sqrt N ≤ N := by
    rw [Real.sqrt_le_left (by positivity)]; nlinarith
  rw [div_le_iff₀ hs]
  refine hS.trans ?_
  have h4 : (2 * ∑ n ∈ Finset.range N, |(n : ℝ) - N / 2| * whiteheadGaussianProfile N n + G) / N
      ≤ 20 := by
    rw [div_le_iff₀ hNpos]
    nlinarith
  have h5 : K * (eps N * G + N * tau N)
      ≤ K * (eps N * (2 * Real.sqrt 2) + Real.sqrt N * tau N) * Real.sqrt N := by
    have h6 := mul_le_mul_of_nonneg_left h1 (eps_nonneg N)
    have h7 : (N : ℝ) * tau N = Real.sqrt N * tau N * Real.sqrt N := by
      rw [← hs2]; rw [Real.sqrt_sq hs.le]; ring
    rw [h7, mul_assoc K]
    refine mul_le_mul_of_nonneg_left ?_ hK
    nlinarith
  have h8 : 20 * (Real.sqrt N)⁻¹ * Real.sqrt N = 20 := by field_simp
  rw [add_mul, h8]
  linarith

end QOU.Knot.WhiteheadChain
