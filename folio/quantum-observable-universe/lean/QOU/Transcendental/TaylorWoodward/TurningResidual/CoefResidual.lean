/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningResidual.CoefStep

set_option autoImplicit false

/-!
# The residual of the oscillating solution: `Coef.residual`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set

noncomputable section

variable {J : Set ℝ} {C : ℝ} {a a₁ a₂ a₃ : ℝ → ℝ}

/-- **The residual of the oscillating solution near a turning point.** -/
theorem Coef.residual (H : Coef J C a a₁ a₂ a₃) (hC : 1 ≤ C) {s e : ℝ} (hs : 0 < gap a s) (e0 : 0 < e) (he : e ≤ gap a s)
    (hJ : ∀ x, |x - s| ≤ e → x ∈ J ∧ gap a s / 2 ≤ gap a x) {Ψ : ℝ → ℝ} (hΨ : ∀ x, |x - s| ≤ e → HasDerivAt Ψ (angl a x / e) x) :
    |ampl a (s + e) * Real.cos (Ψ (s + e)) + ampl a (s - e) * Real.cos (Ψ (s - e)) - 2 * a s * (ampl a s * Real.cos (Ψ s))| ≤
      150 * C ^ 3 * (e / gap a s) ^ 2 * ampl a s := by
  set D := gap a s with hD
  have p := H.step hC hs (abs_of_pos e0) hJ e0 hΨ
  have m := H.step hC hs (by rw [abs_neg, abs_of_pos e0] : |-e| = e) hJ e0 hΨ
  have sJ : s ∈ J := (hJ s (by simpa using e0.le)).1
  have b0 := H.b0 s sJ
  have b1 := H.b1 s sJ
  have D1 : D ≤ 1 := sub_le_self 1 (sq_nonneg (a s))
  have aD : 0 < ampl a s := Real.rpow_pos_of_pos hs _
  have rD : D ^ (1 / 2 : ℝ) ≤ 1 := Real.rpow_le_one hs.le D1 (by norm_num)
  have rD0 : 0 < D ^ (1 / 2 : ℝ) := Real.rpow_pos_of_pos hs _
  have cosθ : Real.cos (angl a s) = a s := Real.cos_arccos (abs_le.1 b0).1 (abs_le.1 b0).2
  have sinθ : Real.sin (angl a s) = D ^ (1 / 2 : ℝ) := by rw [angl, Real.sin_arccos, Real.sqrt_eq_rpow]; rfl
  have w := MathlibExt.ThreeTerm.wkb_residual (h := e / D) (A₀ := 1) (A₁ := a s * a₁ s / 2) (Ap := ampl a (s + e) / ampl a s)
    (Am := ampl a (s - e) / ampl a s) (θ := angl a s) (θ₁ := -(a₁ s * D ^ (1 / 2 : ℝ))) (ψ := Ψ s) (ψp := Ψ (s + e)) (ψm := Ψ (s - e))
    (K := 24 * C ^ 2) (M := C) (by positivity) (by positivity) p.1 ?_ ?_ ?_ ?_ (by rwa [abs_one]) ?_ ?_ ((div_le_one hs).2 he)
  · rw [cosθ] at w
    have k : ampl a (s + e) * Real.cos (Ψ (s + e)) + ampl a (s - e) * Real.cos (Ψ (s - e)) - 2 * a s * (ampl a s * Real.cos (Ψ s)) =
      ampl a s * (ampl a (s + e) / ampl a s * Real.cos (Ψ (s + e)) + ampl a (s - e) / ampl a s * Real.cos (Ψ (s - e)) - 2 * a s * (1 * Real.cos (Ψ s))) := by
      field_simp
    rw [k, abs_mul, abs_of_pos aD, mul_comm]
    refine mul_le_mul_of_nonneg_right (w.trans (mul_le_mul_of_nonneg_right ?_ (sq_nonneg _))) aD.le
    have : C ^ 2 ≤ C ^ 3 := pow_le_pow_right₀ hC (by norm_num)
    nlinarith
  · have := m.1
    rw [← sub_eq_add_neg] at this
    refine le_trans (le_of_eq ?_) this
    congr 1; ring
  · refine le_trans (le_of_eq ?_) p.2
    congr 1
    rw [← hD]
    field_simp
  · have := m.2
    rw [← sub_eq_add_neg] at this
    refine le_trans (le_of_eq ?_) this
    congr 1
    rw [← hD]
    field_simp
    ring
  · rw [cosθ, sinθ]; ring
  · rw [abs_div, abs_mul, abs_two]
    have := mul_le_mul b0 b1 (abs_nonneg _) zero_le_one
    have := (abs_nonneg _).trans b1
    linarith
  · rw [abs_neg, abs_mul, abs_of_pos rD0]
    calc _ ≤ C * 1 := mul_le_mul b1 rD rD0.le (by linarith)
      _ = _ := mul_one _

end

end QOU.TaylorWoodward.TurningPoint
