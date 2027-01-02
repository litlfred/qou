import QOU.Core.ExpStep
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.Analysis.SpecialFunctions.Exponential

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# QOU.Transcendental.Bridges.Exponential.Exp — `Real.exp` names the exponential cut

Owner, 2026-12-04 (Carl, card "Build the tiny-Transcendental layout: one ℝ
realisation, named bridges, everything else on cuts"): identifying a Mathlib
function with a located cut is a *naming bridge*, isolated in
`QOU/Transcendental/Bridges/`, one file per function. Within it, `exp` belongs to
the **exponential-period family** (`Bridges/Exponential/`, owner 2026-12-04
20:50Z, "which are fundamentally different, which are related"): a T2 tower with
divided-power (factorial) denominators. Its governing conjecture is Schanuel's;
Lindemann–Weierstrass is the proved case. Neither is used here. Only another bridge or the
root imports this file (the per-theorem audit flags any other import as a
bridge leak).

Human statement: *for every rational `x`, Mathlib's `Real.exp x` is the real
point of the located cut of the partial sums `Σ_{k<n} xᵏ/k!`*:
`Real.exp x = value (expStep x)` (`exp_eq_value`). The tower, its tail rate
`2|x|ⁿ/n!` and the locatedness are algebraic and live in `QOU.Core.ExpStep`;
the real point comes from `QOU.Transcendental.Realisation.CutRealisation`. The
proof here only compares two limits of the same rational sequence (Mathlib's
`exp` power series and `tendsto_realise`).

Consequences for downstream code: a statement about `Real.exp q` at a rational
`q` can be stated on the cut `expStep q` and transported here; it then needs
no analytic library beyond this file.

Archimedean step: T2 exp_eq_value

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Exponential.Exp

open QOU.Core.ExpStep QOU.Core.ArchimedeanStep
open QOU.Transcendental.Realisation.CutRealisation Filter Finset

/-- The divided powers on `ℚ` are the classical ones: `γₖ(x) = xᵏ/k!`. This
is where the factorial is first inverted (the archimedean layer). -/
theorem γ_eq (k : ℕ) (x : ℚ) : γ.dpow k x = x ^ k / k.factorial := by
  rw [DividedPowers.RatAlgebra.dpow_eq_inv_fact_smul _ γ Submodule.mem_top, smul_eq_mul,
    Ring.inverse_eq_inv', div_eq_mul_inv, mul_comm]

/-- **Bridge.** For rational `x`, `Real.exp x` is the value of the exponential
cut `expStep x`. -/
theorem exp_eq_value (x : ℚ) : Real.exp x = value (expStep x) := by
  have hs : HasSum (fun n => (x : ℝ) ^ n / n.factorial) (Real.exp x) := by
    rw [Real.exp_eq_exp_ℝ]
    exact NormedSpace.expSeries_div_hasSum_exp (x : ℝ)
  have h1 := hs.tendsto_sum_nat
  have h2 := tendsto_realise (expStep x)
  have h3 : (fun n => ((expStep x).realStage n : ℝ)) =
      fun n => ∑ k ∈ range n, (x : ℝ) ^ k / k.factorial := by
    funext n
    rw [expStep_realStage]
    push_cast
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [γ_eq]
    push_cast
    rfl
  rw [h3] at h2
  exact tendsto_nhds_unique h1 h2

/-- The partial sums of `Σ xᵏ/k!` approximate `Real.exp x` with the explicit
rational rate: for `n ≥ 2|x|`, `|exp x − Σ_{k<n} xᵏ/k!| ≤ 2|x|ⁿ/n!`. -/
theorem abs_exp_sub_partialSum_le (x : ℚ) {n : ℕ} (hn : 2 * |x| ≤ n) :
    |Real.exp x - ((∑ k ∈ range n, x ^ k / k.factorial : ℚ) : ℝ)|
      ≤ ((2 * |x| ^ n / n.factorial : ℚ) : ℝ) := by
  have h := abs_sub_le_rate (expStep x) n
  have hs : (∑ k ∈ range n, x ^ k / k.factorial : ℚ) = (expStep x).realStage n := by
    rw [expStep_realStage]
    exact Finset.sum_congr rfl fun k _ => (γ_eq k x).symm
  have hr : (2 * |x| ^ n / n.factorial : ℚ) = (expStep x).rate n := by
    show _ = expRate x n
    rw [expRate_of_le x hn, γ_eq, mul_div_assoc]
  rw [exp_eq_value, hs, hr]
  exact h

end QOU.Transcendental.Bridges.Exponential.Exp
