import QOU.Core.HyperbolicVolume.Det4Perm
import QOU.Transcendental.HyperbolicVolume.Shape.VolIdealTetrahedronEqBlochD
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.TriangleTerm.MeasurableSetIdealTet
import QOU.Transcendental.HyperbolicVolume.Ideal.IVolSymmetry
import QOU.Transcendental.HyperbolicVolume.Ideal.Det4Infty
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.WeightedInt
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.IdealPointOf
import QOU.Transcendental.HyperbolicVolume.Neumann.Statement

/-!
# The signed integral over a placed ideal tetrahedron

Archimedean step: T1 wint_placedTet
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex MeasureTheory Set QOU.Core.VectorAction QOU.Core.StraightPoint MathlibExt.StraightDegree
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.Archimedean.ThurstonVolumeAdditivity QOU.Archimedean.IdealPoincare QOU.Archimedean.HyperbolicMobius
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo _root_.BlochWignerLobachevsky

/-- The vertices of the normalised tetrahedron. -/
noncomputable def normalVertex (t : ℝ) (z : ℂ) : Fin 4 → Option ℂ :=
  ![none, some ((0 : ℂ) + (1 : ℝ) * exp ((t : ℂ) * I)), some ((0 : ℂ) + (1 : ℝ) * exp (((t + 2 * tetAngle₃ z : ℝ) : ℂ) * I)),
    some ((0 : ℂ) + (1 : ℝ) * exp (((t + 2 * tetAngle₃ z + 2 * tetAngle₁ z : ℝ) : ℂ) * I))]

