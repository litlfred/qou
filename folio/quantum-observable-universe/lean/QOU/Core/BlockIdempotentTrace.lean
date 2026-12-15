import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# The graded trace on an ascending block-idempotent filtration

Ring-first Lean for `conj:gs-graded-markov-trace-existence` in its block-idempotent form.
Let `A` be a `K`-algebra with a trace `t` (additive, `K`-linear, `t (x * y) = t (y * x)`),
and let `ε : ℕ → A` be orthogonal central idempotents (the block idempotents at the
successive energies). The ascending filtration is `F l = {x | x * P l = x}` with
`P l = ε 0 + ⋯ + ε l`.

* `P_idem`, `P_central` — `P l` is a central idempotent.
* `mem_F_mono` — the filtration ascends.
* `grade` — `x ↦ x * ε l` maps `F l` to the block `A ε l`, with kernel `F (l - 1)`
  (`grade_eq_zero_iff`) and image all of `A ε l` (`grade_surj`): the graded piece is the
  block.
* `P_eq_one_of_unit_mem` — a unit lies in no proper level.
* `gradedTrace` — `x ↦ t (x * ε l)`; it vanishes on `F (l - 1)` (`gradedTrace_lower`), so
  it is defined on the graded piece with no descent condition, and it is a trace
  (`gradedTrace_comm`).
-/

set_option autoImplicit false

namespace QOU.BlockIdempotentTrace

open Finset

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- Orthogonal central idempotents indexed by the energy levels, with a trace. -/
structure Blocks (K A : Type*) [CommRing K] [Ring A] [Algebra K A] where
  t : A → K
  t_add : ∀ x y, t (x + y) = t x + t y
  t_comm : ∀ x y, t (x * y) = t (y * x)
  ε : ℕ → A
  ε_idem : ∀ i, ε i * ε i = ε i
  ε_orth : ∀ i j, i ≠ j → ε i * ε j = 0
  ε_central : ∀ i x, ε i * x = x * ε i

namespace Blocks

variable (B : Blocks K A)

/-- The partial sum `P l = ε 0 + ⋯ + ε l`. -/
def P (l : ℕ) : A := ∑ i ∈ range (l + 1), B.ε i

theorem P_central (l : ℕ) (x : A) : B.P l * x = x * B.P l := by
  simp only [P, sum_mul, mul_sum, B.ε_central]

theorem ε_mul_P (i l : ℕ) : B.ε i * B.P l = if i ≤ l then B.ε i else 0 := by
  simp only [P, mul_sum]
  split_ifs with h
  · rw [sum_eq_single i]
    · exact B.ε_idem i
    · intro j _ hj; exact B.ε_orth i j (Ne.symm hj)
    · intro hi; exact absurd (mem_range.2 (Nat.lt_succ_of_le h)) hi
  · apply sum_eq_zero
    intro j hj
    exact B.ε_orth i j (by rintro rfl; exact h (Nat.lt_succ_iff.1 (mem_range.1 hj)))

theorem P_mul_P (l m : ℕ) (h : l ≤ m) : B.P l * B.P m = B.P l := by
  conv_lhs => rw [P, sum_mul]
  rw [P]
  apply sum_congr rfl
  intro i hi
  show B.ε i * B.P m = B.ε i
  rw [B.ε_mul_P, if_pos (le_trans (Nat.lt_succ_iff.1 (mem_range.1 hi)) h)]

theorem P_idem (l : ℕ) : B.P l * B.P l = B.P l := B.P_mul_P l l le_rfl

/-- The ascending filtration. -/
def F (l : ℕ) : Set A := {x | x * B.P l = x}

theorem mem_F_mono {l m : ℕ} (h : l ≤ m) {x : A} (hx : x ∈ B.F l) : x ∈ B.F m := by
  show x * B.P m = x
  conv_lhs => rw [← hx]
  rw [mul_assoc, B.P_mul_P l m h, hx]

theorem P_succ (l : ℕ) : B.P (l + 1) = B.P l + B.ε (l + 1) := by
  simp only [P]; rw [sum_range_succ]

theorem lower_kill (l : ℕ) (x : A) (hx : x ∈ B.F l) : x * B.ε (l + 1) = 0 := by
  have hx' : x * B.P l = x := hx
  rw [← hx', mul_assoc, B.P_central, B.ε_mul_P, if_neg (Nat.not_succ_le_self l), mul_zero]

/-- The grading map onto the block at level `l`. -/
def grade (l : ℕ) (x : A) : A := x * B.ε l

theorem grade_mem_block (l : ℕ) (x : A) : B.grade l x * B.ε l = B.grade l x := by
  simp only [grade, mul_assoc, B.ε_idem]

/-- The kernel of the grading map on `F (l+1)` is `F l`. -/
theorem grade_eq_zero_iff (l : ℕ) (x : A) (hx : x ∈ B.F (l + 1)) :
    B.grade (l + 1) x = 0 ↔ x ∈ B.F l := by
  have hx' : x * B.P l + x * B.ε (l + 1) = x := by
    rw [← mul_add, ← B.P_succ]; exact hx
  constructor
  · intro h
    show x * B.P l = x
    simp only [grade] at h
    rw [h, add_zero] at hx'; exact hx'
  · intro h
    exact B.lower_kill l x h

/-- Every element of the block is the grade of an element of `F l`. -/
theorem grade_surj (l : ℕ) (y : A) (hy : y * B.ε l = y) :
    y ∈ B.F l ∧ B.grade l y = y := by
  refine ⟨?_, hy⟩
  show y * B.P l = y
  conv_lhs => rw [← hy]
  rw [mul_assoc, B.ε_mul_P, if_pos le_rfl, hy]

/-- **A unit sits only at the top.** If `x` has a left inverse and lies in `F l`, then
`P l = 1`: no proper level of the filtration contains a unit. In `H_n(q)` with `q` a unit,
every `T_w` is a unit, so its confinement level is the top level. -/
theorem P_eq_one_of_unit_mem (l : ℕ) (x y : A) (hyx : y * x = 1) (hx : x ∈ B.F l) :
    B.P l = 1 := by
  have hx' : x * B.P l = x := hx
  calc B.P l = y * x * B.P l := by rw [hyx, one_mul]
    _ = y * (x * B.P l) := by rw [mul_assoc]
    _ = 1 := by rw [hx', hyx]

/-- The graded trace. -/
def gradedTrace (l : ℕ) (x : A) : K := B.t (x * B.ε l)

/-- It vanishes on the lower level, so it is defined on `F (l+1) / F l` with no condition. -/
theorem gradedTrace_lower (l : ℕ) (x : A) (hx : x ∈ B.F l) : B.gradedTrace (l + 1) x = 0 := by
  have h : x * B.ε (l + 1) = 0 := B.lower_kill l x hx
  simp only [gradedTrace, h]
  have := B.t_add 0 0; simp at this; exact this

/-- It is a trace. -/
theorem gradedTrace_comm (l : ℕ) (x y : A) :
    B.gradedTrace l (x * y) = B.gradedTrace l (y * x) := by
  simp only [gradedTrace]
  rw [mul_assoc, B.t_comm, mul_assoc, B.ε_central, ← mul_assoc]

end Blocks

end QOU.BlockIdempotentTrace
