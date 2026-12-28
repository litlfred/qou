import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.RingTheory.Algebraic.Basic

/-!
# Linearly independent families with a member in the base ring

Let `A` be an algebra over a nontrivial commutative ring `R`. A family in `A` that is linearly independent over `R`
can have one member in the image of `R`, and no more.

* `LinearIndependent.not_two_algebraMap`: it has at most one member in the image of `R`.
* `Transcendental.linearIndependent_one_self_sq`: `1`, `t`, `t²` are linearly independent if `t` is transcendental. So a
  linearly independent family can have a member in the image of `R`.
* `LinearIndependent.not_algebraMap_of_one`: if `1` and the `v i` together are linearly independent, then no `v i` is in
  the image of `R`.

For `R = ℚ` and `A = ℝ`: linear independence over `ℚ` does not imply that each number is irrational. It only
excludes two rational numbers. Linear independence together with `1` does imply irrationality.
-/

variable {R A : Type*} [CommRing R] [Nontrivial R] [Ring A] [Algebra R A]

/-- **A linearly independent family has at most one member in the image of the base ring.** -/
theorem LinearIndependent.not_two_algebraMap {ι : Type*} {v : ι → A} (h : LinearIndependent R v) {i j : ι}
    (hij : i ≠ j) {r s : R} (hi : v i = algebraMap R A r) (hj : v j = algebraMap R A s) : False := by
  have hf : Function.Injective ![i, j] := fun a b hab => by
    fin_cases a <;> fin_cases b <;> first | rfl | exact (hij hab).elim | exact (hij hab.symm).elim
  have h₂ := Fintype.linearIndependent_iff.1 (h.comp ![i, j] hf) ![s, -r] (by
    rw [Fin.sum_univ_two]
    change s • v i + (-r) • v j = 0
    rw [hi, hj, Algebra.smul_def, Algebra.smul_def, ← map_mul, ← map_mul, ← map_add, neg_mul, mul_comm r s, add_neg_cancel,
      map_zero]) 0
  exact h.ne_zero j (by rw [hj, show s = 0 from h₂, map_zero])

omit [Nontrivial R] in
/-- **`1`, `t` and `t²` are linearly independent** if `t` is transcendental. -/
theorem Transcendental.linearIndependent_one_self_sq {t : A} (ht : Transcendental R t) :
    LinearIndependent R ![1, t, t ^ 2] := by
  refine Fintype.linearIndependent_iff.2 fun g hg => ?_
  have hp : Polynomial.C (g 0) + Polynomial.C (g 1) * Polynomial.X + Polynomial.C (g 2) * Polynomial.X ^ 2 = 0 := by
    by_contra hp
    exact ht ⟨_, hp, by simpa [Fin.sum_univ_three, Algebra.smul_def] using hg⟩
  intro i
  fin_cases i
  · simpa using congrArg (Polynomial.coeff · 0) hp
  · simpa [Polynomial.coeff_X, Polynomial.coeff_C] using congrArg (Polynomial.coeff · 1) hp
  · simpa [Polynomial.coeff_X, Polynomial.coeff_C] using congrArg (Polynomial.coeff · 2) hp

/-- **Independence together with `1`** excludes members in the image of the base ring. -/
theorem LinearIndependent.not_algebraMap_of_one {ι : Type*} {v : ι → A}
    (h : LinearIndependent R (fun i : Option ι => i.elim 1 v)) (i : ι) (r : R) : v i ≠ algebraMap R A r := fun hr =>
  h.not_two_algebraMap (Option.some_ne_none i) (r := r) (s := 1) hr (map_one _).symm
