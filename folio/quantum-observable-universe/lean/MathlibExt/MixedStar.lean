import MathlibExt.StarGramSchmidt
import Mathlib.Algebra.Star.Prod
import Mathlib.Analysis.Complex.Basic

/-!
# The star ring `ℝ^α × ℂ^β`

The ring `P = (α → ℝ) × (β → ℂ)`, with complex conjugation on the complex factors, is the
mixed space `K ⊗ ℝ` of a number field when `α` and `β` are its real and complex places. Two facts
make the Gram–Schmidt process of `StarDot` behave over `P` as over a field:

* `dot_self_eq_zero`: the form is definite, `⟪y, y⟫ = 0` only for `y = 0`, since at every factor
  it is a sum of squares of absolute values;
* `exists_mul_eq_zero`: an element that is not a unit is a zero divisor, killed by the nonzero
  idempotent `1 - e e⁻¹`, which is `1` exactly at the factors where `e` vanishes.
-/

namespace StarDot

variable {α β n : Type*} [Fintype n]

/-- `e e⁻¹ e = e` in `ℝ^α × ℂ^β`, factor by factor. -/
theorem mixed_mul_inv_mul (e : (α → ℝ) × (β → ℂ)) : e * e⁻¹ * e = e := by
  ext a
  · exact mul_inv_mul_cancel (e.1 a)
  · exact mul_inv_mul_cancel (e.2 a)

/-- A non-unit of `ℝ^α × ℂ^β` is a zero divisor. -/
theorem exists_mul_eq_zero {e : (α → ℝ) × (β → ℂ)} (h : ¬IsUnit e) :
    ∃ f : (α → ℝ) × (β → ℂ), f ≠ 0 ∧ f * e = 0 := by
  refine ⟨1 - e * e⁻¹, fun h0 => h (IsUnit.of_mul_eq_one (a := e) e⁻¹ (sub_eq_zero.mp h0).symm), ?_⟩
  rw [sub_mul, one_mul, mixed_mul_inv_mul, sub_self]

/-- The form `⟪y, y⟫` on `n → ℝ^α × ℂ^β` vanishes only at `0`. -/
theorem dot_self_eq_zero {y : n → (α → ℝ) × (β → ℂ)} (h : dot y y = 0) : y = 0 := by
  have h1 (a : α) : ∑ i, (y i).1 a * (y i).1 a = 0 := by
    have := congrArg (fun e => e.1 a) h
    simpa [dot, Prod.fst_sum, Finset.sum_apply, Prod.fst_mul, Pi.mul_apply, Prod.fst_star,
      Pi.star_apply, star_trivial] using this
  have h2 (b : β) : ∑ i, Complex.normSq ((y i).2 b) = 0 := by
    have := congrArg (fun e => (e.2 b).re) h
    simpa [dot, Prod.snd_sum, Finset.sum_apply, Prod.snd_mul, Pi.mul_apply, Prod.snd_star,
      Pi.star_apply, Complex.re_sum, Complex.star_def, Complex.mul_re, Complex.normSq_apply]
      using this
  funext i
  ext a
  · have := (Finset.sum_eq_zero_iff_of_nonneg fun j _ => mul_self_nonneg ((y j).1 a)).mp (h1 a) i
      (Finset.mem_univ i)
    exact mul_self_eq_zero.mp this
  · have := (Finset.sum_eq_zero_iff_of_nonneg fun j _ => Complex.normSq_nonneg ((y j).2 a)).mp
      (h2 a) i (Finset.mem_univ i)
    exact Complex.normSq_eq_zero.mp this

end StarDot
