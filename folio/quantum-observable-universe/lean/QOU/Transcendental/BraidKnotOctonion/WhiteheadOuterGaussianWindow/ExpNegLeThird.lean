import QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow.WhiteheadGaussianProfileEq

/-!
# `WhiteheadOuterGaussianWindow`, step 10 of 17: `exp_neg_le_third`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadOuterGaussianWindow.lean`.

Archimedean step: T3 exp_neg_le_third
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.MathlibExt _root_.MathlibExt

/-- **Primary carrier (§3b-tax): vdV Lemma 2a/2b (signed form), summed in `L¹`.**
    The positive two-dimensional terms `S_{n,k}` are, in the `(2n+1)`-weighted
    `L¹` norm over the grid, within `B_N N²/8` of the signed Gaussian
    `B_N exp(−(π/N)(x² + 2xy + 2y²))` (total model mass `≈ B_N N²`).  Numerically
    (`mpmath`, `B_N := ΣS/ΣE`) the ratio `Σ(2n+1)Σ_k|S − B E| / (B N²)` is
    `0.346, 0.246, 0.171, 0.120` at `N = 20, 40, 80, 160` (decaying like
    `N^{-1/2}`); the truth is `o(1)`, so the fixed tolerance `1/8` holds
    eventually.  No instance is provided. -/
class WhiteheadInnerGaussianModel : Prop where
  model : ∃ B : ℕ → ℝ, ∀ᶠ N in Filter.atTop, 0 < B N ∧
    ∑ n ∈ Finset.range N, ((2 * n + 1 : ℕ) : ℝ) *
        ∑ k ∈ Finset.range (N - n), |whiteheadTerm N n k - B N * whitehead2DGauss N n k|
      ≤ B N * (N : ℝ) ^ 2 / 8

theorem exp_neg_le_third {x : ℝ} (hx : 3 / 2 ≤ x) : Real.exp (-x) ≤ 1 / 3 := by
  have h1 := Real.add_one_le_exp (x / 2)
  have h2 : Real.exp x = Real.exp (x / 2) ^ 2 := by
    rw [sq, ← Real.exp_add]; congr 1; ring
  have h3 : 3 ≤ Real.exp x := by rw [h2]; nlinarith
  rw [Real.exp_neg, inv_eq_one_div, div_le_div_iff₀ (Real.exp_pos x) (by norm_num)]
  linarith

end QOU.Knot.FigureEightVolume
