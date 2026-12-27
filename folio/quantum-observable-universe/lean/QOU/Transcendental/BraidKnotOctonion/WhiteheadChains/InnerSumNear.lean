import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.AmpBPos
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.WidPos
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.RootPow
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TendstoRoot
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.SqrtEqWid

/-!
# Whitehead chains: `innerSum_near`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 innerSum_near
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- **van der Veen, Lemma 2, summed over `k`**, with an error that tends to zero: for all large `N`
and every `n < N`, the inner sum `Σ_k S_{n,k}` is `B_N √(N/2)` times the Gaussian profile, up to
`ε_N` relative and `τ_N` absolute error. -/
theorem innerSum_near : ∀ᶠ N : ℕ in atTop, ∀ n < N,
    |innerSum N n - ampB N * wid N * whiteheadGaussianProfile N n|
      ≤ ampB N * wid N * (eps N * whiteheadGaussianProfile N n + tau N) := by
  have hR : ∀ᶠ N : ℕ in atTop, 24 * (rad N + 2) ≤ N := by
    filter_upwards [tendsto_root.eventually (eventually_ge_atTop 5)] with N h
    have h5 := root_pow N
    unfold rad
    set t := (N : ℝ) ^ ((1 : ℝ) / 5)
    rw [← h5]
    have ht3 : 125 ≤ t ^ 3 := by nlinarith [sq_nonneg t]
    have : 25 * t ^ 3 ≤ t ^ 2 * t ^ 3 := mul_le_mul_of_nonneg_right (by nlinarith) (by positivity)
    nlinarith
  filter_upwards [hR, eventually_ge_atTop 24] with N hRN hN n hn
  have hw := wid_pos (show 1 ≤ N by omega)
  have hB := ampB_pos N
  have hrad : 0 ≤ rad N := by unfold rad; positivity
  have h1 := inner_sum_bound hN hrad hRN hn
  have h2 := abs_whiteheadInnerSum_sub_le (show 1 ≤ N by omega) n
  have h3 := whiteheadGaussianProfile_mul_tail_le (show 1 ≤ N by omega) hn.le
  set g := whiteheadGaussianProfile N n
  have hg : 0 ≤ g := (Real.exp_pos _).le
  set T := ∑ k ∈ Finset.range (N - n), whiteheadInnerGauss N n k with hT
  set e := Real.exp (-(π * ((N - n : ℕ) : ℝ) ^ 2 / (4 * N)))
  set q := Real.exp (-(π * N / 24))
  set r := Real.exp (-(π * N / 2))
  have hq : 0 ≤ q := (Real.exp_pos _).le
  change _ ≤ ampB N * (winF N (rad N) * (g * (2 * wid N)) + N * tailF N (rad N)) at h1
  change |T - wid N| ≤ wid N * (3 * r) + e * (2 * Real.sqrt N) at h2
  have hsum : ∑ k ∈ Finset.range (N - n), whitehead2DGauss N n k = g * T := by
    rw [hT, Finset.mul_sum]; rfl
  have h4 : |innerSum N n - ampB N * (g * T)|
      ≤ ampB N * (winF N (rad N) * (g * (2 * wid N)) + N * tailF N (rad N)) := by
    refine le_trans ?_ h1
    rw [← hsum, Finset.mul_sum]
    unfold innerSum
    rw [← Finset.sum_sub_distrib]
    exact Finset.abs_sum_le_sum_abs _ _
  have h5 : |ampB N * (g * T) - ampB N * wid N * g|
      ≤ ampB N * (wid N * (3 * r) * g + 4 * wid N * q) := by
    have : ampB N * (g * T) - ampB N * wid N * g = ampB N * (g * (T - wid N)) := by ring
    rw [this, abs_mul, abs_mul, abs_of_pos hB, abs_of_nonneg hg]
    refine mul_le_mul_of_nonneg_left ?_ hB.le
    have h6 := mul_le_mul_of_nonneg_left h2 hg
    have h7 : Real.sqrt N ≤ 2 * wid N := by
      rw [sqrt_eq_wid]
      have : Real.sqrt 2 ≤ 2 := by
        rw [Real.sqrt_le_left (by norm_num)]; norm_num
      nlinarith
    have h8 : g * e * (2 * Real.sqrt N) ≤ q * (4 * wid N) := by
      refine mul_le_mul h3 (by linarith) (by positivity) hq
    nlinarith
  have hfin := (abs_sub_le (innerSum N n) (ampB N * (g * T)) (ampB N * wid N * g)).trans
    (add_le_add h4 h5)
  refine hfin.trans (le_of_eq ?_)
  have er : Real.exp (-(π * N / 2)) = r := rfl
  have eq : Real.exp (-(π * N / 24)) = q := rfl
  unfold eps tau
  rw [er, eq]
  field_simp
  ring

end QOU.Knot.WhiteheadChain
