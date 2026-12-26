import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Complex.Liouville
import QOU.Transcendental.MathlibExt.BostConnes.Strip

/-!
# A strip function with equal boundary values is constant

If a bounded continuous function on the strip `0 ≤ Im z ≤ 1` is holomorphic inside and takes the same value at `t` and
`t + i`, its periodic extension is continuous on `ℂ` and holomorphic off the lines `Im z = n`. Such a line is removable
(`differentiableOn_of_off_line`, by the theorem of Morera), so the extension is a bounded entire function, and constant
(`Joins.const`).
-/

set_option autoImplicit false

namespace TypeThree

open Complex Set Filter Topology MeasureTheory
open BostConnes (Joins)

/-- The integral of `f` over the boundary of a rectangle, with the vertical bounds `a`, `b`. -/
noncomputable def bdry (f : ℂ → ℂ) (x y a b : ℝ) : ℂ :=
  (∫ t : ℝ in x..y, f (t + a * I)) - (∫ t : ℝ in x..y, f (t + b * I)) +
    I • (∫ s : ℝ in a..b, f (y + s * I)) - I • (∫ s : ℝ in a..b, f (x + s * I))

theorem bdry_add {f : ℂ → ℂ} (hf : Continuous f) (x y a b c : ℝ) : bdry f x y a b + bdry f x y b c = bdry f x y a c := by
  have h1 : ∀ r a b : ℝ, IntervalIntegrable (fun s : ℝ => f (r + s * I)) volume a b := fun r a b =>
    (hf.comp (by fun_prop : Continuous fun s : ℝ => (r + s * I : ℂ))).intervalIntegrable _ _
  rw [bdry, bdry, bdry, ← intervalIntegral.integral_add_adjacent_intervals (h1 y a b) (h1 y b c),
    ← intervalIntegral.integral_add_adjacent_intervals (h1 x a b) (h1 x b c), smul_add, smul_add]
  ring

/-- **A line is removable for a continuous function.** -/
theorem differentiableOn_of_off_line {f : ℂ → ℂ} (hf : Continuous f) {U : Set ℂ} (hU : IsOpen U) {l : ℝ}
    (hd : ∀ z ∈ U, z.im ≠ l → DifferentiableAt ℂ f z) : DifferentiableOn ℂ f U := by
  refine (isConservativeOn_and_continuousOn_iff_isDifferentiableOn hU).1 ⟨fun z w hzw => ?_, hf.continuousOn⟩
  rw [← add_eq_zero_iff_eq_neg, wedgeIntegral_add_wedgeIntegral_eq]
  show bdry f z.re w.re z.im w.im = 0
  -- a rectangle whose interior avoids the line
  have key : ∀ a b : ℝ, uIcc a b ⊆ uIcc z.im w.im → l ∉ Ioo (min a b) (max a b) → bdry f z.re w.re a b = 0 := by
    intro a b hab hl
    have h1 := integral_boundary_rect_eq_zero_of_continuousOn_of_differentiableOn f (z.re + a * I) (w.re + b * I)
      hf.continuousOn (by
        intro v hv
        simp only [add_re, ofReal_re, mul_re, I_re, mul_zero, ofReal_im, I_im, mul_one, sub_self, add_zero, add_im,
          mul_im, zero_add] at hv
        refine (hd v (hzw ?_) fun h => hl (h ▸ hv.2)).differentiableWithinAt
        exact ⟨Ioo_subset_Icc_self hv.1, hab (Ioo_subset_Icc_self hv.2)⟩)
    simp only [add_re, ofReal_re, mul_re, I_re, mul_zero, ofReal_im, I_im, mul_one, sub_self, add_zero, add_im,
      mul_im, zero_add] at h1
    exact h1
  by_cases hl : l ∈ Ioo (min z.im w.im) (max z.im w.im)
  · have h2 : l ∈ uIcc z.im w.im := Ioo_subset_Icc_self hl
    rw [← bdry_add hf z.re w.re z.im l w.im, key _ _ (uIcc_subset_uIcc left_mem_uIcc h2) ?_,
      key _ _ (uIcc_subset_uIcc h2 right_mem_uIcc) ?_, add_zero]
    · intro h
      rcases le_total l w.im with h3 | h3
      · rw [min_eq_left h3] at h; exact lt_irrefl _ h.1
      · rw [max_eq_left h3] at h; exact lt_irrefl _ h.2
    · intro h
      rcases le_total z.im l with h3 | h3
      · rw [max_eq_right h3] at h; exact lt_irrefl _ h.2
      · rw [min_eq_right h3] at h; exact lt_irrefl _ h.1
  · exact key _ _ subset_rfl hl

variable {g : ℝ → ℂ} {G : ℂ → ℂ}

/-- The periodic extension. -/
noncomputable def per (G : ℂ → ℂ) (z : ℂ) : ℂ := G (z - ⌊z.im⌋ * I)

theorem im_shift (z : ℂ) (n : ℤ) : (z - n * I).im = z.im - n := by simp

theorem per_eq (hG : Joins 1 g g G) (n : ℤ) {z : ℂ} (hz : z.im ∈ Icc (n : ℝ) (n + 1)) : per G z = G (z - n * I) := by
  rcases eq_or_lt_of_le hz.2 with h | h
  · have h1 : ⌊z.im⌋ = n + 1 := by rw [h]; exact_mod_cast Int.floor_intCast (n + 1)
    have h2 : z - ((n + 1 : ℤ) : ℂ) * I = (z.re : ℂ) :=
      Complex.ext (by simp) (by rw [im_shift, h]; push_cast; simp)
    have h3 : z - (n : ℂ) * I = z.re + (1 : ℝ) * I := by
      rw [← h2]; push_cast; ring
    rw [per, h1, h2, h3, hG.bot, hG.top]
  · rw [per, Int.floor_eq_iff.2 ⟨hz.1, h⟩]

