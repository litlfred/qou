/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningWave.WaveIm

set_option autoImplicit false

/-!
# The oscillating solution to the right of a turning point: `Turn.wave_residual`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C ρ c t e : ℝ} {a a₁ a₂ a₃ Ψ : ℝ → ℝ}

theorem Turn.wave_residual (H : Turn C c ρ t a a₁ a₂ a₃) (hΨ : Phase e t ρ a Ψ) (e0 : 0 < e) {s : ℝ} (h1 : e < s - t) (h2 : s + e < ρ)
    (h3 : 4 * C * e ≤ gap a s) : ‖wave a Ψ (s + e) + wave a Ψ (s - e) - 2 * a s * wave a Ψ s‖ ≤ 300 * C ^ 3 * (e / gap a s) ^ 2 * ampl a s := by
  have hC := H.hC
  have D0 : 0 < gap a s := by nlinarith
  have hn := H.near e0 h1.le h2.le h3
  have he : e ≤ gap a s := by nlinarith
  have d : ∀ x, |x - s| ≤ e → HasDerivAt Ψ (angl a x / e) x := fun x hx => by
    have b := abs_le.1 hx
    exact hΨ x (by linarith) (by linarith)
  have r := H.coef.residual hC D0 e0 he hn d
  have i := H.coef.residual hC D0 e0 he hn (Ψ := fun x => Ψ x + Real.pi / 2) (fun x hx => (d x hx).add_const _)
  refine (norm_le_abs_re_add_abs_im _).trans ?_
  have er : (wave a Ψ (s + e) + wave a Ψ (s - e) - 2 * a s * wave a Ψ s).re =
      ampl a (s + e) * Real.cos (Ψ (s + e)) + ampl a (s - e) * Real.cos (Ψ (s - e)) - 2 * a s * (ampl a s * Real.cos (Ψ s)) := by
    rw [sub_re, add_re, show (2 : ℂ) * a s = ((2 * a s : ℝ) : ℂ) by push_cast; ring, re_ofReal_mul, wave_re, wave_re, wave_re]
  have ei : (wave a Ψ (s + e) + wave a Ψ (s - e) - 2 * a s * wave a Ψ s).im =
      ampl a (s + e) * Real.cos (Ψ (s + e) + Real.pi / 2) + ampl a (s - e) * Real.cos (Ψ (s - e) + Real.pi / 2) - 2 * a s * (ampl a s * Real.cos (Ψ s + Real.pi / 2)) := by
    rw [sub_im, add_im, show (2 : ℂ) * a s = ((2 * a s : ℝ) : ℂ) by push_cast; ring, im_ofReal_mul, wave_im, wave_im, wave_im]
  rw [er, ei]
  linarith

end

end QOU.TaylorWoodward.TurningPoint
