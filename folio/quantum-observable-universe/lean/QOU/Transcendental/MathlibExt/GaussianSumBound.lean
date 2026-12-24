/-
  THE DISCRETE GAUSSIAN SUM IS `O(1/√a)` — the `√N` in Laplace's method.

      ∑_{d < m} e^{−a d²}  ≤  1 + ½√(π/a)        for every `a > 0`, every `m`

  uniformly in `m`.  This is the step that turns a trivial "N terms, each at
  most the largest" bound into `√N` terms' worth, and it is where the `N^{3/2}`
  in `⟨4₁⟩_N ≈ c_σ N^{3/2} e^{N·Vol/2π}` comes from: the exponent `1/2` is
  exactly this lemma's `1/√a` at `a ∝ 1/N`.

  Mathlib has both halves and not the combination:
  `AntitoneOn.sum_le_integral` compares a decreasing sum to its integral, and
  `integral_gaussian_Ioi b : ∫_{(0,∞)} e^{−bx²} = ½√(π/b)` evaluates the
  integral.  The lemma below is the two of them joined, with the `d = 0` term
  (which no integral comparison can see) peeled off by hand.

  The second form, with `d(d−1)` in the exponent, is what a per-step tail bound
  actually produces: summing a linear penalty over `d` steps gives
  `1 + 2 + … + (d−1) = d(d−1)/2`, not `d²`.  It costs one extra unit in the
  constant because `d(d−1) ≥ (d−1)²` fails at `d = 0`.

  -- Ref: [leitner2026] QOU/Knot/KashaevTailBound.lean
-/
import Mathlib.Analysis.SumIntegralComparisons
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# GaussianSumBound

Uniform `O(1 / √a)` sum-integral comparison bound for discrete Gaussians.

Archimedean step: T3 `antitoneOn_exp_neg_mul_sq_Icc`. The remaining 3 statement(s) of this file are one per module in the `GaussianSumBound/` chain; import `QOU.Transcendental.MathlibExt.GaussianSumBound.SumExpNegMulMulPredLe` for all of them.

-/
namespace MathlibExt

open Real MeasureTheory

/-- `x ↦ e^{−a x²}` is antitone on `[0, M]`. -/
theorem antitoneOn_exp_neg_mul_sq_Icc {a M : ℝ} (ha : 0 < a) :
    AntitoneOn (fun x : ℝ => Real.exp (-a * x ^ 2)) (Set.Icc 0 M) := by
  intro x hx y hy hxy
  rw [Set.mem_Icc] at hx hy
  refine Real.exp_le_exp.mpr ?_
  nlinarith [mul_nonneg ha.le (mul_nonneg (sub_nonneg.mpr hxy)
    (by linarith [hx.1, hy.1] : (0 : ℝ) ≤ y + x))]


end MathlibExt
