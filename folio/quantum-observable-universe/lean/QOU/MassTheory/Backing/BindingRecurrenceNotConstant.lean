import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The binding recurrence has no constant-coefficient form

The normalised binding terms satisfy `w (m+2) * b (m+2) = b (m+1) + b m`, where `w m` is a
`q`-integer. The coefficient `w (m+2)` depends on the position `m`. This file shows that no
relation `∑ j ≤ d, a j * x (n+j) = 0` with constant coefficients, not all zero, holds for all large
`n`, for three sequences:

* `normalised_no_const_rel`: the normalised terms `b`, which decay faster than any geometric series;
* `raw_no_const_rel`: the unnormalised terms `f`, with `f (m+2) = f (m+1) + w (m+1) * f m`, which
  grow faster than any geometric series;
* `body_no_const_rel`: the terms `B` with `n * B n = f n` in the case `w m = m`.

The only property of the `q`-integers that is used is `w (m+1) ≥ w m + 1`, so the case `q = 1` is
included. The ground ring is an Archimedean ordered commutative ring.
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.BindingRecurrenceNotConstant

open Finset

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `x` satisfies a linear relation with constant coefficients, not all zero, from some index on. -/
def HasConstRel (x : ℕ → K) : Prop :=
  ∃ (d : ℕ) (a : ℕ → K), (∃ j ≤ d, a j ≠ 0) ∧
    ∃ N, ∀ n ≥ N, ∑ j ∈ range (d + 1), a j * x (n + j) = 0

/-- In a vanishing sum, one term is bounded by the others. -/
theorem term_le {s : Finset ℕ} {a y : ℕ → K} (h : ∑ j ∈ s, a j * y j = 0) (hy : ∀ j, 0 ≤ y j)
    {i : ℕ} (hi : i ∈ s) {X : K} (hX : 0 ≤ X) (hj : ∀ j ∈ s, j ≠ i → a j = 0 ∨ y j ≤ X) :
    |a i| * y i ≤ (∑ j ∈ s, |a j|) * X := by
  have h1 : a i * y i = -∑ j ∈ s.erase i, a j * y j := by
    rw [← add_sum_erase s _ hi] at h; exact eq_neg_of_add_eq_zero_left h
  calc |a i| * y i = |a i * y i| := by rw [abs_mul, abs_of_nonneg (hy i)]
    _ = |∑ j ∈ s.erase i, a j * y j| := by rw [h1, abs_neg]
    _ ≤ ∑ j ∈ s.erase i, |a j * y j| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ j ∈ s.erase i, |a j| * X := by
        refine sum_le_sum fun j hjs => ?_
        obtain ⟨hne, hs⟩ := mem_erase.mp hjs
        rcases hj j hs hne with h0 | hle
        · simp [h0]
        · rw [abs_mul, abs_of_nonneg (hy j)]
          exact mul_le_mul_of_nonneg_left hle (abs_nonneg _)
    _ ≤ ∑ j ∈ s, |a j| * X :=
        sum_le_sum_of_subset_of_nonneg (erase_subset _ _) fun _ _ _ =>
          mul_nonneg (abs_nonneg _) hX
    _ = (∑ j ∈ s, |a j|) * X := (sum_mul _ _ _).symm

variable [Archimedean K]

/-- A multiple of a positive element exceeds any given element. -/
theorem exists_big {α : K} (hα : 0 < α) (S : K) : ∃ C : K, S < C * α := by
  obtain ⟨n, hn⟩ := Archimedean.arch (S + 1) hα
  exact ⟨n, by rw [nsmul_eq_mul] at hn; linarith⟩

