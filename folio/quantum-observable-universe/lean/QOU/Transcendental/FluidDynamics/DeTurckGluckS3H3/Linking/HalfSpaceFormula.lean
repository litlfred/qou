import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation

/-!
# The linking integral in hyperbolic 3-space

`link_parInt`: the integrand is Gauss's integrand and two derivatives along the curves, whose integrals vanish because the curves are closed.

Archimedean step: T2 the linking integral in hyperbolic 3-space

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.H3

lemma coord_pos (x : H3) : 0 < coord x 2 := x.pos

lemma coord_ne {x y : H3} (h : x ≠ y) : coord x ≠ coord y := fun e => h (by
  have e0 := congrFun e 0
  have e1 := congrFun e 1
  have e2 := congrFun e 2
  simp only [coord] at e0 e1 e2
  exact H3.ext (Complex.ext e0 e1) e2)

section Cont

variable {P : Type*} [TopologicalSpace P] {S : Set P} {x y a b : P → Fin 3 → ℝ}

lemma continuousOn_hr (hx : ContinuousOn x S) (hy : ContinuousOn y S) : ContinuousOn (fun q => hr (x q) (y q)) S := by
  have hx' := fun i => (continuous_apply i).comp_continuousOn hx
  have hy' := fun i => (continuous_apply i).comp_continuousOn hy
  exact (((((hx' 0).sub (hy' 0)).pow 2).add (((hx' 1).sub (hy' 1)).pow 2)).add (((hx' 2).sub (hy' 2)).pow 2)).sqrt

lemma continuousOn_hR (hx : ContinuousOn x S) (hy : ContinuousOn y S) : ContinuousOn (fun q => hR (x q) (y q)) S := by
  have hx' := fun i => (continuous_apply i).comp_continuousOn hx
  have hy' := fun i => (continuous_apply i).comp_continuousOn hy
  exact (((((hx' 0).sub (hy' 0)).pow 2).add (((hx' 1).sub (hy' 1)).pow 2)).add (((hx' 2).add (hy' 2)).pow 2)).sqrt

variable (hx : ContinuousOn x S) (hy : ContinuousOn y S) (hb : ContinuousOn b S) (h : ∀ q ∈ S, x q ≠ y q) (h1 : ∀ q ∈ S, 0 < x q 2)
  (h2 : ∀ q ∈ S, 0 < y q 2)

include hx hy hb h h1 h2

lemma continuousOn_hf : ContinuousOn (fun q => hf (x q) (y q) (b q)) S := by
  have hx' := fun i => (continuous_apply i).comp_continuousOn hx
  have hy' := fun i => (continuous_apply i).comp_continuousOn hy
  have hb' := fun i => (continuous_apply i).comp_continuousOn hb
  have r := continuousOn_hr hx hy
  have R := continuousOn_hR hx hy
  refine ((R.add (continuousOn_const.mul (hx' 2))).div ((r.mul R).mul ((R.add (hx' 2)).add (hy' 2))) fun q hq => ?_).mul
    ((((hy' 0).sub (hx' 0)).mul (hb' 1)).sub (((hy' 1).sub (hx' 1)).mul (hb' 0)))
  have p := hR_pos (h1 q hq) (h2 q hq)
  exact (mul_pos (mul_pos (hr_pos (h q hq)) p) (add_pos (add_pos p (h1 q hq)) (h2 q hq))).ne'

lemma continuousOn_dhf (ha : ContinuousOn a S) : ContinuousOn (fun q => dhf (x q) (y q) (a q) (b q)) S := by
  have hx' := fun i => (continuous_apply i).comp_continuousOn hx
  have hy' := fun i => (continuous_apply i).comp_continuousOn hy
  have ha' := fun i => (continuous_apply i).comp_continuousOn ha
  have hb' := fun i => (continuous_apply i).comp_continuousOn hb
  have r := continuousOn_hr hx hy
  have R := continuousOn_hR hx hy
  have n1 : ∀ q ∈ S, hr (x q) (y q) ≠ 0 := fun q hq => (hr_pos (h q hq)).ne'
  have n2 : ∀ q ∈ S, hR (x q) (y q) ≠ 0 := fun q hq => (hR_pos (h1 q hq) (h2 q hq)).ne'
  have n3 : ∀ q ∈ S, hr (x q) (y q) * hR (x q) (y q) * (hR (x q) (y q) + x q 2 + y q 2) ≠ 0 := fun q hq => by
    have p := hR_pos (h1 q hq) (h2 q hq)
    exact (mul_pos (mul_pos (hr_pos (h q hq)) p) (add_pos (add_pos p (h1 q hq)) (h2 q hq))).ne'
  have k := (((hx' 0).sub (hy' 0)).mul (ha' 0)).add (((hx' 1).sub (hy' 1)).mul (ha' 1))
  have r' := (k.add (((hx' 2).sub (hy' 2)).mul (ha' 2))).div r n1
  have R' := (k.add (((hx' 2).add (hy' 2)).mul (ha' 2))).div R n2
  have s := (R.add (hx' 2)).add (hy' 2)
  have m := (r.mul R).mul s
  have t := R.add ((continuousOn_const (c := (2 : ℝ))).mul (hx' 2))
  exact ((((((R'.add ((continuousOn_const (c := (2 : ℝ))).mul (ha' 2))).mul m).sub (t.mul (((r'.mul R).add (r.mul R')).mul s |>.add
    ((r.mul R).mul (R'.add (ha' 2)))))).div (m.pow 2) fun q hq => pow_ne_zero 2 (n3 q hq)).mul
      (((hy' 0).sub (hx' 0)).mul (hb' 1) |>.sub (((hy' 1).sub (hx' 1)).mul (hb' 0))))).add
    ((t.div m n3).mul (((ha' 1).mul (hb' 0)).sub ((ha' 0).mul (hb' 1))))

