/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.SolOrbitDenom

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `nodeSol_rel`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `nodeSol_rel`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval)

open MathlibExt.QPochhammerTheta MathlibExt.QDifference

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

/-- The equation of the solutions. -/
theorem nodeSol_rel {n : ℕ} {A B : Fin (n + 1) → ℂ} {q t : ℂ} (h : Separated A B q)
    (hA : ∀ i, A i ≠ 0) (h0 : t ≠ 0) (ht : ∀ k : ℕ, t * q ^ k ≠ 1) (j : Fin (n + 1)) :
    ∑ s ∈ range (n + 2), diffCoef A B q s t * nodeSol A B q j (q ^ s * t) = 0 := by
  have hg : GenericParam A B q := ⟨h.q0, h.q1, hA, h.b0, fun i j m k hmk => by
    by_cases hij : i = j
    · subst hij
      refine ⟨rfl, ?_⟩
      have h1 := mul_left_cancel₀ (h.b0 i) hmk
      by_contra hne
      have h2 : ∀ m k : ℕ, m < k → q ^ m ≠ q ^ k := fun m k hmk h3 => by
        have h4 : ‖q ^ k‖ < ‖q ^ m‖ := by
          rw [norm_pow, norm_pow]
          exact pow_lt_pow_right_of_lt_one₀ (norm_pos_iff.2 h.q0) h.q1 hmk
        rw [h3] at h4; exact lt_irrefl _ h4
      rcases Nat.lt_or_gt_of_ne hne with h3 | h3
      · exact h2 _ _ h3 h1
      · exact h2 _ _ h3 h1.symm
    · refine absurd ?_ (h.bb i j hij ((k : ℤ) - m))
      rw [zpow_sub₀ h.q0, zpow_natCast, zpow_natCast]
      have := pow_ne_zero m h.q0
      field_simp
      exact hmk⟩
  have h1 := f_rel hg j ht
  rw [Fintype.card_fin] at h1
  have h2 : ∀ s : ℕ, jacobiTheta (q⁻¹ * B j * (q ^ s * t)) q / jacobiTheta (q ^ s * t) q
      = (q / B j) ^ s * (jacobiTheta (q⁻¹ * B j * t) q / jacobiTheta t q) := fun s => by
    induction s with
    | zero => simp
    | succ s ih =>
      rw [show q ^ (s + 1) * t = q * (q ^ s * t) by ring, theta_ratio_shift h.q0 h.q1 (h.b0 j)
        (mul_ne_zero (pow_ne_zero _ h.q0) h0), ih, pow_succ]
      ring
  calc _ = nodeConst A B q j * (jacobiTheta (q⁻¹ * B j * t) q / jacobiTheta t q) *
        ∑ s ∈ range (n + 1 + 1), diffCoef A B q s t *
          ((q / B j) ^ s * qhCont (nodeParam A B q j (q ^ s * t))) := by
        rw [mul_sum]
        exact sum_congr rfl fun s _ => by rw [nodeSol, h2]; ring
    _ = 0 := by rw [h1, mul_zero]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
