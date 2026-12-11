import QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow.WhiteheadGaussErrLe

/-!
# Whitehead outer Gaussian model from the 2D (vdV Lemma 2a/2b) model (bean qou-kc8h)

Proves, sorry-free, `WhiteheadOuterGaussianModel` FROM the strictly smaller carrier
`WhiteheadInnerGaussianModel` (vdV Lemma 2a/2b, signed form, in `(2n+1)`-weighted
`L¹`): `Σ_n (2n+1) Σ_k |S_{n,k} − B_N E(n,k)| ≤ B_N N²/8` eventually, with
`E = exp(−(π/N)(x² + 2xy + 2y²))` (`whitehead2DGauss_eq`).  Everything else —
completing the square in `k` (centre `(N−n)/2`, the midpoint of the `k`-range),
the theta-function evaluation of the `k`-sum, the lattice points outside the
range, and the `(2n+1) → N` swap — is proved here, with `A_N = B_N N √(N/2)`.

The 2D carrier is NOT discharged: no instance is provided.  Numerically
(`mpmath`, `B_N = ΣS/ΣE`, best of `±3 %`) its ratio
`Σ(2n+1)Σ_k|S − BE|/(BN²)` is `0.346, 0.246, 0.171, 0.120, 0.085` at
`N = 20, 40, 80, 160, 320` (`∝ N^{-1/2}`), so the tolerance `1/8` holds from
`N ≈ 160` on.  The open content is vdV Lemma 2a (window, quadratic expansion of
`log S_{n,k}` about `(N/2, N/4)`) + Lemma 2b (tails), bean qou-vy77.
-- Ref: [vanderveen2008] library/arxiv-math-0611181v2/0611181v2.pdf, Lemma 2a/2b

