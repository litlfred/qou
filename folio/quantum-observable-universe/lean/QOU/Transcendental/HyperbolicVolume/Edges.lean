import QOU.Transcendental.HyperbolicVolume.Geometry

set_option autoImplicit false

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

/-- The open triangle `(o, v_i, v_j)` when it is positively oriented. -/
def posFan (o vi vj : ℂ) : Set ℂ :=
  {w | 0 < cross (vi - o) (w - o) ∧ cross (vj - o) (w - o) < 0 ∧ 0 < cross (vj - vi) (w - vi)}

/-- The open triangle `(o, v_i, v_j)` when it is negatively oriented. -/
def negFan (o vi vj : ℂ) : Set ℂ :=
  {w | cross (vi - o) (w - o) < 0 ∧ 0 < cross (vj - o) (w - o) ∧ cross (vj - vi) (w - vi) < 0}

theorem cross_antisymm (a b : ℂ) : cross a b = -cross b a := by simp only [cross_eq]; ring

theorem negFan_eq_posFan (o vi vj : ℂ) : negFan o vi vj = posFan o vj vi := by
  ext w
  simp only [negFan, posFan, mem_setOf_eq]
  rw [cross_edge o vi vj w, cross_edge o vj vi w, cross_antisymm (vj - o) (vi - o)]
  constructor
  · rintro ⟨a, b, c⟩; exact ⟨b, a, by linarith⟩
  · rintro ⟨a, b, c⟩; exact ⟨b, a, by linarith⟩

theorem measurableSet_cross_lt (a b : ℂ) (c : ℝ) : MeasurableSet {w : ℂ | cross a (w - b) < c} :=
  measurableSet_lt (by simp only [cross_eq]; fun_prop) measurable_const

theorem measurableSet_lt_cross (a b : ℂ) (c : ℝ) : MeasurableSet {w : ℂ | c < cross a (w - b)} :=
  measurableSet_lt measurable_const (by simp only [cross_eq]; fun_prop)

theorem measurableSet_posFan (o vi vj : ℂ) : MeasurableSet (posFan o vi vj) :=
  (measurableSet_lt_cross _ _ 0).inter ((measurableSet_cross_lt _ _ 0).inter
    (measurableSet_lt_cross _ _ 0))

