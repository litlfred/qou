import QOU.Transcendental.MassTheory.ObtuseTiling.WedgeAtPiDivTwoEqEmpty

/-!
# `ObtuseTiling`, step 14 of 20: `gamma_chord_of_mem_alpha_right`

Split from `QOU.Transcendental.MassTheory.ObtuseTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseTiling.lean`.

Archimedean step: T3 gamma_chord_of_mem_alpha_right
-/

namespace QOU.Archimedean.HyperbolicVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set MeasureTheory

/-- **The `γ`-chord for a point of `W_α`, at `γ = π/2`** — strict, and with no
appeal to `W_sub` (which is empty here).  The second certificate at `cos γ = 0`
reads `perp_{t+2γ}·sin β = cos α·(γ-chord slack)`, and `W_α`'s lower edge gives
`perp_{t+2γ} > 0`. -/
theorem gamma_chord_of_mem_alpha_right {R t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : γ = π / 2) (hsum : α + β + γ = π)
    {w : ℝ × ℝ} (hw : w ∈ wedgeAt R (t + 2 * γ + α) α) :
    w.1 * Real.cos (t + γ) + w.2 * Real.sin (t + γ) < R * Real.cos γ := by
  have hπ : 0 < π := Real.pi_pos
  have hα : α < π / 2 := by linarith
  have hsβ : 0 < Real.sin β := Real.sin_pos_of_pos_of_lt_pi hβ0 (by linarith)
  have hcα : 0 < Real.cos α := Real.cos_pos_of_mem_Ioo ⟨by linarith, hα⟩
  have hcγ : Real.cos γ = 0 := by rw [hγ]; exact Real.cos_pi_div_two
  have hlo : 0 < -(w.1 * Real.sin (t + 2 * γ)) + w.2 * Real.cos (t + 2 * γ) := by
    have h := wedgeAt_lower hα0 hα w hw
    rwa [show t + 2 * γ + α - α = t + 2 * γ by ring] at h
  have hcert := perp_second_certificate (R := R) (t := t) hsum w
  rw [hcγ] at hcert ⊢
  rw [mul_zero]
  nlinarith [mul_pos hlo hsβ]

end QOU.Archimedean.HyperbolicVolume
