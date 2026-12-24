import QOU.Transcendental.MathlibExt.HadamardFactorization
import QOU.Transcendental.MathlibExt.HadamardFactorization.HadamardFactorization
import QOU.Transcendental.QCalculus.HadamardApplicability

/-!
# Growth of the Weierstrass canonical product (Borel's theorem)

For a sequence `a : ℕ → ℂ` of nonzero points and an integer genus `p`, the
canonical product is `P(z) = ∏' n, Eₚ(z / aₙ)`, with `Eₚ` the Weierstrass primary
factor `HadamardFactorization.weierstrassFactor`.

## Proved here (sorry-free, no new axioms)

* **(A) factor estimates.**
  - `norm_weierstrassFactor_le_exp_of_norm_le_one`: `‖w‖ ≤ 1 → ‖Eₚ(w)‖ ≤ exp ‖w‖^{p+1}`.
  - `norm_weierstrassFactor_le`: `‖Eₚ(w)‖ ≤ (1 + ‖w‖) · exp(Sₚ(‖w‖))` for every `w`,
    where `Sₚ(t) = ∑_{k=1}^{p} t^k/k`.
  - `expSumR_le_of_one_le`: `1 ≤ t → Sₚ(t) ≤ p · t^p`.
  - `norm_weierstrassFactor_le_exp_rpow`: the unified bound used by Borel's theorem,
    for every real `σ` with `0 < σ` and `p ≤ σ ≤ p + 1` and every `w`,
    `‖Eₚ(w)‖ ≤ exp (K · ‖w‖^σ)` with the explicit constant
    `K = growthConst p σ = 2^σ/σ + p + 1`.
* **(B) the canonical product is entire.**
  `differentiable_canonicalProduct` (hypothesis `∑ ‖aₙ‖^{-σ} < ∞` for some
  `0 < σ ≤ p + 1`) and `differentiable_canonicalProduct_of_summable_inv_pow` (the
  repository's form `∑ 1/‖aₙ‖^{p+1} < ∞`). The finitely many `n` with `‖aₙ‖`
  small are not removed: the domination is only required eventually.
* **(C) Borel's order bound.** `norm_canonicalProduct_le`: for `0 < σ`,
  `p ≤ σ ≤ p + 1` and `∑ ‖aₙ‖^{-σ} < ∞`, for every `z`,
  `‖P(z)‖ ≤ exp (K · (∑' n, ‖aₙ‖^{-σ}) · ‖z‖^σ)`; hence
  `isEntireOfOrderLE_canonicalProduct : IsEntireOfOrderLE P σ`.
  The bound holds for all `z`, not only `‖z‖ ≥ 1`, and `σ = p` is allowed
  (the classical statement takes `p < σ`).

## Not proved here

* No lower bound on `‖P(z)‖` (the minimum-modulus estimates off the zeros, needed
  for the converse direction of Hadamard's theorem).
* Nothing about the zeros of `P` beyond what the factors give; in particular it is
  not shown here that `P` vanishes exactly on `{aₙ}` with the right multiplicities.
* The sharp constant: `K` is explicit but not optimal.
* Hadamard's factorization theorem itself (`hadamard_factorization` remains the
  class-conditional statement in `HadamardFactorization`).

The remaining 13 archimedean statement(s) of this file are one per module in the `CanonicalProductGrowth/` chain (one archimedean step per module, per the precedent of #16146); import `QOU.Transcendental.QCalculus.CanonicalProductGrowth.IsEntireOfOrderLECanonicalProduct` for all of them.
-/

namespace QOU.Mathlib.CanonicalProductGrowth

open HadamardFactorization
open WeierstrassFactorEstimate (expSumR re_expSum_le)

/-! ## (A) Estimates for one primary factor -/

/-- For `‖w‖ ≤ 1`, `‖Eₚ(w)‖ ≤ exp (‖w‖^{p+1})`. -/
theorem norm_weierstrassFactor_le_exp_of_norm_le_one (p : ℕ) {w : ℂ} (hw : ‖w‖ ≤ 1) :
    ‖weierstrassFactor p w‖ ≤ Real.exp (‖w‖ ^ (p + 1)) := by
  have h1 := norm_one_sub_weierstrassFactor_le p hw
  have h2 : ‖weierstrassFactor p w‖ ≤ 1 + ‖1 - weierstrassFactor p w‖ := by
    have : weierstrassFactor p w = 1 - (1 - weierstrassFactor p w) := by ring
    calc ‖weierstrassFactor p w‖ = ‖1 - (1 - weierstrassFactor p w)‖ := by rw [← this]
      _ ≤ ‖(1 : ℂ)‖ + ‖1 - weierstrassFactor p w‖ := norm_sub_le _ _
      _ = 1 + ‖1 - weierstrassFactor p w‖ := by simp
  have h3 := Real.add_one_le_exp (‖w‖ ^ (p + 1))
  linarith

/-- For `t ≥ 1`, `Sₚ(t) ≤ p · t^p`. -/
theorem expSumR_le_of_one_le (p : ℕ) {t : ℝ} (ht : 1 ≤ t) :
    expSumR p t ≤ p * t ^ p := by
  unfold expSumR
  have hterm : ∀ k ∈ Finset.range p, t ^ (k + 1) / ((k : ℝ) + 1) ≤ t ^ p := by
    intro k hk
    have hk' : k + 1 ≤ p := Finset.mem_range.mp hk
    have hk1 : (1 : ℝ) ≤ (k : ℝ) + 1 := by
      have : (0 : ℝ) ≤ k := Nat.cast_nonneg k
      linarith
    have ht0 : (0 : ℝ) ≤ t ^ (k + 1) := by positivity
    calc t ^ (k + 1) / ((k : ℝ) + 1) ≤ t ^ (k + 1) := div_le_self ht0 hk1
      _ ≤ t ^ p := pow_le_pow_right₀ ht hk'
  calc ∑ k ∈ Finset.range p, t ^ (k + 1) / ((k : ℝ) + 1)
      ≤ ∑ _k ∈ Finset.range p, t ^ p := Finset.sum_le_sum hterm
    _ = p * t ^ p := by simp

/-- The explicit constant `K = 2^σ/σ + p + 1` of the unified factor bound. -/
noncomputable def growthConst (p : ℕ) (σ : ℝ) : ℝ :=
  (2 : ℝ) ^ σ / σ + p + 1

-- Ref: [leitner2026] standard: Conway, Functions of One Complex Variable I, XI §2 (Borel's theorem on the canonical product); Titchmarsh, The Theory of Functions, §8.21

end QOU.Mathlib.CanonicalProductGrowth
