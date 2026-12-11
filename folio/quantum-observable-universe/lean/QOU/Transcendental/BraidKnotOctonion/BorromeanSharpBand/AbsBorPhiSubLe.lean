import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.NegDerivBorPhiLe

/-!
# `BorromeanSharpBand`, step 14 of 26: `abs_borPhi_sub_le`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 abs_borPhi_sub_le
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- Two-sided Lipschitz bound of `φ` near `π/2`. -/
theorem abs_borPhi_sub_le {h u τ : ℝ} (hh : 0 < h) (hτu : |u - π / 2| ≤ τ)
    (hτ : (τ + h) ^ 2 < 2) (hτπ : τ + 2 * h ≤ π / 2) :
    |borPhi h u - borPhi h (π / 2)| ≤ 2 / (1 - (τ + h) ^ 2 / 2) * |u - π / 2| := by
  have hpi := Real.pi_pos
  have hτ0 : 0 ≤ τ := le_trans (abs_nonneg _) hτu
  have hab := abs_le.mp hτu
  -- every point between u and π/2 is in the window
  have hwin : ∀ x ∈ Set.uIcc u (π / 2), 0 < x ∧ x / 2 + h ≤ π / 2 ∧ |x - π / 2| ≤ τ := by
    intro x hx
    rw [Set.mem_uIcc] at hx
    rcases hx with ⟨a, b⟩ | ⟨a, b⟩
    · refine ⟨by linarith, by linarith, ?_⟩
      rw [abs_le]; constructor <;> linarith
    · refine ⟨by linarith, by linarith, ?_⟩
      rw [abs_le]; constructor <;> linarith
  have hder : ∀ x ∈ Set.uIcc u (π / 2), HasDerivAt (borPhi h)
      (-(1 / Real.sin x + Real.cos (x / 2 + h) / (Real.cos (x / 2) * Real.sin (x + h)))) x := by
    intro x hx
    obtain ⟨a, b, _⟩ := hwin x hx
    exact hasDerivAt_borPhi hh a (by linarith)
  have hbd : ∀ x ∈ Set.uIcc u (π / 2),
      ‖-(1 / Real.sin x + Real.cos (x / 2 + h) / (Real.cos (x / 2) * Real.sin (x + h)))‖
        ≤ 2 / (1 - (τ + h) ^ 2 / 2) := by
    intro x hx
    obtain ⟨a, b, c⟩ := hwin x hx
    have hup := neg_deriv_borPhi_le hh a b c hτ
    have hlo := neg_deriv_borPhi_ge hh a b
    have hcr : 0 ≤ Real.cos (x / 2 + h) / Real.cos (x / 2) := by
      apply div_nonneg
      · exact Real.cos_nonneg_of_mem_Icc ⟨by linarith, b⟩
      · exact (Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩).le
    rw [Real.norm_eq_abs, abs_neg, abs_of_nonneg (by linarith)]
    exact hup
  have := Convex.norm_image_sub_le_of_norm_hasDerivWithin_le
    (fun x hx => (hder x hx).hasDerivWithinAt) hbd (convex_uIcc u (π / 2))
    Set.left_mem_uIcc Set.right_mem_uIcc
  rw [Real.norm_eq_abs, Real.norm_eq_abs, abs_sub_comm] at this
  rw [abs_sub_comm (u) (π / 2)]
  exact this

end QOU.Knot.FigureEightVolume
