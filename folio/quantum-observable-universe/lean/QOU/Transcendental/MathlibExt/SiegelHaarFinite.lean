import QOU.Transcendental.MathlibExt.SiegelHaar

/-!
# Haar measure of a Siegel set in `SL_n(ℝ)`, II
-/

open MeasureTheory Finset Module
open scoped ENNReal Pointwise

namespace LatticeReduction

variable {n : ℕ}

theorem det_smul_frame (r : ℝ) (b : Fin n → EuclideanSpace ℝ (Fin n)) :
    (frameMap n (r • b)).det = r ^ n * (frameMap n b).det := by
  rw [map_smul]
  have := LinearMap.det_smul r (frameMap n b).toLinearMap
  rw [finrank_euclideanSpace_fin] at this
  exact this

/-- The frames with determinant strictly between `0` and `2`. -/
def coneFrames (n : ℕ) : Set (Fin n → EuclideanSpace ℝ (Fin n)) :=
  {b | 0 < (frameMap n b).det ∧ (frameMap n b).det < 2}

theorem continuous_det_frameMap :
    Continuous fun b : Fin n → EuclideanSpace ℝ (Fin n) => (frameMap n b).det :=
  ContinuousLinearMap.continuous_det.comp (frameMap n).continuous

theorem isOpen_coneFrames : IsOpen (coneFrames n) :=
  (isOpen_lt continuous_const continuous_det_frameMap).inter
    (isOpen_lt continuous_det_frameMap continuous_const)

/-- The scale `det^{1/n}` of a frame. -/
noncomputable def scale (b : Fin n → EuclideanSpace ℝ (Fin n)) : ℝ :=
  (frameMap n b).det ^ (n⁻¹ : ℝ)

theorem scale_pos {b : Fin n → EuclideanSpace ℝ (Fin n)} (h : 0 < (frameMap n b).det) :
    0 < scale b := Real.rpow_pos_of_pos h _

theorem scale_pow {b : Fin n → EuclideanSpace ℝ (Fin n)} (h : 0 < (frameMap n b).det) :
    scale b ^ n = (frameMap n b).det := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · rw [pow_zero]
    exact (LinearMap.det_eq_one_of_subsingleton _).symm
  · exact Real.rpow_inv_natCast_pow h.le hn.ne'

theorem det_normalize {b : Fin n → EuclideanSpace ℝ (Fin n)} (h : 0 < (frameMap n b).det) :
    ((scale b)⁻¹ • frameMap n b).det = 1 := by
  rw [← map_smul, det_smul_frame, inv_pow, scale_pow h, inv_mul_cancel₀ h.ne']

theorem exists_SLR {g : EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n)}
    (h : g.det = 1) : ∃ x : SLR n, SLR.toEnd x = g := by
  have h0 : g.det ≠ 0 := by rw [h]; exact one_ne_zero
  exact ⟨⟨(ContinuousLinearEquiv.unitsEquiv ℝ _).symm (g.toContinuousLinearEquivOfDetNeZero h0),
    h⟩, rfl⟩

open Classical in
/-- The projection of the frames of positive determinant to `SL_n(ℝ)` along scalings. -/
noncomputable def toSLR (b : Fin n → EuclideanSpace ℝ (Fin n)) : SLR n :=
  if h : 0 < (frameMap n b).det then (exists_SLR (det_normalize h)).choose else 1

theorem toEnd_toSLR {b : Fin n → EuclideanSpace ℝ (Fin n)} (h : 0 < (frameMap n b).det) :
    SLR.toEnd (toSLR b) = (scale b)⁻¹ • frameMap n b := by
  rw [toSLR, dif_pos h]; exact (exists_SLR (det_normalize h)).choose_spec

/-- `SL_n(ℝ)` acts on frames. -/
noncomputable def actFrame (g : SLR n) (b : Fin n → EuclideanSpace ℝ (Fin n)) :
    Fin n → EuclideanSpace ℝ (Fin n) := fun i => SLR.toEnd g (b i)

theorem det_actFrame (g : SLR n) (b : Fin n → EuclideanSpace ℝ (Fin n)) :
    (frameMap n (actFrame g b)).det = (frameMap n b).det := by
  change (frameMap n fun i => SLR.toEnd g (b i)).det = _
  rw [frameMap_comp]
  refine (LinearMap.det_comp _ _).trans ?_
  have := SLR.det_toEnd g
  rw [ContinuousLinearMap.det] at this
  rw [this, one_mul]

