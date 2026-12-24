/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningWave.TurnLip

set_option autoImplicit false

/-!
# The oscillating solution to the right of a turning point: `Turn.near`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C ρ c t e : ℝ} {a a₁ a₂ a₃ Ψ : ℝ → ℝ}

theorem Turn.near (H : Turn C c ρ t a a₁ a₂ a₃) (e0 : 0 < e) {s : ℝ} (h1 : e ≤ s - t) (h2 : s + e ≤ ρ) (h3 : 4 * C * e ≤ gap a s) :
    ∀ x, |x - s| ≤ e → x ∈ Icc t ρ ∧ gap a s / 2 ≤ gap a x := by
  intro x hx
  have b := abs_le.1 hx
  have hC := H.hC
  have m : x ∈ Icc t ρ := ⟨by linarith, by linarith⟩
  refine ⟨m, ?_⟩
  have l := (abs_le.1 (H.lip (s := s) (x := x) ⟨by linarith, by linarith⟩ m)).1
  have : 2 * C * |x - s| ≤ 2 * C * e := mul_le_mul_of_nonneg_left hx (by linarith)
  linarith

end

end QOU.TaylorWoodward.TurningPoint
