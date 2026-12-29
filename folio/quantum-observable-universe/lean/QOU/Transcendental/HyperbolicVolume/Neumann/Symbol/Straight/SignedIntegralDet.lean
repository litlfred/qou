import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.Cone
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.LabelSystem

/-!
# The signed integral of a function over a straight simplex

Archimedean step: T3 integral_det_straightPt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Filter Topology
open QOU.Core.CornerSimplex QOU.Core.StraightPoint QOU.HyperbolicVolume MathlibExt.OrderedConeCocycle MathlibExt.StraightDegree
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicVolume

/-- **The integral of a function against the oriented volume** of a straight simplex is minus the integral with the sign of the simplex. The first
vertex may be ideal. -/
theorem integral_det_straightPt {v : Fin 4 → Fin 3 → ℝ} (hr : ∀ q ∈ corner ℝ 3 \ {0}, 0 < rad v q) (κ : (Fin 3 → ℝ) → ℂ) :
    (IntegrableOn (fun q => ((fderiv ℝ (straightPt v) q).det : ℂ) * κ (straightPt v q)) (corner ℝ 3) →
      IntegrableOn (fun p => (deg Hyperbolic.volForm (hermVec ∘ v) (hermVec p) : ℂ) * κ p) upperHalfSpace) ∧
    ∫ q in corner ℝ 3, ((fderiv ℝ (straightPt v) q).det : ℂ) * κ (straightPt v q) =
      -∫ p in upperHalfSpace, (deg Hyperbolic.volForm (hermVec ∘ v) (hermVec p) : ℂ) * κ p := by
  obtain ⟨hc', hi'⟩ := straightPt_cone v
  choose! L hL hdet using fun q (hq : q ∈ corner ℝ 3 \ {0}) => det_straightPt (hr q hq)
  have hmc : MeasurableSet (corner ℝ 3 \ {0}) := (isCompact_corner 3).isClosed.measurableSet.diff (measurableSet_singleton 0)
  have hae : corner ℝ 3 =ᵐ[volume] (corner ℝ 3 \ {0} : Set (Fin 3 → ℝ)) := (diff_null_ae_eq_self (measure_singleton _)).symm
  have hP : ∀ q ∈ corner ℝ 3 \ {0}, 0 < straightPt v q 2 := fun q hq => Real.sqrt_pos.2 (hr q hq)
  have hUm : MeasurableSet upperHalfSpace := (isOpen_lt continuous_const (continuous_apply 2)).measurableSet
  have h1 : ∀ q ∈ corner ℝ 3 \ {0}, ((fderiv ℝ (straightPt v) q).det : ℂ) * κ (straightPt v q) = (L q).det * κ (straightPt v q) := fun q hq => by
    rw [(hL q hq).fderiv]
  rw [setIntegral_congr_set hae, integrableOn_congr_set_ae hae, setIntegral_congr_fun hmc h1, integrableOn_congr_fun h1 hmc]
  by_cases hD : det4 (hermVec ∘ v) = 0
  · have e : deg Hyperbolic.volForm (hermVec ∘ v) = 0 := deg_of_apply_eq_zero hD
    have h2 : ∀ q ∈ corner ℝ 3 \ {0}, ((L q).det : ℂ) * κ (straightPt v q) = 0 := fun q hq => by
      have := hdet q hq
      rw [hD, neg_zero] at this
      rw [(mul_eq_zero.1 this).resolve_right (mul_ne_zero two_ne_zero (hP q hq).ne'), Complex.ofReal_zero, zero_mul]
    rw [setIntegral_congr_fun hmc h2, e]; simp
  set s : ℝ := ((SignType.sign (det4 (hermVec ∘ v)) : SignType) : ℝ) with hs
  have h2 : ∀ q ∈ corner ℝ 3 \ {0}, ((L q).det : ℂ) * κ (straightPt v q) = -(s : ℂ) * (|(L q).det| • κ (straightPt v q)) := fun q hq => by
    have h3 : (L q).det = -s * |(L q).det| := by
      have a := hdet q hq
      have b : 0 < 2 * straightPt v q 2 := mul_pos two_pos (hP q hq)
      rcases lt_or_gt_of_ne hD with hn | hp
      · have : 0 < (L q).det := by by_contra hh; have := mul_nonneg (neg_nonneg.2 (not_lt.1 hh)) b.le; linarith
        rw [hs, sign_neg hn, abs_of_pos this]; simp
      · have : (L q).det < 0 := by by_contra hh; have := mul_nonneg (not_lt.1 hh) b.le; linarith
        rw [hs, sign_pos hp, abs_of_neg this]; simp
    rw [Complex.real_smul, ← mul_assoc, ← Complex.ofReal_neg, ← Complex.ofReal_mul, ← h3]
  have hs0 : (s : ℂ) ≠ 0 := by
    rcases lt_or_gt_of_ne hD with hn | hp
    · rw [hs, sign_neg hn]; simp
    · rw [hs, sign_pos hp]; simp
  have hd : ∀ q ∈ corner ℝ 3 \ {0}, HasFDerivWithinAt (straightPt v) (L q) (corner ℝ 3 \ {0}) q := fun q hq => (hL q hq).hasFDerivWithinAt
  have hi : Set.InjOn (straightPt v) (corner ℝ 3 \ {0}) := (hi' hD).mono Set.diff_subset
  have hc : ∀ p : Fin 3 → ℝ, 0 < p 2 → p ≠ straightPt v 0 → (hermVec p ∈ cone (K := ℝ) (hermVec ∘ v) ↔ p ∈ straightPt v '' (corner ℝ 3 \ {0})) := fun p hp hp0 => by
    rw [hc' p hp]
    refine ⟨fun ⟨q, hq, e⟩ => ?_, fun ⟨q, hq, e⟩ => ⟨q, hq.1, e⟩⟩
    exact ⟨q, ⟨hq, fun h0 => hp0 (by rw [← e, show q = 0 from h0])⟩, e⟩
  have hm : MeasurableSet (straightPt v '' (corner ℝ 3 \ {0})) := measurable_image_of_fderivWithin hmc hd hi
  have h4 : ∀ p ∈ upperHalfSpace \ {straightPt v 0}, (deg Hyperbolic.volForm (hermVec ∘ v) (hermVec p) : ℂ) * κ p = (straightPt v '' (corner ℝ 3 \ {0})).indicator (fun p => (s : ℂ) * κ p) p := fun p hp => by
    by_cases hmem : p ∈ straightPt v '' (corner ℝ 3 \ {0})
    · rw [Set.indicator_of_mem hmem, deg_of_mem ((hc p hp.1 hp.2).2 hmem), hs]
      show (((SignType.sign (det4 (hermVec ∘ v)) : SignType) : ℤ) : ℂ) * _ = _
      rcases SignType.sign (det4 (hermVec ∘ v)) with _ | _ | _ <;> simp
    · rw [Set.indicator_of_notMem hmem, deg_of_notMem fun hh => hmem ((hc p hp.1 hp.2).1 hh), Int.cast_zero, zero_mul]
  have hsub : straightPt v '' (corner ℝ 3 \ {0}) ⊆ upperHalfSpace \ {straightPt v 0} := by
    rintro _ ⟨q, hq, rfl⟩
    exact ⟨hP q hq, fun e => hq.2 (hi' hD hq.1 ⟨fun _ => le_rfl, by simp⟩ e)⟩
  have hUe : upperHalfSpace =ᵐ[volume] (upperHalfSpace \ {straightPt v 0} : Set (Fin 3 → ℝ)) := (diff_null_ae_eq_self (measure_singleton _)).symm
  have hUm' : MeasurableSet (upperHalfSpace \ {straightPt v 0} : Set (Fin 3 → ℝ)) := hUm.diff (measurableSet_singleton _)
  rw [setIntegral_congr_set hUe, integrableOn_congr_set_ae hUe]
  constructor
  · intro h
    rw [integrableOn_congr_fun h2 hmc] at h
    have h5 : IntegrableOn (fun q => |(L q).det| • κ (straightPt v q)) (corner ℝ 3 \ {0}) :=
      (integrable_const_mul_iff (neg_ne_zero.2 hs0).isUnit _).1 h
    have h6 := ((integrableOn_image_iff_integrableOn_abs_det_fderiv_smul volume hmc hd hi κ).2 h5).const_mul (s : ℂ)
    rw [integrableOn_congr_fun h4 hUm', IntegrableOn, integrable_indicator_iff hm, IntegrableOn, Measure.restrict_restrict hm, Set.inter_eq_self_of_subset_left hsub]
    exact h6
  · rw [setIntegral_congr_fun hmc h2, integral_const_mul, ← integral_image_eq_integral_abs_det_fderiv_smul volume hmc hd hi,
      setIntegral_congr_fun hUm' h4, setIntegral_indicator hm, Set.inter_eq_self_of_subset_right hsub, integral_const_mul, neg_mul]

end QOU.HyperbolicVolume.Neumann