/-- **The signed integral over the ideal tetrahedron with the vertices of a placed tetrahedron** is the integral over the placed tetrahedron. -/
theorem wint_placedTet (κ : (Fin 3 → ℝ) → ℂ) (g : SL2C) (t : ℝ) {z : ℂ} (hz : 0 < z.im) :
    wint κ (lift ∘ fun a => .inr (idealOf (stdVertexOf g t (tetAngle₁ z) (tetAngle₃ z) a))) = ∫ p in placedTet g t z, κ p := by
  obtain ⟨g, rfl⟩ := exists_toSL2C g
  have h1 : 0 < tetAngle₁ z := (arg_mem_Ioo_of_im_pos z hz).1
  have h2 : 0 < tetAngle₂ z := (arg_mem_Ioo_of_im_pos _ (tet_im_pos z hz).1).1
  have h3 : 0 < tetAngle₃ z := (arg_mem_Ioo_of_im_pos _ (tet_im_pos z hz).2).1
  have hs := tetAngles_sum_eq_pi z hz
  have hv : (fun a => idealOf (stdVertexOf (toSL2C g) t (tetAngle₁ z) (tetAngle₃ z) a)) = smulB g ∘ normalVertex t z := by
    have e : ∀ u : Fin 2 → ℂ, (toSL2C g : Matrix (Fin 2) (Fin 2) ℂ).mulVec u = act (toSL2C g) u := fun u => by
      funext i; simp [act, Matrix.mulVec, dotProduct, Fin.sum_univ_two]
    have hk : ∀ w : ℂ, idealOf ![w, 1] = some w := fun w => by
      unfold idealOf; rw [if_neg (show (![w, 1] : Fin 2 → ℂ) 1 ≠ 0 from one_ne_zero)]; exact congrArg some (div_one _)
    have h0 : ∀ w : ℂ, (![w, 1] : Fin 2 → ℂ) ≠ 0 := fun w e => one_ne_zero (congrFun e 1)
    funext a
    unfold stdVertexOf
    rw [e, ← smulB_idealOf]
    · refine congrArg (smulB g) ?_
      fin_cases a
      · exact if_pos rfl
      · simp [normalVertex, hk]
      · simp [normalVertex, hk]
      · simp [normalVertex, hk]
    · split_ifs
      · exact fun e => one_ne_zero (congrFun e 0)
      · exact h0 _
  set b := smulB g ∘ normalVertex t z with hb
  -- the orientation
  have harea : 0 < Real.sin (2 * tetAngle₃ z) + Real.sin (2 * tetAngle₁ z) - Real.sin (2 * tetAngle₃ z + 2 * tetAngle₁ z) := by
    have e : Real.sin (2 * tetAngle₃ z) + Real.sin (2 * tetAngle₁ z) - Real.sin (2 * tetAngle₃ z + 2 * tetAngle₁ z) =
        4 * (Real.sin (tetAngle₃ z) * Real.sin (tetAngle₁ z) * Real.sin (tetAngle₂ z)) := by
      rw [show tetAngle₂ z = Real.pi - (tetAngle₃ z + tetAngle₁ z) by linarith, Real.sin_pi_sub, Real.sin_add, Real.sin_add, Real.sin_two_mul, Real.sin_two_mul,
        Real.cos_two_mul', Real.cos_two_mul']
      linear_combination (-2 * Real.sin (tetAngle₃ z) * Real.cos (tetAngle₃ z)) * Real.sin_sq_add_cos_sq (tetAngle₁ z) +
        (-2 * Real.sin (tetAngle₁ z) * Real.cos (tetAngle₁ z)) * Real.sin_sq_add_cos_sq (tetAngle₃ z)
    rw [e]
    have s1 := Real.sin_pos_of_pos_of_lt_pi h1 (by linarith)
    have s2 := Real.sin_pos_of_pos_of_lt_pi h2 (by linarith)
    have s3 := Real.sin_pos_of_pos_of_lt_pi h3 (by linarith)
    positivity
  set c₁ : ℂ := (0 : ℂ) + (1 : ℝ) * exp ((t : ℂ) * I) with hc₁
  set c₂ : ℂ := (0 : ℂ) + (1 : ℝ) * exp (((t + 2 * tetAngle₃ z : ℝ) : ℂ) * I) with hc₂
  set c₃ : ℂ := (0 : ℂ) + (1 : ℝ) * exp (((t + 2 * tetAngle₃ z + 2 * tetAngle₁ z : ℝ) : ℂ) * I) with hc₃
  have hre : ∀ θ : ℝ, ((0 : ℂ) + (1 : ℝ) * exp ((θ : ℂ) * I)).re = Real.cos θ ∧ ((0 : ℂ) + (1 : ℝ) * exp ((θ : ℂ) * I)).im = Real.sin θ := fun θ => by
    rw [zero_add, ofReal_one, one_mul]; exact ⟨exp_ofReal_mul_I_re θ, exp_ofReal_mul_I_im θ⟩
  have hcr : 0 < (c₂.re - c₁.re) * (c₃.im - c₁.im) - (c₂.im - c₁.im) * (c₃.re - c₁.re) := by
    rw [(hre _).1, (hre _).1, (hre _).1, (hre _).2, (hre _).2, (hre _).2]
    refine lt_of_lt_of_eq harea ?_
    have e1 := Real.sin_sub (t + 2 * tetAngle₃ z) t
    have e2 := Real.sin_sub (t + 2 * tetAngle₃ z + 2 * tetAngle₁ z) (t + 2 * tetAngle₃ z)
    have e3 := Real.sin_sub (t + 2 * tetAngle₃ z + 2 * tetAngle₁ z) t
    rw [show t + 2 * tetAngle₃ z - t = 2 * tetAngle₃ z by ring] at e1
    rw [show t + 2 * tetAngle₃ z + 2 * tetAngle₁ z - (t + 2 * tetAngle₃ z) = 2 * tetAngle₁ z by ring] at e2
    rw [show t + 2 * tetAngle₃ z + 2 * tetAngle₁ z - t = 2 * tetAngle₃ z + 2 * tetAngle₁ z by ring] at e3
    rw [e1, e2, e3]
    ring
  have hcross : 0 < cross (c₂ - c₁) (c₃ - c₁) := by rw [cross_eq]; simpa only [sub_re, sub_im] using hcr
  have hnv : normalVertex t z = ![none, some c₁, some c₂, some c₃] := rfl
  have hdet : 0 < det4 (liftB ∘ b) := by
    choose r hr hlift using fun i => liftB_smulB g (normalVertex t z i)
    have : liftB ∘ b = fun i => r i • hermAct (ent g) (liftB (normalVertex t z i)) := funext hlift
    rw [this, det4_smul, det4_hermAct_SL g (fun i => liftB (normalVertex t z i))]
    refine mul_pos (Finset.prod_pos fun i _ => hr i) ?_
    show 0 < det4 (liftB ∘ normalVertex t z)
    rw [hnv, det4_infty]
    exact hcr
  -- the two sets
  have hn : ∀ θ : ℝ, ‖((0 : ℂ) + (1 : ℝ) * exp ((θ : ℂ) * I)) - 0‖ = 1 := fun θ => by
    rw [sub_zero, zero_add, ofReal_one, one_mul, norm_exp_ofReal_mul_I]
  have hA : idealTet (normalVertex t z) = QOU.HyperbolicVolume.idealTetrahedron 0 1 t (t + 2 * tetAngle₃ z) (t + 2 * tetAngle₃ z + 2 * tetAngle₁ z) :=
    idealTet_infty_eq (hn _) (hn _) (hn _) hcross
  have himg : idealTet b = smulH g '' idealTet (normalVertex t z) := by
    have : (Sum.inr ∘ b : Fin 4 → H3 ⊕ Option ℂ) = smulV g ∘ (Sum.inr ∘ normalVertex t z) := rfl
    rw [← geodSimplex_inr, this, ← image_smulH_geodSimplex, geodSimplex_inr]
  have hps : ∀ y, poincareExt (toSL2C g).1 (coordPt y) = coordPt (smulH g y) := fun y => poincareExt_smulH g y
  have hup : placedTet (toSL2C g) t z ⊆ upperHalfSpace := by
    rintro _ ⟨q, hq, rfl⟩
    obtain ⟨y, rfl⟩ := exists_coordPt (normalTet_subset t z hq)
    rw [hps]
    exact coordPt_mem _
  have hsub : coordPt ⁻¹' placedTet (toSL2C g) t z ⊆ idealTet b := by
    rintro y ⟨q, hq, e⟩
    obtain ⟨y', rfl⟩ := exists_coordPt (normalTet_subset t z hq)
    rw [hps] at e
    rw [himg]
    refine ⟨y', ?_, map_coordPt_vol.1.injective e⟩
    rw [hA]
    obtain ⟨m0, m1, m2, m3⟩ := QOU.Archimedean.mem_idealTetrahedron.1 hq
    have k0 : coordPt y' 0 = y'.z.re := rfl
    have k1 : coordPt y' 1 = y'.z.im := rfl
    have k2 : coordPt y' 2 = y'.t := rfl
    have ce : ∀ θ, circlePoint 1 θ = (Real.cos θ, Real.sin θ) := fun θ => by unfold circlePoint; rw [one_mul, one_mul]
    unfold QOU.Core.SignedAreaVerticalPlane.verticalHalfSpaceThrough at m1 m2 m3
    simp only [mem_setOf_eq, ce, QOU.Core.SignedAreaVerticalPlane.sarea, k0, k1] at m1 m2 m3
    rw [(hre _).1, (hre _).1, (hre _).1, (hre _).2, (hre _).2, (hre _).2] at hcr
    refine ⟨⟨?_, ?_, ?_⟩, ?_⟩
    · rw [cross_eq]
      simp only [sub_re, sub_im, (hre _).1, (hre _).2]
      exact (pos_of_mul_pos_right (by linarith [m3]) hcr.le).le
    · rw [cross_eq]
      simp only [sub_re, sub_im, (hre _).1, (hre _).2]
      refine (pos_of_mul_pos_right (lt_of_lt_of_eq m1 ?_) hcr.le).le
      ring
    · rw [cross_eq]
      simp only [sub_re, sub_im, (hre _).1, (hre _).2]
      refine (pos_of_mul_pos_right (lt_of_lt_of_eq m2 ?_) hcr.le).le
      ring
    · have m0' : Real.sqrt (1 ^ 2 - y'.z.re ^ 2 - y'.z.im ^ 2) < y'.t := m0
      have := (Real.sqrt_lt' (coordPt_mem y')).1 m0'
      rw [sub_zero, ← normSq_eq_norm_sq, normSq_apply]
      have k3 : y'.t ^ 2 = coordPt y' 2 ^ 2 := rfl
      nlinarith
  have hvol : H3.vol (idealTet b) = hypVolume (placedTet (toSL2C g) t z) := by
    rw [himg, vol_image_smulH, hA, vol_idealTetrahedron one_pos (by linarith) (by linarith) (by linarith), hypVolume_placedTet _ _ hz]
    congr 1
    unfold BlochWigner_lob Lob
    rw [show t + 2 * tetAngle₃ z - t = 2 * tetAngle₃ z by ring, show t + 2 * tetAngle₃ z + 2 * tetAngle₁ z - (t + 2 * tetAngle₃ z) = 2 * tetAngle₁ z by ring,
      show t + 2 * Real.pi - (t + 2 * tetAngle₃ z + 2 * tetAngle₁ z) = 2 * tetAngle₂ z by linarith]
    ring
  have hm : MeasurableSet (placedTet (toSL2C g) t z) := measurableSet_placedTet _ _ _
  have hvol' : H3.vol (coordPt ⁻¹' placedTet (toSL2C g) t z) = hypVolume (placedTet (toSL2C g) t z) := by
    rw [← map_coordPt_vol.1.map_apply, map_coordPt_vol.2, Measure.restrict_apply hm, inter_eq_left.2 hup]
  have hfin : H3.vol (idealTet b) ≠ ⊤ := by rw [hvol, hypVolume_placedTet _ _ hz]; exact ENNReal.ofReal_ne_top
  have hae : (coordPt ⁻¹' placedTet (toSL2C g) t z : Set H3) =ᵐ[H3.vol] idealTet b :=
    ae_eq_of_subset_of_measure_ge hsub (by rw [hvol, hvol']) (map_coordPt_vol.1.measurable hm).nullMeasurableSet hfin
  -- the integral
  have hdeg : ∀ y, (MathlibExt.OrderedConeCocycle.deg Hyperbolic.volForm (liftB ∘ b) (liftH y) : ℂ) * relDensity κ y = (idealTet b).indicator (relDensity κ) y := fun y => by
    have hc : liftH y ∈ MathlibExt.OrderedConeCocycle.cone (K := ℝ) (liftB ∘ b) ↔ y ∈ idealTet b := by
      constructor
      · rintro ⟨r, hr, c, hc, e⟩
        refine ⟨fun i => r⁻¹ * c i, fun i => mul_nonneg (inv_nonneg.2 hr.le) (hc i), ?_⟩
        rw [show liftH y = r⁻¹ • r • liftH y by rw [smul_smul, inv_mul_cancel₀ hr.ne', one_smul]]
        refine (congrArg _ e).trans ?_
        rw [Finset.smul_sum]
        exact Finset.sum_congr rfl fun i _ => smul_smul _ _ _
      · rintro ⟨c, hc, e⟩
        exact ⟨1, one_pos, c, hc, (one_smul ℝ _).trans e⟩
    by_cases hy : y ∈ idealTet b
    · rw [indicator_of_mem hy, MathlibExt.OrderedConeCocycle.deg_of_mem (hc.2 hy),
        show SignType.sign (Hyperbolic.volForm (liftB ∘ b)) = 1 from sign_pos hdet]
      simp
    · rw [indicator_of_notMem hy, MathlibExt.OrderedConeCocycle.deg_of_notMem fun e => hy (hc.1 e), Int.cast_zero, zero_mul]
  have hl : (lift ∘ fun a => (.inr (idealOf (stdVertexOf (toSL2C g) t (tetAngle₁ z) (tetAngle₃ z) a)) : H3 ⊕ Option ℂ)) = liftB ∘ b := by
    rw [← hv]; rfl
  rw [hl]
  unfold wint
  simp only [hdeg]
  rw [integral_indicator (TruncatedTetrahedron.measurableSet_idealTet _), ← setIntegral_congr_set hae, ← integral_indicator (map_coordPt_vol.1.measurable hm)]
  refine Eq.trans ?_ ((vol_integral_straightPt.2.1 ((placedTet (toSL2C g) t z).indicator κ)).2.trans ?_)
  · refine integral_congr_ae (Filter.Eventually.of_forall fun y => ?_)
    show (coordPt ⁻¹' placedTet (toSL2C g) t z).indicator (relDensity κ) y = (placedTet (toSL2C g) t z).indicator κ (coordPt y) * _
    by_cases hy : coordPt y ∈ placedTet (toSL2C g) t z
    · rw [indicator_of_mem hy, indicator_of_mem (show y ∈ coordPt ⁻¹' placedTet (toSL2C g) t z from hy)]; rfl
    · rw [indicator_of_notMem hy, indicator_of_notMem (show y ∉ coordPt ⁻¹' placedTet (toSL2C g) t z from hy), zero_mul]
  · rw [setIntegral_indicator hm, inter_eq_right.2 hup]

end QOU.HyperbolicVolume.Neumann
