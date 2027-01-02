import QOU.Transcendental.Nuclear.WindingGFTransform.AOmegaEqTsum
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Field
import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal.ExistsCsVanishing

/-!
# `WindingGFTransform`, step 5 of 8: `summable_sq_dominated_nat`

Split from `QOU.Transcendental.Nuclear.WindingGFTransform` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 summable_sq_dominated_nat
-/

namespace QOU.QBeta.WindingGFTransform
open Complex

/-! ## Entirety of square-dominated winding families

The qou-3bp8 decay finding: the leading q̃-power of `I(0,e)` grows
quadratically (`lead(e) = T(⌈e/2⌉) ≈ e²/8`), which forces the substrate
values to decay SUPER-exponentially in `e` once past the pre-asymptotic
hump (measured onset ≈ e ≈ 30–40: `I(0,28) ~ 0.09`, `I(0,40) ~ 2·10⁻⁵`).
The #4433 "radius of convergence exactly 1" diagnostic sampled only
`e ≤ 28` — the pre-asymptotic plateau. Consequence, PROVED here: a
two-sided family dominated by `A·ρ^{e²}` is absolutely summable against
`w^e` for EVERY `w ≠ 0` — the winding generating function is entire on
`ℂ*`, no analytic continuation is needed, and the `gf_three_term`
hypotheses are dischargeable at every point (capstone below). The decay
bound itself enters as a hypothesis (computational/literature input);
the entirety consequence and the discharge are machine-checked. -/

/-- A square-dominated ℕ-sequence `A·ρ^{n²}·R^n` is summable for any
`R` (the `ρ^{n²}` factor beats every geometric growth): elementary
tail-comparison with `(1/2)^n` beyond `N` with `ρ^N·R < 1/2`. -/
theorem summable_sq_dominated_nat {A ρ R : ℝ} (hA : 0 ≤ A)
    (hρ0 : 0 < ρ) (hρ1 : ρ < 1) (hR : 1 ≤ R) :
    Summable (fun n : ℕ => A * ρ ^ (n ^ 2) * R ^ n) := by
  obtain ⟨N, hN⟩ : ∃ N : ℕ, ρ ^ N * R < 1 / 2 := by
    obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one
      (show (0 : ℝ) < 1 / (2 * R) by positivity) hρ1
    refine ⟨N, ?_⟩
    have hR0 : (0 : ℝ) < R := lt_of_lt_of_le one_pos hR
    calc ρ ^ N * R < 1 / (2 * R) * R := by
          exact mul_lt_mul_of_pos_right hN hR0
    _ = 1 / 2 := by field_simp
  rw [← summable_nat_add_iff N]
  refine Summable.of_nonneg_of_le (fun n => by positivity) (fun n => ?_)
    (((summable_geometric_of_lt_one (by norm_num) (by norm_num :
        (1 : ℝ) / 2 < 1)).mul_left A))
  have h1 : ρ ^ ((n + N) ^ 2) ≤ (ρ ^ N) ^ (n + N) := by
    rw [← pow_mul]
    exact pow_le_pow_of_le_one hρ0.le hρ1.le (by nlinarith)
  have h2 : A * ρ ^ ((n + N) ^ 2) * R ^ (n + N)
      ≤ A * ((ρ ^ N) ^ (n + N) * R ^ (n + N)) := by
    have := mul_le_mul_of_nonneg_right h1
      (pow_nonneg (le_trans zero_le_one hR) (n + N))
    nlinarith [pow_nonneg hρ0.le ((n + N) ^ 2),
      pow_nonneg (le_trans zero_le_one hR) (n + N)]
  refine le_trans h2 ?_
  rw [← mul_pow]
  have h3 : (ρ ^ N * R) ^ (n + N) ≤ (1 / 2) ^ (n + N) :=
    pow_le_pow_left₀ (by positivity) hN.le _
  have h4 : ((1 : ℝ) / 2) ^ (n + N) ≤ (1 / 2) ^ n :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_add_right n N)
  have hA' : 0 ≤ A := hA
  nlinarith [pow_nonneg (show (0:ℝ) ≤ ρ ^ N * R by positivity) (n + N)]
end QOU.QBeta.WindingGFTransform
