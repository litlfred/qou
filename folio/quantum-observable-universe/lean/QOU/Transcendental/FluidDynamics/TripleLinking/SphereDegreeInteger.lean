import Mathlib.Analysis.Distribution.AEEqOfIntegralContDiff
import Mathlib.MeasureTheory.Constructions.HaarToSphere
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls
import QOU.Transcendental.FluidDynamics.TripleLinking.AreaCount
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereAverage

/-!
# The degree of a map of the 3-torus into the 3-sphere is an integer

`exists_int_sphDeg`. The map `(r, x) ↦ r f(x)` into the unit ball of `ℝ⁴` has the Jacobian determinant `r³ f^*(vol)`. By the area formula its
signed number of preimages is an integer almost everywhere; by `integral_comp_mul` it is equal to the degree almost everywhere.

-- Ref: [dgkmsv2009] §2; J. Milnor, *Topology from the differentiable viewpoint*, §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion ContDiff

namespace QOU.TripleLinking

/-- The coordinates of a quaternion, as a linear isometry. -/
noncomputable def coL : ℍ[ℝ] ≃ₗᵢ[ℝ] E4 := Quaternion.linearIsometryEquivTuple

lemma qF_coL (q : ℍ[ℝ]) : qF (coL q) = q := rfl

lemma coL_qF (x : E4) : coL (qF x) = x := by
  ext i; fin_cases i <;> rfl

/-- The last three coordinates. -/
noncomputable def tailL : E4 →L[ℝ] E3 := ContinuousLinearMap.pi fun i => EuclideanSpace.proj i.succ

/-- The cone over a map into the 3-sphere. -/
noncomputable def coneM (f : E3 → ℍ[ℝ]) (q : E4) : E4 := q 0 • coL (f (tailL q))

/-- The derivative of the cone. -/
noncomputable def coneD (f : E3 → ℍ[ℝ]) (q : E4) : E4 →L[ℝ] E4 :=
  q 0 • (coL.toContinuousLinearEquiv : ℍ[ℝ] →L[ℝ] E4).comp ((fderiv ℝ f (tailL q)).comp tailL) + (EuclideanSpace.proj 0 : E4 →L[ℝ] ℝ).smulRight (coL (f (tailL q)))

lemma hasFDerivAt_coneM {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 1 f) (q : E4) : HasFDerivAt (coneM f) (coneD f q) q := by
  have h1 : HasFDerivAt (fun q : E4 => coL (f (tailL q))) ((coL.toContinuousLinearEquiv : ℍ[ℝ] →L[ℝ] E4).comp ((fderiv ℝ f (tailL q)).comp tailL)) q :=
    (coL.toContinuousLinearEquiv : ℍ[ℝ] →L[ℝ] E4).hasFDerivAt.comp q ((hf.differentiable le_rfl (tailL q)).hasFDerivAt.comp q tailL.hasFDerivAt)
  exact (EuclideanSpace.proj 0 : E4 →L[ℝ] ℝ).hasFDerivAt.smul h1

/-- The determinant of an endomorphism of `ℝ⁴` in terms of the images of the basis vectors. -/
lemma det_eq_det4 (A : E4 →L[ℝ] E4) : A.det = det4 (A (EuclideanSpace.single 0 1)) (A (EuclideanSpace.single 1 1)) (A (EuclideanSpace.single 2 1))
    (A (EuclideanSpace.single 3 1)) := by
  let b := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
  let M := LinearMap.toMatrix b b (A : E4 →ₗ[ℝ] E4)
  have h3 : ∀ i : Fin 4, _ := fun i => (M.submatrix i.succAbove Fin.succ).det_fin_three
  rw [ContinuousLinearMap.det, ← LinearMap.det_toMatrix b, M.det_succ_column_zero]
  simp only [h3]
  simp [M, b, Fin.sum_univ_succ, LinearMap.toMatrix_apply, det4, Fin.succAbove, Fin.succ]
  ring

