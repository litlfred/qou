/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningFar.WeightLe

set_option autoImplicit false

/-!
# Comparison far from the turning point: `Turn.far`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C ρ c t e K : ℝ} {a a₁ a₂ a₃ Ψ : ℝ → ℝ}

/-- the sequence `u` almost solves the recurrence with the coefficient `a` -/
def Rec (e K : ℝ) (a : ℝ → ℝ) (u : ℕ → ℝ) (N : ℕ) : Prop :=
  ∀ n < N, |u (n + 2) + u n - 2 * a ((n + 1 : ℕ) * e) * u (n + 1)| ≤ K * e ^ 2 * (|u n| + |u (n + 1)| + |u (n + 2)|)

/-- the Wronskian of `u` and `v` at `n` -/
def wrs (u : ℕ → ℝ) (v : ℕ → ℂ) (n : ℕ) : ℂ := wr (u n) (u (n + 1)) (v n) (v (n + 1))

/-- the constant of the error bound -/
def farC (C c K : ℝ) : ℝ := (160 * K + 1200 * C ^ 3) * c ^ (-(5 / 2) : ℝ)

theorem Turn.far (H : Turn C c ρ t a a₁ a₂ a₃) (hΨ : Phase e t ρ a Ψ) (e0 : 0 < e) (K0 : 0 ≤ K) (hK : K * e ^ 2 ≤ 1 / 2) {u : ℕ → ℝ} {m N : ℕ}
    (hu : Rec e K a u N) (hN : (N + 1 : ℕ) * e < ρ) (hm : 4 * C * e ≤ c * (m * e - t)) (hm' : e ≤ m * e - t) (hmN : m ≤ N) :
    ‖wrs u (fun n => wave a Ψ (n * e)) m - wrs u (fun n => wave a Ψ (n * e)) N‖ ≤
      (Real.exp (farC C c K * e * (m * e - t) ^ (-(3 / 2) : ℝ)) - 1) * ‖wrs u (fun n => wave a Ψ (n * e)) N‖ := by
  have hC := H.hC
  have hc := H.hc
  have F0 : 0 ≤ farC C c K := by unfold farC; have := Real.rpow_nonneg hc.le (-(5 / 2)); positivity
  set g : ℕ → ℝ := fun k => farC C c K * e * (k * e - t) ^ (-(3 / 2) : ℝ) with hg
  have ypos : ∀ k : ℕ, m ≤ k → 0 < k * e - t := fun k hk => by
    have : (m : ℝ) * e ≤ k * e := mul_le_mul_of_nonneg_right (Nat.cast_le.2 hk) e0.le
    linarith
  have hs : ∀ k : ℕ, ((k + 1 : ℕ) : ℝ) * e - t = (k * e - t) + e := fun k => by push_cast; ring
  have gstep : ∀ k, m ≤ k → k < N → farC C c K * e ^ 2 * (((k + 1 : ℕ) : ℝ) * e - t) ^ (-(5 / 2) : ℝ) ≤ g k - g (k + 1) := fun k hk _ => by
    have w := weight_le (ypos k hk) e0
    have z : 0 ≤ (k * e - t) ^ (-(3 / 2) : ℝ) - (k * e - t + e) ^ (-(3 / 2) : ℝ) := by
      have := Real.rpow_nonneg (by linarith [ypos k hk] : 0 ≤ k * e - t + e) (-(5 / 2) : ℝ)
      have := mul_nonneg e0.le this
      linarith
    simp only [hg]
    rw [hs]
    have := mul_le_mul_of_nonneg_left (w.trans (by linarith : _ ≤ (k * e - t) ^ (-(3 / 2) : ℝ) - (k * e - t + e) ^ (-(3 / 2) : ℝ))) (mul_nonneg F0 e0.le)
    linarith
  have gm : ∀ k, m ≤ k → k < N → g (k + 1) ≤ g k := fun k hk hkN => by
    have := gstep k hk hkN
    have := Real.rpow_nonneg (by rw [hs]; linarith [ypos k hk] : 0 ≤ ((k + 1 : ℕ) : ℝ) * e - t) (-(5 / 2) : ℝ)
    have : 0 ≤ farC C c K * e ^ 2 * (((k + 1 : ℕ) : ℝ) * e - t) ^ (-(5 / 2) : ℝ) := by positivity
    linarith
  have key := gronwall_back (c := wrs u (fun n => wave a Ψ (n * e))) (g := g) hmN gm (fun k hk hkN => by
    set s : ℝ := ((k + 1 : ℕ) : ℝ) * e with hsd
    have s1 : e < s - t := by rw [hsd, hs]; linarith [ypos k hk]
    have s2 : s + e < ρ := by
      have : ((k + 1 : ℕ) : ℝ) * e ≤ N * e := mul_le_mul_of_nonneg_right (Nat.cast_le.2 hkN) e0.le
      push_cast at hN this ⊢
      rw [hsd]; push_cast; linarith
    have mem : s ∈ Icc t ρ := ⟨by linarith, by linarith⟩
    have lo := H.lower mem
    have s3 : 4 * C * e ≤ gap a s := by
      refine hm.trans (le_trans (mul_le_mul_of_nonneg_left ?_ hc.le) lo)
      have : (m : ℝ) * e ≤ k * e := mul_le_mul_of_nonneg_right (Nat.cast_le.2 hk) e0.le
      have := hs k
      linarith
    have D0 : 0 < gap a s := by nlinarith
    have res := H.wave_residual hΨ e0 s1 s2 s3
    obtain ⟨w1, w2⟩ := H.norm_wr hΨ e0 s1 s2 s3
    have A0 := ampl_pos D0
    have hn := (H.near e0 s1.le s2.le s3 (s + e) (by rw [add_sub_cancel_left, abs_of_pos e0])).2
    have e1 : ((k + 1 + 1 : ℕ) : ℝ) * e = s + e := by rw [hsd]; push_cast; ring
    have e2 : (k : ℝ) * e = s - e := by rw [hsd]; push_cast; ring
    have st := wr_step (u₀ := u k) (u₁ := u (k + 1)) (u₂ := u (k + 1 + 1)) (v₀ := wave a Ψ (s - e)) (v₁ := wave a Ψ s) (v₂ := wave a Ψ (s + e))
      (M := 2 * ampl a s) (hu k hkN) res (by positivity) hK ((H.coef.b0 s mem).trans (by norm_num)) one_pos w1
      (by rw [norm_wave D0]; linarith) (by rw [norm_wave (by linarith)]; exact w2)
    have goal : ‖wrs u (fun n => wave a Ψ (n * e)) k - wrs u (fun n => wave a Ψ (n * e)) (k + 1)‖ ≤
        (40 * (K * e ^ 2) * (2 * ampl a s) ^ 2 + 2 * (2 * ampl a s) * (300 * C ^ 3 * (e / gap a s) ^ 2 * ampl a s)) / 1 *
          ‖wrs u (fun n => wave a Ψ (n * e)) (k + 1)‖ := by
      simp only [wrs]
      rw [e1, e2]
      exact st
    refine goal.trans (mul_le_mul_of_nonneg_right ?_ (norm_nonneg _))
    refine le_trans ?_ (gstep k hk hkN)
    rw [← hsd, div_one]
    have A2 : ampl a s ^ 2 = gap a s ^ (-(1 / 2) : ℝ) := by
      rw [ampl, ← Real.rpow_natCast, ← Real.rpow_mul D0.le]; norm_num
    have A3 : (e / gap a s) ^ 2 * ampl a s ^ 2 = e ^ 2 * gap a s ^ (-(5 / 2) : ℝ) := by
      rw [A2, div_pow, ← Real.rpow_natCast (gap a s) 2, div_mul_eq_mul_div, mul_div_assoc, ← Real.rpow_sub D0]; norm_num
    have A4 : ampl a s ^ 2 ≤ gap a s ^ (-(5 / 2) : ℝ) := by
      rw [A2]; exact Real.rpow_le_rpow_of_exponent_ge D0 (sub_le_self 1 (sq_nonneg (a s))) (by norm_num)
    have A5 : gap a s ^ (-(5 / 2) : ℝ) ≤ c ^ (-(5 / 2) : ℝ) * (s - t) ^ (-(5 / 2) : ℝ) := by
      rw [← Real.mul_rpow hc.le (by linarith)]
      exact Real.rpow_le_rpow_of_nonpos (mul_pos hc (by linarith)) lo (by norm_num)
    calc _ = 160 * K * e ^ 2 * ampl a s ^ 2 + 1200 * C ^ 3 * ((e / gap a s) ^ 2 * ampl a s ^ 2) := by ring
      _ ≤ 160 * K * e ^ 2 * gap a s ^ (-(5 / 2) : ℝ) + 1200 * C ^ 3 * (e ^ 2 * gap a s ^ (-(5 / 2) : ℝ)) := by
          rw [A3]; exact add_le_add (mul_le_mul_of_nonneg_left A4 (by positivity)) le_rfl
      _ = (160 * K + 1200 * C ^ 3) * e ^ 2 * gap a s ^ (-(5 / 2) : ℝ) := by ring
      _ ≤ (160 * K + 1200 * C ^ 3) * e ^ 2 * (c ^ (-(5 / 2) : ℝ) * (s - t) ^ (-(5 / 2) : ℝ)) := mul_le_mul_of_nonneg_left A5 (by positivity)
      _ = _ := by unfold farC; ring)
  refine key.trans (mul_le_mul_of_nonneg_right ?_ (norm_nonneg _))
  have : 0 ≤ g N := mul_nonneg (mul_nonneg F0 e0.le) (Real.rpow_nonneg (ypos N hmN).le _)
  exact sub_le_sub_right (Real.exp_le_exp.2 (by linarith)) _

end

end QOU.TaylorWoodward.TurningPoint
