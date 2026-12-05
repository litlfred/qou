import Mathlib.Tactic
import QOU.Core.collatz_three_forms

/-!
# The three faces of the `q`-Collatz conjecture (Tier C, C12): the archimedean step

The algebraic part of this module lives in `QOU.Core.collatz_three_forms` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `one_lt_contactThreshold` (kept with it, because their statements or proofs are analytic or use it: `contactThreshold`, `contactThreshold_lt_two`, `contactThreshold_mem_Ioo`, `expected_halvings_eq_two`, `classical_limit_is_critical`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 one_lt_contactThreshold
-/

namespace QOU.AppendixSurreals.CollatzThreeForms

/-- The real contact threshold `v* = log [3]_q / log [2]_q`. -/
noncomputable def contactThreshold (q : ℝ) : ℝ :=
  Real.log (q ^ 2 + q + 1) / Real.log (q + 1)

/-- **`1 < v*` — the half `QOU.Substrate.contact_threshold_lt_two` claims in its
    docstring and does not prove.** Without it, `v = 1` is not ruled out and the
    remark's *"the integer threshold is exactly 2"* has no support. -/
theorem one_lt_contactThreshold (q : ℝ) (hq : 0 < q) : 1 < contactThreshold q := by
  have h2pos : (0 : ℝ) < q + 1 := by linarith
  have h2gt1 : (1 : ℝ) < q + 1 := by linarith
  have hlog2 : 0 < Real.log (q + 1) := Real.log_pos h2gt1
  have hlt : Real.log (q + 1) < Real.log (q ^ 2 + q + 1) :=
    Real.log_lt_log h2pos (qi2_lt_qi3 q hq)
  rw [contactThreshold, lt_div_iff₀ hlog2, one_mul]
  exact hlt

/-- `v* < 2`, restated self-containedly (the archimedean
    `QOU.Substrate.contact_threshold_lt_two` proves the same over `qInt`). -/
theorem contactThreshold_lt_two (q : ℝ) (hq : 0 < q) : contactThreshold q < 2 := by
  have h2pos : (0 : ℝ) < q + 1 := by linarith
  have h2gt1 : (1 : ℝ) < q + 1 := by linarith
  have h3pos : (0 : ℝ) < q ^ 2 + q + 1 := by nlinarith
  have hlog2 : 0 < Real.log (q + 1) := Real.log_pos h2gt1
  rw [contactThreshold, div_lt_iff₀ hlog2]
  have hcast : (2 : ℝ) * Real.log (q + 1) = Real.log ((q + 1) ^ 2) := by
    rw [Real.log_pow]; push_cast; ring
  rw [hcast]
  exact Real.log_lt_log h3pos (qi3_lt_qi2_sq q hq)

/-- **The contact threshold lies strictly between one and two halvings.** This is
    the two-sided statement `QOU.Substrate.contact_threshold_lt_two` announces;
    its lower half is new here. Being strictly above `1` and strictly below `2`,
    the least sufficient *integer* number of halvings is exactly `2`. -/
theorem contactThreshold_mem_Ioo (q : ℝ) (hq : 0 < q) :
    1 < contactThreshold q ∧ contactThreshold q < 2 :=
  ⟨one_lt_contactThreshold q hq, contactThreshold_lt_two q hq⟩

variable {R : Type*} [CommRing R]

/-- **`E[v₂(3n+1)] = ∑_{k} k·2^{-k} = 2`** — the remark's displayed identity,
    exactly. (The `n = 0` term contributes `0`, so summing over all of `ℕ` agrees
    with the remark's sum from `k = 1`.) -/
theorem expected_halvings_eq_two :
    ∑' n : ℕ, (n : ℝ) * (1 / 2 : ℝ) ^ n = 2 := by
  have hnorm : ‖(1 / 2 : ℝ)‖ < 1 := by
    rw [Real.norm_eq_abs]; rw [abs_of_nonneg] <;> norm_num
  rw [tsum_coe_mul_geometric_of_norm_lt_one hnorm]
  norm_num

/-- **The classical case has no margin.** The expected number of halvings per
    tripling at `q = 1` equals the integer threshold `2` established in
    `integer_threshold_eq_two` — the remark's *"There is no margin."*

    Stated as a conjunction of two facts about two different kinds of object (an
    expectation and a sufficiency threshold), deliberately **not** as an
    equivalence between them: they are numerically equal, which is what "critical"
    means here, and nothing stronger is asserted. -/
theorem classical_limit_is_critical :
    (∑' n : ℕ, (n : ℝ) * (1 / 2 : ℝ) ^ n = 2) ∧
    (∀ q : ℝ, 0 < q → ∀ v : ℕ, q ^ 2 + q + 1 < (q + 1) ^ v → 2 ≤ v) :=
  ⟨expected_halvings_eq_two, fun q hq => (integer_threshold_eq_two q hq).2.2⟩

variable {H S : Type*} [One S]

end QOU.AppendixSurreals.CollatzThreeForms