lemma det_coneD {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 1 f) (h1 : ∀ x, ‖f x‖ = 1) (q : E4) : (coneD f q).det = q 0 ^ 3 * volPull f (tailL q) := by
  have t : ∀ v : E4, coneD f q v = q 0 • coL (fderiv ℝ f (tailL q) (tailL v)) + v 0 • coL (f (tailL q)) := fun v => rfl
  have t0 : tailL (EuclideanSpace.single 0 1) = 0 := by ext i; fin_cases i <;> simp [tailL]
  have ts : ∀ i : Fin 3, tailL (EuclideanSpace.single i.succ 1) = Pi.single i 1 := fun i => by
    ext j; fin_cases i <;> fin_cases j <;> simp [tailL]
  have e0 : coneD f q (EuclideanSpace.single 0 1) = coL (f (tailL q)) := by rw [t, t0, map_zero, map_zero]; simp
  have es : ∀ i : Fin 3, coneD f q (EuclideanSpace.single i.succ 1) = q 0 • coL (f (tailL q) * logL f i (tailL q)) := fun i => by
    rw [t, ts, logL, ← mul_assoc, mul_star_self_of_norm (h1 _), one_mul]
    have z : (EuclideanSpace.single i.succ 1 : E4) 0 = 0 := by fin_cases i <;> simp
    rw [z, zero_smul, add_zero]; rfl
  have n := normSq_coord (f (tailL q))
  rw [h1] at n
  have im := fun i => isIm_logL hf h1 i (tailL q)
  have := vol3_eq_detF (f := f (tailL q)) (by linarith) (im 0) (im 1) (im 2)
  rw [det_eq_det4, e0]
  rw [show (EuclideanSpace.single 1 1 : E4) = EuclideanSpace.single (0 : Fin 3).succ 1 from rfl,
    show (EuclideanSpace.single 2 1 : E4) = EuclideanSpace.single (1 : Fin 3).succ 1 from rfl,
    show (EuclideanSpace.single 3 1 : E4) = EuclideanSpace.single (2 : Fin 3).succ 1 from rfl, es, es, es, volPull, ← this]
  have c0 : ∀ z : ℍ[ℝ], coL z 0 = z.re := fun _ => rfl
  have c1 : ∀ z : ℍ[ℝ], coL z 1 = z.imI := fun _ => rfl
  have c2 : ∀ z : ℍ[ℝ], coL z 2 = z.imJ := fun _ => rfl
  have c3 : ∀ z : ℍ[ℝ], coL z 3 = z.imK := fun _ => rfl
  simp only [det4, PiLp.smul_apply, smul_eq_mul, c0, c1, c2, c3]
  ring

/-- Left multiplication by a unit quaternion preserves the volume. -/
lemma integral_mul_left_unit {u : ℍ[ℝ]} (hu : ‖u‖ = 1) (K : E4 → ℝ) : ∫ y : E4, K (coL (u * qF y)) = ∫ y, K y := by
  let L : E4 →ₗᵢ[ℝ] E4 := ⟨coL.toLinearEquiv.toLinearMap ∘ₗ (LinearMap.mulLeft ℝ u) ∘ₗ (qF : E4 →ₗ[ℝ] ℍ[ℝ]), fun y => by
    show ‖coL (u * qF y)‖ = ‖y‖
    rw [LinearIsometryEquiv.norm_map, norm_mul, hu, one_mul, norm_qF]⟩
  let L' := L.toLinearIsometryEquiv rfl
  exact L'.measurePreserving.integral_comp L'.toHomeomorph.measurableEmbedding K

