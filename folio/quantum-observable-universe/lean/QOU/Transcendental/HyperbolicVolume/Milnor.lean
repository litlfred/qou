import QOU.Transcendental.HyperbolicVolume.Triangle

set_option autoImplicit false

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

/-- Three counterclockwise points on a circle span a positively oriented triangle. -/
theorem inscribed_area_pos {o : ℂ} {R ψ1 ψ2 ψ3 : ℝ} (hR : 0 < R) (h12 : ψ1 < ψ2) (h23 : ψ2 < ψ3)
    (h31 : ψ3 < ψ1 + 2 * π) :
    0 < cross ((o + R * exp ((ψ1 : ℂ) * I)) - o) ((o + R * exp ((ψ2 : ℂ) * I)) - o)
      + cross ((o + R * exp ((ψ2 : ℂ) * I)) - o) ((o + R * exp ((ψ3 : ℂ) * I)) - o)
      + cross ((o + R * exp ((ψ3 : ℂ) * I)) - o) ((o + R * exp ((ψ1 : ℂ) * I)) - o) := by
  simp only [add_sub_cancel_left, cross_exp]
  have hs := sin_add_sin_sub_sin ((ψ2 - ψ1) / 2) ((ψ3 - ψ2) / 2)
  rw [show 2 * ((ψ2 - ψ1) / 2) = ψ2 - ψ1 by ring, show 2 * ((ψ3 - ψ2) / 2) = ψ3 - ψ2 by ring,
    show ψ2 - ψ1 + (ψ3 - ψ2) = -(ψ1 - ψ3) by ring, Real.sin_neg] at hs
  have p1 : 0 < Real.sin ((ψ2 - ψ1) / 2) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have p2 : 0 < Real.sin ((ψ3 - ψ2) / 2) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have p3 : 0 < Real.sin ((ψ2 - ψ1) / 2 + (ψ3 - ψ2) / 2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have : 0 < Real.sin (ψ2 - ψ1) + Real.sin (ψ3 - ψ2) + Real.sin (ψ1 - ψ3) := by
    rw [sub_neg_eq_add] at hs; rw [hs]; positivity
  have hR2 : 0 < R ^ 2 := by positivity
  nlinarith

set_option maxHeartbeats 1000000 in
/-- **The shadow integral of an inscribed triangle.** For vertices `o + R e^{iψ_k}` in
counterclockwise order, `∫_T 1/(2(R² − |w − o|²)) = Л(a₁) + Л(a₂) + Л(a₃)`, where the `2a_k` are
the three arcs. -/
theorem lintegral_triangle {o : ℂ} {R ψ1 ψ2 ψ3 : ℝ} (hR : 0 < R) (h12 : ψ1 < ψ2) (h23 : ψ2 < ψ3)
    (h31 : ψ3 < ψ1 + 2 * π) :
    ∫⁻ w in triangle (o + R * exp ((ψ1 : ℂ) * I)) (o + R * exp ((ψ2 : ℂ) * I))
        (o + R * exp ((ψ3 : ℂ) * I)), heightDensity o R w
      = ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (ψ2 - ψ1) / 2
          + ClausenFunctionMathlibFiller.Cl_2 (ψ3 - ψ2) / 2
          + ClausenFunctionMathlibFiller.Cl_2 (ψ1 + 2 * π - ψ3) / 2) := by
  set v1 := o + R * exp ((ψ1 : ℂ) * I)
  set v2 := o + R * exp ((ψ2 : ℂ) * I)
  set v3 := o + R * exp ((ψ3 : ℂ) * I)
  have d1 : v1 - o = R * exp ((ψ1 : ℂ) * I) := add_sub_cancel_left _ _
  have d2 : v2 - o = R * exp ((ψ2 : ℂ) * I) := add_sub_cancel_left _ _
  have d3 : v3 - o = R * exp ((ψ3 : ℂ) * I) := add_sub_cancel_left _ _
  have K12 : cross (v1 - o) (v2 - o) = R ^ 2 * Real.sin (ψ2 - ψ1) := by rw [d1, d2, cross_exp]
  have K23 : cross (v2 - o) (v3 - o) = R ^ 2 * Real.sin (ψ3 - ψ2) := by rw [d2, d3, cross_exp]
  have K31 : cross (v3 - o) (v1 - o) = R ^ 2 * Real.sin (ψ1 - ψ3) := by rw [d3, d1, cross_exp]
  have harea := inscribed_area_pos (o := o) hR h12 h23 h31
  -- distinct vertices
  have hne : ∀ {a b c : ℂ}, 0 < cross (a - o) (b - o) + cross (b - o) (c - o) + cross (c - o) (a - o)
      → b - a ≠ 0 := by
    intro a b c h hab
    rw [sub_eq_zero.mp hab] at h
    simp only [cross_eq] at h; ring_nf at h; linarith
  have n12 : v2 - v1 ≠ 0 := hne harea
  have n23 : v3 - v2 ≠ 0 := hne (a := v2) (b := v3) (c := v1) (by linarith)
  have n31 : v1 - v3 ≠ 0 := hne (a := v3) (b := v1) (c := v2) (by linarith)
  have z1 : v1 - o ≠ 0 := by rw [d1]; exact exp_sub_ne_zero hR _
  have z2 : v2 - o ≠ 0 := by rw [d2]; exact exp_sub_ne_zero hR _
  have z3 : v3 - o ≠ 0 := by rw [d3]; exact exp_sub_ne_zero hR _
  set f := heightDensity o R
  have hf : Measurable f := measurable_heightDensity o R
  -- step A: closed and open triangle
  have hA : ∫⁻ w in triangle v1 v2 v3, f w = ∫⁻ w in openTriangle v1 v2 v3, f w := by
    apply setLIntegral_congr
    rw [ae_eq_set]
    constructor
    · apply measure_mono_null (t := {w | cross (v2 - v1) (w - v1) = 0} ∪
        {w | cross (v3 - v2) (w - v2) = 0} ∪ {w | cross (v1 - v3) (w - v3) = 0})
      · rintro w ⟨⟨a, b, c⟩, hw⟩
        simp only [openTriangle, mem_setOf_eq, not_and_or, not_lt] at hw
        simp only [mem_union, mem_setOf_eq]
        rcases hw with h | h | h
        · exact Or.inl (Or.inl (le_antisymm h a))
        · exact Or.inl (Or.inr (le_antisymm h b))
        · exact Or.inr (le_antisymm h c)
      · exact measure_union_null (measure_union_null (volume_line n12 _) (volume_line n23 _))
          (volume_line n31 _)
    · have hsub : openTriangle v1 v2 v3 ⊆ triangle v1 v2 v3 :=
        fun w hw => ⟨hw.1.le, hw.2.1.le, hw.2.2.le⟩
      rw [diff_eq_empty.mpr hsub, measure_empty]
  -- step B: the a.e. identity of indicators
  have hgen : ∀ᵐ w ∂(volume : Measure ℂ), cross (v1 - o) (w - o) ≠ 0 ∧ cross (v2 - o) (w - o) ≠ 0
      ∧ cross (v3 - o) (w - o) ≠ 0 ∧ cross (v2 - v1) (w - v1) ≠ 0
      ∧ cross (v3 - v2) (w - v2) ≠ 0 ∧ cross (v1 - v3) (w - v3) ≠ 0 := by
    have l1 := volume_line z1 o
    have l2 := volume_line z2 o
    have l3 := volume_line z3 o
    have l4 := volume_line n12 v1
    have l5 := volume_line n23 v2
    have l6 := volume_line n31 v3
    filter_upwards [measure_eq_zero_iff_ae_notMem.mp l1, measure_eq_zero_iff_ae_notMem.mp l2,
      measure_eq_zero_iff_ae_notMem.mp l3, measure_eq_zero_iff_ae_notMem.mp l4,
      measure_eq_zero_iff_ae_notMem.mp l5, measure_eq_zero_iff_ae_notMem.mp l6]
      with w a b c d e g
    exact ⟨a, b, c, d, e, g⟩
  have mO := measurableSet_openTriangle v1 v2 v3
  have mP12 := measurableSet_posFan o v1 v2
  have mP23 := measurableSet_posFan o v2 v3
  have mP31 := measurableSet_posFan o v3 v1
  have mN12 : MeasurableSet (negFan o v1 v2) := by
    rw [negFan_eq_posFan]; exact measurableSet_posFan o v2 v1
  have mN23 : MeasurableSet (negFan o v2 v3) := by
    rw [negFan_eq_posFan]; exact measurableSet_posFan o v3 v2
  have mN31 : MeasurableSet (negFan o v3 v1) := by
    rw [negFan_eq_posFan]; exact measurableSet_posFan o v1 v3
  have hB : (∫⁻ w in openTriangle v1 v2 v3, f w)
      + ((∫⁻ w in negFan o v1 v2, f w) + (∫⁻ w in negFan o v2 v3, f w)
        + (∫⁻ w in negFan o v3 v1, f w))
      = (∫⁻ w in posFan o v1 v2, f w) + (∫⁻ w in posFan o v2 v3, f w)
        + (∫⁻ w in posFan o v3 v1, f w) := by
    simp only [← lintegral_indicator mO, ← lintegral_indicator mP12, ← lintegral_indicator mP23,
      ← lintegral_indicator mP31, ← lintegral_indicator mN12, ← lintegral_indicator mN23,
      ← lintegral_indicator mN31]
    rw [← lintegral_add_left (hf.indicator mN12), ← lintegral_add_left
      ((hf.indicator mN12).add (hf.indicator mN23)), ← lintegral_add_left (hf.indicator mO),
      ← lintegral_add_left (hf.indicator mP12), ← lintegral_add_left
      ((hf.indicator mP12).add (hf.indicator mP23))]
    apply lintegral_congr_ae
    filter_upwards [hgen] with w ⟨a1, a2, a3, b1, b2, b3⟩
    simp only [Pi.add_apply, indicator_apply, openTriangle, posFan, negFan, mem_setOf_eq]
    simp only [cross_edge o v1 v2 w, cross_edge o v2 v3 w, cross_edge o v3 v1 w] at b1 b2 b3 ⊢
    exact fan_sign_identity' (f w) (cross_relation (v1 - o) (v2 - o) (v3 - o) (w - o)) harea
      a1 a2 a3 b1 b2 b3
  -- step C: the three edges
  have E12 := edge_contribution (o := o) (α := ψ1) (θ := (ψ2 - ψ1) / 2) hR (by linarith)
    (by linarith)
  rw [show ψ1 + 2 * ((ψ2 - ψ1) / 2) = ψ2 by ring, show 2 * ((ψ2 - ψ1) / 2) = ψ2 - ψ1 by ring]
    at E12
  have E23 := edge_contribution (o := o) (α := ψ2) (θ := (ψ3 - ψ2) / 2) hR (by linarith)
    (by linarith)
  rw [show ψ2 + 2 * ((ψ3 - ψ2) / 2) = ψ3 by ring, show 2 * ((ψ3 - ψ2) / 2) = ψ3 - ψ2 by ring]
    at E23
  have E31 := edge_contribution (o := o) (α := ψ3) (θ := (ψ1 + 2 * π - ψ3) / 2) hR (by linarith)
    (by linarith)
  rw [show ψ3 + 2 * ((ψ1 + 2 * π - ψ3) / 2) = ψ1 + 2 * π by ring,
    show 2 * ((ψ1 + 2 * π - ψ3) / 2) = ψ1 + 2 * π - ψ3 by ring, exp_add_two_pi] at E31
  obtain ⟨p1, q1, r1⟩ := E12
  obtain ⟨p2, q2, r2⟩ := E23
  obtain ⟨p3, q3, r3⟩ := E31
  have hP : (∫⁻ w in posFan o v1 v2, f w) + (∫⁻ w in posFan o v2 v3, f w)
      + (∫⁻ w in posFan o v3 v1, f w) ≠ ⊤ := by
    simp only [ne_eq, ENNReal.add_eq_top, not_or]; exact ⟨⟨p1, p2⟩, p3⟩
  have hX : (∫⁻ w in openTriangle v1 v2 v3, f w) ≠ ⊤ := by
    intro h; rw [h, top_add] at hB; exact hP hB.symm
  rw [hA, ← ENNReal.ofReal_toReal hX]
  congr 1
  have ht := congrArg ENNReal.toReal hB
  have f12 : (∫⁻ w in negFan o v1 v2, f w) + (∫⁻ w in negFan o v2 v3, f w) ≠ ⊤ :=
    ENNReal.add_ne_top.mpr ⟨q1, q2⟩
  have f123 : (∫⁻ w in negFan o v1 v2, f w) + (∫⁻ w in negFan o v2 v3, f w)
      + (∫⁻ w in negFan o v3 v1, f w) ≠ ⊤ := ENNReal.add_ne_top.mpr ⟨f12, q3⟩
  have g12 : (∫⁻ w in posFan o v1 v2, f w) + (∫⁻ w in posFan o v2 v3, f w) ≠ ⊤ :=
    ENNReal.add_ne_top.mpr ⟨p1, p2⟩
  rw [ENNReal.toReal_add hX f123, ENNReal.toReal_add f12 q3, ENNReal.toReal_add q1 q2,
    ENNReal.toReal_add g12 p3, ENNReal.toReal_add p1 p2] at ht
  linarith