/-- **Fast decay.** A positive sequence that decreases from some index on, and with
`x (n+2) / x n → 0`, has no constant-coefficient relation. -/
theorem no_const_rel_of_decay {x : ℕ → K} (hx : ∀ n, 0 < x n) {N₀ : ℕ}
    (hanti : ∀ n ≥ N₀, x (n + 1) ≤ x n)
    (hfast : ∀ C : K, ∃ N, ∀ n ≥ N, C * x (n + 2) ≤ x n) : ¬ HasConstRel x := by
  classical
  rintro ⟨d, a, hne, N, hrel⟩
  obtain ⟨hid, hi0⟩ := Nat.find_spec hne
  have hmin : ∀ j, j < Nat.find hne → j ≤ d → a j = 0 := fun j hj hjd => by
    by_contra h; exact Nat.find_min hne hj ⟨hjd, h⟩
  set i := Nat.find hne
  set S := ∑ j ∈ range (d + 1), |a j|
  have hα : 0 < |a i| := abs_pos.mpr hi0
  have hmono : ∀ m ≥ N₀, ∀ k, x (m + k) ≤ x m := fun m hm k => by
    induction k with
    | zero => exact le_rfl
    | succ k ih => exact (hanti (m + k) (by omega)).trans ih
  have step : ∀ n ≥ max N N₀, |a i| * x (n + i) ≤ S * x (n + i + 1) := fun n hn => by
    refine term_le (y := fun j => x (n + j)) (hrel n (le_of_max_le_left hn))
      (fun j => (hx _).le) (mem_range.mpr (by omega)) (hx _).le fun j hj hji => ?_
    rcases lt_or_gt_of_ne hji with h | h
    · exact Or.inl (hmin j h (by have := mem_range.mp hj; omega))
    · refine Or.inr ?_
      have := hmono (n + i + 1) (by have := le_of_max_le_right hn; omega) (j - i - 1)
      rwa [show n + i + 1 + (j - i - 1) = n + j by omega] at this
  obtain ⟨C, hC⟩ := exists_big (mul_pos hα hα) (S * S)
  obtain ⟨N₁, hN₁⟩ := hfast C
  set n := max (max N N₀) N₁
  have h1 := step n (le_max_left _ _)
  have h2 := step (n + 1) ((le_max_left _ _).trans (Nat.le_succ _))
  rw [show n + 1 + i = n + i + 1 by omega] at h2
  have h3 := hN₁ (n + i) ((le_max_right _ _).trans (Nat.le_add_right _ _))
  have hS : 0 ≤ S := sum_nonneg fun _ _ => abs_nonneg _
  have h4 := mul_le_mul_of_nonneg_left h1 hα.le
  have h5 := mul_le_mul_of_nonneg_left h2 hS
  have h6 := mul_le_mul_of_nonneg_left h3 (mul_pos hα hα).le
  have h7 := mul_lt_mul_of_pos_right hC (hx (n + i + 2))
  linarith

/-- **Fast growth.** A positive sequence that increases from some index on, and with
`x (n+2) / x n → ∞`, has no constant-coefficient relation. -/
theorem no_const_rel_of_growth {x : ℕ → K} (hx : ∀ n, 0 < x n) {N₀ : ℕ}
    (hmon : ∀ n ≥ N₀, x n ≤ x (n + 1))
    (hfast : ∀ C : K, ∃ N, ∀ n ≥ N, C * x n ≤ x (n + 2)) : ¬ HasConstRel x := by
  classical
  rintro ⟨d, a, ⟨j₀, hj₀, hj₀'⟩, N, hrel⟩
  set i := Nat.findGreatest (fun j => a j ≠ 0) d
  have hi0 : a i ≠ 0 := Nat.findGreatest_spec (P := fun j => a j ≠ 0) hj₀ hj₀'
  have hid : i ≤ d := Nat.findGreatest_le d
  have hmax : ∀ j, i < j → j ≤ d → a j = 0 := fun j hj hjd => by
    by_contra h; exact Nat.findGreatest_is_greatest hj hjd h
  set S := ∑ j ∈ range (d + 1), |a j|
  have hα : 0 < |a i| := abs_pos.mpr hi0
  have hmono : ∀ m ≥ N₀, ∀ k, x m ≤ x (m + k) := fun m hm k => by
    induction k with
    | zero => exact le_rfl
    | succ k ih => exact ih.trans (hmon (m + k) (by omega))
  have step : ∀ m ≥ max N N₀ + d, |a i| * x (m + 1) ≤ S * x m := fun m hm => by
    have hN : N ≤ max N N₀ := le_max_left _ _
    have hN' : N₀ ≤ max N N₀ := le_max_right _ _
    rw [show m + 1 = m + 1 - i + i by omega]
    refine term_le (y := fun j => x (m + 1 - i + j)) (hrel (m + 1 - i) (by omega))
      (fun j => (hx _).le) (mem_range.mpr (by omega)) (hx m).le fun j hj hji => ?_
    rcases lt_or_gt_of_ne hji with h | h
    · refine Or.inr ?_
      have := hmono (m + 1 - i + j) (by omega) (i - 1 - j)
      rwa [show m + 1 - i + j + (i - 1 - j) = m by omega] at this
    · exact Or.inl (hmax j h (by have := mem_range.mp hj; omega))
  obtain ⟨C, hC⟩ := exists_big (mul_pos hα hα) (S * S)
  obtain ⟨N₁, hN₁⟩ := hfast C
  set n := max (max N N₀ + d) N₁
  have h1 := step n (le_max_left _ _)
  have h2 := step (n + 1) ((le_max_left _ _).trans (Nat.le_succ _))
  have h3 := hN₁ n (le_max_right _ _)
  have hS : 0 ≤ S := sum_nonneg fun _ _ => abs_nonneg _
  have h4 := mul_le_mul_of_nonneg_left h1 hS
  have h5 := mul_le_mul_of_nonneg_left h2 hα.le
  have h6 := mul_le_mul_of_nonneg_left h3 (mul_pos hα hα).le
  have h7 := mul_lt_mul_of_pos_right hC (hx n)
  linarith

