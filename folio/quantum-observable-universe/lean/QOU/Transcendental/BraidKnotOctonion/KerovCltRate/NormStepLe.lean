/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.KerovCltRate.CharPlancherelSucc
import QOU.Transcendental.BraidKnotOctonion.KerovCltRate.NormTermLe

/-!
# The characteristic function of the content sum: one step

Archimedean step: T3 `norm_step_le`

`Φ_n(s) = (1/n!) Σ_{μ ⊢ n} d_μ² e^{i s C(μ)}`, with `C(μ)` the sum of the contents, is the
characteristic function of the content sum under the Plancherel measure. One step of the growth
process multiplies it by `1 − s² q/2`, up to an error from the moments of order two and four:

`|Φ_{q+1}(s) − (1 − s² q/2) Φ_q(s)| ≤ (ε s² q + 24 q² s⁴/ε)/12` for every `ε > 0`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.PlancherelContentMoments

open Finset QOU.Mathlib QOU.BraidKnot.SpechtClassification
open QOU.BraidKnot.JucysMurphy (cellContent)

/-- **One step of the characteristic function.** -/
theorem norm_step_le (q : ℕ) (s : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ‖charPlancherel (q + 1) s - ((1 - s ^ 2 * q / 2 : ℝ) : ℂ) * charPlancherel q s‖ ≤
      (ε * s ^ 2 * q + 24 * q ^ 2 * s ^ 4 / ε) / 12 := by
  have hf : (0 : ℝ) < (q + 1).factorial := by positivity
  have h4 : (∑ μ : PartitionIndex q, (dimS μ.1 : ℝ) *
      ∑ c : {c : ℕ × ℕ // IsAddableCell μ.1 c}, (dimS (addCell μ.1 c.1 c.2) : ℝ) *
        (cellContent c.1 : ℝ) ^ 4) ≤ 24 * q ^ 2 * (q + 1).factorial := by
    exact_mod_cast sum_dim_content_four q
  have h5 : (∑ μ : PartitionIndex q, (dimS μ.1 : ℝ) ^ 2) = q.factorial := by
    exact_mod_cast sum_dim_sq q
  rw [charPlancherel_succ, norm_mul, norm_inv, Complex.norm_natCast, inv_mul_le_iff₀ hf]
  refine ((norm_sum_le _ _).trans (sum_le_sum fun μ _ => norm_term_le q s hε μ)).trans ?_
  rw [sum_add_distrib, ← mul_sum, ← mul_sum, h5]
  have h6 : 0 ≤ s ^ 4 / ε / 12 := by positivity
  refine (add_le_add_right (mul_le_mul_of_nonneg_left h4 h6) _).trans (le_of_eq ?_)
  rw [Nat.factorial_succ]; push_cast; ring

end QOU.BraidKnot.PlancherelContentMoments
