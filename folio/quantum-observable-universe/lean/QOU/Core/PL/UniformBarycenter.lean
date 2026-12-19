import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Algebra.Rat
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# QOU.Core.PL.UniformBarycenter — the uniform barycentric weight on a vertex set

For a finite vertex set `S` the uniform weight puts `1 / |S|` on every vertex of `S` and `0`
elsewhere. Over any ordered `ℚ`-algebra it is a nonnegative function, positive exactly on `S`,
summing to `1` when `S` is nonempty. No field and no `ℝ` is used: the inverse of the cardinality
is `algebraMap ℚ K (1 / |S|)`. This is the algebraic content of `unif` in
`QOU.Transcendental.BraidKnotOctonion.CechPLComplex`, whose statements over `ℝ` are the
`K = ℝ` instance. No `sorry`, no axiom, no empirical input.

Archimedean step: none.
-/

namespace QOU.Core.PL

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [Algebra ℚ K]
variable {V : Type*} [Fintype V] [DecidableEq V]

/-- `1 / |S|` in a `ℚ`-algebra, without a field. -/
def cardInv (S : Finset V) : K := algebraMap ℚ K (1 / (S.card : ℚ))

lemma mul_cardInv {S : Finset V} (hS : S.Nonempty) : (S.card : K) * cardInv S = 1 := by
  have h : (S.card : ℚ) * (1 / (S.card : ℚ)) = 1 :=
    mul_one_div_cancel (by exact_mod_cast hS.card_pos.ne')
  have := congrArg (algebraMap ℚ K) h
  simpa [cardInv, map_mul, map_natCast] using this

lemma cardInv_pos {S : Finset V} (hS : S.Nonempty) : 0 < (cardInv S : K) := by
  by_contra h
  push_neg at h
  have hc : (0 : K) < (S.card : K) := by exact_mod_cast hS.card_pos
  have := mul_nonpos_of_nonneg_of_nonpos hc.le h
  rw [mul_cardInv hS] at this
  linarith

/-- The uniform weight on `S`. -/
def unifW (S : Finset V) : V → K := fun v => if v ∈ S then cardInv S else 0

lemma unifW_sum {S : Finset V} (hS : S.Nonempty) : ∑ v, (unifW S v : K) = 1 := by
  unfold unifW
  rw [Finset.sum_ite_mem, Finset.univ_inter, Finset.sum_const, nsmul_eq_mul]
  exact mul_cardInv hS

lemma unifW_pos {S : Finset V} {v : V} (hv : v ∈ S) : 0 < (unifW S v : K) := by
  simp [unifW, hv, cardInv_pos ⟨v, hv⟩]

lemma unifW_nonneg (S : Finset V) (v : V) : 0 ≤ (unifW S v : K) := by
  unfold unifW
  split_ifs with h
  · exact (cardInv_pos ⟨v, h⟩).le
  · exact le_rfl

lemma unifW_pos_mem {S : Finset V} {v : V} (h : 0 < (unifW S v : K)) : v ∈ S := by
  by_contra hv; simp [unifW, hv] at h

lemma unifW_le_one {S : Finset V} (hS : S.Nonempty) (v : V) : (unifW S v : K) ≤ 1 := by
  rw [← unifW_sum (K := K) hS]
  exact Finset.single_le_sum (f := fun w => (unifW S w : K)) (fun w _ => unifW_nonneg S w)
    (Finset.mem_univ v)

end QOU.Core.PL
