import QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor.SinGeHalf

/-!
# `WhiteheadWindowTaylor`, step 2 of 16: `log_two_sin_taylor`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadWindowTaylor.lean`.

Archimedean step: T3 log_two_sin_taylor
-/

namespace QOU.Knot.WhiteheadInner
open Real

/-- **Taylor brick.** On `[π/6, 5π/6]`,
`|log(2 sin θ) − log(2 sin c) − cot c · (θ − c)| ≤ 4 (θ − c)²`. -/
theorem log_two_sin_taylor {c θ : ℝ} (hc1 : π / 6 ≤ c) (hc2 : c ≤ 5 * π / 6)
    (hθ1 : π / 6 ≤ θ) (hθ2 : θ ≤ 5 * π / 6) :
    |Real.log (2 * Real.sin θ) - Real.log (2 * Real.sin c)
        - Real.cos c / Real.sin c * (θ - c)| ≤ 4 * (θ - c) ^ 2 := by
  set s := Set.uIcc c θ with hs
  have hsub : ∀ t ∈ s, π / 6 ≤ t ∧ t ≤ 5 * π / 6 := by
    intro t ht
    rcases Set.mem_uIcc.mp ht with h | h
    · exact ⟨by linarith [h.1], by linarith [h.2]⟩
    · exact ⟨by linarith [h.1], by linarith [h.2]⟩
  have hsc : 1 / 2 ≤ Real.sin c := sin_ge_half hc1 hc2
  set F : ℝ → ℝ := fun t => Real.log (2 * Real.sin t) - Real.cos c / Real.sin c * t with hF
  set F' : ℝ → ℝ := fun t => Real.cos t / Real.sin t - Real.cos c / Real.sin c with hF'
  have hderiv : ∀ t ∈ s, HasDerivWithinAt F (F' t) s t := by
    intro t ht
    have hst : 1 / 2 ≤ Real.sin t := sin_ge_half (hsub t ht).1 (hsub t ht).2
    have h1 : HasDerivAt (fun t => 2 * Real.sin t) (2 * Real.cos t) t :=
      (Real.hasDerivAt_sin t).const_mul 2
    have h2 := h1.log (by linarith)
    have h3 := h2.sub ((hasDerivAt_id t).const_mul (Real.cos c / Real.sin c))
    have heq : 2 * Real.cos t / (2 * Real.sin t) - Real.cos c / Real.sin c * 1 = F' t := by
      simp only [hF']; field_simp
    rw [heq] at h3
    exact h3.hasDerivWithinAt
  have hbound : ∀ t ∈ s, ‖F' t‖ ≤ 4 * |θ - c| := by
    intro t ht
    have hst : 1 / 2 ≤ Real.sin t := sin_ge_half (hsub t ht).1 (hsub t ht).2
    have hdist : |t - c| ≤ |θ - c| := by
      rcases Set.mem_uIcc.mp ht with h | h
      · rw [abs_of_nonneg (by linarith [h.1]), abs_of_nonneg (by linarith [h.1, h.2])]; linarith [h.2]
      · rw [abs_of_nonpos (by linarith [h.2]), abs_of_nonpos (by linarith [h.1, h.2])]; linarith [h.1]
    have hkey : F' t = Real.sin (c - t) / (Real.sin t * Real.sin c) := by
      simp only [hF']
      rw [Real.sin_sub]
      field_simp
    rw [Real.norm_eq_abs, hkey, abs_div, abs_of_pos (by positivity : 0 < Real.sin t * Real.sin c)]
    have hsn : |Real.sin (c - t)| ≤ |θ - c| := by
      refine le_trans Real.abs_sin_le_abs ?_
      rw [abs_sub_comm]; exact hdist
    have hprod : 1 / 4 ≤ Real.sin t * Real.sin c := by nlinarith
    rw [div_le_iff₀ (by linarith)]
    nlinarith [abs_nonneg (θ - c)]
  have hmain := Convex.norm_image_sub_le_of_norm_hasDerivWithin_le hderiv hbound
    (convex_uIcc c θ) (Set.left_mem_uIcc) (Set.right_mem_uIcc)
  rw [Real.norm_eq_abs, Real.norm_eq_abs] at hmain
  have hrw : F θ - F c = Real.log (2 * Real.sin θ) - Real.log (2 * Real.sin c)
        - Real.cos c / Real.sin c * (θ - c) := by simp only [hF]; ring
  rw [hrw] at hmain
  calc _ ≤ 4 * |θ - c| * |θ - c| := hmain
    _ = 4 * (θ - c) ^ 2 := by rw [mul_assoc, ← sq, sq_abs]

end QOU.Knot.WhiteheadInner
