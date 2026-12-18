import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Ring

/-!
# First-order truncation of the backward Jackson quotient (bean `qou-u8n4`)

Route A of bean `qou-0nqs` (ν_q = ℏ_q/2, kept open by the owner). On the monomial
`x^n` the backward Jackson quotient is
`(x^n − (x/q)^n)/(x − x/q) = (∑_{k<n} (1 − ℏ_q)^k) · x^{n−1}`, with `ℏ_q = 1 − q⁻¹`.
This file proves, over any commutative ring, that the scalar factor is
`n − C(n,2)·ℏ_q + ℏ_q²·r`. Since `C(n,2) x^{n−1} = ½ x · (x^n)''`, this is the
operator statement `D⁻ = ∂ − ½ ℏ_q x ∂² + O(ℏ_q²)` on polynomials. It is stated
with `C(n,2)` so that no `2⁻¹` is needed in the ring.

Scope: this is the modified-equation coefficient of a backward Jackson
discretisation. It does **not** derive the paper's `ν_q`. The induced viscosity
is `½ ℏ_q · w · (1 − C)` with `w` the log-chart speed, which depends on the state
(`computations/qns_jackson_modified_equation_probe.py`, E3). The corpus
connection `def:categorical-q-connection` is not a difference quotient.
-/

namespace QOU.FluidDynamics.JacksonTruncation

open Finset

variable {R : Type*} [CommRing R]

/-- `(1 − h)^k = 1 − k h + h² r` for some `r`. -/
theorem one_sub_pow_first_order (h : R) (k : ℕ) :
    ∃ r : R, (1 - h) ^ k = 1 - (k : R) * h + h ^ 2 * r := by
  induction k with
  | zero => exact ⟨0, by simp⟩
  | succ k ih =>
    obtain ⟨r, hr⟩ := ih
    refine ⟨(k : R) + r - h * r, ?_⟩
    rw [pow_succ, hr]
    push_cast
    ring

/-- **Backward Jackson monomial truncation.**
`∑_{k<n} (1 − h)^k = n − C(n,2) h + h² r` for some `r`. -/
theorem backward_jackson_monomial_truncation (h : R) (n : ℕ) :
    ∃ r : R, ∑ k ∈ range n, (1 - h) ^ k
      = (n : R) - (n.choose 2 : R) * h + h ^ 2 * r := by
  induction n with
  | zero => exact ⟨0, by simp⟩
  | succ n ih =>
    obtain ⟨r, hr⟩ := ih
    obtain ⟨s, hs⟩ := one_sub_pow_first_order h n
    refine ⟨r + s, ?_⟩
    rw [sum_range_succ, hr, hs, Nat.choose_succ_succ', Nat.choose_one_right]
    push_cast
    ring

/-- The forward Jackson factor `[n]_q = ∑_{k<n} (1 + ε)^k = n + C(n,2) ε + ε² r`
(the corpus convention `[n]_q = (q^n − 1)/(q − 1)`, `ε = q − 1`). Its first-order
coefficient has the opposite sign: on its own it is anti-diffusive for a positive
log-chart speed. -/
theorem forward_jackson_monomial_truncation (ε : R) (n : ℕ) :
    ∃ r : R, ∑ k ∈ range n, (1 + ε) ^ k
      = (n : R) + (n.choose 2 : R) * ε + ε ^ 2 * r := by
  obtain ⟨r, hr⟩ := backward_jackson_monomial_truncation (-ε) n
  refine ⟨r, ?_⟩
  simpa [sub_neg_eq_add, neg_sq] using hr

end QOU.FluidDynamics.JacksonTruncation
