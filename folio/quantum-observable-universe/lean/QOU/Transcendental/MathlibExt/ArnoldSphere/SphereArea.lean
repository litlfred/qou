import QOU.Transcendental.MathlibExt.ArnoldSphere.SphereChart

/-!
# The area of `S³` in stereographic coordinates

`∫_{S³} f dσ = ∫_{ℝ³} f(sph x) 8 (1 + |x|²)⁻³ dx` (`lintegral_area`).

The map `(r, x) ↦ r sph x` has the determinant `8 r³ (1 + |x|²)⁻³` (`det_cone`), and it is a
bijection from `(0, 1) × ℝ³` to the open unit ball without the radius through the pole.

Archimedean step: T2 change of variables for the stereographic chart
-/

open MeasureTheory Filter Topology Set
open scoped NNReal ENNReal RealInnerProductSpace Pointwise
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

/-- The last three coordinates. -/
noncomputable def tl : (Fin 4 → ℝ) →L[ℝ] E3 :=
  ContinuousLinearMap.pi fun j => ContinuousLinearMap.proj j.succ

/-- Polar coordinates on `ℝ⁴` with the sphere in stereographic coordinates. -/
noncomputable def cone (y : Fin 4 → ℝ) : Fin 4 → ℝ := WithLp.ofLp (y 0 • sph (tl y))

/-- Coordinates on Euclidean `ℝ⁴`. -/
noncomputable def ofL : Eu4 →L[ℝ] Fin 4 → ℝ :=
  (PiLp.continuousLinearEquiv 2 ℝ fun _ : Fin 4 => ℝ : Eu4 ≃L[ℝ] Fin 4 → ℝ)

/-- The derivative of `cone`. -/
noncomputable def Dcone (y : Fin 4 → ℝ) : (Fin 4 → ℝ) →L[ℝ] Fin 4 → ℝ :=
  ofL.comp
    (y 0 • (fderiv ℝ sph (tl y)).comp tl +
      (ContinuousLinearMap.proj 0 : (Fin 4 → ℝ) →L[ℝ] ℝ).smulRight (sph (tl y)))

lemma hasFDerivAt_cone (y : Fin 4 → ℝ) : HasFDerivAt cone (Dcone y) y := by
  have h1 : HasFDerivAt sph (fderiv ℝ sph (tl y)) (tl y) :=
    ((contDiff_sph (k := 1)).differentiable le_rfl _).hasFDerivAt
  have h2 : HasFDerivAt (fun y => sph (tl y)) ((fderiv ℝ sph (tl y)).comp tl) y :=
    h1.comp y (tl.hasFDerivAt (x := y))
  have h3 : HasFDerivAt (fun y : Fin 4 → ℝ => y 0) (ContinuousLinearMap.proj 0) y :=
    (ContinuousLinearMap.proj 0 : (Fin 4 → ℝ) →L[ℝ] ℝ).hasFDerivAt
  have h4 : HasFDerivAt (fun y : Fin 4 → ℝ => y 0 • sph (tl y)) (y 0 • (fderiv ℝ sph (tl y)).comp tl +
      (ContinuousLinearMap.proj 0 : (Fin 4 → ℝ) →L[ℝ] ℝ).smulRight (sph (tl y))) y := h3.smul h2
  exact (ofL.hasFDerivAt (x := y 0 • sph (tl y))).comp y h4

lemma Dcone_apply (y v : Fin 4 → ℝ) (i : Fin 4) :
    Dcone y v i = y 0 * Dsph (tl y) (tl v) i + v 0 * sph (tl y) i := by
  rw [← fderiv_sph]; rfl

