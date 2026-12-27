import HeckeTemperleyLieb.PlancherelFirstMoment.Recurrence
import HeckeTemperleyLieb.PlancherelFirstMoment.Cone

/-!
# The first moment is positive

`moment_pos`: the first moment is positive for every `n ≥ 3`. For `n ≥ 300` this is the invariant
cone of `Cone.lean`; for `3 ≤ n ≤ 300` the recurrence is run in exact integer arithmetic
(`run_eq_true`), which also shows that the cone is entered at `n = 300`.
-/

namespace QOU.PlancherelFirstMoment

open Cone

/-- The form of the cone in integers, `64²` times `cone`. -/
def intCone (n p₀ p₁ p₂ p₃ : ℤ) : ℤ :=
  let P := 16384 * n * p₀
  let Q := 1024 * n * (16 * n * p₁ - 40 * p₀ + n ^ 2 * p₃)
  let W := 16384 * n * (n ^ 2 * p₂ - 3 * n * p₁) + 61440 * n * p₀ + 75840 * p₀ +
    2720 * (16 * n * p₁ - 40 * p₀ + n ^ 2 * p₃)
  let R := 64 * n ^ 3 * p₃ - 120 * p₀ - 9 * (16 * n * p₁ - 40 * p₀ + n ^ 2 * p₃)
  P ^ 2 - 2 * Q ^ 2 - W ^ 2 - 4096 * n * R ^ 2 - 192 * W * R

theorem intCone_cast (n p₀ p₁ p₂ p₃ : ℤ) :
    (intCone n p₀ p₁ p₂ p₃ : ℚ) = 64 ^ 2 * cone n p₀ p₁ p₂ p₃ := by
  simp only [intCone]
  unfold cone form coordP coordQ coordW coordR
  push_cast
  ring

/-- The leading coefficient, in integers. -/
def intLead (n : ℤ) : ℤ := (n + 1) * (n + 3) * (n + 4) * (3 * n ^ 2 + 3 * n - 10)

/-- The right-hand side, in integers. -/
def intRhs (n p₀ p₁ p₂ p₃ : ℤ) : ℤ :=
  -(60 * (n - 1) * (3 * n + 8) * p₀ -
    4 * (36 * n ^ 3 + 39 * n ^ 2 - 127 * n + 60) * p₁ +
    4 * (12 * n ^ 4 + 15 * n ^ 3 - 43 * n ^ 2 + 8 * n + 24) * p₂ +
    4 * (12 * n ^ 4 + 48 * n ^ 3 + 21 * n ^ 2 - 85 * n - 60) * p₃)

/-- Run the recurrence, checking positivity at each step and the cone at the end. -/
def run : ℕ → ℤ → ℤ → ℤ → ℤ → ℤ → Bool
  | 0, n, p₀, p₁, p₂, p₃ => decide (0 < p₀) && decide (0 ≤ intCone n p₀ p₁ p₂ p₃)
  | k + 1, n, p₀, p₁, p₂, p₃ => decide (0 < p₀) &&
      run k (n + 1) (intLead n * (p₀ + p₁)) (intLead n * (p₁ + p₂)) (intLead n * (p₂ + p₃))
        (intLead n * p₃ + intRhs n p₀ p₁ p₂ p₃)

theorem run_eq_true : run 297 3 2 2 2 0 = true := by decide +kernel

