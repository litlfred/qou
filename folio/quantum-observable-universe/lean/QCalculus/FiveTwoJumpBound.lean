/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic

/-!
# The numerical part of the jump estimate for `5₂`

An inequality between numbers of an ordered commutative ring. It is used for the size of the jump of the Borel sums
(`QOU.Transcendental.QCalculus.FiveTwoResurgence.JumpUp`), where the `xᵢ` are norms of state integrals and `E₁`, `E₂`
exponential factors.
-/

namespace QCalculus.FiveTwoStokesQSeries

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **The numerical part of the jump estimate**, over an ordered commutative ring. -/
theorem jump_num {t K M N B x₁ x₂ x₃ q Q E₁ E₂ D X : R} (ht : 0 < t) (K0 : 0 ≤ K) (h₁ : 0 ≤ x₁) (h₂ : 0 ≤ x₂) (h₃ : 0 ≤ x₃)
    (e₁ : 0 < E₁) (e₂ : 0 < E₂) (q1 : q ≤ Q) (q2 : E₁ * Q = E₂) (q3 : Q ≤ B * t ^ 10 * D)
    (m₁ : t ^ 10 * (x₁ * E₁) ≤ M) (m₂ : t ^ 10 * (x₂ * E₂) ≤ M) (m₃ : t ^ 10 * (x₃ * E₂) ≤ N)
    (tri : X ≤ (3 + K) * x₁ + K * q * x₂ + K * q * (3 * x₂ + x₃)) :
    X * E₂ ≤ ((3 + K) * M + K * M + K * (3 * M + N)) * B * D := by
  have T : 0 < t ^ 10 := by positivity
  have Q0 : 0 < Q := (mul_pos_iff_of_pos_left e₁).1 (q2 ▸ e₂)
  have M0 : 0 ≤ M := le_trans (by positivity) m₁
  have N0 : 0 ≤ N := le_trans (by positivity) m₃
  have k1 : t ^ 10 * (x₁ * E₂) ≤ M * Q := by
    rw [← q2]
    calc _ = t ^ 10 * (x₁ * E₁) * Q := by ring
      _ ≤ _ := by gcongr
  have k : t ^ 10 * (X * E₂) ≤ ((3 + K) * M + K * M + K * (3 * M + N)) * Q := by
    calc t ^ 10 * (X * E₂) ≤ t ^ 10 * (((3 + K) * x₁ + K * q * x₂ + K * q * (3 * x₂ + x₃)) * E₂) := by gcongr
      _ ≤ t ^ 10 * (((3 + K) * x₁ + K * Q * x₂ + K * Q * (3 * x₂ + x₃)) * E₂) := by gcongr
      _ = (3 + K) * (t ^ 10 * (x₁ * E₂)) + K * Q * (t ^ 10 * (x₂ * E₂)) +
          K * Q * (3 * (t ^ 10 * (x₂ * E₂)) + t ^ 10 * (x₃ * E₂)) := by ring
      _ ≤ (3 + K) * (M * Q) + K * Q * M + K * Q * (3 * M + N) := by gcongr
      _ = _ := by ring
  refine le_of_mul_le_mul_left (k.trans ?_) T
  calc _ ≤ ((3 + K) * M + K * M + K * (3 * M + N)) * (B * t ^ 10 * D) := by gcongr
    _ = _ := by ring

end QCalculus.FiveTwoStokesQSeries
