import QOU.Core.BracketCut
import Mathlib.Analysis.SpecialFunctions.Exponential

/-!
# The archimedean half of `ζ`, primitive T2: a divided-power series value as a located cut

Archimedean step: T2 dpCut_contains_of_hasSum

The algebra of the divided-power tail bracket lives in `QOU.Core.BracketCut` over any ordered
field: partial sums `Σ_{j ≤ N} c_j x^j/j!`, the tail majorant `2C|x|^{N+1}/(N+1)!`, nesting
of the brackets and an explicit modulus of locatedness. This file makes the one archimedean
statement of the T2 primitive (evaluation of an integer-index divided-power series at a real
point): **if the series sums to `v` in `ℝ`, then `v` lies in every bracket.** Together with
`located_dpCut`, the cut pins `v` down with an explicit modulus, so the real number is never
needed as a limit; only the comparison with the completed field `ℝ` uses analysis.

`exp_mem_dpCut` is the instance `c = 1`: `e^x` is the located cut of `Σ x^j/j!`. This is the
step through which `exp` enters `ζ` (the change of variable `u = 1 − e^{−t}` in the Hasse
term) and through which the Gaussian `e^{−πx²}` enters Poisson summation at the real place.

Scope: the cut gives the value with a modulus. A uniqueness theorem in the completed field (the
squeeze that identifies the cut with a real number) is `Located.eq_of_contains`, which needs no
completeness; existence of the real number is the analytic input stated here.

Part of the transcendental strangulation strategy (T1 index continuation, T2 archimedean
evaluation of a divided-power series, T3 geometric/measure step); speculations remark
`rem:rh-adelic-split`.

Sorry-free, axiom-free.
-/

namespace QOU.Transcendental.Zeta.ArchimedeanExpCut

open QOU.Core.LawvereCut QOU.Core.BracketCut
open Filter Topology
open scoped Nat

/-- Over the reals the divided power is `x^j / j!`.  This is the archimedean reading of the
divided power `dpK`; it lives here, behind the cut, because it inverts `j!`. -/
lemma dpK_eq_div (j : ℕ) (x : ℝ) : (dpK ℝ).dpow j x = x ^ j / (j.factorial : ℝ) := by
  have hf : (j.factorial : ℝ) ≠ 0 := by exact_mod_cast j.factorial_ne_zero
  rw [eq_div_iff hf, mul_comm]
  exact dpK_fact j x

/-- **T2: the archimedean value lies in the divided-power cut.** If `Σ c_j x^j / j!` sums to `v`
in `ℝ`, then `v` is contained in the located cut `dpCut` of its partial sums. -/
theorem dpCut_contains_of_hasSum (c : ℕ → ℝ) (C x : ℝ) (hc : ∀ j, |c j| ≤ C) (n₀ : ℕ)
    (hx : 2 * |x| ≤ n₀ + 2) {v : ℝ} (hv : HasSum (fun j => c j * x ^ j / (j ! : ℝ)) v) :
    (dpCut c C x hc n₀ hx).Contains v := by
  have hstep := dp_step hc hx (n₀ := n₀)
  have hlim : Tendsto (fun k => dpPartial c x n₀ k) atTop (𝓝 v) := by
    have h := hv.tendsto_sum_nat
    have hmap : Tendsto (fun k : ℕ => k + n₀ + 1) atTop atTop := by
      apply tendsto_atTop_atTop.2
      intro b; exact ⟨b, fun a ha => by omega⟩
    have e : (fun k => dpPartial c x n₀ k) =
        fun k => ∑ j ∈ Finset.range (k + n₀ + 1), c j * x ^ j / (j ! : ℝ) := by
      funext k
      unfold dpPartial
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [dpK_eq_div]; ring
    rw [e]
    exact h.comp hmap
  unfold dpCut seriesCut
  rw [contains_bracketCut_iff]
  intro n
  have hmem : ∀ᶠ k in atTop, dpPartial c x n₀ k ∈
      Set.Icc (dpPartial c x n₀ n - dpTail C x n₀ n) (dpPartial c x n₀ n + dpTail C x n₀ n) := by
    filter_upwards [eventually_ge_atTop n] with k hk
    have h1 := abs_sub_le_of_step hstep hk
    have h2 := dpTail_nonneg (le_trans (abs_nonneg _) (hc 0)) x n₀ k
    have h3 := abs_le.mp h1
    constructor <;> linarith [h3.1, h3.2]
  exact isClosed_Icc.mem_of_tendsto hlim hmem

/-- **`e^x` as a located cut.** For real `x` and `2|x| ≤ n₀ + 2`, `Real.exp x` lies in the
divided-power cut of `Σ x^j / j!` (coefficients `1`, bound `1`), which is located. -/
theorem exp_mem_dpCut (x : ℝ) (n₀ : ℕ) (hx : 2 * |x| ≤ n₀ + 2) :
    (dpCut (fun _ => (1 : ℝ)) 1 x (fun _ => by simp) n₀ hx).Contains (Real.exp x) ∧
      (dpCut (fun _ => (1 : ℝ)) 1 x (fun _ => by simp) n₀ hx).Located := by
  refine ⟨dpCut_contains_of_hasSum _ _ _ _ _ _ ?_, located_dpCut _ _ _ _ _ _⟩
  have h := NormedSpace.expSeries_div_hasSum_exp ℝ x
  rw [← Real.exp_eq_exp_ℝ] at h
  simpa using h

end QOU.Transcendental.Zeta.ArchimedeanExpCut
