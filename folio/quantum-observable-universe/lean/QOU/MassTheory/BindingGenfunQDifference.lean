import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.BigOperators.NatAntidiagonal
import Mathlib.Tactic.LinearCombination

/-!
# A `q`-difference equation for a generating function gives a `q`-recurrence

`prop:binding-genfun-qdifference`, item 1, for a polynomial kernel. Let
`G(x) = ∑ B_n xⁿ` and `R(x) = ∑_j r_j x^j` be formal power series over a commutative ring. Then
`G(q x) = R(x)·G(x)` holds exactly when, for every `n`,

    (qⁿ − r₀)·B_n = ∑_{j=1}^{n} r_j·B_{n−j},

so every term is fixed by `R` and the earlier terms, and the coefficients depend on `n`
through `qⁿ`. When `R` is a polynomial of degree `d`, only `j ≤ d` contribute.
-/

namespace QOU.Mass.BindingGenfun

open PowerSeries

variable {K : Type*} [CommRing K]

/-- **`G(qx) = R·G` iff the coefficient recurrence.** -/
theorem qdifference_iff_recurrence (q : K) (r B : ℕ → K) :
    rescale q (mk B) = mk r * mk B ↔
      ∀ n, (q ^ n - r 0) * B n = ∑ j ∈ Finset.range n, r (n - j) * B j := by
  have key : ∀ n, coeff n (mk r * mk B) = r 0 * B n + ∑ j ∈ Finset.range n, r (n - j) * B j := by
    intro n
    rw [coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i k => coeff i (mk r) * coeff k (mk B)),
      Finset.sum_range_succ']
    simp only [coeff_mk, Nat.sub_zero]
    rw [add_comm]
    congr 1
    rw [← Finset.sum_range_reflect]
    refine Finset.sum_congr rfl fun j hj => ?_
    have hj' := Finset.mem_range.mp hj
    congr 2 <;> omega
  constructor
  · intro h n
    have := congrArg (coeff n) h
    rw [coeff_rescale, coeff_mk, key] at this
    linear_combination this
  · intro h
    ext n
    rw [coeff_rescale, coeff_mk, key]
    linear_combination h n

end QOU.Mass.BindingGenfun
