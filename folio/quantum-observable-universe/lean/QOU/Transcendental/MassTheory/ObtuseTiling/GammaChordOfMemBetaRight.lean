import QOU.Transcendental.MassTheory.ObtuseTiling.GammaChordOfMemAlphaRight

/-!
# `ObtuseTiling`, step 15 of 20: `gamma_chord_of_mem_beta_right`

Split from `QOU.Transcendental.MassTheory.ObtuseTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseTiling.lean`.

Archimedean step: T3 gamma_chord_of_mem_beta_right
-/

namespace QOU.Archimedean.HyperbolicVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set MeasureTheory

/-- **The `γ`-chord for a point of `W_β`, at `γ = π/2`** — the mirror, from the
FIRST certificate and `W_β`'s upper edge (`perp_t < 0` after the `2π` shift). -/
theorem gamma_chord_of_mem_beta_right {R t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : γ = π / 2) (hsum : α + β + γ = π)
    {w : ℝ × ℝ} (hw : w ∈ wedgeAt R (t + 2 * γ + 2 * α + β) β) :
    w.1 * Real.cos (t + γ) + w.2 * Real.sin (t + γ) < R * Real.cos γ := by
  have hπ : 0 < π := Real.pi_pos
  have hβ : β < π / 2 := by linarith
  have hsα : 0 < Real.sin α := Real.sin_pos_of_pos_of_lt_pi hα0 (by linarith)
  have hcβ : 0 < Real.cos β := Real.cos_pos_of_mem_Ioo ⟨by linarith, hβ⟩
  have hcγ : Real.cos γ = 0 := by rw [hγ]; exact Real.cos_pi_div_two
  have hup : -(w.1 * Real.sin t) + w.2 * Real.cos t < 0 := by
    have h := wedgeAt_upper hβ0 hβ w hw
    rwa [show t + 2 * γ + 2 * α + β + β = t + 2 * π by linarith,
      Real.sin_add_two_pi, Real.cos_add_two_pi] at h
  have hcert := perp_start_certificate (R := R) (t := t) hsum w
  rw [hcγ] at hcert ⊢
  rw [mul_zero]
  nlinarith [mul_pos (neg_pos.mpr hup) hsα]

end QOU.Archimedean.HyperbolicVolume
