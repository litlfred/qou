import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.SmoothTransition

/-!
# Time slots on a circle: the steps and the bumps

Smooth steps `F n j` that rise from `0` to `1` between `left n j` and `right n j`, their derivatives `f n j`,
which are bumps with disjoint supports, one after the other, in `(-1/2, 1/2)`, and the functions `b n j` on the
plane made from them. Along the unit circle the `b n j` switch on the Hamiltonians of a finite list one after
the other. Their integrals along the circle are in `QOU/Transcendental/MathlibExt/ReebFlow/TimeSlots/`.
-/

set_option autoImplicit false

open Set Complex
open scoped ContDiff

noncomputable section

namespace MathlibExt.TimeSlots

/-- The left end of the `j`-th step. -/
def left (n j : ℕ) : ℝ := -1 / 2 + (2 * j + 1) / (2 * (n + 1)) - 1 / (4 * (n + 1))

/-- The right end of the `j`-th step. -/
def right (n j : ℕ) : ℝ := -1 / 2 + (2 * j + 1) / (2 * (n + 1)) + 1 / (4 * (n + 1))

/-- The `j`-th step, a smooth function that rises from `0` to `1` between `left n j` and `right n j`. -/
def F (n j : ℕ) (c : ℝ) : ℝ := Real.smoothTransition (2 * (n + 1) * (c - left n j))

theorem contDiff_F (n j : ℕ) : ContDiff ℝ ∞ (F n j) :=
  Real.smoothTransition.contDiff.comp (contDiff_const.mul (contDiff_id.sub contDiff_const))

theorem F_mem (n j : ℕ) (c : ℝ) : F n j c ∈ Icc (0 : ℝ) 1 :=
  ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩

theorem F_eq_zero {n j : ℕ} {c : ℝ} (h : c ≤ left n j) : F n j c = 0 :=
  Real.smoothTransition.zero_of_nonpos (mul_nonpos_of_nonneg_of_nonpos (by positivity) (by linarith))

theorem F_eq_one {n j : ℕ} {c : ℝ} (h : right n j ≤ c) : F n j c = 1 := by
  refine Real.smoothTransition.one_of_one_le ?_
  have h1 : 2 * ((n : ℝ) + 1) * (right n j - left n j) = 1 := by
    have h0 : (n : ℝ) + 1 ≠ 0 := by positivity
    unfold left right; grind
  have h2 : 2 * ((n : ℝ) + 1) * (right n j - left n j) ≤ 2 * (n + 1) * (c - left n j) :=
    mul_le_mul_of_nonneg_left (by linarith) (by positivity)
  linarith

/-- The `j`-th bump, the derivative of the `j`-th step. -/
def f (n j : ℕ) (c : ℝ) : ℝ := fderiv ℝ (F n j) c 1

theorem contDiff_f (n j : ℕ) : ContDiff ℝ ∞ (f n j) :=
  ((contDiff_F n j).fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const

/-- The bump vanishes outside the slot, because the step has an extremum there. -/
theorem f_eq_zero {n j : ℕ} {c : ℝ} (h : c ≤ left n j ∨ right n j ≤ c) : f n j c = 0 := by
  have : fderiv ℝ (F n j) c = 0 := by
    rcases h with h | h
    · exact IsLocalMin.fderiv_eq_zero (Filter.Eventually.of_forall fun x => by
        rw [F_eq_zero h]; exact (F_mem n j x).1)
    · exact IsLocalMax.fderiv_eq_zero (Filter.Eventually.of_forall fun x => by
        rw [F_eq_one h]; exact (F_mem n j x).2)
  rw [f, this]; rfl

theorem right_lt_left {n i j : ℕ} (h : i < j) : right n i < left n j := by
  have h' : (i : ℝ) + 1 ≤ j := by exact_mod_cast h
  have hn : (0 : ℝ) < n + 1 := by positivity
  unfold left right
  have : (2 * (i : ℝ) + 1) / (2 * (n + 1)) + 1 / (n + 1) ≤ (2 * j + 1) / (2 * (n + 1)) := by
    rw [div_add_div _ _ (by positivity) (by positivity), div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [mul_pos hn hn, mul_nonneg hn.le (sub_nonneg.2 h')]
  have h4 : 1 / (4 * ((n : ℝ) + 1)) = 1 / (n + 1) / 4 := by rw [div_div, mul_comm]
  have : 0 < 1 / ((n : ℝ) + 1) := by positivity
  linarith

theorem left_gt (n j : ℕ) : -1 / 2 < left n j := by
  have hn : (0 : ℝ) < n + 1 := by positivity
  unfold left
  have h1 : 1 / (2 * ((n : ℝ) + 1)) ≤ (2 * j + 1) / (2 * (n + 1)) := by
    apply div_le_div_of_nonneg_right _ (by positivity); linarith [(j.cast_nonneg : (0 : ℝ) ≤ j)]
  have h2 : 1 / (4 * ((n : ℝ) + 1)) < 1 / (2 * (n + 1)) := by
    apply one_div_lt_one_div_of_lt <;> linarith
  linarith

theorem right_lt {n j : ℕ} (hj : j < n) : right n j < 1 / 2 := by
  have h' : (j : ℝ) + 1 ≤ n := by exact_mod_cast hj
  have hn : (0 : ℝ) < n + 1 := by positivity
  unfold right
  have : (2 * (j : ℝ) + 1) / (2 * (n + 1)) + 1 / (4 * (n + 1)) < 1 := by
    rw [div_add_div _ _ (by positivity) (by positivity), div_lt_one (by positivity)]
    nlinarith
  linarith

/-- The `j`-th slot, a smooth function on the plane. -/
def b (n j : ℕ) (e : ℂ) : ℝ := Real.smoothTransition (2 * e.im) * f n j (-e.re) * e.im

theorem contDiff_b (n j : ℕ) : ContDiff ℝ ∞ (b n j) :=
  ((Real.smoothTransition.contDiff.comp (contDiff_const.mul imCLM.contDiff)).mul
    ((contDiff_f n j).comp reCLM.contDiff.neg)).mul imCLM.contDiff

end MathlibExt.TimeSlots
