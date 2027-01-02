import QOU.Transcendental.MathlibExt.SiegelVolume
import Mathlib.Analysis.InnerProductSpace.GramSchmidtOrtho
import Mathlib.Analysis.Normed.Ring.Units
import Mathlib.MeasureTheory.Constructions.BorelSpace.ContinuousLinearMap
import Mathlib.MeasureTheory.Measure.Haar.Unique
import Mathlib.Topology.Algebra.Group.Units
import Mathlib.Topology.MetricSpace.Polish

/-!
# A Siegel set of `SL_n(ℝ)` has finite Haar measure

`SL_n(ℝ)` is the group of endomorphisms of `ℝⁿ` of determinant one, and an element `g` is seen
as the frame `g e_0, …, g e_{n-1}`. Its Siegel set with constants `t`, `u` is the set of `g`
whose frame lies in the Siegel set of frames.

A left Haar measure is built from Lebesgue measure on frames: the cone measure of `A ⊆ SL_n(ℝ)`
is the volume of the frames `r a` with `a ∈ A` and `0 < rⁿ < 2`. It is left invariant because
`SL_n(ℝ)` preserves volume, finite on compact sets and not zero, so every Haar measure is a
multiple of it. The cone over the Siegel set lies in the Siegel set of frames whose torus
coordinates have product at most `4`, which has finite volume
(`volume_siegelFrames_lt_top`), and the product of the torus coordinates of a frame is the square
of its determinant.

Archimedean step: T3 measure_siegelSLR_lt_top
-/

open MeasureTheory Finset Module
open LinearMap (BilinForm)
open scoped ENNReal Pointwise

namespace LatticeReduction

variable {n : ℕ}

/-- The standard basis. -/
noncomputable abbrev stdB (n : ℕ) : OrthonormalBasis (Fin n) ℝ (EuclideanSpace ℝ (Fin n)) :=
  EuclideanSpace.basisFun (Fin n) ℝ

/-- The endomorphism that takes the standard basis to a given frame. -/
noncomputable def frameMap (n : ℕ) : (Fin n → EuclideanSpace ℝ (Fin n)) ≃L[ℝ]
    (EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n)) :=
  (((stdB n).toBasis.constr ℝ).trans LinearMap.toContinuousLinearMap).toContinuousLinearEquiv

/-- `SL_n(ℝ)`, as the group of invertible endomorphisms of determinant one. -/
noncomputable def SLR (n : ℕ) :
    Subgroup (EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n))ˣ where
  carrier := {g | (g : EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n)).det = 1}
  one_mem' := LinearMap.det_id
  mul_mem' {g h} hg hh := by
    change LinearMap.det _ = 1 at hg hh
    change LinearMap.det _ = 1
    rw [Units.val_mul]
    refine (LinearMap.det_comp _ _).trans ?_
    rw [hg, hh, one_mul]
  inv_mem' {g} hg := by
    change LinearMap.det _ = 1 at hg
    change LinearMap.det _ = 1
    have h := LinearMap.det_comp ((g⁻¹ : _ˣ) : EuclideanSpace ℝ (Fin n) →L[ℝ] _).toLinearMap
      (g : EuclideanSpace ℝ (Fin n) →L[ℝ] _).toLinearMap
    rw [hg, mul_one] at h
    rw [← h, ← ContinuousLinearMap.toLinearMap_comp, ← ContinuousLinearMap.mul_def, Units.inv_mul]
    exact LinearMap.det_id

/-- The underlying endomorphism. -/
def SLR.toEnd (g : SLR n) : EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n) :=
  ((g : (EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n))ˣ) : _)

