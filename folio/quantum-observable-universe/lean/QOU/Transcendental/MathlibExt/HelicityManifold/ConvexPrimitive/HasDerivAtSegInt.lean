import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# A closed one-form of class `C¹` on a convex set is a derivative: `hasDerivAt_segInt`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `hasDerivAt_segInt`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set

namespace MathlibExt.HelicityManifold

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The integral of the form `ω` along the segment from `p` to `x`. -/
noncomputable def segInt (ω : E → E →L[ℝ] ℝ) (p x : E) : ℝ :=
  ∫ t in (0 : ℝ)..1, ω (p + t • (x - p)) (x - p)

/-- The derivative of the primitive along a segment of the set. -/
theorem hasDerivAt_segInt {S : Set E} (hS : Convex ℝ S) {ω : E → E →L[ℝ] ℝ}
    {D : E → E →L[ℝ] E →L[ℝ] ℝ} (hω : ∀ x ∈ S, HasFDerivWithinAt ω (D x) S x)
    (hD : ContinuousOn D S) (hcl : ∀ x ∈ S, ∀ u v, D x u v = D x v u) {p x y : E} (hp : p ∈ S)
    (hx : x ∈ S) (hy : y ∈ S) {s : ℝ} (hs : s ∈ Ioo (0 : ℝ) 1) :
    HasDerivAt (fun s => segInt ω p (x + s • (y - x))) (ω (x + s • (y - x)) (y - x)) s := by
  have hωc : ContinuousOn ω S := fun z hz => (hω z hz).continuousWithinAt
  let z : ℝ → E := fun s => x + s • (y - x)
  let q : ℝ → ℝ → E := fun s t => p + t • (z s - p)
  have hz : ∀ s ∈ Icc (0 : ℝ) 1, z s ∈ S := fun s hs => hS.add_smul_sub_mem hx hy hs
  have hq : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, q s t ∈ S := fun s hs t ht =>
    hS.add_smul_sub_mem hp (hz s hs) ht
  have hzc : Continuous z := by fun_prop
  have hqc : Continuous fun r : ℝ × ℝ => q r.1 r.2 := by fun_prop
  -- the integrand and its derivative in `s`
  let F : ℝ → ℝ → ℝ := fun s t => ω (q s t) (z s - p)
  let F' : ℝ → ℝ → ℝ := fun s t => t * D (q s t) (y - x) (z s - p) + ω (q s t) (y - x)
  have hmap : MapsTo (fun r : ℝ × ℝ => q r.1 r.2) (Icc 0 1 ×ˢ Icc 0 1) S := fun r hr =>
    hq r.1 hr.1 r.2 hr.2
  have hF'c : ContinuousOn (fun r : ℝ × ℝ => F' r.1 r.2) (Icc 0 1 ×ˢ Icc 0 1) :=
    (continuous_snd.continuousOn.mul (((hD.comp hqc.continuousOn hmap).clm_apply
      continuousOn_const).clm_apply (by fun_prop))).add
      ((hωc.comp hqc.continuousOn hmap).clm_apply continuousOn_const)
  have hFc : ContinuousOn (fun r : ℝ × ℝ => F r.1 r.2) (Icc 0 1 ×ˢ Icc 0 1) :=
    (hωc.comp hqc.continuousOn hmap).clm_apply (by fun_prop)
  have hsl : ∀ {G : ℝ → ℝ → ℝ} (_ : ContinuousOn (fun r : ℝ × ℝ => G r.1 r.2)
      (Icc 0 1 ×ˢ Icc 0 1)) (s) (_ : s ∈ Icc (0 : ℝ) 1), ContinuousOn (G s) (Icc 0 1) :=
    fun hG s hs => hG.comp (f := fun t => (s, t)) (by fun_prop) fun t ht => ⟨hs, ht⟩
  obtain ⟨C, hC⟩ := (isCompact_Icc.prod isCompact_Icc).exists_bound_of_continuousOn hF'c
  have hu : uIcc (0 : ℝ) 1 = Icc 0 1 := uIcc_of_le zero_le_one
  have hii : ∀ {G : ℝ → ℝ} (_ : ContinuousOn G (Icc 0 1)), IntervalIntegrable G volume 0 1 :=
    fun hG => (hu ▸ hG).intervalIntegrable
  have hms : ∀ {G : ℝ → ℝ} (_ : ContinuousOn G (Icc 0 1)),
      AEStronglyMeasurable G (volume.restrict (uIoc 0 1)) := fun hG => by
    rw [uIoc_of_le zero_le_one]
    exact (hG.mono Ioc_subset_Icc_self).aestronglyMeasurable measurableSet_Ioc
  have hzd : ∀ s, HasDerivAt z (y - x) s := fun s => by
    have h := ((hasDerivAt_id s).smul_const (y - x)).const_add x
    rwa [one_smul] at h
  have hd : ∀ t ∈ Icc (0 : ℝ) 1, ∀ s ∈ Ioo (0 : ℝ) 1, HasDerivAt (fun s => F s t) (F' s t) s :=
    fun t ht s hs => by
    have h1 : HasDerivAt (fun s => q s t) (t • (y - x)) s :=
      (((hzd s).sub_const p).const_smul t).const_add p
    have h2 : HasDerivWithinAt (fun s => ω (q s t)) (D (q s t) (t • (y - x))) (Ioo 0 1) s :=
      (hω _ (hq s ⟨hs.1.le, hs.2.le⟩ t ht)).comp_hasDerivWithinAt s h1.hasDerivWithinAt
        fun r hr => hq r ⟨hr.1.le, hr.2.le⟩ t ht
    have h3 := (h2.hasDerivAt (isOpen_Ioo.mem_nhds hs)).clm_apply ((hzd s).sub_const p)
    refine h3.congr_deriv ?_
    rw [map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul]
  have hsI : s ∈ Icc (0 : ℝ) 1 := ⟨hs.1.le, hs.2.le⟩
  obtain ⟨δ, hδ, hb⟩ := Metric.isOpen_iff.1 isOpen_Ioo s hs
  have key := (intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume)
    (F := F) (F' := F') (x₀ := s) (a := 0) (b := 1) (bound := fun _ => C)
    (s := Metric.ball s δ) (Metric.ball_mem_nhds _ hδ) ((isOpen_Ioo.eventually_mem hs).mono fun r hr => hms (hsl hFc r ⟨hr.1.le, hr.2.le⟩))
    (hii (hsl hFc s hsI)) (hms (hsl hF'c s hsI))
    (Eventually.of_forall fun t ht r hr => hC (r, t) ⟨⟨(hb hr).1.le, (hb hr).2.le⟩, by
      rw [uIoc_of_le zero_le_one] at ht; exact Ioc_subset_Icc_self ht⟩)
    intervalIntegrable_const (Eventually.of_forall fun t ht r hr => hd t (by
      rw [uIoc_of_le zero_le_one] at ht; exact Ioc_subset_Icc_self ht) r (hb hr))).2
  -- the derivative in `s` is a derivative in `t`
  have h4 : ∫ t in (0 : ℝ)..1, F' s t = ω (z s) (y - x) := by
    have hqd : ∀ t, HasDerivAt (q s) (z s - p) t := fun t => by
      have h := ((hasDerivAt_id t).smul_const (z s - p)).const_add p
      rwa [one_smul] at h
    have h5 : ContinuousOn (fun t => t * ω (q s t) (y - x)) (Icc 0 1) :=
      continuousOn_id.mul ((hωc.comp (f := q s) (by fun_prop) fun t ht =>
        hq s hsI t ht).clm_apply continuousOn_const)
    have h6 := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le zero_le_one h5
      (f' := fun t => F' s t) (fun t ht => by
        have h2 : HasDerivWithinAt (fun t => ω (q s t)) (D (q s t) (z s - p)) (Ioo 0 1) t :=
          (hω _ (hq s hsI t ⟨ht.1.le, ht.2.le⟩)).comp_hasDerivWithinAt t (hqd t).hasDerivWithinAt
            fun r hr => hq s hsI r ⟨hr.1.le, hr.2.le⟩
        have h3 := (hasDerivAt_id t).mul ((h2.hasDerivAt (isOpen_Ioo.mem_nhds ht)).clm_apply
          (hasDerivAt_const t (y - x)))
        refine h3.congr_deriv ?_
        rw [hcl _ (hq s hsI t ⟨ht.1.le, ht.2.le⟩)]
        simp only [map_zero, id]
        change 1 * ω (q s t) (y - x) + t * (D (q s t) (y - x) (z s - p) + 0) = _
        simp only [F']
        ring) (hii (hsl hF'c s hsI))
    rw [h6]
    simp [q]
  rw [h4] at key
  exact key

end MathlibExt.HelicityManifold
