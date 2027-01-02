import QOU.Transcendental.MassTheory.CrewPartialTheta.KashaevGrowth.DualValue

/-!
# The finite sum of the trefoil knot

Archimedean step: T3 flatSum_trefoil
-/

set_option autoImplicit false

namespace QOU.MassTheory.CrewPartialTheta

open Complex Finset

/-- For `(s, t) = (2, 3)` only the `k` prime to `6` contribute, and `k² ≡ 1 mod 24` for these. So the sum is `-(√3/6) e^{-πin/12}`. -/
theorem flatSum_trefoil (n : ℕ) : flatSum 2 3 n = -((√3 / 6 : ℝ) : ℂ) * exp (-(Real.pi * I * n / 12)) := by
  obtain ⟨s, hs⟩ : ∃ s : ℂ, s = sin (Real.pi / 3) := ⟨_, rfl⟩
  have hs' : s = ((√3 / 2 : ℝ) : ℂ) := by rw [hs, ← Real.sin_pi_div_three]; push_cast; rfl
  have per : ∀ (x : ℂ) (m : ℕ), sin (x + m * (2 * Real.pi)) = sin x := fun x m => Complex.sin_add_nat_mul_two_pi x m
  have a0 : ∀ m : ℕ, sin (Real.pi * (2 * m : ℕ) / 2) = 0 := fun m => by
    rw [show (Real.pi * (2 * m : ℕ) / 2 : ℂ) = m * Real.pi by push_cast; ring]; exact Complex.sin_nat_mul_pi m
  have b0 : ∀ m : ℕ, sin (Real.pi * (3 * m : ℕ) / 3) = 0 := fun m => by
    rw [show (Real.pi * (3 * m : ℕ) / 3 : ℂ) = m * Real.pi by push_cast; ring]; exact Complex.sin_nat_mul_pi m
  have ex : ∀ k m : ℕ, k ^ 2 = 1 + 24 * m → exp (-(Real.pi * I * n * k ^ 2 / (2 * (2 : ℕ) * (3 : ℕ)))) = exp (-(Real.pi * I * n / 12)) := fun k m h => by
    have h' : (k : ℂ) ^ 2 = 1 + 24 * m := by exact_mod_cast h
    rw [h', show (-(Real.pi * I * n * (1 + 24 * m) / (2 * (2 : ℕ) * (3 : ℕ))) : ℂ) = -(Real.pi * I * n / 12) + ((-(n * m : ℕ) : ℤ) : ℂ) * (2 * Real.pi * I) by
      push_cast; ring, exp_add, exp_int_mul_two_pi_mul_I, mul_one]
  have h2 : sin (-(Real.pi / 2) : ℂ) = -1 := by rw [Complex.sin_neg, Complex.sin_pi_div_two]
  have h3 : sin (-(Real.pi / 3) : ℂ) = -s := by rw [Complex.sin_neg, hs]
  have a1 : sin (Real.pi * (1 : ℕ) / (2 : ℕ) : ℂ) = 1 := by rw [← Complex.sin_pi_div_two]; congr 1; push_cast; ring
  have a5 : sin (Real.pi * (5 : ℕ) / (2 : ℕ) : ℂ) = 1 := by rw [← Complex.sin_pi_div_two, ← per (Real.pi / 2) 1]; congr 1; push_cast; ring
  have a7 : sin (Real.pi * (7 : ℕ) / (2 : ℕ) : ℂ) = -1 := by rw [← h2, ← per (-(Real.pi / 2)) 2]; congr 1; push_cast; ring
  have a11 : sin (Real.pi * (11 : ℕ) / (2 : ℕ) : ℂ) = -1 := by rw [← h2, ← per (-(Real.pi / 2)) 3]; congr 1; push_cast; ring
  have b1 : sin (Real.pi * (1 : ℕ) / (3 : ℕ) : ℂ) = s := by rw [hs]; congr 1; push_cast; ring
  have b5 : sin (Real.pi * (5 : ℕ) / (3 : ℕ) : ℂ) = -s := by rw [← h3, ← per (-(Real.pi / 3)) 1]; congr 1; push_cast; ring
  have b7 : sin (Real.pi * (7 : ℕ) / (3 : ℕ) : ℂ) = s := by rw [hs, ← per (Real.pi / 3) 1]; congr 1; push_cast; ring
  have b11 : sin (Real.pi * (11 : ℕ) / (3 : ℕ) : ℂ) = -s := by rw [← h3, ← per (-(Real.pi / 3)) 2]; congr 1; push_cast; ring
  have ze : ∀ m : ℕ, sin (Real.pi * (2 * m : ℕ) / (2 : ℕ) : ℂ) = 0 := fun m => by have := a0 m; push_cast at this ⊢; exact this
  have zo : ∀ m : ℕ, sin (Real.pi * (3 * m : ℕ) / (3 : ℕ) : ℂ) = 0 := fun m => by have := b0 m; push_cast at this ⊢; exact this
  rw [flatSum, show 2 * 2 * 3 = 12 by norm_num]
  simp only [sum_range_succ, sum_range_zero]
  rw [a1, a5, a7, a11, b1, b5, b7, b11, show sin (Real.pi * (0 : ℕ) / (2 : ℕ) : ℂ) = 0 from ze 0, show sin (Real.pi * (2 : ℕ) / (2 : ℕ) : ℂ) = 0 from ze 1,
    show sin (Real.pi * (4 : ℕ) / (2 : ℕ) : ℂ) = 0 from ze 2, show sin (Real.pi * (6 : ℕ) / (2 : ℕ) : ℂ) = 0 from ze 3,
    show sin (Real.pi * (8 : ℕ) / (2 : ℕ) : ℂ) = 0 from ze 4, show sin (Real.pi * (10 : ℕ) / (2 : ℕ) : ℂ) = 0 from ze 5,
    show sin (Real.pi * (3 : ℕ) / (3 : ℕ) : ℂ) = 0 from zo 1, show sin (Real.pi * (9 : ℕ) / (3 : ℕ) : ℂ) = 0 from zo 3,
    ex 1 0 (by norm_num), ex 5 1 (by norm_num), ex 7 2 (by norm_num), ex 11 5 (by norm_num), hs']
  push_cast
  ring

end QOU.MassTheory.CrewPartialTheta