/-- `SL_n(ℝ)` is a closed subset of the endomorphisms. -/
instance : PolishSpace (SLR n) := by
  have h : Topology.IsClosedEmbedding (SLR.toEnd (n := n)) := by
    refine ⟨Units.isOpenEmbedding_val.isEmbedding.comp Topology.IsEmbedding.subtypeVal, ?_⟩
    have : Set.range (SLR.toEnd (n := n)) = {g | g.det = 1} := by
      ext g
      refine ⟨fun ⟨h, e⟩ => e ▸ h.2, fun hg => ?_⟩
      have h0 : g.det ≠ 0 := by rw [show g.det = 1 from hg]; exact one_ne_zero
      exact ⟨⟨(ContinuousLinearEquiv.unitsEquiv ℝ _).symm
        (g.toContinuousLinearEquivOfDetNeZero h0), hg⟩, rfl⟩
    rw [this]
    exact isClosed_eq ContinuousLinearMap.continuous_det continuous_const
  exact h.polishSpace

instance : LocallyCompactSpace (SLR n) := by
  have h : Topology.IsClosedEmbedding (SLR.toEnd (n := n)) := by
    refine ⟨Units.isOpenEmbedding_val.isEmbedding.comp Topology.IsEmbedding.subtypeVal, ?_⟩
    have : Set.range (SLR.toEnd (n := n)) = {g | g.det = 1} := by
      ext g
      refine ⟨fun ⟨h, e⟩ => e ▸ h.2, fun hg => ?_⟩
      have h0 : g.det ≠ 0 := by rw [show g.det = 1 from hg]; exact one_ne_zero
      exact ⟨⟨(ContinuousLinearEquiv.unitsEquiv ℝ _).symm
        (g.toContinuousLinearEquivOfDetNeZero h0), hg⟩, rfl⟩
    rw [this]
    exact isClosed_eq ContinuousLinearMap.continuous_det continuous_const
  haveI : ProperSpace (EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n)) :=
    FiniteDimensional.proper_real _
  exact h.locallyCompactSpace

instance : SecondCountableTopology (SLR n) := inferInstance

/-- The frames with determinant strictly between `0` and `2`. -/
def coneFrames (n : ℕ) : Set (Fin n → EuclideanSpace ℝ (Fin n)) :=
  {b | 0 < (frameMap n b).det ∧ (frameMap n b).det < 2}

/-- The scale `det^{1/n}` of a frame. -/
noncomputable def scale (b : Fin n → EuclideanSpace ℝ (Fin n)) : ℝ :=
  (frameMap n b).det ^ (n⁻¹ : ℝ)