/-! ## The binding terms -/

section Weights

variable {w : ℕ → K}

omit [Archimedean K] in
/-- Weights that grow by at least one at each step dominate the index. -/
theorem weight_ge (h0 : 0 ≤ w 0) (hw : ∀ m, w m + 1 ≤ w (m + 1)) (m : ℕ) : (m : K) ≤ w m := by
  induction m with
  | zero => simpa using h0
  | succ m ih => push_cast; linarith [hw m]

/-- Such weights exceed any bound. -/
theorem weight_big (h0 : 0 ≤ w 0) (hw : ∀ m, w m + 1 ≤ w (m + 1)) (C : K) :
    ∃ N, ∀ n ≥ N, C ≤ w n := by
  obtain ⟨N, hN⟩ := Archimedean.arch C (zero_lt_one (α := K))
  refine ⟨N, fun n hn => ?_⟩
  rw [nsmul_eq_mul, mul_one] at hN
  exact hN.trans ((Nat.cast_le.mpr hn).trans (weight_ge h0 hw n))

omit [Archimedean K] in
/-- The `q`-integers have this property for `q ≥ 1`. With `p = 1` they are `1 + q + ⋯ + q^(m-1)`, and
with `p = q⁻¹` they are the symmetric ones; `q + q⁻¹ ≥ 2`. -/
theorem qInteger_step {q p : K} (hq : 1 ≤ q) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (hqp : 2 ≤ q + p)
    (h0 : w 0 = 0) (h : ∀ m, w (m + 1) = q * w m + p ^ m) (m : ℕ) : w m + 1 ≤ w (m + 1) := by
  have key : ∀ m, 1 - p ^ m ≤ (q - 1) * w m := fun m => by
    induction m with
    | zero => simp [h0]
    | succ m ih =>
      have e : w (m + 1) = w m + ((q - 1) * w m + p ^ m) := by rw [h m]; ring
      have h1 : 1 ≤ (q - 1) * w m + p ^ m := by linarith
      have h2 := mul_le_mul_of_nonneg_left h1 (sub_nonneg.mpr hq)
      have h3 := mul_le_mul_of_nonneg_right (pow_le_one₀ hp0 hp1 : p ^ m ≤ 1) (sub_nonneg.mpr hp1)
      rw [e, mul_add, pow_succ]
      linarith
  have := key m
  rw [h m]; linarith

/-- **The normalised binding terms.** A positive solution of
`w (m+2) * b (m+2) = b (m+1) + b m` has no constant-coefficient relation. -/
theorem normalised_no_const_rel (h0 : 0 ≤ w 0) (hw : ∀ m, w m + 1 ≤ w (m + 1)) {b : ℕ → K}
    (hb : ∀ m, 0 < b m) (h : ∀ m, w (m + 2) * b (m + 2) = b (m + 1) + b m) :
    ¬ HasConstRel b := by
  have wpos : ∀ m, 0 < w (m + 1) := fun m => by
    have := weight_ge h0 hw (m + 1); push_cast at this
    have h' : (0 : K) ≤ m := Nat.cast_nonneg m
    linarith
  have anti : ∀ n ≥ 2, b (n + 1) ≤ b n := by
    intro n hn
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 2 := ⟨n - 2, by omega⟩
    have e1 : w (k + 3) * b (k + 3) = b (k + 2) + b (k + 1) := h (k + 1)
    have e2 : b (k + 1) ≤ w (k + 2) * b (k + 2) := by linarith [h k, hb k]
    have e3 := mul_le_mul_of_nonneg_right (hw (k + 2)) (hb (k + 2)).le
    refine le_of_mul_le_mul_left (a := w (k + 3)) ?_ (wpos _)
    change w (k + 3) * b (k + 3) ≤ w (k + 3) * b (k + 2)
    change (w (k + 2) + 1) * b (k + 2) ≤ w (k + 3) * b (k + 2) at e3
    linarith
  refine no_const_rel_of_decay hb anti fun C => ?_
  obtain ⟨N, hN⟩ := weight_big h0 hw (2 * C)
  refine ⟨max N 2, fun n hn => ?_⟩
  have h1 := mul_le_mul_of_nonneg_right (hN (n + 2) (by omega)) (hb (n + 2)).le
  have h2 := h n
  have h3 := anti n (by omega)
  linarith

