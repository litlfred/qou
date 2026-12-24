import QOU.Transcendental.MathlibExt.Polylog.Clausen.SinNatMulPiSub

/-!
# `Clausen`, step 14 of 15: `clausenTwo_two_mul`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Clausen.lean`.

Archimedean step: T1 clausenTwo_two_mul
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

/-- **Duplication formula for Clausen's function.** For every real `θ`,
`Cl₂(2θ) = 2·Cl₂(θ) − 2·Cl₂(π − θ)`. -/
theorem clausenTwo_two_mul (θ : ℝ) :
    clausenTwo (2 * θ) = 2 * clausenTwo θ - 2 * clausenTwo (π - θ) := by
  set g : ℕ → ℝ := fun n => Real.sin (n * θ) / (n : ℝ) ^ 2
    - Real.sin (n * (π - θ)) / (n : ℝ) ^ 2 with hg
  have h1 : HasSum g (clausenTwo θ - clausenTwo (π - θ)) :=
    (hasSum_clausenTwo θ).sub (hasSum_clausenTwo (π - θ))
  have he : HasSum (fun m : ℕ => g (2 * m)) (clausenTwo (2 * θ) / 2) := by
    refine ((hasSum_clausenTwo (2 * θ)).div_const 2).congr_fun (fun m => ?_)
    simp only [hg, sin_nat_mul_pi_sub, pow_mul, neg_one_sq, one_pow, one_mul]
    push_cast
    rcases eq_or_ne (m : ℝ) 0 with hm | hm
    · simp [hm]
    · field_simp
      ring_nf
  have ho : HasSum (fun m : ℕ => g (2 * m + 1)) 0 := by
    refine hasSum_zero.congr_fun (fun m => ?_)
    simp only [hg, sin_nat_mul_pi_sub, pow_succ, pow_mul]
    ring
  have h2 := he.even_add_odd ho
  have := h1.unique h2
  linarith

end Polylog.Clausen