/-- Integration over a product of an interval and the cube. -/
lemma setIntegral_split (F : E4 → ℝ) (hF : IntegrableOn F {q : E4 | q 0 ∈ Ioo (0 : ℝ) 1 ∧ tailL q ∈ Icc (0 : E3) 1}) :
    ∫ q in {q : E4 | q 0 ∈ Ioo (0 : ℝ) 1 ∧ tailL q ∈ Icc (0 : E3) 1}, F q =
      ∫ r in Ioo (0 : ℝ) 1, ∫ x in Icc (0 : E3) 1, F (WithLp.toLp 2 (Fin.cons r x)) := by
  let e : ℝ × E3 ≃ᵐ E4 := (MeasurableEquiv.piFinSuccAbove (fun _ : Fin 4 => ℝ) 0).symm.trans (EuclideanSpace.measurableEquiv (Fin 4)).symm
  have he : MeasurePreserving e := ((volume_preserving_piFinSuccAbove (fun _ : Fin 4 => ℝ) 0).symm _).trans ((EuclideanSpace.volume_preserving_measurableEquiv (Fin 4)).symm _)
  have e1 : ∀ p : ℝ × E3, e p = WithLp.toLp 2 (Fin.cons p.1 p.2) := fun p => by
    show WithLp.toLp 2 (Fin.insertNth (α := fun _ => ℝ) 0 p.1 p.2) = _
    rw [Fin.insertNth_zero']
  have hs : e ⁻¹' {q : E4 | q 0 ∈ Ioo (0 : ℝ) 1 ∧ tailL q ∈ Icc (0 : E3) 1} = Ioo (0 : ℝ) 1 ×ˢ Icc (0 : E3) 1 := by
    ext p; rw [mem_preimage, e1]; rfl
  rw [← he.setIntegral_preimage_emb e.measurableEmbedding, hs, Measure.volume_eq_prod, setIntegral_prod]
  · simp only [e1]
  · rw [← hs, ← Measure.volume_eq_prod]
    exact (he.integrableOn_comp_preimage e.measurableEmbedding).2 hF

/-- The domain of the cone is contained in a compact set. -/
lemma isCompact_cube4 : ∃ C : Set E4, IsCompact C ∧ {q : E4 | q 0 ∈ Ioo (0 : ℝ) 1 ∧ tailL q ∈ Icc (0 : E3) 1} ⊆ C := by
  refine ⟨(EuclideanSpace.equiv (Fin 4) ℝ).toHomeomorph ⁻¹' Icc 0 1, (Homeomorph.isCompact_preimage _).2 isCompact_Icc, fun q hq => ⟨fun i => ?_, fun i => ?_⟩⟩
  · refine Fin.cases hq.1.1.le (fun j => hq.2.1 j) i
  · refine Fin.cases hq.1.2.le (fun j => hq.2.2 j) i

lemma continuous_coneM {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 1 f) : Continuous (coneM f) :=
  continuous_iff_continuousAt.2 fun q => (hasFDerivAt_coneM hf q).continuousAt

lemma continuous_det_coneD {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 1 f) (h1 : ∀ x, ‖f x‖ = 1) : Continuous fun q => (coneD f q).det := by
  simp only [det_coneD hf h1]
  exact ((EuclideanSpace.proj 0 : E4 →L[ℝ] ℝ).continuous.pow 3).mul ((continuous_volPull hf).comp tailL.continuous)

/-- The volume of the unit ball of `ℝ⁴`. -/
lemma volume_ball4 : volume.real (Metric.ball (0 : E4) 1) = π ^ 2 / 2 := by
  rw [Measure.real, InnerProductSpace.volume_ball_of_dim_even (k := 2) (by simp), ENNReal.ofReal_one, one_pow, one_mul,
    ENNReal.toReal_ofReal (by positivity)]
  norm_num

/-- **The cone over `f` covers the unit ball `deg f` times**, in the weak sense. -/
theorem integral_coneM {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 2 f) (p : IsPer f) (h1 : ∀ x, ‖f x‖ = 1) {K : E4 → ℝ} (hK : ContDiff ℝ 1 K)
    (hs : tsupport K ⊆ Metric.ball 0 1) :
    ∫ q in {q : E4 | q 0 ∈ Ioo (0 : ℝ) 1 ∧ tailL q ∈ Icc (0 : E3) 1}, (coneD f q).det * K (coneM f q) = sphDeg f * ∫ y, K y := by
  have f1 : ContDiff ℝ 1 f := hf.of_le (by norm_num)
  have cv := continuous_volPull f1
  have cf := f1.continuous
  let N : ℝ → ℝ := fun r => ∫ x in Icc (0 : E3) 1, K (coL (r • f x)) * volPull f x
  have hKc : ContDiff ℝ 1 fun q : ℍ[ℝ] => K (coL q) := hK.comp coL.contDiff
  have hN : ∀ y : E4, ∫ x in Icc (0 : E3) 1, K (coL (f x * qF y)) * volPull f x = N ‖y‖ := fun y => by
    rw [integral_comp_mul hf p h1 hKc, norm_qF]
  have hz0 : ∀ y : E4, 1 ≤ ‖y‖ → K y = 0 := fun y hy => image_eq_zero_of_notMem_tsupport fun h => by
    have := mem_ball_zero_iff.1 (hs h); linarith
  have hN0 : ∀ r : ℝ, 1 ≤ r → N r = 0 := fun r hr => by
    have : ∀ x, K (coL (r • f x)) = 0 := fun x => hz0 _ (by
      rw [LinearIsometryEquiv.norm_map, norm_smul, h1, mul_one]; exact hr.trans (le_abs_self r))
    simp only [N, this, zero_mul, integral_zero]
  have a1 : ∫ y : E4, N ‖y‖ = (2 * π ^ 2 * sphDeg f) * ∫ y, K y := by
    simp only [← hN]
    rw [integral_integral_swap]
    · simp only [integral_mul_const, integral_mul_left_unit (h1 _)]
      rw [integral_const_mul, sphDeg]
      field_simp
    · have cc : Continuous fun z : E4 × E3 => K (coL (f z.2 * qF z.1)) * volPull f z.2 :=
        (hK.continuous.comp (coL.continuous.comp ((cf.comp continuous_snd).mul (qF.continuous.comp continuous_fst)))).mul (cv.comp continuous_snd)
      refine IntegrableOn.integrable_of_forall_notMem_eq_zero (s := Metric.closedBall (0 : E4) 1 ×ˢ univ) ?_ fun z hz => ?_
      · rw [IntegrableOn, ← Measure.prod_restrict, Measure.restrict_univ, Measure.prod_restrict, ← Measure.volume_eq_prod]
        exact cc.continuousOn.integrableOn_compact ((isCompact_closedBall _ _).prod isCompact_Icc)
      · show K (coL (f z.2 * qF z.1)) * volPull f z.2 = 0
        rw [hz0, zero_mul]
        rw [LinearIsometryEquiv.norm_map, norm_mul, h1, one_mul, norm_qF]
        by_contra h
        exact hz ⟨mem_closedBall_zero_iff.2 (not_le.1 h).le, mem_univ _⟩
  have a2 : ∫ y : E4, N ‖y‖ = 2 * π ^ 2 * ∫ r in Ioo (0 : ℝ) 1, r ^ 3 * N r := by
    rw [integral_fun_norm_addHaar volume N, volume_ball4, show Module.finrank ℝ E4 = 4 by simp]
    rw [setIntegral_eq_of_subset_of_forall_diff_eq_zero (s := Ioo (0 : ℝ) 1) measurableSet_Ioi (fun r hr => hr.1) fun r hr => by
      have : 1 ≤ r := not_lt.1 fun h => hr.2 ⟨hr.1, h⟩
      rw [hN0 r this, smul_zero]]
    simp only [smul_eq_mul, nsmul_eq_mul]
    push_cast; ring
  have a3 : ∫ q in {q : E4 | q 0 ∈ Ioo (0 : ℝ) 1 ∧ tailL q ∈ Icc (0 : E3) 1}, (coneD f q).det * K (coneM f q) = ∫ r in Ioo (0 : ℝ) 1, r ^ 3 * N r := by
    rw [setIntegral_split]
    · congr 1; ext r
      rw [← integral_const_mul]
      congr 1; ext x
      rw [det_coneD f1 h1]
      show r ^ 3 * volPull f x * K (r • coL (f x)) = r ^ 3 * (K (coL (r • f x)) * volPull f x)
      rw [map_smul]; ring
    · obtain ⟨C, hC, hS⟩ := isCompact_cube4
      exact (((continuous_det_coneD f1 h1).mul (hK.continuous.comp (continuous_coneM f1))).continuousOn.integrableOn_compact hC).mono_set hS
  rw [a3]
  have := a1.symm.trans a2
  have hp : (2 * π ^ 2 : ℝ) ≠ 0 := by positivity
  exact mul_left_cancel₀ hp (by rw [← this]; ring)

/-- The degree of a `C²` map of the 3-torus into the 3-sphere is an integer. -/
lemma exists_int_sphDeg_two {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 2 f) (p : IsPer f) (h1 : ∀ x, ‖f x‖ = 1) : ∃ n : ℤ, sphDeg f = n := by
  have f1 : ContDiff ℝ 1 f := hf.of_le (by norm_num)
  let S : Set E4 := {q : E4 | q 0 ∈ Ioo (0 : ℝ) 1 ∧ tailL q ∈ Icc (0 : E3) 1}
  have cd := continuous_det_coneD f1 h1
  have mS : MeasurableSet S := ((EuclideanSpace.proj 0 : E4 →L[ℝ] ℝ).continuous.measurable measurableSet_Ioo).inter
    (tailL.continuous.measurable measurableSet_Icc)
  obtain ⟨C, hC, hS⟩ := isCompact_cube4
  let P : Set E4 := S ∩ {q | 0 < (coneD f q).det}
  let M : Set E4 := S ∩ {q | (coneD f q).det < 0}
  have mP : MeasurableSet P := mS.inter (measurableSet_lt measurable_const cd.measurable)
  have mM : MeasurableSet M := mS.inter (measurableSet_lt cd.measurable measurable_const)
  have ii : ∀ {T : Set E4}, T ⊆ S → ∀ {F : E4 → ℝ}, Continuous F → IntegrableOn F T := fun hT F hF =>
    (hF.continuousOn.integrableOn_compact hC).mono_set (hT.trans hS)
  obtain ⟨A, iA, hA⟩ := exists_multiplicity (μ := volume) mP (fun q _ => (hasFDerivAt_coneM f1 q).hasFDerivWithinAt) (fun q hq => (ne_of_gt hq.2))
    (ii inter_subset_left cd.abs)
  obtain ⟨B, iB, hB⟩ := exists_multiplicity (μ := volume) mM (fun q _ => (hasFDerivAt_coneM f1 q).hasFDerivWithinAt) (fun q hq => (ne_of_lt hq.2))
    (ii inter_subset_left cd.abs)
  have key : ∀ᵐ y : E4, y ∈ Metric.ball (0 : E4) 1 → (A y : ℝ) - B y - sphDeg f = 0 := by
    refine Metric.isOpen_ball.ae_eq_zero_of_integral_contDiff_smul_eq_zero ?_ fun K hK hc hs => ?_
    · exact ((iA.sub iB).locallyIntegrable.sub (locallyIntegrable_const _)).locallyIntegrableOn _
    · have hK1 : ContDiff ℝ 1 K := hK.of_le (by exact_mod_cast le_top)
      have h := integral_coneM hf p h1 hK1 hs
      have cK := hK.continuous.comp (continuous_coneM f1)
      have cF : Continuous fun q => (coneD f q).det * K (coneM f q) := cd.mul cK
      have iK : ∀ {G : E4 → ℝ}, Integrable G → Integrable fun y => G y * K y := fun hG => by
        obtain ⟨c, hc'⟩ := hc.exists_bound_of_continuous hK.continuous
        have := hG.bdd_mul hK.continuous.aestronglyMeasurable ⟨c, hc'⟩
        exact this.congr (Eventually.of_forall fun y => mul_comm _ _)
      have e1 : ∫ q in P, (coneD f q).det * K (coneM f q) = ∫ y, (A y : ℝ) * K y := by
        rw [← hA K hK.continuous.measurable]
        exact setIntegral_congr_fun mP fun q hq => by
          show _ = |(coneD f q).det| * _
          rw [abs_of_pos hq.2]
      have e2 : ∫ q in M, (coneD f q).det * K (coneM f q) = -∫ y, (B y : ℝ) * K y := by
        rw [← hB K hK.continuous.measurable, ← integral_neg]
        exact setIntegral_congr_fun mM fun q hq => by
          show _ = -(|(coneD f q).det| * _)
          rw [abs_of_neg hq.2]; ring
      have e3 : ∫ q in S, (coneD f q).det * K (coneM f q) = (∫ q in P, (coneD f q).det * K (coneM f q)) + ∫ q in M, (coneD f q).det * K (coneM f q) := by
        have dj : Disjoint P M := disjoint_left.2 fun q hp hm => lt_asymm (show 0 < (coneD f q).det from hp.2) hm.2
        rw [← setIntegral_union dj mM (ii inter_subset_left cF) (ii inter_subset_left cF)]
        refine setIntegral_eq_of_subset_of_forall_diff_eq_zero mS (union_subset inter_subset_left inter_subset_left) fun q hq => ?_
        rcases lt_trichotomy (coneD f q).det 0 with hn | hn | hn
        · exact absurd (Or.inr ⟨hq.1, hn⟩) hq.2
        · rw [hn, zero_mul]
        · exact absurd (Or.inl ⟨hq.1, hn⟩) hq.2
      rw [show ∫ q in S, (coneD f q).det * K (coneM f q) = _ from h, e1, e2] at e3
      have e4 : ∫ y, K y • ((A y : ℝ) - B y - sphDeg f) = ((∫ y, (A y : ℝ) * K y) - ∫ y, (B y : ℝ) * K y) - sphDeg f * ∫ y, K y := by
        have iAB : Integrable fun y => (A y : ℝ) * K y - (B y : ℝ) * K y := (iK iA).sub (iK iB)
        rw [← integral_const_mul, ← integral_sub (iK iA) (iK iB), ← integral_sub iAB ((hK.continuous.integrable_of_hasCompactSupport hc).const_mul _)]
        congr 1; ext y; simp only [smul_eq_mul]; ring
      rw [e4, e3]; ring
  obtain ⟨y, hy, hy'⟩ : ∃ y : E4, y ∈ Metric.ball (0 : E4) 1 ∧ (A y : ℝ) - B y - sphDeg f = 0 := by
    by_contra hn
    push_neg at hn
    have : volume (Metric.ball (0 : E4) 1) = 0 := measure_mono_null (fun y hy => by
      simpa using ⟨mem_ball_zero_iff.1 hy, hn y hy⟩) (ae_iff.1 key)
    exact (Metric.measure_ball_pos volume (0 : E4) one_pos).ne' this
  exact ⟨(A y : ℤ) - B y, by push_cast; linarith⟩

/-- **The degree of a `C¹` map of the 3-torus into the 3-sphere is an integer.** -/
theorem exists_int_sphDeg {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 1 f) (p : IsPer f) (h1 : ∀ x, ‖f x‖ = 1) : ∃ n : ℤ, sphDeg f = n := by
  obtain ⟨G, G2, Gp, G1, Gu, -⟩ := exists_approx hf.continuous p h1
  obtain ⟨n, hn⟩ := (Gu 1 one_pos).exists
  rw [← sphDeg_near ((G2 n).of_le (by norm_num)) hf (Gp n) p (G1 n) h1 hn]
  exact exists_int_sphDeg_two (G2 n) (Gp n) (G1 n)

end QOU.TripleLinking
