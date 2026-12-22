import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.IsCompactSegmentPrime

/-!
# `PLDeltaMove`, step 6 of 12: `apex_seg_ne_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaMove` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 apex_seg_ne_zero
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {a b c : E} {ρ : ℝ}

/-- If `a ≠ b`, `a ≠ c` and `[a, c] ∩ [c, b] ⊆ {c}`, then `a ∉ [m, c]`, `m` the midpoint of
`[a, b]`. -/
lemma apex_seg_ne_zero {a b c : E} (hab : a ≠ b) (hac : a ≠ c)
    (hseg : segment ℝ a c ∩ segment ℝ c b ⊆ {c}) :
    ∀ θ ∈ Icc (0 : ℝ) 1, (1 - θ) • (midpoint ℝ a b - a) + θ • (c - a) ≠ 0 := by
  rintro θ ⟨hθ0, hθ1⟩ h0
  have key : (2 * θ) • (c - a) + (1 - θ) • (b - a) = 0 := by
    simp only [midpoint_eq_smul_add, invOf_eq_inv] at h0
    linear_combination (norm := module) (2 : ℝ) • h0
  rcases hθ0.lt_or_eq with hθ | hθ
  · have hp : (1 + θ) ≠ 0 := by linarith
    have h1 : (1 + θ) • a = (2 * θ) • c + (1 - θ) • b := by
      linear_combination (norm := module) -key
    have ha : a = (2 * θ / (1 + θ)) • c + ((1 - θ) / (1 + θ)) • b := by
      calc a = (1 + θ)⁻¹ • ((1 + θ) • a) := by rw [smul_smul, inv_mul_cancel₀ hp, one_smul]
        _ = _ := by rw [h1, smul_add, smul_smul, smul_smul, div_eq_inv_mul, div_eq_inv_mul]
    have hmem : a ∈ segment ℝ c b :=
      ⟨_, _, div_nonneg (by linarith) (by linarith), div_nonneg (by linarith) (by linarith),
        by rw [← add_div, div_eq_one_iff_eq hp]; ring, ha.symm⟩
    exact hac (hseg ⟨left_mem_segment ℝ a c, hmem⟩)
  · subst hθ
    have : b = a := by simpa [sub_eq_zero] using key
    exact hab this.symm
end QOU.MathlibExt.PL
