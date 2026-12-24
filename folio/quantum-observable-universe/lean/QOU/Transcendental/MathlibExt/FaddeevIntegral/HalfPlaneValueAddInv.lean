/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpMulAddInv
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpMulInvAdd
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueAdd
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueAddInvOfLe

/-!
# Faddeev's integral: shift equations of the extension

Archimedean step: T3 `halfPlaneValue_add_inv`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- The shift equation by `1/b` in the right half plane. -/
theorem halfPlaneValue_add_inv (hb : 0 < b.re) (h0 : 0 < w.re) :
    halfPlaneValue b (w + b⁻¹) = (1 - expMul b⁻¹ w) * halfPlaneValue b w := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hr : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  obtain ⟨n, hn⟩ : ∃ n : ℕ, w.re ≤ (n + 1) * b.re := by
    obtain ⟨n, hn⟩ := exists_nat_gt (w.re / b.re)
    exact ⟨n, by rw [div_lt_iff₀ hb] at hn; nlinarith⟩
  induction n generalizing w with
  | zero => exact halfPlaneValue_add_inv_of_le hb h0 (by simpa using hn)
  | succ n ih =>
    rcases le_or_gt w.re b.re with h | h
    · exact halfPlaneValue_add_inv_of_le hb h0 h
    have hw : 0 < (w - b).re := by rw [sub_re]; linarith
    have h3 := ih hw (by rw [sub_re]; push_cast at hn; linarith)
    have h4 := halfPlaneValue_add hb hw
    have h5 := halfPlaneValue_add (w := w - b + b⁻¹) hb (by rw [add_re]; linarith)
    rw [show w - b + b⁻¹ + b = w + b⁻¹ by ring] at h5
    rw [sub_add_cancel] at h4
    have h6 := expMul_inv_add hb0 (w - b)
    rw [sub_add_cancel] at h6
    rw [h5, h3, h4, expMul_add_inv hb0, h6]; ring

end Complex.Faddeev