/-- What a successful run proves. -/
theorem run_sound (k n : ℕ) (hn : 3 ≤ n) (p₀ p₁ p₂ p₃ : ℤ) (c : ℚ) (hc : 0 < c)
    (h0 : (p₀ : ℚ) = c * diff 0 n) (h1 : (p₁ : ℚ) = c * diff 1 n) (h2 : (p₂ : ℚ) = c * diff 2 n)
    (h3 : (p₃ : ℚ) = c * diff 3 n) (hr : run k n p₀ p₁ p₂ p₃ = true) :
    (∀ j ≤ k, 0 < moment (n + j)) ∧
      0 ≤ cone ((n + k : ℕ) : ℚ) (diff 0 (n + k)) (diff 1 (n + k)) (diff 2 (n + k))
        (diff 3 (n + k)) := by
  have pos : (0 : ℤ) < p₀ → 0 < moment n := fun h => by
    have : (0 : ℚ) < c * diff 0 n := by rw [← h0]; exact_mod_cast h
    rw [← diff_zero]
    exact pos_of_mul_pos_right this hc.le
  induction k generalizing n p₀ p₁ p₂ p₃ c with
  | zero =>
    simp only [run, Bool.and_eq_true, decide_eq_true_eq] at hr
    refine ⟨fun j hj => ?_, ?_⟩
    · obtain rfl : j = 0 := by omega
      exact pos hr.1
    · have h := hr.2
      have h' : (0 : ℚ) ≤ (intCone n p₀ p₁ p₂ p₃ : ℚ) := by exact_mod_cast h
      rw [intCone_cast, h0, h1, h2, h3, cone_smul, ← mul_assoc] at h'
      have := nonneg_of_mul_nonneg_right h' (by positivity)
      simpa using this
  | succ k ih =>
    simp only [run, Bool.and_eq_true, decide_eq_true_eq] at hr
    have hL : (0 : ℚ) < lead n := by
      have : (3 : ℚ) ≤ n := by exact_mod_cast hn
      have h1 : (0 : ℚ) < 3 * (n : ℚ) ^ 2 + 3 * n - 10 := by nlinarith
      unfold lead; positivity
    have eL : ((intLead n : ℤ) : ℚ) = lead n := by unfold intLead lead; push_cast; ring
    have hrec : lead n * diff 4 n = rhs n (diff 0 n) (diff 1 n) (diff 2 n) (diff 3 n) := by
      have := moment_recurrence n
      unfold lead rhs
      exact this
    have eR : ((intRhs n p₀ p₁ p₂ p₃ : ℤ) : ℚ) = c * (lead n * diff 4 n) := by
      rw [hrec]
      unfold intRhs rhs
      push_cast
      rw [h0, h1, h2, h3]; ring
    have key := ih (n + 1) (by omega) (intLead n * (p₀ + p₁)) (intLead n * (p₁ + p₂))
      (intLead n * (p₂ + p₃)) (intLead n * p₃ + intRhs n p₀ p₁ p₂ p₃) (lead n * c) (by positivity)
      (by push_cast; rw [eL, h0, h1, diff_succ]; ring)
      (by push_cast; rw [eL, h1, h2, diff_succ]; ring)
      (by push_cast; rw [eL, h2, h3, diff_succ]; ring)
      (by push_cast; rw [eL, eR, h3, diff_succ]; ring)
      (by push_cast; exact hr.2) ?_
    · refine ⟨fun j hj => ?_, ?_⟩
      · cases j with
        | zero => exact pos hr.1
        | succ j =>
          have := key.1 j (by omega)
          rwa [show n + 1 + j = n + (j + 1) by ring] at this
      · have := key.2
        rwa [show n + 1 + k = n + (k + 1) by ring] at this
    · intro h
      have h' : (0 : ℚ) < lead n * (c * diff 0 n + c * diff 1 n) := by
        have : (0 : ℚ) < ((intLead n * (p₀ + p₁) : ℤ) : ℚ) := by exact_mod_cast h
        push_cast at this
        rwa [eL, h0, h1] at this
      rw [← diff_zero, diff_succ]
      have h2 := pos_of_mul_pos_right h' hL.le
      rw [← mul_add] at h2
      exact pos_of_mul_pos_right h2 hc.le

theorem run_start : (∀ j ≤ 297, 0 < moment (3 + j)) ∧
    0 ≤ cone ((300 : ℕ) : ℚ) (diff 0 300) (diff 1 300) (diff 2 300) (diff 3 300) := by
  refine run_sound 297 3 le_rfl 2 2 2 0 3 (by norm_num) ?_ ?_ ?_ ?_ run_eq_true <;>
    norm_num [diff, binTrans, Finset.sum_range_succ, coeff, hyp, Nat.choose]

theorem cone_all (k : ℕ) : 0 < moment (300 + k) ∧
    0 ≤ cone ((300 + k : ℕ) : ℚ) (diff 0 (300 + k)) (diff 1 (300 + k)) (diff 2 (300 + k))
      (diff 3 (300 + k)) := by
  induction k with
  | zero => exact ⟨run_start.1 297 le_rfl, run_start.2⟩
  | succ k ih =>
    have hrec : lead ((300 + k : ℕ) : ℚ) * diff 4 (300 + k) =
        rhs ((300 + k : ℕ) : ℚ) (diff 0 (300 + k)) (diff 1 (300 + k)) (diff 2 (300 + k))
          (diff 3 (300 + k)) := by
      have := moment_recurrence (300 + k)
      unfold lead rhs
      exact this
    have h := cone_step (by push_cast; linarith [(Nat.cast_nonneg k : (0 : ℚ) ≤ k)]) ih.1 ih.2 hrec
    rw [← add_assoc, ← diff_zero, diff_succ, diff_succ, diff_succ, diff_succ]
    refine ⟨h.1, ?_⟩
    have e : ((300 + k + 1 : ℕ) : ℚ) = ((300 + k : ℕ) : ℚ) + 1 := by push_cast; ring
    rw [e]
    exact h.2

/-- **The first moment is positive for every `n ≥ 3`.** -/
theorem moment_pos {n : ℕ} (hn : 3 ≤ n) : 0 < moment n := by
  rcases le_total n 300 with h | h
  · have := run_start.1 (n - 3) (by omega)
    rwa [show 3 + (n - 3) = n by omega] at this
  · have := (cone_all (n - 300)).1
    rwa [show 300 + (n - 300) = n by omega] at this

/-- The explicit alternating sum of the exact formula is positive. -/
theorem momentSum_pos (m : ℕ) : 0 < momentSum m := by
  have h := moment_eq m
  have h1 : 0 < moment (m + 3) * (3 * (m + 3).factorial) :=
    mul_pos (moment_pos (by omega)) (by positivity)
  rw [h] at h1
  have := pos_of_mul_pos_right h1 (by positivity)
  exact_mod_cast this

end QOU.PlancherelFirstMoment
