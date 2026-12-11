import QOU.Transcendental.MassTheory.ObtuseTiling.PerpStartNegOfObtuse

/-!
# `ObtuseTiling`, step 6 of 20: `perp_second_pos_of_obtuse`

Split from `QOU.Transcendental.MassTheory.ObtuseTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseTiling.lean`.

Archimedean step: T3 perp_second_pos_of_obtuse
-/

namespace QOU.Archimedean.HyperbolicVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set MeasureTheory

/-- **The triangle lies strictly above the second vertex ray** — the mirror,
from `perp_second_certificate` with `α` acute in place of `β`. -/
theorem perp_second_pos_of_obtuse {R t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : π / 2 ≤ γ)
    (hsum : α + β + γ = π) {w : ℝ × ℝ} (hw : w ∈ inscribedTriangle R t α β γ) :
    0 < -(w.1 * Real.sin (t + 2 * γ)) + w.2 * Real.cos (t + 2 * γ) := by
  obtain ⟨⟨h₁, h₂⟩, -⟩ := hw
  have hα : α < π / 2 := by linarith
  have hπ : 0 < π := Real.pi_pos
  have hsβ : 0 < Real.sin β := Real.sin_pos_of_pos_of_lt_pi hβ0 (by linarith)
  have hcα : 0 < Real.cos α := Real.cos_pos_of_mem_Ioo ⟨by linarith, hα⟩
  have hcγ : Real.cos γ ≤ 0 :=
    Real.cos_nonpos_of_pi_div_two_le_of_le hγ (by linarith)
  have hF : w.1 * Real.cos (t + γ) + w.2 * Real.sin (t + γ) < R * Real.cos γ := h₁
  have hH : w.1 * Real.cos (t + 2 * γ + α) + w.2 * Real.sin (t + 2 * γ + α)
      < R * Real.cos α := h₂
  have hcert := perp_second_certificate (R := R) (t := t) hsum w
  have hkey : 0 < (-(w.1 * Real.sin (t + 2 * γ)) + w.2 * Real.cos (t + 2 * γ))
      * Real.sin β := by
    rw [hcert]
    nlinarith [mul_pos hcα (sub_pos.mpr hF),
      mul_nonneg (neg_nonneg.mpr hcγ) (sub_pos.mpr hH).le]
  by_contra hcon
  push_neg at hcon
  nlinarith [mul_nonneg (neg_nonneg.mpr hcon) hsβ.le]

end QOU.Archimedean.HyperbolicVolume
