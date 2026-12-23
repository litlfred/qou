/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.MeasureTheory.Measure.Count

/-!
# The area formula with multiplicity

For a map `f : E → E` of a finite-dimensional real normed space, differentiable on a measurable
set `s` with derivative `f'`, and an additive Haar measure `μ`,

`∫⁻ y, #(s ∩ f⁻¹ {y}) ∂μ = ∫⁻ x in s, |det f' x| ∂μ`

(`lintegral_encard_preimage_eq_lintegral_abs_det_fderiv`, which also gives that the number of
preimages is almost everywhere measurable): integrating the number of preimages
gives the integral of the Jacobian. This is Banach's indicatrix form of the change of variables;
Mathlib has the injective case, `lintegral_abs_det_fderiv_eq_addHaar_image`.

The proof: replace `f'` by a measurable function `g` equal to it off a null set `Z`. On
`G = {x ∈ s \ Z | det g x ≠ 0}`, a countable measurable partition into pieces on which `f` is close
to an invertible linear map makes `f` injective on each piece
(`exists_partition_approximatesLinearOn_of_hasFDerivWithinAt`, `ApproximatesLinearOn.injOn`). The
rest of `s` has a null image: `s ∩ Z` is null, and the Jacobian vanishes on the remainder
(`addHaar_image_eq_zero_of_det_fderivWithin_eq_zero`). Off that null image the number of
preimages is the sum over the pieces of the indicators of their images, and the injective case
applies to each piece.

Archimedean step: T3 lintegral_encard_preimage_eq_lintegral_abs_det_fderiv

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace MathlibExt

open MeasureTheory Set Filter Function
open scoped ENNReal NNReal

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] (μ : Measure E) [μ.IsAddHaarMeasure]