theorem continuous_per (hG : Joins 1 g g G) : Continuous (per G) := by
  have h1 : ∀ n : ℤ, ContinuousOn (per G) (im ⁻¹' Icc (n : ℝ) (n + 1)) := fun n => by
    refine ContinuousOn.congr ?_ fun z hz => per_eq hG n hz
    refine hG.cont.comp (by fun_prop) fun z hz => ?_
    show (z - n * I).im ∈ Icc (0 : ℝ) 1
    rw [im_shift]; exact ⟨by linarith [hz.1], by linarith [hz.2]⟩
  refine continuous_iff_continuousAt.2 fun z => ?_
  have h2 := (h1 (⌊z.im⌋ - 1)).union_of_isClosed (h1 ⌊z.im⌋) (isClosed_Icc.preimage continuous_im)
    (isClosed_Icc.preimage continuous_im)
  refine h2.continuousAt (Filter.mem_of_superset ((isOpen_Ioo (a := (⌊z.im⌋ : ℝ) - 1) (b := ⌊z.im⌋ + 1)).preimage
    continuous_im |>.mem_nhds ⟨by linarith [Int.floor_le z.im], Int.lt_floor_add_one _⟩) fun w hw => ?_)
  rcases le_total w.im ⌊z.im⌋ with h | h
  · left; push_cast; exact ⟨hw.1.le, by linarith⟩
  · right; exact ⟨h, hw.2.le⟩

theorem differentiableAt_per (hG : Joins 1 g g G) {z : ℂ} (hz : z.im ≠ ⌊z.im⌋) : DifferentiableAt ℂ (per G) z := by
  have h1 : z.im ∈ Ioo (⌊z.im⌋ : ℝ) (⌊z.im⌋ + 1) := ⟨lt_of_le_of_ne (Int.floor_le _) (Ne.symm hz), Int.lt_floor_add_one _⟩
  have h2 : per G =ᶠ[𝓝 z] fun w => G (w - ⌊z.im⌋ * I) := by
    filter_upwards [(isOpen_Ioo.preimage continuous_im).mem_nhds h1] with w hw
    exact per_eq hG _ ⟨hw.1.le, hw.2.le⟩
  refine DifferentiableAt.congr_of_eventuallyEq ?_ h2
  have h3 : (z - ⌊z.im⌋ * I).im ∈ Ioo (0 : ℝ) 1 := by
    rw [im_shift]; exact ⟨by linarith [h1.1], by linarith [h1.2]⟩
  exact DifferentiableAt.comp z (hG.diff.differentiableAt ((isOpen_Ioo.preimage continuous_im).mem_nhds h3))
    (by fun_prop)

/-- **A strip function with equal boundary values is constant.** -/
theorem Joins.const (hG : Joins 1 g g G) (s t : ℝ) : g s = g t := by
  have h1 : Differentiable ℂ (per G) := fun z => by
    have h2 : IsOpen (im ⁻¹' Ioo (z.im - 1 / 2) (z.im + 1 / 2)) := isOpen_Ioo.preimage continuous_im
    have h3 : z ∈ im ⁻¹' Ioo (z.im - 1 / 2) (z.im + 1 / 2) := ⟨by linarith, by linarith⟩
    refine (differentiableOn_of_off_line (continuous_per hG) h2 (l := (round z.im : ℝ)) fun w hw hne =>
      differentiableAt_per hG fun h => hne ?_).differentiableAt (h2.mem_nhds h3)
    have h4 := abs_sub_round z.im
    have h5 : |((⌊w.im⌋ - round z.im : ℤ) : ℝ)| < 1 := by
      push_cast
      rw [← h]
      have h6 : |w.im - z.im| < 1 / 2 := abs_lt.2 ⟨by linarith [hw.1], by linarith [hw.2]⟩
      calc |w.im - round z.im| = |(w.im - z.im) + (z.im - round z.im)| := by congr 1; ring
        _ ≤ _ := abs_add_le _ _
        _ < 1 := by linarith
    have h6 : ⌊w.im⌋ - round z.im = 0 := Int.abs_lt_one_iff.1 (by exact_mod_cast h5)
    rw [h, sub_eq_zero.1 h6]
  obtain ⟨C, hC⟩ := hG.bdd
  have h2 : Bornology.IsBounded (range (per G)) := by
    refine isBounded_iff_forall_norm_le.2 ⟨C, ?_⟩
    rintro _ ⟨z, rfl⟩
    refine hC _ ?_
    show (z - ⌊z.im⌋ * I).im ∈ Icc (0 : ℝ) 1
    rw [im_shift]
    exact ⟨by linarith [Int.floor_le z.im], by linarith [Int.lt_floor_add_one z.im]⟩
  have h3 : ∀ r : ℝ, per G r = g r := fun r => by
    rw [per, ofReal_im, Int.floor_zero, Int.cast_zero, zero_mul, sub_zero, hG.bot]
  rw [← h3, ← h3]
  exact h1.apply_eq_apply_of_bounded h2 _ _

end TypeThree