/-- The projection of the frames of positive determinant to `SL_n(ℝ)` along scalings. -/
noncomputable def toSLR (b : Fin n → EuclideanSpace ℝ (Fin n)) : SLR n :=
  if h : 0 < (frameMap n b).det then
    have hd : ((scale b)⁻¹ • frameMap n b).det = 1 := by
      have h1 : scale b ^ n = (frameMap n b).det := by
        rcases Nat.eq_zero_or_pos n with rfl | hn
        · rw [pow_zero]
          exact (LinearMap.det_eq_one_of_subsingleton _).symm
        · exact Real.rpow_inv_natCast_pow h.le hn.ne'
      have h2 := LinearMap.det_smul (scale b)⁻¹ (frameMap n b).toLinearMap
      rw [finrank_euclideanSpace_fin] at h2
      change LinearMap.det ((scale b)⁻¹ • (frameMap n b).toLinearMap) = 1
      rw [h2, inv_pow, h1, inv_mul_cancel₀ h.ne']
    ⟨(ContinuousLinearEquiv.unitsEquiv ℝ _).symm
      (((scale b)⁻¹ • frameMap n b).toContinuousLinearEquivOfDetNeZero
        (by rw [hd]; exact one_ne_zero)), hd⟩
  else 1

/-- `SL_n(ℝ)` acts on frames. -/
noncomputable def actFrame (g : SLR n) (b : Fin n → EuclideanSpace ℝ (Fin n)) :
    Fin n → EuclideanSpace ℝ (Fin n) := fun i => SLR.toEnd g (b i)

/-- The measure on `SL_n(ℝ)` whose value at `A` is the volume of the frames `r a`, with `a ∈ A`
and `0 < rⁿ < 2`. -/
noncomputable def coneMeasure (n : ℕ) [MeasurableSpace (SLR n)] : Measure (SLR n) :=
  (volume.restrict (coneFrames n)).map toSLR

/-- The Siegel set of `SL_n(ℝ)` with constants `t` and `u`. -/
def siegelSLR (t u : ℝ) (n : ℕ) : Set (SLR n) :=
  {g | IsSiegel (ip _) t u fun i => SLR.toEnd g (stdB n i)}

/-- **A Siegel set of `SL_n(ℝ)` is measurable and has finite Haar measure**, for all constants
and every Haar measure. -/
theorem measure_siegelSLR_lt_top [MeasurableSpace (SLR n)] [BorelSpace (SLR n)]
    (μ : Measure (SLR n)) [μ.IsHaarMeasure] (t u : ℝ) :
    MeasurableSet (siegelSLR t u n) ∧ μ (siegelSLR t u n) < ∞ := by
  have posDef_ip : PosDef (ip (EuclideanSpace ℝ (Fin n))) :=
    ⟨fun x y => real_inner_comm y x, fun _ hx => real_inner_self_pos.mpr hx⟩
  have frameMap_std (b : Fin n → EuclideanSpace ℝ (Fin n)) (i : Fin n) :
      frameMap n b (stdB n i) = b i := by
    have := (stdB n).toBasis.constr_basis ℝ b i
    rwa [OrthonormalBasis.coe_toBasis] at this
  have frameMap_comp (g : EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n))
      (b : Fin n → EuclideanSpace ℝ (Fin n)) :
      frameMap n (fun i => g (b i)) = g ∘L frameMap n b := by
    refine ContinuousLinearMap.coe_injective ((stdB n).toBasis.ext fun i => ?_)
    simp only [OrthonormalBasis.coe_toBasis, ContinuousLinearMap.coe_coe,
      ContinuousLinearMap.comp_apply, frameMap_std]
  have frameMap_symm_apply (g : EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n)) :
      (frameMap n).symm g = fun i => g (stdB n i) := by
    rw [ContinuousLinearEquiv.symm_apply_eq]
    refine ContinuousLinearMap.coe_injective ((stdB n).toBasis.ext fun i => ?_)
    simp only [OrthonormalBasis.coe_toBasis, ContinuousLinearMap.coe_coe, frameMap_std]
  have det_frameMap (b : Fin n → EuclideanSpace ℝ (Fin n)) :
      (frameMap n b).det = (stdB n).toBasis.det b := by
    have h := (stdB n).toBasis.det_comp (frameMap n b : _ →ₗ[ℝ] _) (stdB n).toBasis
    rw [Basis.det_self, mul_one] at h
    rw [ContinuousLinearMap.det, ← h]
    congr 1
    funext i
    simp only [Function.comp_apply, OrthonormalBasis.coe_toBasis, ContinuousLinearMap.coe_coe,
      frameMap_std]
  have linearIndependent_of_det {b : Fin n → EuclideanSpace ℝ (Fin n)}
      (h : (frameMap n b).det ≠ 0) : LinearIndependent ℝ b := by
    have h1 : LinearMap.ker (frameMap n b).toLinearMap = ⊥ := by
      by_contra hk
      exact h (LinearMap.det_eq_zero_iff_ker_ne_bot.mpr hk)
    have h2 := (stdB n).toBasis.linearIndependent.map' (frameMap n b).toLinearMap h1
    convert h2 using 1
    funext i
    simp only [Function.comp_apply, OrthonormalBasis.coe_toBasis, ContinuousLinearMap.coe_coe,
      frameMap_std]
  have orth_eq_gramSchmidt {b : Fin n → EuclideanSpace ℝ (Fin n)} (hb : LinearIndependent ℝ b)
      (i : Fin n) :
      orth (ip _) b i = InnerProductSpace.gramSchmidt ℝ b i := by
    refine orth_unique (fun i j => inner ℝ (InnerProductSpace.gramSchmidt ℝ b j) (b i) /
      ‖InnerProductSpace.gramSchmidt ℝ b j‖ ^ 2) (fun i => ?_)
      (fun i j h => InnerProductSpace.gramSchmidt_orthogonal ℝ b h) (fun i => ?_) i
    · conv_lhs => rw [InnerProductSpace.gramSchmidt_def'' ℝ b i]
      rw [← Finset.sum_filter]
      congr 1
      refine Finset.sum_congr (by ext; simp) fun _ _ => rfl
    · exact (inner_self_ne_zero (𝕜 := ℝ)).mpr (InnerProductSpace.gramSchmidt_ne_zero i hb)
  have prod_sqLen {b : Fin n → EuclideanSpace ℝ (Fin n)} (hb : LinearIndependent ℝ b) :
      ∏ i, sqLen (ip _) b i = (frameMap n b).det ^ 2 := by
    have hf : finrank ℝ (EuclideanSpace ℝ (Fin n)) = Fintype.card (Fin n) := by simp
    set β := InnerProductSpace.gramSchmidtOrthonormalBasis hf b
    have h1 : (stdB n).toBasis.det b = (stdB n).toBasis.det β * β.toBasis.det b := by
      have := (stdB n).toBasis.det.eq_smul_basis_det β.toBasis
      conv_lhs => rw [this]
      simp [smul_eq_mul]
    have h2 : (stdB n).toBasis.det β ^ 2 = 1 := by
      rcases (stdB n).det_to_matrix_orthonormalBasis_real β with h | h <;> rw [h] <;> norm_num
    have h3 : β.toBasis.det b = ∏ i, inner ℝ (β i) (b i) :=
      InnerProductSpace.gramSchmidtOrthonormalBasis_det hf b
    rw [det_frameMap, h1, mul_pow, h2, one_mul, h3, ← Finset.prod_pow]
    refine Finset.prod_congr rfl fun i _ => ?_
    have hd := sqLen_pos posDef_ip hb i
    have h4 : sqLen (ip _) b i = ‖orth (ip _) b i‖ ^ 2 :=
      real_inner_self_eq_norm_sq (orth (ip _) b i)
    have h5 : ‖orth (ip _) b i‖ ≠ 0 := fun h => by rw [h4, h] at hd; norm_num at hd
    have h6 : β i = ‖orth (ip _) b i‖⁻¹ • orth (ip _) b i := by
      have h7 : InnerProductSpace.gramSchmidtNormed ℝ b i =
          ‖orth (ip _) b i‖⁻¹ • orth (ip _) b i := by
        rw [orth_eq_gramSchmidt hb]; rfl
      rw [← h7]
      refine InnerProductSpace.gramSchmidtOrthonormalBasis_apply hf ?_
      rw [h7]
      exact smul_ne_zero (inv_ne_zero h5) (norm_ne_zero_iff.mp h5)
    have h8 : (inner ℝ (orth (ip _) b i) (b i) : ℝ) = sqLen (ip _) b i :=
      apply_orth_self posDef_ip b i
    rw [h6, real_inner_smul_left, h8, h4]
    field_simp
  have toEnd_mul (g h : SLR n) : SLR.toEnd (g * h) = SLR.toEnd g * SLR.toEnd h := rfl
  have det_toEnd (g : SLR n) : (SLR.toEnd g).det = 1 := g.2
  have isClosedEmbedding_toEnd : Topology.IsClosedEmbedding (SLR.toEnd (n := n)) := by
    refine ⟨Units.isOpenEmbedding_val.isEmbedding.comp Topology.IsEmbedding.subtypeVal, ?_⟩
    have : Set.range (SLR.toEnd (n := n)) = {g | g.det = 1} := by
      ext g
      refine ⟨fun ⟨h, e⟩ => e ▸ det_toEnd h, fun hg => ?_⟩
      have h0 : g.det ≠ 0 := by rw [show g.det = 1 from hg]; exact one_ne_zero
      exact ⟨⟨(ContinuousLinearEquiv.unitsEquiv ℝ _).symm (g.toContinuousLinearEquivOfDetNeZero h0),
        hg⟩, rfl⟩
    rw [this]
    exact isClosed_eq ContinuousLinearMap.continuous_det continuous_const
  have det_smul_frame (r : ℝ) (b : Fin n → EuclideanSpace ℝ (Fin n)) :
      (frameMap n (r • b)).det = r ^ n * (frameMap n b).det := by
    rw [map_smul]
    have := LinearMap.det_smul r (frameMap n b).toLinearMap
    rw [finrank_euclideanSpace_fin] at this
    exact this
  have continuous_det_frameMap :
      Continuous fun b : Fin n → EuclideanSpace ℝ (Fin n) => (frameMap n b).det :=
    ContinuousLinearMap.continuous_det.comp (frameMap n).continuous
  have isOpen_coneFrames : IsOpen (coneFrames n) :=
    (isOpen_lt continuous_const continuous_det_frameMap).inter
      (isOpen_lt continuous_det_frameMap continuous_const)
  have scale_pos {b : Fin n → EuclideanSpace ℝ (Fin n)} (h : 0 < (frameMap n b).det) :
      0 < scale b := Real.rpow_pos_of_pos h _
  have scale_pow {b : Fin n → EuclideanSpace ℝ (Fin n)} (h : 0 < (frameMap n b).det) :
      scale b ^ n = (frameMap n b).det := by
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · rw [pow_zero]
      exact (LinearMap.det_eq_one_of_subsingleton _).symm
    · exact Real.rpow_inv_natCast_pow h.le hn.ne'
  have toEnd_toSLR {b : Fin n → EuclideanSpace ℝ (Fin n)} (h : 0 < (frameMap n b).det) :
      SLR.toEnd (toSLR b) = (scale b)⁻¹ • frameMap n b := by
    rw [toSLR, dif_pos h]; rfl
  have det_actFrame (g : SLR n) (b : Fin n → EuclideanSpace ℝ (Fin n)) :
      (frameMap n (actFrame g b)).det = (frameMap n b).det := by
    change (frameMap n fun i => SLR.toEnd g (b i)).det = _
    rw [frameMap_comp]
    refine (LinearMap.det_comp _ _).trans ?_
    have := det_toEnd g
    rw [ContinuousLinearMap.det] at this
    rw [this, one_mul]
  have toSLR_actFrame (g : SLR n) {b : Fin n → EuclideanSpace ℝ (Fin n)}
      (h : 0 < (frameMap n b).det) : toSLR (actFrame g b) = g * toSLR b := by
    refine isClosedEmbedding_toEnd.injective ?_
    have h' : 0 < (frameMap n (actFrame g b)).det := by rwa [det_actFrame]
    rw [toEnd_toSLR h', toEnd_mul, toEnd_toSLR h, scale, det_actFrame]
    change _ • frameMap n (fun i => SLR.toEnd g (b i)) = _
    rw [frameMap_comp]
    exact ContinuousLinearMap.ext fun x => by simp [map_smul, scale]
  have measurePreserving_actFrame (g : SLR n) :
      MeasurePreserving (actFrame g) := by
    refine volume_preserving_pi fun _ => ⟨(SLR.toEnd g).continuous.measurable, ?_⟩
    have h : LinearMap.det (SLR.toEnd g).toLinearMap = 1 := det_toEnd g
    have := Measure.map_linearMap_addHaar_eq_smul_addHaar
      (volume : Measure (EuclideanSpace ℝ (Fin n))) (f := (SLR.toEnd g).toLinearMap)
      (by rw [h]; exact one_ne_zero)
    rw [h] at this
    simpa using this
  have measurable_toSLR : Measurable (toSLR (n := n)) := by
    refine isClosedEmbedding_toEnd.measurableEmbedding.measurable_comp_iff.mp ?_
    have e : SLR.toEnd ∘ toSLR (n := n) = fun b => if 0 < (frameMap n b).det then
        (scale b)⁻¹ • frameMap n b else 1 := by
      funext b
      split_ifs with h
      · exact toEnd_toSLR h
      · rw [Function.comp_apply, toSLR, dif_neg h]; rfl
    rw [e]
    refine Measurable.ite (measurableSet_lt measurable_const continuous_det_frameMap.measurable)
      ?_ measurable_const
    exact ((continuous_det_frameMap.measurable.pow_const _).inv).smul
      (frameMap n).continuous.measurable
  have coneMeasure_apply {A : Set (SLR n)} (hA : MeasurableSet A) :
      coneMeasure n A = volume (toSLR ⁻¹' A ∩ coneFrames n) := by
    rw [coneMeasure, Measure.map_apply measurable_toSLR hA,
      Measure.restrict_apply (measurable_toSLR hA)]
  have coneMeasure_ne_zero : coneMeasure n ≠ 0 := by
    intro h
    have h1 := coneMeasure_apply MeasurableSet.univ
    rw [h, Set.preimage_univ, Set.univ_inter] at h1
    refine (isOpen_coneFrames.measure_pos volume ⟨fun i => stdB n i, ?_⟩).ne h1
    have : (frameMap n fun i => stdB n i).det = 1 := by
      rw [det_frameMap, ← OrthonormalBasis.coe_toBasis, Basis.det_self]
    change 0 < (frameMap n fun i => stdB n i).det ∧ (frameMap n fun i => stdB n i).det < 2
    rw [this]; norm_num
  have measurableSet_siegelSLR (t u : ℝ) :
      MeasurableSet (siegelSLR t u n) := by
    have h1 : siegelSLR t u n = (fun g => (frameMap n).symm (SLR.toEnd g)) ⁻¹'
        (siegelFrames (EuclideanSpace ℝ (Fin n)) t u 1 n) := by
      ext g
      have hg : (frameMap n fun i => SLR.toEnd g (stdB n i)).det = 1 := by
        rw [← frameMap_symm_apply, ContinuousLinearEquiv.apply_symm_apply, det_toEnd]
      have hli := linearIndependent_of_det (b := fun i => SLR.toEnd g (stdB n i))
        (by rw [hg]; exact one_ne_zero)
      rw [Set.mem_preimage, frameMap_symm_apply]
      exact ⟨fun h => ⟨hli, h, by rw [prod_sqLen hli, hg, one_pow]⟩, fun h => h.2.1⟩
    rw [h1]
    exact ((frameMap n).symm.continuous.comp isClosedEmbedding_toEnd.continuous).measurable
      (volume_siegelFrames_lt_top _ _ _ _).1
  haveI hinv : (coneMeasure n).IsMulLeftInvariant := by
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
  haveI hfin : IsFiniteMeasureOnCompacts (coneMeasure n) := by
    refine ⟨fun K hK => ?_⟩
    rw [coneMeasure_apply hK.measurableSet]
    have hc : IsCompact ((fun p : ℝ × SLR n => (frameMap n).symm (p.1 • SLR.toEnd p.2)) ''
        (Set.Icc 0 2 ×ˢ K)) :=
      (isCompact_Icc.prod hK).image ((frameMap n).symm.continuous.comp
        (continuous_fst.smul (isClosedEmbedding_toEnd.continuous.comp continuous_snd)))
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
  refine ⟨measurableSet_siegelSLR t u, ?_⟩
  have h1 : coneMeasure n (siegelSLR t u n) < ∞ := by
    rw [coneMeasure_apply (measurableSet_siegelSLR t u)]
    refine (measure_mono ?_).trans_lt (volume_siegelFrames_lt_top t u 4 n).2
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
