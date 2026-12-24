/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningLocal.AngleSqClose

set_option autoImplicit false

/-!
# The Airy scale: `Local.angle_close`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {C c ρ T e t : ℝ} {a a₁ a₂ a₃ Ψ : ℝ → ℝ}

theorem Local.angle_close (H : Local C c ρ T e t a a₁ a₂ a₃ Ψ) (h : t ≤ ρ) {y R : ℝ} (hy : 0 < y) (yR : y ≤ R)
    (h2 : pt e t a₁ y < ρ) (δ1 : unit e t a₁ ≤ 1) (δ2 : 5 * (R + C / c ^ 2 * R ^ 2) * unit e t a₁ ^ 2 ≤ 1) :
    |angl a (pt e t a₁ y) / unit e t a₁ - √y| ≤ √(2 * (C / c ^ 2 * R ^ 2) + 25 * (R + C / c ^ 2 * R ^ 2) ^ 2) * unit e t a₁ := by
  have hC := H.turn.hC
  have hc := H.turn.hc
  have u := H.unit_pos h
  obtain ⟨r1, -⟩ := H.gap_close h hy yR h2 δ1
  set δ := unit e t a₁ with hδ
  set L := C / c ^ 2 * R ^ 2 with hL
  have L0 : 0 ≤ L := by positivity
  set s := pt e t a₁ y with hs
  have mem : s ∈ Icc t ρ := ⟨by rw [hs, pt]; exact le_add_of_nonneg_right (mul_nonneg (div_nonneg H.e0.le (H.unit_pos h).le) hy.le), h2.le⟩
  have b0 := abs_le.1 (H.turn.coef.b0 s mem)
  set θ := angl a s with hθ
  have θ0 : 0 ≤ θ := Real.arccos_nonneg _
  have cθ : Real.cos θ = a s := Real.cos_arccos b0.1 b0.2
  set b := 1 - a s with hb
  have bn : 0 ≤ b := by linarith
  have d4 : δ ^ 4 ≤ δ ^ 2 := pow_le_pow_of_le_one u.le δ1 (by norm_num)
  have b1 : b ≤ (R + L) * δ ^ 2 := by
    have := (abs_le.1 r1).2
    have : δ ^ 2 * y / 2 ≤ R * δ ^ 2 := by nlinarith [sq_nonneg δ]
    have := mul_le_mul_of_nonneg_left d4 L0
    linarith
  have c3 := angle_sq_close θ0 (Real.arccos_le_pi _) (by rw [cθ, hb]; ring : Real.cos θ = 1 - b) (by linarith)
  have c4 : |(θ / δ) ^ 2 - y| ≤ (2 * L + 25 * (R + L) ^ 2) * δ ^ 2 := by
    have e2 : (θ / δ) ^ 2 - y = ((θ ^ 2 - 2 * b) + 2 * (b - δ ^ 2 * y / 2)) / δ ^ 2 := by field_simp; ring
    rw [e2, abs_div, abs_of_pos (by positivity : 0 < δ ^ 2), div_le_iff₀ (by positivity)]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul, abs_two]
    have := pow_le_pow_left₀ bn b1 2
    calc _ ≤ 25 * ((R + L) * δ ^ 2) ^ 2 + 2 * (L * δ ^ 4) := by linarith
      _ = _ := by ring
  exact sqrt_close (div_nonneg θ0 u.le) u hy c4

end

end QOU.TaylorWoodward.TurningPoint