/-- **The unnormalised binding terms.** A positive solution of
`f (m+2) = f (m+1) + w (m+1) * f m` has no constant-coefficient relation. -/
theorem raw_no_const_rel (h0 : 0 ≤ w 0) (hw : ∀ m, w m + 1 ≤ w (m + 1)) {f : ℕ → K}
    (hf : ∀ m, 0 < f m) (h : ∀ m, f (m + 2) = f (m + 1) + w (m + 1) * f m) :
    ¬ HasConstRel f := by
  have wnn : ∀ m, 0 ≤ w m := fun m => (Nat.cast_nonneg m).trans (weight_ge h0 hw m)
  refine no_const_rel_of_growth (N₀ := 1) hf (fun n hn => ?_) fun C => ?_
  · obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    have := mul_nonneg (wnn (m + 1)) (hf m).le
    linarith [h m]
  · obtain ⟨N, hN⟩ := weight_big h0 hw C
    refine ⟨N, fun n hn => ?_⟩
    have := mul_le_mul_of_nonneg_right (hN (n + 1) (by omega)) (hf n).le
    linarith [h n, hf (n + 1)]

/-- **The body terms.** Let `f` be positive with `f (m+2) = f (m+1) + (m+1) f m`, the recurrence of
the involution numbers, and `n * B n = f n` for `n ≥ 1`, with `B 0 > 0` arbitrary. Then `B` has no
constant-coefficient relation. -/
theorem body_no_const_rel {f B : ℕ → K} (hf : ∀ m, 0 < f m)
    (h : ∀ m : ℕ, f (m + 2) = f (m + 1) + ((m + 1 : ℕ) : K) * f m) (hB0 : 0 < B 0)
    (hB : ∀ n : ℕ, 1 ≤ n → (n : K) * B n = f n) : ¬ HasConstRel B := by
  have cpos : ∀ n : ℕ, 1 ≤ n → (0 : K) < n := fun n hn => Nat.cast_pos.mpr hn
  have hBp : ∀ n, 0 < B n := fun n => by
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · exact hB0
    · exact pos_of_mul_pos_right (by rw [hB n hn]; exact hf n) (cpos n hn).le
  have mono : ∀ m, f (m + 1) ≤ f (m + 2) := fun m => by
    have := mul_nonneg (Nat.cast_nonneg (α := K) (m + 1)) (hf m).le
    linarith [h m]
  refine no_const_rel_of_growth (N₀ := 3) hBp (fun n hn => ?_) fun C => ?_
  · obtain ⟨m, rfl⟩ : ∃ m, n = m + 3 := ⟨n - 3, by omega⟩
    have e1 := hB (m + 3) (by omega)
    have e2 := hB (m + 3 + 1) (by omega)
    have r1 := h (m + 2)
    have r2 := h (m + 1)
    have m1 := mono m
    have p1 := hf (m + 2)
    have p2 := hf (m + 1)
    have hm : (0 : K) ≤ m := Nat.cast_nonneg m
    push_cast at e1 e2 r1 r2
    -- `(m+3) f(m+4) ≥ (m+4) f(m+3)`
    have hk : ((m : K) + 4) * f (m + 3) ≤ (m + 3) * f (m + 4) := by
      have r1' : f (m + 4) = f (m + 3) + (m + 2 + 1) * f (m + 2) := r1
      have r2' : f (m + 3) = f (m + 2) + (m + 1 + 1) * f (m + 1) := r2
      rw [r1', r2']
      nlinarith [mul_nonneg hm p1.le, mul_nonneg hm hm, mul_nonneg (mul_nonneg hm hm) p1.le,
        mul_le_mul_of_nonneg_left m1 hm]
    refine le_of_mul_le_mul_left (a := ((m : K) + 3) * (m + 4)) ?_ (by positivity)
    calc ((m : K) + 3) * (m + 4) * B (m + 3) = (m + 4) * f (m + 3) := by rw [← e1]; ring
      _ ≤ (m + 3) * f (m + 4) := hk
      _ = (m + 3) * (m + 4) * B (m + 3 + 1) := by
        rw [show f (m + 4) = f (m + 3 + 1) from rfl, ← e2]; ring
  · obtain ⟨N, hN⟩ := weight_big (w := fun n => (n : K)) (by simp) (fun m => by push_cast; rfl)
      (C + 1)
    refine ⟨max N 1, fun n hn => ?_⟩
    have hn1 : 1 ≤ n := by omega
    have e1 := hB n hn1
    have e2 := hB (n + 2) (by omega)
    have r := h n
    have hc := hN n (by omega)
    simp only at hc
    have b0 := (hBp n).le
    have c1 := cpos n hn1
    push_cast at e2 r
    refine le_of_mul_le_mul_left (a := (n : K) + 2) ?_ (by linarith)
    have e3 : ((n : K) + 2) * B (n + 2) ≥ (n + 1) * (n * B n) := by
      rw [e2, e1]; linarith [hf (n + 1)]
    nlinarith [mul_le_mul_of_nonneg_right hc b0, mul_nonneg c1.le b0]

end Weights

end QOU.MassTheory.Backing.BindingRecurrenceNotConstant