/-- **The area formula with multiplicity.** -/
theorem lintegral_encard_preimage_eq_lintegral_abs_det_fderiv {s : Set E} {f : E → E}
    {f' : E → E →L[ℝ] E} (hs : MeasurableSet s)
    (hf' : ∀ x ∈ s, HasFDerivWithinAt f (f' x) s x) :
    AEMeasurable (fun y => ((s ∩ f ⁻¹' {y}).encard : ℝ≥0∞)) μ ∧
      ∫⁻ y, ((s ∩ f ⁻¹' {y}).encard : ℝ≥0∞) ∂μ = ∫⁻ x in s, ENNReal.ofReal |(f' x).det| ∂μ := by
  -- a measurable modification of `f'`
  obtain ⟨g, hg, hfg⟩ := aemeasurable_fderivWithin μ hs hf'
  obtain ⟨Z, hZsub, hZm, hZ0⟩ := exists_measurable_superset_of_null
    (ae_iff.mp hfg : (μ.restrict s) {x | ¬ f' x = g x} = 0)
  rw [Measure.restrict_apply hZm] at hZ0
  have hfgZ : ∀ x ∈ s \ Z, f' x = g x := fun x hx => by
    by_contra h; exact hx.2 (hZsub h)
  -- the good set
  set G := (s \ Z) ∩ {x | (g x).det ≠ 0}
  have hGm : MeasurableSet G := (hs.diff hZm).inter
    ((ContinuousLinearMap.continuous_det.measurable.comp hg) (measurableSet_singleton 0).compl)
  have hGs : G ⊆ s := fun x hx => hx.1.1
  have hdetG : ∀ x ∈ G, (f' x).det ≠ 0 := fun x hx => by rw [hfgZ x hx.1]; exact hx.2
  -- the rest has a null image
  set N := (s \ Z) ∩ {x | (g x).det = 0}
  have hNm : MeasurableSet N := (hs.diff hZm).inter
    ((ContinuousLinearMap.continuous_det.measurable.comp hg) (measurableSet_singleton 0))
  have hsG : s \ G ⊆ (Z ∩ s) ∪ N := fun x ⟨hxs, hxG⟩ => by
    by_cases hxZ : x ∈ Z
    · exact Or.inl ⟨hxZ, hxs⟩
    · exact Or.inr ⟨⟨hxs, hxZ⟩, by_contra fun h => hxG ⟨⟨hxs, hxZ⟩, h⟩⟩
  have hB : μ (f '' (s \ G)) = 0 := by
    refine measure_mono_null (image_mono hsG) ?_
    rw [image_union]
    refine measure_union_null ?_ ?_
    · exact addHaar_image_eq_zero_of_differentiableOn_of_addHaar_eq_zero μ
        (fun x hx => (hf' x hx.2).differentiableWithinAt.mono inter_subset_right) hZ0
    · exact addHaar_image_eq_zero_of_det_fderivWithin_eq_zero μ
        (fun x hx => (hf' x hx.1.1).mono fun y hy => hy.1.1)
        (fun x hx => by rw [hfgZ x hx.1]; exact hx.2)
  -- a partition of the good set into pieces where `f` is injective
  let r : (E →L[ℝ] E) → ℝ≥0 := fun A =>
    if h : A.det ≠ 0 then (‖((A.toContinuousLinearEquivOfDetNeZero h).symm : E →L[ℝ] E)‖₊ + 1)⁻¹ / 2
    else 1
  have rpos : ∀ A, r A ≠ 0 := fun A => by
    simp only [r]; split_ifs <;> simp
  obtain ⟨t, A, htd, htm, hGt, happrox, hA⟩ := exists_partition_approximatesLinearOn_of_hasFDerivWithinAt
    f G f' (fun x hx => (hf' x (hGs hx)).mono hGs) r rpos
  set P : ℕ → Set E := fun n => G ∩ t n
  have hPm : ∀ n, MeasurableSet (P n) := fun n => hGm.inter (htm n)
  have hPd : Pairwise (Disjoint on P) := fun m n hmn =>
    (htd hmn).mono inter_subset_right inter_subset_right
  have hPU : (⋃ n, P n) = G := by
    rw [← inter_iUnion]; exact inter_eq_left.mpr hGt
  have hinj : ∀ n, InjOn f (P n) := fun n => by
    rcases (P n).eq_empty_or_nonempty with he | hne
    · rw [he]; exact injOn_empty f
    obtain ⟨y, hyG, hy⟩ := hA ⟨hne.some, hne.some_mem.1⟩ n
    have hdet : (A n).det ≠ 0 := hy ▸ hdetG y hyG
    set e := (A n).toContinuousLinearEquivOfDetNeZero hdet
    have he : (e : E →L[ℝ] E) = A n := ContinuousLinearMap.coe_toContinuousLinearEquivOfDetNeZero _ _
    have hap := happrox n
    rw [← he] at hap
    refine hap.injOn ?_
    by_cases hN : ‖(e.symm : E →L[ℝ] E)‖₊ = 0
    · left
      refine ⟨fun a b => ?_⟩
      have h0 : (e.symm : E →L[ℝ] E) = 0 := nnnorm_eq_zero.mp hN
      have ha : a = e.symm (e a) := (e.symm_apply_apply a).symm
      have hb : b = e.symm (e b) := (e.symm_apply_apply b).symm
      rw [ha, hb]
      have : ∀ z, e.symm z = 0 := fun z => by
        have := congrArg (fun L : E →L[ℝ] E => L z) h0; simpa using this
      rw [this, this]
    · right
      have hr : r (e : E →L[ℝ] E) = (‖(e.symm : E →L[ℝ] E)‖₊ + 1)⁻¹ / 2 := by
        rw [he]; simp only [r, dif_pos hdet]; rfl
      rw [hr]
      have hpos : 0 < ‖(e.symm : E →L[ℝ] E)‖₊ := pos_iff_ne_zero.mpr hN
      calc (‖(e.symm : E →L[ℝ] E)‖₊ + 1)⁻¹ / 2 < (‖(e.symm : E →L[ℝ] E)‖₊ + 1)⁻¹ :=
            NNReal.half_lt_self (by positivity)
        _ ≤ ‖(e.symm : E →L[ℝ] E)‖₊⁻¹ := inv_anti₀ hpos (le_add_of_nonneg_right zero_le_one)
  have hPf' : ∀ n, ∀ x ∈ P n, HasFDerivWithinAt f (f' x) (P n) x := fun n x hx =>
    (hf' x (hGs hx.1)).mono fun y hy => hGs hy.1
  have himm : ∀ n, MeasurableSet (f '' P n) := fun n =>
    measurable_image_of_fderivWithin (hPm n) (hPf' n) (hinj n)
  -- the number of preimages, off the null image
  have hcount : ∀ y ∉ f '' (s \ G),
      ((s ∩ f ⁻¹' {y}).encard : ℝ≥0∞) = ∑' n, (f '' P n).indicator 1 y := fun y hy => by
    have hsub : s ∩ f ⁻¹' {y} = ⋃ n, P n ∩ f ⁻¹' {y} := by
      rw [← iUnion_inter, hPU]
      refine Subset.antisymm (fun x ⟨hxs, hxy⟩ => ⟨?_, hxy⟩) (inter_subset_inter_left _ hGs)
      by_contra hxG
      exact hy ⟨x, ⟨hxs, hxG⟩, hxy⟩
    have hsing : ∀ n, (P n ∩ f ⁻¹' {y}).Subsingleton := fun n a ha b hb =>
      hinj n ha.1 hb.1 (ha.2.trans hb.2.symm)
    have hmeas : ∀ n, MeasurableSet (P n ∩ f ⁻¹' {y}) := fun n => (hsing n).measurableSet
    rw [← Measure.count_apply (hsub ▸ MeasurableSet.iUnion hmeas), hsub,
      measure_iUnion (fun m n hmn => (hPd hmn).mono inter_subset_left inter_subset_left) hmeas]
    congr 1; funext n
    rw [Measure.count_apply (hmeas n)]
    by_cases hyn : y ∈ f '' P n
    · obtain ⟨x, hx, rfl⟩ := hyn
      rw [indicator_of_mem (mem_image_of_mem f hx), Pi.one_apply]
      have : P n ∩ f ⁻¹' {f x} = {x} :=
        (hsing n).eq_singleton_of_mem ⟨hx, rfl⟩
      rw [this, encard_singleton]; simp
    · rw [indicator_of_notMem hyn]
      have : P n ∩ f ⁻¹' {y} = ∅ := eq_empty_of_forall_notMem fun x hx => hyn ⟨x, hx.1, hx.2⟩
      rw [this, encard_empty]; simp
  have hae : (fun y => ((s ∩ f ⁻¹' {y}).encard : ℝ≥0∞)) =ᵐ[μ]
      fun y => ∑' n, (f '' P n).indicator 1 y := by
    filter_upwards [measure_eq_zero_iff_ae_notMem.mp hB] with y hy using hcount y hy
  refine ⟨⟨_, Measurable.ennreal_tsum fun n => measurable_one.indicator (himm n), hae⟩, ?_⟩
  calc ∫⁻ y, ((s ∩ f ⁻¹' {y}).encard : ℝ≥0∞) ∂μ
      = ∫⁻ y, ∑' n, (f '' P n).indicator 1 y ∂μ := lintegral_congr_ae hae
    _ = ∑' n, μ (f '' P n) := by
        rw [lintegral_tsum fun n => (measurable_one.indicator (himm n)).aemeasurable]
        congr 1; funext n; exact lintegral_indicator_one (himm n)
    _ = ∑' n, ∫⁻ x in P n, ENNReal.ofReal |(f' x).det| ∂μ := by
        congr 1; funext n
        exact (lintegral_abs_det_fderiv_eq_addHaar_image μ (hPm n) (hPf' n) (hinj n)).symm
    _ = ∫⁻ x in G, ENNReal.ofReal |(f' x).det| ∂μ := by
        rw [← lintegral_iUnion hPm hPd, hPU]
    _ = ∫⁻ x in s, ENNReal.ofReal |(f' x).det| ∂μ := by
        have h0 : ∫⁻ x in s \ G, ENNReal.ofReal |(f' x).det| ∂μ = 0 := by
          refine le_antisymm ((lintegral_mono_set hsG).trans ?_) (zero_le _)
          refine (lintegral_union_le _ _ _).trans ?_
          rw [setLIntegral_measure_zero _ _ hZ0, zero_add,
            setLIntegral_congr_fun hNm (g := fun _ => 0) (fun x hx => by
              rw [hfgZ x hx.1, show (g x).det = 0 from hx.2]; simp), lintegral_zero]
        rw [← lintegral_inter_add_diff _ s hGm, inter_eq_right.mpr hGs, h0, add_zero]

end MathlibExt
