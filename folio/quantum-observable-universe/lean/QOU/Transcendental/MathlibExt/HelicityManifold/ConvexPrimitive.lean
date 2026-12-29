import QOU.Transcendental.MathlibExt.HelicityManifold.ConvexPrimitive.HasDerivAtSegInt

/-!
# A closed one-form of class `C¹` on a convex set is a derivative

The set need not be open: the derivatives are derivatives within the set. The primitive is the
integral of the form along the segments from a fixed point `p`. Its restriction to a segment of the
set is differentiated under the integral.

Archimedean step: T3 `exists_primitive_of_convex`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set

namespace MathlibExt.HelicityManifold

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **A closed one-form of class `C¹` on a convex set is a derivative within the set.** -/
theorem exists_primitive_of_convex {S : Set E} (hS : Convex ℝ S) {ω : E → E →L[ℝ] ℝ}
    {D : E → E →L[ℝ] E →L[ℝ] ℝ} (hω : ∀ x ∈ S, HasFDerivWithinAt ω (D x) S x)
    (hD : ContinuousOn D S) (hcl : ∀ x ∈ S, ∀ u v, D x u v = D x v u) :
    ∃ f : E → ℝ, ∀ x ∈ S, HasFDerivWithinAt f (ω x) S x := by
  rcases S.eq_empty_or_nonempty with rfl | ⟨p, hp⟩
  · exact ⟨fun _ => 0, fun x hx => absurd hx (notMem_empty x)⟩
  have hωc : ContinuousOn ω S := fun z hz => (hω z hz).continuousWithinAt
  -- the primitive is continuous along segments
  have hcont : ∀ x ∈ S, ∀ y ∈ S,
      ContinuousOn (fun s : ℝ => segInt ω p (x + s • (y - x))) (Icc 0 1) := fun x hx y hy => by
    have hqc : Continuous fun r : ℝ × ℝ => p + r.2 • (x + r.1 • (y - x) - p) := by fun_prop
    have hmap : MapsTo (fun r : ℝ × ℝ => p + r.2 • (x + r.1 • (y - x) - p))
        (Icc 0 1 ×ˢ Icc 0 1) S := fun r hr =>
      hS.add_smul_sub_mem hp (hS.add_smul_sub_mem hx hy hr.1) hr.2
    have hG : ContinuousOn (fun r : ℝ × ℝ => ω (p + r.2 • (x + r.1 • (y - x) - p))
        (x + r.1 • (y - x) - p)) (Icc 0 1 ×ˢ Icc 0 1) :=
      (hωc.comp hqc.continuousOn hmap).clm_apply (by fun_prop)
    let P : ℝ → ℝ := fun s => projIcc (0 : ℝ) 1 zero_le_one s
    have hP : Continuous P := continuous_subtype_val.comp continuous_projIcc
    have hPm : ∀ s, P s ∈ Icc (0 : ℝ) 1 := fun s => (projIcc (0 : ℝ) 1 zero_le_one s).2
    have hPe : ∀ s ∈ Icc (0 : ℝ) 1, P s = s := fun s hs =>
      congrArg Subtype.val (projIcc_of_mem zero_le_one hs)
    have h1 := intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' (μ := volume)
      (f := fun s t => ω (p + P t • (x + P s • (y - x) - p)) (x + P s • (y - x) - p))
      (hG.comp_continuous ((hP.comp continuous_fst).prodMk (hP.comp continuous_snd))
        fun r => ⟨hPm r.1, hPm r.2⟩) 0 1
    refine h1.continuousOn.congr fun s hs => ?_
    refine intervalIntegral.integral_congr fun t ht => ?_
    rw [uIcc_of_le zero_le_one] at ht
    simp only [hPe s hs, hPe t ht]
  refine ⟨segInt ω p, fun x hx => ?_⟩
  refine .of_isLittleO (Asymptotics.isLittleO_iff.2 fun ε hε => ?_)
  obtain ⟨δ, hδ, hb⟩ := Metric.continuousWithinAt_iff.1 (hωc x hx) ε hε
  filter_upwards [inter_mem_nhdsWithin S (Metric.ball_mem_nhds x hδ)] with y hy
  -- the mean value theorem along the segment from `x` to `y`
  obtain ⟨c, hc, he⟩ := exists_hasDerivAt_eq_slope (fun s : ℝ => segInt ω p (x + s • (y - x)))
    (fun s => ω (x + s • (y - x)) (y - x)) zero_lt_one (hcont x hx y hy.1) fun s hs =>
      hasDerivAt_segInt hS hω hD hcl hp hx hy.1 hs
  have e : segInt ω p y - segInt ω p x = ω (x + c • (y - x)) (y - x) := by
    rw [he, sub_zero, div_one, one_smul, zero_smul, add_zero, add_sub_cancel]
  have hcS : x + c • (y - x) ∈ S := hS.add_smul_sub_mem hx hy.1 ⟨hc.1.le, hc.2.le⟩
  have hcd : dist (x + c • (y - x)) x < δ := by
    rw [dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_of_nonneg hc.1.le]
    refine (mul_le_of_le_one_left (norm_nonneg _) hc.2.le).trans_lt ?_
    rw [← dist_eq_norm]
    exact hy.2
  have hcn : ‖ω (x + c • (y - x)) - ω x‖ ≤ ε := by
    rw [← dist_eq_norm]
    exact (hb hcS hcd).le
  rw [e, ← ContinuousLinearMap.sub_apply]
  exact (ω (x + c • (y - x)) - ω x).le_of_opNorm_le hcn (y - x)

end MathlibExt.HelicityManifold
