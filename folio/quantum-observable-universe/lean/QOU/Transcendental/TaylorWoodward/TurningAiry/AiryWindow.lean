/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningAiry.AiryNormWr

set_option autoImplicit false

/-!
# Comparison in the Airy window: `Airy.window`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C c e K M R δ w t : ℝ} {a : ℝ → ℝ}

variable {S S' : ℝ → ℂ} {ω : ℂ}

/-- the constant of the error bound in the window -/
def winC (C c K M R W : ℝ) : ℝ := 2 * (40 * (K / c ^ 2) * M ^ 2 + 4 * M * (4 * M * R + 2 * C * R ^ 2 * M)) / W

theorem Airy.window (A : Airy S S' ω) (M0 : 0 ≤ M) (R1 : 1 ≤ R) (bd : ∀ x, |x| ≤ R → ‖S x‖ ≤ M ∧ ‖S' x‖ ≤ M)
    (δ0 : 0 < δ) (δ1 : δ ≤ 1) (hδ : 8 * M ^ 2 * R * δ ≤ ‖ω‖) (e0 : 0 < e) (hc : 0 < c) (he : c * e ≤ δ ^ 3) (K0 : 0 ≤ K) (hK : K * e ^ 2 ≤ 1 / 2) (B0 : 0 ≤ C)
    {τ : ℝ} {u : ℕ → ℝ} {m : ℕ} (hu : Rec e K a u m) (hR : ∀ n : ℕ, n ≤ m → |δ * (n - τ)| + 1 ≤ R) (ha : ∀ n : ℕ, n ≤ m → |a (n * e)| ≤ 2)
    (hb : ∀ n : ℕ, n ≤ m → |a (n * e) - (1 - δ ^ 2 * (δ * (n - τ)) / 2)| ≤ C * (δ ^ 2 * (δ * (n - τ))) ^ 2) :
    ‖wrs u (fun n => S (δ * (n - τ))) 0 - wrs u (fun n => S (δ * (n - τ))) m‖ ≤
      (Real.exp (winC C c K M R ‖ω‖ * δ ^ 2 * m) - 1) * ‖wrs u (fun n => S (δ * (n - τ))) m‖ := by
  have W0 : 0 < ‖ω‖ := norm_pos_iff.2 A.hω
  have F0 : 0 ≤ winC C c K M R ‖ω‖ := by unfold winC; positivity
  have key := gronwall_back (c := wrs u (fun n => S (δ * (n - τ)))) (g := fun k => -(winC C c K M R ‖ω‖ * δ ^ 2 * k)) (Nat.zero_le m)
    (fun k _ _ => by
      have : 0 ≤ winC C c K M R ‖ω‖ * δ ^ 2 := by positivity
      push_cast; linarith)
    (fun k _ hk => by
      set x : ℝ := δ * ((k + 1 : ℕ) - τ) with hxd
      have xR := hR (k + 1) hk
      have hx : |x| + δ ≤ R := by linarith
      have e1 : δ * ((k + 1 + 1 : ℕ) - τ) = x + δ := by rw [hxd]; push_cast; ring
      have e2 : δ * ((k : ℕ) - τ) = x - δ := by rw [hxd]; push_cast; ring
      have res := A.residual M0 R1 bd δ0 δ1 hx B0 (hb (k + 1) hk)
      have xp : |x + δ| ≤ R := by have := abs_add_le x δ; rw [abs_of_pos δ0] at this; linarith
      have st := wr_step (u₀ := u k) (u₁ := u (k + 1)) (u₂ := u (k + 1 + 1)) (v₀ := S (x - δ)) (v₁ := S x) (v₂ := S (x + δ))
        (M := M) (ω := δ * ‖ω‖ / 2) (hu k hk) res (by positivity) hK (ha (k + 1) hk) (by positivity) (A.norm_wr M0 R1 bd δ0 hx hδ) (bd x (by linarith)).1 (bd _ xp).1
      have goal : ‖wrs u (fun n => S (δ * (n - τ))) k - wrs u (fun n => S (δ * (n - τ))) (k + 1)‖ ≤
          (40 * (K * e ^ 2) * M ^ 2 + 2 * M * (2 * (4 * M * R + 2 * C * R ^ 2 * M) * δ ^ 3)) / (δ * ‖ω‖ / 2) * ‖wrs u (fun n => S (δ * (n - τ))) (k + 1)‖ := by
        simp only [wrs]
        rw [e1, e2]
        exact st
      refine goal.trans (mul_le_mul_of_nonneg_right ?_ (norm_nonneg _))
      have g : -(winC C c K M R ‖ω‖ * δ ^ 2 * k) - -(winC C c K M R ‖ω‖ * δ ^ 2 * (k + 1 : ℕ)) = winC C c K M R ‖ω‖ * δ ^ 2 := by push_cast; ring
      rw [g, div_le_iff₀ (by positivity)]
      have e6 : e ^ 2 ≤ δ ^ 3 / c ^ 2 := by
        rw [le_div_iff₀ (by positivity)]
        calc e ^ 2 * c ^ 2 = (c * e) ^ 2 := by ring
          _ ≤ (δ ^ 3) ^ 2 := pow_le_pow_left₀ (by positivity) he 2
          _ = δ ^ 3 * δ ^ 3 := by ring
          _ ≤ δ ^ 3 * 1 := mul_le_mul_of_nonneg_left (pow_le_one₀ δ0.le δ1) (by positivity)
          _ = _ := mul_one _
      have e7 := mul_le_mul_of_nonneg_left e6 (by positivity : 0 ≤ 40 * K * M ^ 2)
      have e8 : winC C c K M R ‖ω‖ * δ ^ 2 * (δ * ‖ω‖ / 2) = (40 * (K / c ^ 2) * M ^ 2 + 4 * M * (4 * M * R + 2 * C * R ^ 2 * M)) * δ ^ 3 := by
        unfold winC; field_simp
      rw [e8]
      have e9 : 40 * K * M ^ 2 * (δ ^ 3 / c ^ 2) = 40 * (K / c ^ 2) * M ^ 2 * δ ^ 3 := by ring
      linarith)
  refine key.trans (le_of_eq ?_)
  simp

end

end QOU.TaylorWoodward.TurningPoint
