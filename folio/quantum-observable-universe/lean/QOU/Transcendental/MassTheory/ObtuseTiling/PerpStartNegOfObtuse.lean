import QOU.Transcendental.MassTheory.ObtuseTiling.PerpSecondCertificate

/-!
# `ObtuseTiling`, step 5 of 20: `perp_start_neg_of_obtuse`

Split from `QOU.Transcendental.MassTheory.ObtuseTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseTiling.lean`.

Archimedean step: T3 perp_start_neg_of_obtuse
-/

namespace QOU.Archimedean.HyperbolicVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set MeasureTheory

/-- **The triangle lies strictly below the first vertex ray.**

`cos γ < 0` is the whole content: it flips the first term of
`perp_start_certificate`, and the second is negative anyway because `β` is
acute.  In the acute case both terms have the opposite sign and the conclusion
is false — the circumcentre is then inside the triangle and `perp_t` takes both
signs on it. -/
theorem perp_start_neg_of_obtuse {R t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : π / 2 ≤ γ)
    (hsum : α + β + γ = π) {w : ℝ × ℝ} (hw : w ∈ inscribedTriangle R t α β γ) :
    -(w.1 * Real.sin t) + w.2 * Real.cos t < 0 := by
  obtain ⟨⟨h₁, -⟩, h₃⟩ := hw
  -- `β < π/2` from `γ ≥ π/2` and the angle sum; `acute_of_obtuse_third` wants
  -- the strict `γ > π/2` and is not needed for this.
  have hβ : β < π / 2 := by linarith
  have hπ : 0 < π := Real.pi_pos
  have hsα : 0 < Real.sin α := Real.sin_pos_of_pos_of_lt_pi hα0 (by linarith)
  have hcβ : 0 < Real.cos β := Real.cos_pos_of_mem_Ioo ⟨by linarith, hβ⟩
  have hcγ : Real.cos γ ≤ 0 :=
    Real.cos_nonpos_of_pi_div_two_le_of_le hγ (by linarith)
  have hF : w.1 * Real.cos (t + γ) + w.2 * Real.sin (t + γ) < R * Real.cos γ := h₁
  have hG : w.1 * Real.cos (t + 2 * γ + 2 * α + β)
      + w.2 * Real.sin (t + 2 * γ + 2 * α + β) < R * Real.cos β := h₃
  have hcert := perp_start_certificate (R := R) (t := t) hsum w
  have hkey : (-(w.1 * Real.sin t) + w.2 * Real.cos t) * Real.sin α < 0 := by
    rw [hcert]
    nlinarith [mul_nonneg (neg_nonneg.mpr hcγ) (sub_pos.mpr hG).le,
      mul_pos hcβ (sub_pos.mpr hF)]
  by_contra hcon
  push_neg at hcon
  nlinarith [mul_nonneg hcon hsα.le]

end QOU.Archimedean.HyperbolicVolume