end Cont

/-- The integral of a derivative along a closed curve vanishes. -/
lemma integral_deriv_closed {a : ℝ} {x : ℝ → Fin 3 → ℝ} (h : MathlibExt.GaussLinking.ClosedCurve a x) {F F' : ℝ → ℝ}
    (hF : ContinuousOn F (Icc 0 a)) (h0 : F a = F 0) (hd : ∀ s ∈ Ioo 0 a, HasDerivAt x (deriv x s) s → HasDerivAt F (F' s) s)
    (hi : Integrable F' (volume.restrict (Ioc 0 a))) : ∫ s in Ioc 0 a, F' s = 0 := by
  obtain ⟨C, hC, B, hB⟩ := h.ex
  rw [← intervalIntegral.integral_of_le h.nonneg, integral_eq_of_hasDerivAt_off_countable_of_le F F' h.nonneg hC hF
    (fun s hs => hd s hs.1 (hB s hs).1.hasDerivAt) ((intervalIntegrable_iff_integrableOn_Ioc_of_le h.nonneg).2 hi), h0, sub_self]

/-- Almost every parameter is regular. -/
lemma ae_reg {a : ℝ} {x : ℝ → Fin 3 → ℝ} (h : MathlibExt.GaussLinking.ClosedCurve a x) :
    ∃ B : ℝ, ∀ᵐ s ∂volume.restrict (Ioc 0 a), HasDerivAt x (deriv x s) s ∧ ‖deriv x s‖ ≤ B := by
  obtain ⟨C, hC, B, hB⟩ := h.ex
  refine ⟨B, ?_⟩
  filter_upwards [ae_restrict_mem measurableSet_Ioc, ae_restrict_of_ae
    (measure_eq_zero_iff_ae_notMem.1 ((hC.union (countable_singleton a)).measure_zero volume))] with s h1 h2
  obtain ⟨h3, h4⟩ := hB s ⟨⟨h1.1, h1.2.lt_of_ne fun e => h2 (Or.inr e)⟩, fun e => h2 (Or.inl e)⟩
  exact ⟨h3.hasDerivAt, h4⟩

/-- The velocity in the frame. -/
lemma vel_eq {γ : ℝ → H3} {s : ℝ} (h : HasDerivAt (fun r => coord (γ r)) (deriv (fun r => coord (γ r)) s) s) :
    vel γ s = (γ s).t⁻¹ • WithLp.toLp 2 (deriv (fun r => coord (γ r)) s) := by
  have h1 : HasDerivAt (fun r => pos' (γ r)) (WithLp.toLp 2 (deriv (fun r => coord (γ r)) s)) s :=
    (PiLp.continuousLinearEquiv 2 ℝ fun _ : Fin 3 => ℝ).symm.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt s h
  rw [vel, h1.deriv]

section Curves

variable {a b : ℝ} {x y : ℝ → Fin 3 → ℝ} (hx : MathlibExt.GaussLinking.ClosedCurve a x) (hy : MathlibExt.GaussLinking.ClosedCurve b y)
  (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, x s ≠ y t) (px : ∀ s, 0 < x s 2) (py : ∀ t, 0 < y t 2)

include hx hy hd px py

lemma integrable_dhf : Integrable (fun c : ℝ × ℝ => dhf (x c.1) (y c.2) (deriv x c.1) (deriv y c.2))
    ((volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b))) := by
  obtain ⟨B₁, h1⟩ := ae_reg hx
  obtain ⟨B₂, h2⟩ := ae_reg hy
  have hm := fun c : ℝ => ae_restrict_mem (μ := volume) (measurableSet_Ioc (a := (0 : ℝ)) (b := c))
  have q1 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  have q2 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  refine S3.integrable_vel (K := Icc 0 a ×ˢ Icc 0 b) (isCompact_Icc.prod isCompact_Icc) ?_ (U := fun c => deriv x c.1)
    (V := fun c => deriv y c.2) ((measurable_deriv x).comp measurable_fst) ((measurable_deriv y).comp measurable_snd) (B := max B₁ B₂) ?_
    (G := fun m => dhf (x m.1.1) (y m.1.2) m.2.1 m.2.2) ?_
  · filter_upwards [q1.ae (hm a), q2.ae (hm b)] with c h3 h4 using ⟨Ioc_subset_Icc_self h3, Ioc_subset_Icc_self h4⟩
  · filter_upwards [q1.ae h1, q2.ae h2] with c h3 h4 using ⟨h3.2.trans (le_max_left _ _), h4.2.trans (le_max_right _ _)⟩
  · exact continuousOn_dhf (hx.cont.comp (by fun_prop) fun m hm => hm.1.1) (hy.cont.comp (by fun_prop) fun m hm => hm.1.2) (by fun_prop)
      (fun m hm => hd _ hm.1.1 _ hm.1.2) (fun _ _ => px _) (fun _ _ => py _) (by fun_prop)

lemma integral_dhf : ∫ c, dhf (x c.1) (y c.2) (deriv x c.1) (deriv y c.2) ∂(volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)) = 0 := by
  refine S3.integral_zero_fst (integrable_dhf hx hy hd px py) ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with t ht hi
  replace ht := Ioc_subset_Icc_self ht
  refine integral_deriv_closed hx (F := fun s => hf (x s) (y t) (deriv y t)) ?_ ?_ (fun s hs h1 => ?_) hi
  · exact continuousOn_hf hx.cont continuousOn_const continuousOn_const (fun s hs => hd s hs t ht) (fun _ _ => px _) fun _ _ => py _
  · simp only [hx.closed]
  · exact hasDerivAt_hf h1 _ (hd s (Ioo_subset_Icc_self hs) t ht) (px s) (py t)

end Curves

/-- **The linking integral in hyperbolic 3-space.** -/
theorem link_parInt {a b : ℝ} {γ η : ℝ → H3} (hγ : MathlibExt.GaussLinking.ClosedCurve a fun s => coord (γ s))
    (hη : MathlibExt.GaussLinking.ClosedCurve b fun t => coord (η t)) (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t) :
    link a b γ η = 1 / (4 * π) * parInt (fun α => (sinh α)⁻¹) a b γ η := by
  have hd1 : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, coord (γ s) ≠ coord (η t) := fun s hs t ht => coord_ne (hd s hs t ht)
  have px := fun s => coord_pos (γ s)
  have py := fun t => coord_pos (η t)
  have i1 := integrable_dhf hγ hη hd1 px py
  have e1 := integral_dhf hγ hη hd1 px py
  have i2 : Integrable (fun c : ℝ × ℝ => dhf (coord (η c.2)) (coord (γ c.1)) (deriv (fun t => coord (η t)) c.2)
      (deriv (fun s => coord (γ s)) c.1)) ((volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b))) := (integrable_dhf hη hγ (fun t ht s hs => (hd1 s hs t ht).symm) py px).swap
  have e2 := integral_dhf hη hγ (fun t ht s hs => (hd1 s hs t ht).symm) py px
  rw [← integral_prod_swap] at e2
  have i3 := (integrable_gauss hγ hη hd1).const_mul (4 * π)
  have hv : (volume.restrict (Ioc 0 a ×ˢ Ioc 0 b) : Measure (ℝ × ℝ)) = (volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)) := by
    rw [Measure.volume_eq_prod, Measure.prod_restrict]
  obtain ⟨_, r1⟩ := ae_reg hγ
  obtain ⟨_, r2⟩ := ae_reg hη
  have hm := fun c : ℝ => ae_restrict_mem (μ := volume) (measurableSet_Ioc (a := (0 : ℝ)) (b := c))
  have h1 : parInt (fun α => (sinh α)⁻¹) a b γ η = 4 * π * link a b γ η := by
    have k1 := integral_sub i3 (hv ▸ i1.add i2)
    have k2 := integral_add i1 i2
    rw [hv] at k1
    simp only [Prod.swap] at k1 k2 e2
    rw [e1, e2, add_zero] at k2
    simp only [Pi.add_apply] at k1
    rw [link, gaussInt, ← integral_const_mul, hv]
    refine Eq.trans ?_ (k1.trans (by rw [k2, sub_zero]))
    rw [parInt, hv]
    refine integral_congr_ae ?_
    filter_upwards [Measure.quasiMeasurePreserving_fst.ae r1, Measure.quasiMeasurePreserving_snd.ae r2,
      Measure.quasiMeasurePreserving_fst.ae (hm a), Measure.quasiMeasurePreserving_snd.ae (hm b)] with c h1 h2 h3 h4
    rw [vel_eq h1.1, vel_eq h2.1]
    exact parIntegrand_sub_gauss (hd _ (Ioc_subset_Icc_self h3) _ (Ioc_subset_Icc_self h4)) _ _
  rw [h1]
  field_simp

end QOU.FluidDynamics.H3
