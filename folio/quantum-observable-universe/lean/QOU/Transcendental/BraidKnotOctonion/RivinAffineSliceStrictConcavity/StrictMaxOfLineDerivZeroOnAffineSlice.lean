import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity

/-!
# `RivinAffineSliceStrictConcavity`, step 2 of 17: `strict_max_of_line_deriv_zero_on_affine_slice`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 strict_max_of_line_deriv_zero_on_affine_slice
-/

set_option autoImplicit false

namespace QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

open Real Set QOU.MathlibExt QOU.Knot.Rivin
open scoped BigOperators

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- **Strict Global Maximum at an Affine-Slice Critical Point (`mlgp` Gap 3):**
If `F` is strictly concave on `U ∩ A` and `p ∈ U ∩ A` has zero directional derivative at `t = 0`
along every segment `t ↦ p + t • v` (`v ∈ A.direction`, `v ≠ 0`, `p + v ∈ U ∩ A`), then
`F y < F p` for every `y ∈ U ∩ A` with `y ≠ p`. -/
theorem strict_max_of_line_deriv_zero_on_affine_slice {U : Set E} {A : AffineSubspace ℝ E}
    {F : E → ℝ} (hstrict : StrictConcaveOn ℝ (U ∩ (A : Set E)) F)
    {p : E} (hp : p ∈ U ∩ (A : Set E))
    (hcrit : ∀ v ∈ A.direction, v ≠ 0 → p + v ∈ U ∩ (A : Set E) →
      HasDerivAt (fun t : ℝ => F (p + t • v)) 0 0)
    {y : E} (hy : y ∈ U ∩ (A : Set E)) (hy_ne : y ≠ p) :
    F y < F p := by
  by_contra hle
  push_neg at hle
  have hv_dir : y - p ∈ A.direction := AffineSubspace.vsub_mem_direction hy.2 hp.2
  have hv_ne : y - p ≠ 0 := sub_ne_zero.mpr hy_ne
  have hp_add : p + (y - p) ∈ U ∩ (A : Set E) := by rwa [add_sub_cancel]
  set g : ℝ → ℝ := fun t => F (p + t • (y - p))
  have hg_deriv : HasDerivAt g 0 0 := hcrit (y - p) hv_dir hv_ne hp_add
  have hg_strict : StrictConcaveOn ℝ (Icc (0 : ℝ) 1) g :=
    MathlibExt.StrictConcaveOn.restrict_segment hstrict hp hy hy_ne.symm
  have hg0 : g 0 = F p := by simp [g]
  have hg1 : g 1 = F y := by simp [g]
  have hmid_ineq : (1 / 2 : ℝ) * g 0 + (1 / 2 : ℝ) * g 1 < g (1 / 2) := by
    have h := hg_strict.2 (left_mem_Icc.mpr zero_le_one) (right_mem_Icc.mpr zero_le_one)
      zero_ne_one (by norm_num : (0 : ℝ) < 1 / 2) (by norm_num : (0 : ℝ) < 1 / 2)
      (by norm_num : (1 / 2 : ℝ) + 1 / 2 = 1)
    have hc : (1 / 2 : ℝ) • (0 : ℝ) + (1 / 2 : ℝ) • (1 : ℝ) = 1 / 2 := by norm_num
    rw [hc] at h
    simpa [smul_eq_mul] using h
  have hδ : 0 < g (1 / 2) - g 0 := by linarith
  obtain ⟨r, hr_pos, hr_spec⟩ :=
    Metric.tendsto_nhdsWithin_nhds.mp hg_deriv.tendsto_slope_zero_right (g (1 / 2) - g 0) hδ
  set t₀ : ℝ := min (r / 2) (1 / 4)
  have ht₀_pos : 0 < t₀ := lt_min (half_pos hr_pos) (by norm_num)
  have ht₀_lt_r : t₀ < r := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hr_pos)
  have ht₀_le_qtr : t₀ ≤ 1 / 4 := min_le_right _ _
  have hslope_lt : t₀⁻¹ * (g t₀ - g 0) < g (1 / 2) - g 0 := by
    have hd := hr_spec (show t₀ ∈ Ioi (0 : ℝ) from ht₀_pos)
      (by rw [Real.dist_eq, sub_zero, abs_of_pos ht₀_pos]; exact ht₀_lt_r)
    rw [Real.dist_eq, sub_zero, zero_add, smul_eq_mul] at hd
    exact lt_of_le_of_lt (le_abs_self _) hd
  have hgt_upper : g t₀ - g 0 < t₀ * (g (1 / 2) - g 0) := by
    have hm := (mul_lt_mul_iff_of_pos_left ht₀_pos).mpr hslope_lt
    rwa [← mul_assoc, mul_inv_cancel₀ (ne_of_gt ht₀_pos), one_mul] at hm
  have hgt_lower : 2 * t₀ * (g (1 / 2) - g 0) ≤ g t₀ - g 0 := by
    have hhalf_mem : (1 / 2 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨by norm_num, by norm_num⟩
    have ha : 0 ≤ 1 - 2 * t₀ := by linarith
    have hb : 0 ≤ 2 * t₀ := by linarith
    have hab : (1 - 2 * t₀) + 2 * t₀ = 1 := by ring
    have hcc := (hg_strict.concaveOn).2 (left_mem_Icc.mpr zero_le_one) hhalf_mem ha hb hab
    have hpt : (1 - 2 * t₀) • (0 : ℝ) + (2 * t₀) • (1 / 2 : ℝ) = t₀ := by
      simp only [smul_eq_mul]; ring
    rw [hpt] at hcc
    simp only [smul_eq_mul] at hcc
    linarith
  have hpos_prod : 0 < t₀ * (g (1 / 2) - g 0) := mul_pos ht₀_pos hδ
  linarith

end QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice
