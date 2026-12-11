import QOU.Transcendental.Zeta.CarlsonTheorem.NormQuotFar
import QOU.Transcendental.Zeta.CarlsonTheorem
import QOU.Transcendental.Zeta.CarlsonTheorem.NormSGe

/-!
# `CarlsonTheorem`, step 6 of 15: `sin_sq_half`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `CarlsonTheorem.lean`, which holds step 1.

Archimedean step: T3 sin_sq_half
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem
section Bounds
variable {f : ℂ → ℂ} {C τ : ℝ}

theorem sin_sq_half (n : ℤ) (s : ℝ) (hs : s = 1 / 2 ∨ s = -1 / 2) :
    Real.sin (Real.pi * (n + s)) ^ 2 = 1 := by
  have hc : Real.cos (Real.pi * (n + s)) = 0 := by
    rcases hs with rfl | rfl
    · rw [show Real.pi * (n + 1 / 2) = n * Real.pi + Real.pi / 2 by ring, Real.cos_add_pi_div_two,
        Real.sin_int_mul_pi, neg_zero]
    · rw [show Real.pi * (n + -1 / 2) = n * Real.pi - Real.pi / 2 by ring,
        Real.cos_sub_pi_div_two, Real.sin_int_mul_pi]
  have := Real.sin_sq_add_cos_sq (Real.pi * (n + s))
  rw [hc] at this; linarith

end Bounds
end QOU.Transcendental.Zeta.CarlsonTheorem
