import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Eval.Degree

/-!
# Weighted power sums determine the weights
-/

set_option autoImplicit false

namespace MathlibExt.PowerSumInjective

open Finset Polynomial

/-- If all the sums `∑ cᵢ wᵢ ^ k` vanish and the differences of the `wᵢ` can be cancelled, all the weights `cᵢ` vanish. -/
theorem eq_zero_of_sum_pow {R ι : Type*} [CommRing R] [Fintype ι] [DecidableEq ι] {c w : ι → R} (hw : ∀ i j, i ≠ j → IsLeftRegular (w i - w j))
    (h : ∀ k : ℕ, ∑ i, c i * w i ^ k = 0) (i : ι) : c i = 0 := by
  have hP : ∀ P : R[X], ∑ i, c i * P.eval (w i) = 0 := fun P => by
    simp only [eval_eq_sum_range, mul_sum]
    rw [sum_comm]
    refine sum_eq_zero fun k _ => ?_
    rw [← mul_zero (P.coeff k), ← h k, mul_sum]
    exact sum_congr rfl fun i _ => by ring
  have h1 := hP (∏ j ∈ univ.erase i, (X - C (w j)))
  rw [sum_eq_single_of_mem i (mem_univ i)] at h1
  · rw [eval_prod] at h1
    simp only [eval_sub, eval_X, eval_C] at h1
    have reg : ∀ s : Finset ι, (∀ j ∈ s, IsLeftRegular (w i - w j)) → IsLeftRegular (∏ j ∈ s, (w i - w j)) := fun s => by
      induction s using Finset.induction_on with
      | empty => intro _; rw [prod_empty]; exact isRegular_one.left
      | insert a s ha ih =>
        intro hs
        rw [prod_insert ha]
        exact (hs a (mem_insert_self _ _)).mul (ih fun j hj => hs j (mem_insert_of_mem hj))
    refine reg (univ.erase i) (fun j hj => hw i j (ne_of_mem_erase hj).symm) ?_
    show _ * c i = _ * 0
    rw [mul_zero, mul_comm, h1]
  · intro j _ hj
    rw [eval_prod, prod_eq_zero (mem_erase.2 ⟨hj, mem_univ j⟩) (by simp), mul_zero]

end MathlibExt.PowerSumInjective
