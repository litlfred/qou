/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesRecurrence.HalfStep

set_option autoImplicit false

/-!
# The symbols of isosceles tetrahedra satisfy the isosceles recurrence: `iso_rec`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt MathlibExt.QuantumSixJ IsoSpace

noncomputable section

variable {h : ℝ} {n : Fin 4 → Fin 4 → ℕ} {A B F : ℕ}

/-- the symbol with `n₀₁ = 2 j` -/
def isoU (h : ℝ) (n : Fin 4 → Fin 4 → ℕ) (j : ℕ) : ℝ := sixJ (Real.exp h) (setE n (2 * j))

/-- **The recurrence.** -/
theorem iso_rec (hh : 0 < h) (hn : Iso n A B F) (hs : ∀ a b, n a b = n b a) (he : Even (A + F + B)) {j : ℕ}
    (hA : j + 2 ≤ A) (hB : j + 2 ≤ B) :
    IRec h (pt h (isoP h A B F) (j + 1)) (isoU h n (j + 2)) (isoU h n (j + 1)) (isoU h n j) := by
  obtain ⟨r, hr⟩ := Nat.exists_eq_add_of_le hA
  obtain ⟨r', hr'⟩ := Nat.exists_eq_add_of_le hB
  have q := sixJ_three_term hh (n := n) (p := j) (q := j) (r := r) (p' := j) (q' := j) (r' := r') rfl
    (by rw [hn.h12]; omega) (by rw [hn.h02]; omega) (by rw [hn.h13]; omega) (by rw [hn.h03]; omega) hs
    (by rw [hn.h02, hn.h23, hn.h03]; exact he)
  dsimp only at q
  rw [hn.h02, hn.h12, hn.h03, hn.h13, hn.h23] at q
  have ex : len h (j + j + 2) = (2 * ((j + 1 : ℕ) : ℝ) + 1) * h := by unfold len; push_cast; ring
  rw [faceRoot_iso _ (len h F), faceRoot_iso _ (len h F), angleNum_iso, ex] at q
  unfold IRec isoU isoP pt shift
  rw [show 2 * (j + 2) = j + j + 4 by ring, show 2 * (j + 1) = j + j + 2 by ring, show 2 * j = j + j by ring]
  dsimp only
  set x := (2 * ((j + 1 : ℕ) : ℝ) + 1) * h with hx
  have k0 : Real.cosh x - Real.cosh h ≠ 0 := by
    refine (sub_pos.2 (Real.cosh_lt_cosh.2 ?_)).ne'
    rw [abs_of_pos hh, abs_of_pos (by rw [hx]; positivity), hx]
    push_cast; nlinarith [mul_nonneg (Nat.cast_nonneg (α := ℝ) j) hh.le]
  have s1 := half_step x h
  have s2 := half_step x (-h)
  rw [Real.cosh_neg, Real.sinh_neg, sub_neg_eq_add] at s2
  refine mul_left_cancel₀ k0 ?_
  rw [← sub_eq_add_neg] at *
  linear_combination q - (iG (x + h, len h F, len h A, len h B) * sixJ (Real.exp h) (setE n (j + j + 4))) * s1 -
    (iG (x - h, len h F, len h A, len h B) * sixJ (Real.exp h) (setE n (j + j))) * s2

end

end QOU.TaylorWoodward