lemma det_eq_vol4 (L : (Fin 4 → ℝ) →ₗ[ℝ] Fin 4 → ℝ) (a b c d : Eu4)
    (ha : ∀ i, L (Pi.single 0 1) i = a i) (hb : ∀ i, L (Pi.single 1 1) i = b i)
    (hc : ∀ i, L (Pi.single 2 1) i = c i) (hd : ∀ i, L (Pi.single 3 1) i = d i) :
    LinearMap.det L = vol4 a b c d := by
  have he : ∀ j : Fin 4, (fun j' => if j' = j then (1 : ℝ) else 0) = Pi.single j 1 := fun j => by
    ext k; simp [Pi.single_apply]
  rw [← LinearMap.det_toMatrix', vol4_eq, ← Matrix.det_transpose, Matrix.det_succ_row_zero]
  simp only [Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.submatrix_apply,
    Matrix.transpose_apply, LinearMap.toMatrix'_apply, he]
  simp [Fin.succAbove, ha, hb, hc, hd]
  ring

lemma det_cone (y : Fin 4 → ℝ) : (Dcone y).det = 8 * y 0 ^ 3 * h1 (tl y) ^ 3 := by
  have t0 : tl (Pi.single 0 1) = 0 := by ext j; fin_cases j <;> simp [tl]
  have t1 : tl (Pi.single 1 1) = e 0 := by ext j; fin_cases j <;> simp [tl, e]
  have t2 : tl (Pi.single 2 1) = e 1 := by ext j; fin_cases j <;> simp [tl, e]
  have t3 : tl (Pi.single 3 1) = e 2 := by ext j; fin_cases j <;> simp [tl, e]
  have hz : ∀ (x : E3) (i : Fin 4), Dsph x 0 i = 0 := fun x i => by
    rw [← fderiv_sph, map_zero]; rfl
  have key := vol4_sph (tl y) (e 0) (e 1) (e 2)
  have hdet := det_eq_vol4 (Dcone y).toLinearMap (sph (tl y)) (y 0 • Dsph (tl y) (e 0))
    (y 0 • Dsph (tl y) (e 1)) (y 0 • Dsph (tl y) (e 2))
    (fun i => by
      change Dcone y (Pi.single 0 1) i = _
      rw [Dcone_apply, t0, hz]; simp)
    (fun i => by
      change Dcone y (Pi.single 1 1) i = _
      rw [Dcone_apply, t1]; simp)
    (fun i => by
      change Dcone y (Pi.single 2 1) i = _
      rw [Dcone_apply, t2]; simp)
    (fun i => by
      change Dcone y (Pi.single 3 1) i = _
      rw [Dcone_apply, t3]; simp)
  have hu : (e 0 : E3) ⬝ᵥ crossProduct (e 1) (e 2) = 1 := by
    simp [dotProduct, cross_apply, e, Pi.single_apply]
  rw [hu] at key
  rw [ContinuousLinearMap.det, hdet]
  rw [vol4_eq] at key ⊢
  simp only [PiLp.smul_apply, smul_eq_mul]
  linear_combination (y 0 ^ 3) * key

lemma cone_eq (y : Fin 4 → ℝ) : WithLp.toLp 2 (cone y) = y 0 • sph (tl y) := rfl

lemma ext_tl {y z : Fin 4 → ℝ} (h0 : y 0 = z 0) (h : tl y = tl z) : y = z := by
  funext i
  refine Fin.cases h0 (fun j => ?_) i
  exact congrFun h j

/-- The part of the cone over `s` in the coordinates of `cone`. -/
def coneSet (s : Set (Sph 4)) : Set (Fin 4 → ℝ) := {y | y 0 ∈ Ioo (0 : ℝ) 1 ∧ sphS (tl y) ∈ s}

lemma continuous_sphS : Continuous sphS :=
  Continuous.subtype_mk (contDiff_sph (k := 0)).continuous _

lemma measurableSet_coneSet {s : Set (Sph 4)} (hs : MeasurableSet s) :
    MeasurableSet (coneSet s) :=
  (measurableSet_Ioo.preimage (measurable_pi_apply 0)).inter
    (hs.preimage (continuous_sphS.comp tl.continuous).measurable)

lemma injOn_cone (s : Set (Sph 4)) : InjOn cone (coneSet s) := by
  intro y hy z hz h
  have h' : y 0 • sph (tl y) = z 0 • sph (tl z) := by rw [← cone_eq, ← cone_eq, h]
  have hn : y 0 = z 0 := by
    have := congrArg norm h'
    rwa [norm_smul, norm_smul, norm_sph, norm_sph, mul_one, mul_one, Real.norm_eq_abs,
      Real.norm_eq_abs, abs_of_pos hy.1.1, abs_of_pos hz.1.1] at this
  refine ext_tl hn ?_
  rw [hn] at h'
  have h2 := smul_right_injective Eu4 hz.1.1.ne' h'
  rw [← ster_sph (tl y), ← ster_sph (tl z), h2]

lemma volume_cone (s : Set (Sph 4)) :
    volume (Ioo (0 : ℝ) 1 • ((↑) '' s : Set Eu4)) = volume (cone '' coneSet s) := by
  have hmp := PiLp.volume_preserving_toLp (Fin 4)
  rw [← hmp.measure_preimage_emb 
    (EuclideanSpace.measurableEquiv (Fin 4)).symm.measurableEmbedding]
  refine le_antisymm ?_ (measure_mono ?_)
  · have hnull : volume {f : Fin 4 → ℝ | f 0 = 0} = 0 := by
      rw [volume_pi]; exact Measure.pi_hyperplane _ 0 0
    refine (measure_mono (t := cone '' coneSet s ∪ {f : Fin 4 → ℝ | f 0 = 0}) ?_).trans
      ((measure_union_le _ _).trans (by rw [hnull, add_zero]))
    rintro z ⟨r, hr, _, ⟨p, hp, rfl⟩, hz⟩
    have hz' : z = WithLp.ofLp (r • (p : Eu4)) := congrArg WithLp.ofLp hz.symm
    by_cases hN : p = pole
    · right
      rw [mem_setOf_eq, hz', hN]
      simp [pole, ee]
    · left
      refine ⟨Fin.cons r (ster (p : Eu4)), ⟨by simpa using hr, ?_⟩, ?_⟩
      · have : tl (Fin.cons r (ster (p : Eu4))) = ster (p : Eu4) := by ext j; simp [tl]
        rw [this, show sphS (ster (p : Eu4)) = p from Subtype.ext (sph_ster hN)]; exact hp
      · have : tl (Fin.cons r (ster (p : Eu4))) = ster (p : Eu4) := by ext j; simp [tl]
        rw [hz', cone, this, sph_ster hN]; simp
  · rintro _ ⟨y, hy, rfl⟩
    exact ⟨y 0, hy.1, sph (tl y), ⟨sphS (tl y), hy.2, rfl⟩, rfl⟩

lemma lintegral_cube : ∫⁻ r in Ioo (0 : ℝ) 1, ENNReal.ofReal (r ^ 3) = ENNReal.ofReal (1 / 4) := by
  rw [← ofReal_integral_eq_lintegral_ofReal]
  · rw [← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le zero_le_one, integral_pow]
    norm_num
  · exact ((continuous_pow 3).integrableOn_Icc (a := (0 : ℝ)) (b := 1)).mono_set Ioo_subset_Icc_self
  · filter_upwards [ae_restrict_mem measurableSet_Ioo] with r hr
    exact pow_nonneg hr.1.le 3

/-- **The area of `S³` in stereographic coordinates.** -/
theorem area_apply {s : Set (Sph 4)} (hs : MeasurableSet s) :
    area 4 s = ∫⁻ x in sphS ⁻¹' s, ENNReal.ofReal (8 * h1 x ^ 3) := by
  have hT : MeasurableSet (sphS ⁻¹' s) := hs.preimage continuous_sphS.measurable
  have hmp := volume_preserving_piFinSuccAbove (fun _ : Fin 4 => ℝ) 0
  have hm1 : Measurable fun r : ℝ => ENNReal.ofReal (r ^ 3) := by fun_prop
  have hm2 : Measurable fun x : E3 => ENNReal.ofReal (8 * h1 x ^ 3) :=
    (continuous_const.mul (continuous_h1.pow 3)).measurable.ennreal_ofReal
  have hm3 : Measurable fun q : ℝ × E3 =>
      ENNReal.ofReal (q.1 ^ 3) * ENNReal.ofReal (8 * h1 q.2 ^ 3) :=
    (hm1.comp measurable_fst).mul (hm2.comp measurable_snd)
  rw [Measure.toSphere_apply' _ hs, volume_cone, finrank_euclideanSpace_fin,
    ← lintegral_abs_det_fderiv_eq_addHaar_image volume (measurableSet_coneSet hs)
      (fun y _ => (hasFDerivAt_cone y).hasFDerivWithinAt) (injOn_cone s)]
  have e1 : ∫⁻ y in coneSet s, ENNReal.ofReal |(Dcone y).det| =
      ∫⁻ y in (MeasurableEquiv.piFinSuccAbove (fun _ : Fin 4 => ℝ) 0) ⁻¹'
        (Ioo (0 : ℝ) 1 ×ˢ (sphS ⁻¹' s)),
        (fun q : ℝ × E3 => ENNReal.ofReal (q.1 ^ 3) * ENNReal.ofReal (8 * h1 q.2 ^ 3))
          (MeasurableEquiv.piFinSuccAbove (fun _ : Fin 4 => ℝ) 0 y) := by
    refine setLIntegral_congr_fun (measurableSet_coneSet hs) fun y hy => ?_
    have hp := h1_pos (tl y)
    have h0 := hy.1.1
    change _ = ENNReal.ofReal (y 0 ^ 3) * ENNReal.ofReal (8 * h1 (tl y) ^ 3)
    rw [det_cone, abs_of_nonneg (by positivity), ← ENNReal.ofReal_mul (by positivity)]
    congr 1; ring
  rw [e1, hmp.setLIntegral_comp_preimage (measurableSet_Ioo.prod hT) hm3, Measure.volume_eq_prod,
    ← Measure.prod_restrict, lintegral_prod_mul hm1.aemeasurable hm2.aemeasurable, lintegral_cube,
    ← mul_assoc]
  have : ((4 : ℕ) : ℝ≥0∞) * ENNReal.ofReal (1 / 4) = 1 := by
    rw [← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul (by norm_num)]; norm_num
  rw [this, one_mul]

lemma area_eq_map : area 4 =
    Measure.map sphS (volume.withDensity fun x => ENNReal.ofReal (8 * h1 x ^ 3)) := by
  ext s hs
  rw [Measure.map_apply continuous_sphS.measurable hs,
    withDensity_apply _ (hs.preimage continuous_sphS.measurable), area_apply hs]

/-- `∫_{S³} f dσ = ∫_{ℝ³} f(sph x) 8 (1 + |x|²)⁻³ dx`. -/
theorem lintegral_area {f : Sph 4 → ℝ≥0∞} (hf : Measurable f) :
    ∫⁻ p, f p ∂area 4 = ∫⁻ x, ENNReal.ofReal (8 * h1 x ^ 3) * f (sphS x) := by
  have hm2 : Measurable fun x : E3 => ENNReal.ofReal (8 * h1 x ^ 3) :=
    (continuous_const.mul (continuous_h1.pow 3)).measurable.ennreal_ofReal
  have hf2 : Measurable fun x => f (sphS x) := hf.comp continuous_sphS.measurable
  rw [area_eq_map, lintegral_map hf continuous_sphS.measurable,
    lintegral_withDensity_eq_lintegral_mul _ hm2 hf2]
  rfl

end MathlibExt.ArnoldSphere