/-- **The ideal tetrahedron** with vertices `∞` and `o + R e^{iψ_k}` (`k = 1, 2, 3`) in the
upper half-space: the region over the triangle of the three finite vertices, above the
hemisphere through them. Its faces are the three vertical half-planes over the edges and that
hemisphere, which are the totally geodesic planes through the vertices. -/
def idealTetrahedron (o : ℂ) (R ψ1 ψ2 ψ3 : ℝ) : Set QOU.FluidDynamics.H3 :=
  above o R (triangle (o + R * exp ((ψ1 : ℂ) * I)) (o + R * exp ((ψ2 : ℂ) * I))
    (o + R * exp ((ψ3 : ℂ) * I)))

/-- **Milnor's volume formula.** An ideal tetrahedron with vertex `∞` over an inscribed triangle
whose arcs are `2a₁, 2a₂, 2a₃` (so its angles are `a₁, a₂, a₃`) has hyperbolic volume
`Л(a₁) + Л(a₂) + Л(a₃)`, where `Л(a) = Cl₂(2a)/2` is Lobachevsky's function. -/
theorem vol_idealTetrahedron {o : ℂ} {R ψ1 ψ2 ψ3 : ℝ} (hR : 0 < R) (h12 : ψ1 < ψ2)
    (h23 : ψ2 < ψ3) (h31 : ψ3 < ψ1 + 2 * π) :
    QOU.FluidDynamics.H3.vol (idealTetrahedron o R ψ1 ψ2 ψ3)
      = ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (ψ2 - ψ1) / 2
          + ClausenFunctionMathlibFiller.Cl_2 (ψ3 - ψ2) / 2
          + ClausenFunctionMathlibFiller.Cl_2 (ψ1 + 2 * π - ψ3) / 2) := by
  have hm : MeasurableSet (triangle (o + R * exp ((ψ1 : ℂ) * I)) (o + R * exp ((ψ2 : ℂ) * I))
      (o + R * exp ((ψ3 : ℂ) * I))) := by
    have e : ∀ v1 v2 v3 : ℂ, triangle v1 v2 v3 = {w | 0 ≤ cross (v2 - v1) (w - v1)}
        ∩ ({w | 0 ≤ cross (v3 - v2) (w - v2)} ∩ {w | 0 ≤ cross (v1 - v3) (w - v3)}) :=
      fun _ _ _ => rfl
    rw [e]
    refine (measurableSet_le measurable_const ?_).inter ((measurableSet_le measurable_const ?_).inter
      (measurableSet_le measurable_const ?_)) <;> (simp only [cross_eq]; fun_prop)
  have hA : 0 < cross ((o + R * exp ((ψ2 : ℂ) * I)) - (o + R * exp ((ψ1 : ℂ) * I)))
      ((o + R * exp ((ψ3 : ℂ) * I)) - (o + R * exp ((ψ1 : ℂ) * I))) := by
    have := inscribed_area_pos (o := o) hR h12 h23 h31
    have e : ∀ v1 v2 v3 : ℂ, cross (v2 - v1) (v3 - v1)
        = cross (v1 - o) (v2 - o) + cross (v2 - o) (v3 - o) + cross (v3 - o) (v1 - o) := by
      intro v1 v2 v3; simp only [cross_eq, sub_re, sub_im]; ring
    rw [e]; exact this
  have hn : ∀ x : ℝ, ‖(o + R * exp ((x : ℂ) * I)) - o‖ ≤ R := fun x => by
    rw [add_sub_cancel_left, norm_R_exp hR]
  rw [idealTetrahedron, vol_above' hm (triangle_subset_closedBall hA (hn _) (hn _) (hn _)),
    lintegral_triangle hR h12 h23 h31]

end QOU.HyperbolicVolume