theorem toSLR_actFrame (g : SLR n) {b : Fin n → EuclideanSpace ℝ (Fin n)}
    (h : 0 < (frameMap n b).det) : toSLR (actFrame g b) = g * toSLR b := by
  refine SLR.isClosedEmbedding_toEnd.injective ?_
  have h' : 0 < (frameMap n (actFrame g b)).det := by rwa [det_actFrame]
  rw [toEnd_toSLR h', SLR.toEnd_mul, toEnd_toSLR h, scale, det_actFrame]
  change _ • frameMap n (fun i => SLR.toEnd g (b i)) = _
  rw [frameMap_comp]
  exact ContinuousLinearMap.ext fun x => by simp [map_smul, scale]

theorem measurePreserving_actFrame (g : SLR n) :
    MeasurePreserving (actFrame g) := by
  refine volume_preserving_pi fun _ => ⟨(SLR.toEnd g).continuous.measurable, ?_⟩
  have h : LinearMap.det (SLR.toEnd g).toLinearMap = 1 := SLR.det_toEnd g
  have := Measure.map_linearMap_addHaar_eq_smul_addHaar
    (volume : Measure (EuclideanSpace ℝ (Fin n))) (f := (SLR.toEnd g).toLinearMap)
    (by rw [h]; exact one_ne_zero)
  rw [h] at this
  simpa using this

section Measure

variable [MeasurableSpace (SLR n)] [BorelSpace (SLR n)]

theorem measurable_toSLR : Measurable (toSLR (n := n)) := by
  classical
  refine SLR.isClosedEmbedding_toEnd.measurableEmbedding.measurable_comp_iff.mp ?_
  have e : SLR.toEnd ∘ toSLR (n := n) = fun b => if 0 < (frameMap n b).det then
      (scale b)⁻¹ • frameMap n b else 1 := by
    funext b
    split_ifs with h
    · exact toEnd_toSLR h
    · rw [Function.comp_apply, toSLR, dif_neg h]; rfl
  rw [e]
  refine Measurable.ite (measurableSet_lt measurable_const continuous_det_frameMap.measurable)
    ?_ measurable_const
  exact ((continuous_det_frameMap.measurable.pow_const _).inv).smul (frameMap n).continuous.measurable

/-- The measure on `SL_n(ℝ)` whose value at `A` is the volume of the frames `r a`, with `a ∈ A`
and `0 < rⁿ < 2`. -/
noncomputable def coneMeasure (n : ℕ) [MeasurableSpace (SLR n)] : Measure (SLR n) :=
  (volume.restrict (coneFrames n)).map toSLR

theorem coneMeasure_apply {A : Set (SLR n)} (hA : MeasurableSet A) :
    coneMeasure n A = volume (toSLR ⁻¹' A ∩ coneFrames n) := by
  rw [coneMeasure, Measure.map_apply measurable_toSLR hA,
    Measure.restrict_apply (measurable_toSLR hA)]

instance : (coneMeasure n).IsMulLeftInvariant := by
  refine ⟨fun g => ?_⟩
  haveI : MeasurableMul (SLR n) := inferInstance
  ext A hA
  have hA' : MeasurableSet ((g * ·) ⁻¹' A) := measurable_const_mul g hA
  rw [Measure.map_apply (measurable_const_mul g) hA, coneMeasure_apply hA', coneMeasure_apply hA,
    ← (measurePreserving_actFrame g).measure_preimage
      ((measurable_toSLR hA).inter isOpen_coneFrames.measurableSet).nullMeasurableSet]
  congr 1
  ext b
  simp only [Set.mem_inter_iff, Set.mem_preimage, coneFrames, Set.mem_setOf_eq, det_actFrame]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨by rwa [toSLR_actFrame g h2.1], h2⟩
  · rintro ⟨h1, h2⟩; exact ⟨by rwa [toSLR_actFrame g h2.1] at h1, h2⟩

theorem coneMeasure_ne_zero : coneMeasure n ≠ 0 := by
  intro h
  have h1 := coneMeasure_apply (n := n) MeasurableSet.univ
  rw [h, Set.preimage_univ, Set.univ_inter] at h1
  refine (isOpen_coneFrames.measure_pos volume ⟨fun i => stdB n i, ?_⟩).ne h1
  have : (frameMap n fun i => stdB n i).det = 1 := by
    rw [det_frameMap, ← OrthonormalBasis.coe_toBasis, Basis.det_self]
  change 0 < (frameMap n fun i => stdB n i).det ∧ (frameMap n fun i => stdB n i).det < 2
  rw [this]; norm_num

instance : IsFiniteMeasureOnCompacts (coneMeasure n) := by
  refine ⟨fun K hK => ?_⟩
  rw [coneMeasure_apply hK.measurableSet]
  have hc : IsCompact ((fun p : ℝ × SLR n => (frameMap n).symm (p.1 • SLR.toEnd p.2)) ''
      (Set.Icc 0 2 ×ˢ K)) :=
    (isCompact_Icc.prod hK).image ((frameMap n).symm.continuous.comp
      (continuous_fst.smul (SLR.isClosedEmbedding_toEnd.continuous.comp continuous_snd)))
  refine (measure_mono ?_).trans_lt hc.measure_lt_top
  rintro b ⟨h1, h2, h3⟩
  have hs := scale_pos h2
  refine ⟨(scale b, toSLR b), ⟨⟨hs.le, ?_⟩, h1⟩, ?_⟩
  · by_contra hlt
    push_neg at hlt
    have h4 := scale_pow h2
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · change 2 < scale b at hlt
      rw [scale, Nat.cast_zero, inv_zero, Real.rpow_zero] at hlt; norm_num at hlt
    · have h5 : (2 : ℝ) ^ 1 ≤ 2 ^ n := pow_le_pow_right₀ one_le_two hn
      have h6 := pow_lt_pow_left₀ hlt zero_le_two hn.ne'
      linarith
  · simp only
    rw [toEnd_toSLR h2, smul_smul, mul_inv_cancel₀ hs.ne', one_smul,
      ContinuousLinearEquiv.symm_apply_apply]

end Measure

/-- The Siegel set of `SL_n(ℝ)` with constants `t` and `u`. -/
def siegelSLR (t u : ℝ) (n : ℕ) : Set (SLR n) :=
  {g | IsSiegel (ip _) t u fun i => SLR.toEnd g (stdB n i)}

theorem measurableSet_siegelSLR [MeasurableSpace (SLR n)] [BorelSpace (SLR n)] (t u : ℝ) :
    MeasurableSet (siegelSLR t u n) := by
  have h1 : siegelSLR t u n = (fun g => (frameMap n).symm (SLR.toEnd g)) ⁻¹'
      (siegelFrames (EuclideanSpace ℝ (Fin n)) t u 1 n) := by
    ext g
    have hg : (frameMap n fun i => SLR.toEnd g (stdB n i)).det = 1 := by
      rw [← frameMap_symm_apply, ContinuousLinearEquiv.apply_symm_apply, SLR.det_toEnd]
    have hli := linearIndependent_of_det (b := fun i => SLR.toEnd g (stdB n i))
      (by rw [hg]; exact one_ne_zero)
    rw [Set.mem_preimage, frameMap_symm_apply]
    exact ⟨fun h => ⟨hli, h, by rw [prod_sqLen hli, hg, one_pow]⟩, fun h => h.2.1⟩
  rw [h1]
  exact ((frameMap n).symm.continuous.comp SLR.isClosedEmbedding_toEnd.continuous).measurable
    (measurableSet_siegelFrames _ _ _)

/-- **A Siegel set of `SL_n(ℝ)` has finite Haar measure**, for all constants and every Haar
measure. -/
theorem measure_siegelSLR_lt_top [MeasurableSpace (SLR n)] [BorelSpace (SLR n)]
    (μ : Measure (SLR n)) [μ.IsHaarMeasure] (t u : ℝ) : μ (siegelSLR t u n) < ∞ := by
  have h1 : coneMeasure n (siegelSLR t u n) < ∞ := by
    rw [coneMeasure_apply (measurableSet_siegelSLR t u)]
    refine (measure_mono ?_).trans_lt (volume_siegelFrames_lt_top t u 4 n)
    rintro b ⟨h1, h2, h3⟩
    have hli := linearIndependent_of_det h2.ne'
    refine ⟨hli, ?_, ?_⟩
    · have hs := scale_pos h2
      have hc : 0 < (scale b ^ 2)⁻¹ := by positivity
      refine (isSiegel_gram posDef_ip posDef_ip hc.ne' (fun i j => ?_) hc).mp h1
      rw [toEnd_toSLR h2]
      simp only [ContinuousLinearMap.smul_apply, frameMap_std, map_smul, LinearMap.smul_apply,
        smul_eq_mul]
      field_simp
    · rw [prod_sqLen hli]; nlinarith
  have h2 := Measure.isMulLeftInvariant_eq_smul (coneMeasure n) μ
  have h3 : Measure.haarScalarFactor (coneMeasure n) μ ≠ 0 := by
    intro h; rw [h, zero_smul] at h2; exact coneMeasure_ne_zero h2
  rw [h2, Measure.smul_apply, ENNReal.smul_def, smul_eq_mul] at h1
  exact ENNReal.lt_top_of_mul_ne_top_right h1.ne (by exact_mod_cast h3)

end LatticeReduction