The earlier steps of this file are a chain of modules under `WhiteheadOuterGaussianWindow/`, one
archimedean step each (issue #12834).

Archimedean step: T3 whiteheadGaussErr_le_eventually
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.MathlibExt _root_.MathlibExt

theorem whiteheadGaussErr_le_eventually :
    ∀ᶠ N : ℕ in Filter.atTop, whiteheadGaussErr N ≤ (N : ℝ) ^ 2 / 20 := by
  filter_upwards [Filter.eventually_ge_atTop 4000000] with N hN
  have hN1 : 1 ≤ N := by omega
  have hNr : (4000000 : ℝ) ≤ N := by exact_mod_cast hN
  have hNpos : (0 : ℝ) < N := by linarith
  refine le_trans (whiteheadGaussErr_le hN1) ?_
  set r := Real.sqrt (N : ℝ) with hr
  have hr2 : r ^ 2 = N := Real.sq_sqrt hNpos.le
  have hr0 : 0 ≤ r := Real.sqrt_nonneg _
  have hr2000 : 2000 ≤ r := by
    rw [hr, show (2000 : ℝ) = Real.sqrt (2000 ^ 2) by rw [Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_le_sqrt (by linarith)
  -- `N e^{−πN/2} ≤ 1`
  have hq : (N : ℝ) * Real.exp (-(π * N / 2)) ≤ 1 := by
    have h1 := Real.add_one_le_exp (π * N / 2)
    have h2 : (N : ℝ) ≤ Real.exp (π * N / 2) := by nlinarith [Real.pi_gt_three]
    rw [Real.exp_neg]
    rw [mul_inv_le_iff₀ (Real.exp_pos _)]
    linarith
  -- `N² e^{−πN/24} ≤ 128`
  have he : (N : ℝ) ^ 2 * Real.exp (-(π * N / 24)) ≤ 128 := by
    have h1 := Real.pow_div_factorial_le_exp (x := π * N / 24) (by positivity) 2
    have hy : (N : ℝ) / 8 ≤ π * N / 24 := by nlinarith [Real.pi_gt_three]
    have hy0 : (0 : ℝ) ≤ N / 8 := by positivity
    have h2 : ((N : ℝ) / 8) ^ 2 / 2 ≤ Real.exp (π * N / 24) := by
      refine le_trans ?_ h1
      simp only [Nat.factorial]
      norm_num
      nlinarith
    rw [Real.exp_neg, mul_inv_le_iff₀ (Real.exp_pos _)]
    nlinarith
  have hq0 : 0 ≤ Real.exp (-(π * N / 2)) := (Real.exp_pos _).le
  have he0 : 0 ≤ Real.exp (-(π * N / 24)) := (Real.exp_pos _).le
  have hA : 6 * (N : ℝ) ^ 2 * Real.exp (-(π * N / 2)) ≤ 6 * N := by
    have : 6 * (N : ℝ) ^ 2 * Real.exp (-(π * N / 2))
        = 6 * N * ((N : ℝ) * Real.exp (-(π * N / 2))) := by ring
    rw [this]; nlinarith
  have hB : 2 * (N : ℝ) ^ 2 * r * Real.exp (-(π * N / 24)) ≤ 256 * r := by
    have : 2 * (N : ℝ) ^ 2 * r * Real.exp (-(π * N / 24))
        = 2 * r * ((N : ℝ) ^ 2 * Real.exp (-(π * N / 24))) := by ring
    rw [this]; nlinarith
  rw [← hr2]
  rw [← hr2] at hA hB
  nlinarith [pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 2000) hr2000 3]

/-- **The reduction.**  vdV Lemma 2a/2b in `(2n+1)`-weighted `L¹` form
(`WhiteheadInnerGaussianModel`) implies the outer Gaussian model, with
`A_N = B_N · N · √(N/2)`.  The `k`-sum of the 2D Gaussian (completing the square,
centre `(N−n)/2` = midpoint of the `k`-range), the lattice points outside the
range, and the `(2n+1) → N` swap are all proved here. -/
instance whiteheadOuterGaussianModel_of_inner [WhiteheadInnerGaussianModel] :
    WhiteheadOuterGaussianModel := by
  obtain ⟨B, hB⟩ := WhiteheadInnerGaussianModel.model
  refine ⟨⟨fun N => B N * N * Real.sqrt ((N : ℝ) / 2), ?_⟩⟩
  filter_upwards [hB, whiteheadGaussErr_le_eventually, Filter.eventually_ge_atTop 1]
    with N ⟨hBpos, hres⟩ herr hN1
  have hNpos : (0 : ℝ) < N := by exact_mod_cast hN1
  set s := Real.sqrt ((N : ℝ) / 2) with hs
  have hspos : 0 < s := Real.sqrt_pos.mpr (by positivity)
  refine ⟨by positivity, ?_⟩
  -- per-n decomposition
  have hper : ∀ n ∈ Finset.range N,
      |whiteheadOuterWeight N n - B N * N * s * whiteheadGaussianProfile N n|
        ≤ ((2 * n + 1 : ℕ) : ℝ) *
            ∑ k ∈ Finset.range (N - n), |whiteheadTerm N n k - B N * whitehead2DGauss N n k|
          + B N * (whiteheadGaussianProfile N n *
            |((2 * n + 1 : ℕ) : ℝ) * (∑ k ∈ Finset.range (N - n), whiteheadInnerGauss N n k)
              - N * s|) := by
    intro n _
    set g := whiteheadGaussianProfile N n with hg
    have hg0 : 0 ≤ g := (Real.exp_pos _).le
    set T := ∑ k ∈ Finset.range (N - n), whiteheadInnerGauss N n k with hT
    have hdecomp : whiteheadOuterWeight N n - B N * N * s * g
        = ((2 * n + 1 : ℕ) : ℝ) *
            ∑ k ∈ Finset.range (N - n), (whiteheadTerm N n k - B N * whitehead2DGauss N n k)
          + B N * g * (((2 * n + 1 : ℕ) : ℝ) * T - N * s) := by
      unfold whiteheadOuterWeight
      rw [Finset.sum_sub_distrib, hT, Finset.mul_sum, Finset.mul_sum]
      simp only [whitehead2DGauss, ← hg]
      rw [mul_sub, Finset.mul_sum, Finset.mul_sum]
      have : ∑ i ∈ Finset.range (N - n), ((2 * n + 1 : ℕ) : ℝ) * (B N * (g * whiteheadInnerGauss N n i))
          = B N * g * ∑ i ∈ Finset.range (N - n), ((2 * n + 1 : ℕ) : ℝ) * whiteheadInnerGauss N n i := by
        rw [Finset.mul_sum]; refine Finset.sum_congr rfl (fun i _ => by ring)
      rw [this, ← Finset.mul_sum]
      ring
    rw [hdecomp]
    refine le_trans (abs_add_le _ _) ?_
    have h2 : |B N * g * (((2 * n + 1 : ℕ) : ℝ) * T - N * s)|
        = B N * (g * |((2 * n + 1 : ℕ) : ℝ) * T - N * s|) := by
      rw [abs_mul, abs_mul, abs_of_pos hBpos, abs_of_nonneg hg0]; ring
    rw [h2, abs_mul, abs_of_nonneg (by positivity)]
    gcongr
    exact Finset.abs_sum_le_sum_abs _ _
  refine le_trans (Finset.sum_le_sum hper) ?_
  rw [Finset.sum_add_distrib, ← Finset.mul_sum]
  have herr' : ∑ n ∈ Finset.range N, whiteheadGaussianProfile N n *
      |((2 * n + 1 : ℕ) : ℝ) * (∑ k ∈ Finset.range (N - n), whiteheadInnerGauss N n k)
        - N * s| ≤ (N : ℝ) ^ 2 / 20 := herr
  have hBerr := mul_le_mul_of_nonneg_left herr' hBpos.le
  -- `s √N = N/√2 ≥ (7/10) N`
  have hsN : (7 / 10 : ℝ) * N ≤ s * Real.sqrt N := by
    have hsq : (s * Real.sqrt N) ^ 2 = (N : ℝ) ^ 2 / 2 := by
      rw [mul_pow, hs, Real.sq_sqrt (by positivity), Real.sq_sqrt hNpos.le]; ring
    have h0 : 0 ≤ s * Real.sqrt N := by positivity
    nlinarith
  have htarget : B N * (N : ℝ) ^ 2 / 8 + B N * ((N : ℝ) ^ 2 / 20)
      ≤ B N * N * s * Real.sqrt N / 4 := by
    have : B N * N * s * Real.sqrt N / 4 = B N * N * (s * Real.sqrt N) / 4 := by ring
    rw [this]
    have hBN : 0 ≤ B N * N := by positivity
    nlinarith [mul_le_mul_of_nonneg_left hsN hBN]
  linarith

end QOU.Knot.FigureEightVolume