/-- `∫ h` over a closed fan of half-angle `θ < π/2` is `Л(θ)`. -/
theorem lintegral_closedFan {o : ℂ} {R α θ : ℝ} (hR : 0 < R) (h0 : 0 < θ) (hθ : θ < π / 2) :
    ∫⁻ w in closedFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)),
        heightDensity o R w
      = ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (2 * θ) / 2) := by
  have hc : (R : ℂ) * exp ((α + θ : ℝ) * I) ≠ 0 :=
    mul_ne_zero (by exact_mod_cast hR.ne') (Complex.exp_ne_zero _)
  rw [closedFan_eq_image hR h0 hθ, lintegral_image_affine o _ hc (measurableSet_fanTri θ)]
  have : ∀ u, ENNReal.ofReal (normSq ((R : ℂ) * exp ((α + θ : ℝ) * I)))
      * heightDensity o R (o + (R * exp ((α + θ : ℝ) * I)) * u) = shadowDensity u := by
    intro u
    have := normSq_mul_heightDensity o ((R : ℂ) * exp ((α + θ : ℝ) * I)) u hc
    rwa [norm_R_exp hR] at this
  simp only [this]
  exact lintegral_fanTri h0 hθ

theorem exp_sub_ne_zero {R : ℝ} (hR : 0 < R) (x : ℝ) : (R : ℂ) * exp ((x : ℝ) * I) ≠ 0 :=
  mul_ne_zero (by exact_mod_cast hR.ne') (Complex.exp_ne_zero _)

theorem sub_ne_zero_of_cross_ne {a b : ℂ} (h : cross a b ≠ 0) : b - a ≠ 0 := by
  intro hab; rw [sub_eq_zero.mp hab] at h; apply h; simp only [cross_eq]; ring

/-- `∫ h` over the open positive fan on an arc `2θ ∈ (0, 2π)`. -/
theorem lintegral_posFan {o : ℂ} {R α θ : ℝ} (hR : 0 < R) (h0 : 0 < θ) (hπ : θ < π) :
    ∫⁻ w in posFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)),
        heightDensity o R w
      = if θ < π / 2 then ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (2 * θ) / 2) else 0 := by
  have hK : cross ((o + R * exp ((α : ℝ) * I)) - o) ((o + R * exp ((α + 2 * θ : ℝ) * I)) - o)
      = R ^ 2 * Real.sin (2 * θ) := by
    rw [add_sub_cancel_left, add_sub_cancel_left, cross_exp]; congr 2; ring
  split_ifs with hθ
  · rw [← lintegral_closedFan hR h0 hθ (α := α)]
    apply setLIntegral_congr
    rw [ae_eq_set]
    constructor
    · have hsub : posFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)) ⊆
          closedFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)) :=
        fun w hw => ⟨hw.1.le, hw.2.1.le, hw.2.2.le⟩
      rw [diff_eq_empty.mpr hsub, measure_empty]
    · have hKpos : 0 < R ^ 2 * Real.sin (2 * θ) :=
        mul_pos (by positivity) (Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith))
      apply measure_mono_null (t := {w | cross ((o + R * exp ((α : ℝ) * I)) - o) (w - o) = 0} ∪
        {w | cross ((o + R * exp ((α + 2 * θ : ℝ) * I)) - o) (w - o) = 0} ∪
        {w | cross ((o + R * exp ((α + 2 * θ : ℝ) * I)) - (o + R * exp ((α : ℝ) * I)))
          (w - (o + R * exp ((α : ℝ) * I))) = 0})
      · rintro w ⟨⟨a, b, c⟩, hw⟩
        simp only [posFan, mem_setOf_eq, not_and_or, not_lt] at hw
        simp only [mem_union, mem_setOf_eq]
        rcases hw with h | h | h
        · exact Or.inl (Or.inl (le_antisymm h a))
        · exact Or.inl (Or.inr (le_antisymm b h))
        · exact Or.inr (le_antisymm h c)
      · refine measure_union_null (measure_union_null ?_ ?_) ?_
        · rw [add_sub_cancel_left]; exact volume_line (exp_sub_ne_zero hR α) o
        · rw [add_sub_cancel_left]; exact volume_line (exp_sub_ne_zero hR _) o
        · refine volume_line ?_ _
          have := sub_ne_zero_of_cross_ne (a := (o + R * exp ((α : ℝ) * I)) - o)
            (b := (o + R * exp ((α + 2 * θ : ℝ) * I)) - o) (by rw [hK]; exact hKpos.ne')
          rwa [sub_sub_sub_cancel_right] at this
  · have hKle : R ^ 2 * Real.sin (2 * θ) ≤ 0 := by
      apply mul_nonpos_of_nonneg_of_nonpos (by positivity)
      have : Real.sin (2 * θ) = -Real.sin (2 * θ - π) := by
        rw [Real.sin_sub_pi]; ring
      rw [this, neg_nonpos]
      exact Real.sin_nonneg_of_nonneg_of_le_pi (by push_neg at hθ; linarith) (by linarith)
    have hempty : posFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)) = ∅ := by
      ext w
      simp only [posFan, mem_setOf_eq, mem_empty_iff_false, iff_false, not_and, not_lt]
      intro a b
      rw [cross_edge o, hK]; linarith
    rw [hempty, Measure.restrict_empty, lintegral_zero_measure]

/-- `∫ h` over the open negative fan on an arc `2θ ∈ (0, 2π)`: it is the positive fan of the
complementary arc, so it contributes `Л(π − θ)` when `θ > π/2`. -/
theorem lintegral_negFan {o : ℂ} {R α θ : ℝ} (hR : 0 < R) (h0 : 0 < θ) (hπ : θ < π) :
    ∫⁻ w in negFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)),
        heightDensity o R w
      = if π / 2 < θ then
          ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (2 * (π - θ)) / 2) else 0 := by
  have hK : cross ((o + R * exp ((α : ℝ) * I)) - o) ((o + R * exp ((α + 2 * θ : ℝ) * I)) - o)
      = R ^ 2 * Real.sin (2 * θ) := by
    rw [add_sub_cancel_left, add_sub_cancel_left, cross_exp]; congr 2; ring
  split_ifs with hθ
  · rw [negFan_eq_posFan]
    have he : exp (((α + 2 * θ) + 2 * (π - θ) : ℝ) * I) = exp ((α : ℝ) * I) := by
      have : (((α + 2 * θ) + 2 * (π - θ) : ℝ) : ℂ) * I = (α : ℂ) * I + 2 * π * I := by
        push_cast; ring
      rw [this, Complex.exp_add, Complex.exp_two_pi_mul_I, mul_one]
    rw [← he, lintegral_posFan hR (by linarith) (by linarith), if_pos (by linarith)]
  · have hKge : 0 ≤ R ^ 2 * Real.sin (2 * θ) := by
      apply mul_nonneg (by positivity)
      exact Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by push_neg at hθ; linarith)
    have hempty : negFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)) = ∅ := by
      ext w
      simp only [negFan, mem_setOf_eq, mem_empty_iff_false, iff_false, not_and, not_lt]
      intro a b
      rw [cross_edge o, hK]; linarith
    rw [hempty, Measure.restrict_empty, lintegral_zero_measure]

end QOU.HyperbolicVolume
