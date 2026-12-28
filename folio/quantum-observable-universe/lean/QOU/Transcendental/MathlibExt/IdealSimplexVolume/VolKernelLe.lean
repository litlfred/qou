import QOU.Transcendental.MathlibExt.IdealSimplexVolume.InvSqLe

/-!
# The volume integral of a simplex in three dimensions, step 4 of 7: `volKernel_le`

The overview is in `QOU.Transcendental.MathlibExt.IdealSimplexVolume`.

Archimedean step: T3 `MathlibExt.IdealSimplex.volKernel_le`
-/

set_option autoImplicit false

namespace MathlibExt.IdealSimplex

open MeasureTheory Set

/-- On the cube the quadratic form is positive and the integrand is at most a multiple of the bound. -/
theorem volKernel_le {δ : ℝ} (hδ : 0 < δ) {m : Fin 10 → ℝ} (h₀ : ∀ i, i.1 < 4 → 0 ≤ m i) (h : ∀ i, 4 ≤ i.1 → δ ≤ m i)
    {x : ℝ × ℝ × ℝ} (hx : x ∈ openCube) : 0 < simplexQuad m x ∧ ‖volKernel m x‖ ≤ (δ ^ 2)⁻¹ * volBound x := by
  obtain ⟨r, s, t⟩ := x
  obtain ⟨hr, hs, ht⟩ := hx
  have hr : r ∈ Ioo (0 : ℝ) 1 := hr
  have hs : s ∈ Ioo (0 : ℝ) 1 := hs
  have ht : t ∈ Ioo (0 : ℝ) 1 := ht
  have r1 := sub_pos.2 hr.2
  have s1 := sub_pos.2 hs.2
  have t1 := sub_pos.2 ht.2
  have r0 := hr.1
  have s0 := hs.1
  have t0 := ht.1
  have hq := simplexQuad_ge h₀ h (Ioo_subset_Icc_self hr) (Ioo_subset_Icc_self hs) (Ioo_subset_Icc_self ht)
  set E := (1 - s) + s * (r * (1 - r)) with hE
  set D := (1 - t) + t * (s * E) with hD
  have hE0 : 0 < E := by positivity
  have hD0 : 0 < D := by positivity
  have hrr : r * (1 - r) ≤ 1 := by nlinarith
  have hE1 : E ≤ 1 := by nlinarith
  have hsE : s * E ≤ 1 := by nlinarith
  have hb := inv_sq_le (D := D) (E := E) ht.2 hs.1 hs.2 hr.1 hr.2 (by rw [hD]; nlinarith [mul_pos t0 (mul_pos s0 hE0)])
    (by rw [hD]; nlinarith) (by rw [hE]; nlinarith [mul_pos s0 (mul_pos r0 r1)]) (by rw [hE]; nlinarith)
  have hq0 : 0 < δ * (t * D) := by positivity
  have hq' : 0 < simplexQuad m (r, s, t) := hq0.trans_le hq
  refine ⟨hq', ?_⟩
  rw [Real.norm_of_nonneg (by simp only [volKernel]; positivity)]
  have h₁ : volKernel m (r, s, t) ≤ s * t ^ 2 / (δ * (t * D)) ^ 2 := by
    simp only [volKernel]
    exact div_le_div_of_nonneg_left (by positivity) (by positivity) (pow_le_pow_left₀ hq0.le hq 2)
  have h₂ : s * t ^ 2 / (δ * (t * D)) ^ 2 = (δ ^ 2)⁻¹ * (s / D ^ 2) := by field_simp
  rw [h₂] at h₁
  exact h₁.trans (mul_le_mul_of_nonneg_left hb (by positivity))

end MathlibExt.IdealSimplex
