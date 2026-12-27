import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.Cone
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.LabelSystem
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityComp

/-!
# The integral over a straight simplex as a signed integral

Archimedean step: T3 integral_straightPt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Filter Topology
open QOU.Core.CornerSimplex QOU.Core.StraightPoint QOU.HyperbolicVolume MathlibExt.OrderedConeCocycle MathlibExt.StraightDegree
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicVolume

variable {u : (Fin 3 → ℝ) → SL2C}

/-- **The integral of the pulled back density** over a straight simplex is minus the integral of the density with the sign of the simplex. -/
theorem integral_straightPt {v : Fin 4 → Fin 3 → ℝ} (hr : ∀ q ∈ corner ℝ 3, 0 < rad v q) {β : (Fin 3 → ℝ) → SL2C} {U : Set (Fin 3 → ℝ)}
    (h : IsSheet u U β) (hU : ∀ q ∈ corner ℝ 3, straightPt v q ∈ U) {κ : (Fin 3 → ℝ) → ℂ} (hκ : ∀ q ∈ corner ℝ 3, κ (straightPt v q) = density β (straightPt v q)) :
    ∫ q in corner ℝ 3, density (fun q => β (straightPt v q)) q =
      -∫ p in upperHalfSpace, (deg Hyperbolic.volForm (hermVec ∘ v) (hermVec p) : ℂ) * κ p := by
  obtain ⟨hc, hi⟩ := straightPt_cone hr
  choose! L hL hdet using fun q (hq : q ∈ corner ℝ 3) => det_straightPt (hr q hq)
  have hmc : MeasurableSet (corner ℝ 3) := (isCompact_corner 3).isClosed.measurableSet
  have hP : ∀ q ∈ corner ℝ 3, 0 < straightPt v q 2 := fun q hq => Real.sqrt_pos.2 (hr q hq)
  have h1 : ∀ q ∈ corner ℝ 3, density (fun q => β (straightPt v q)) q = (L q).det * κ (straightPt v q) := fun q hq => by
    have hb : ∀ i j, DifferentiableAt ℝ (fun p => β p i j) (straightPt v q) := fun i j =>
      ((h.smooth i j).contDiffAt (h.isOpen.mem_nhds (hU q hq))).differentiableAt (by norm_num)
    rw [hκ q hq]
    exact density_of_comp 1 (hL q hq) hb (fun i j => (hb i j).comp q (hL q hq).differentiableAt) (Eventually.of_forall fun q => (one_mul _).symm)
  rw [setIntegral_congr_fun hmc h1]
  by_cases hD : det4 (hermVec ∘ v) = 0
  · have e : deg Hyperbolic.volForm (hermVec ∘ v) = 0 := deg_of_apply_eq_zero hD
    have h2 : ∀ q ∈ corner ℝ 3, ((L q).det : ℂ) * κ (straightPt v q) = 0 := fun q hq => by
      have := hdet q hq
      rw [hD, neg_zero] at this
      rw [(mul_eq_zero.1 this).resolve_right (mul_ne_zero two_ne_zero (hP q hq).ne'), Complex.ofReal_zero, zero_mul]
    rw [setIntegral_congr_fun hmc h2, e]; simp
  set s : ℝ := ((SignType.sign (det4 (hermVec ∘ v)) : SignType) : ℝ) with hs
  have h2 : ∀ q ∈ corner ℝ 3, ((L q).det : ℂ) * κ (straightPt v q) = -(s : ℂ) * (|(L q).det| • κ (straightPt v q)) := fun q hq => by
    have h3 : (L q).det = -s * |(L q).det| := by
      have a := hdet q hq
      have b : 0 < 2 * straightPt v q 2 := mul_pos two_pos (hP q hq)
      rcases lt_or_gt_of_ne hD with hn | hp
      · have : 0 < (L q).det := by by_contra hh; have := mul_nonneg (neg_nonneg.2 (not_lt.1 hh)) b.le; linarith
        rw [hs, sign_neg hn, abs_of_pos this]; simp
      · have : (L q).det < 0 := by by_contra hh; have := mul_nonneg (not_lt.1 hh) b.le; linarith
        rw [hs, sign_pos hp, abs_of_neg this]; simp
    rw [Complex.real_smul, ← mul_assoc, ← Complex.ofReal_neg, ← Complex.ofReal_mul, ← h3]
  have hm : MeasurableSet (straightPt v '' corner ℝ 3) :=
    ((isCompact_corner 3).image_of_continuousOn fun q hq => (hL q hq).continuousAt.continuousWithinAt).isClosed.measurableSet
  have h4 : ∀ p ∈ upperHalfSpace, (deg Hyperbolic.volForm (hermVec ∘ v) (hermVec p) : ℂ) * κ p = (straightPt v '' corner ℝ 3).indicator (fun p => (s : ℂ) * κ p) p := fun p hp => by
    by_cases hmem : p ∈ straightPt v '' corner ℝ 3
    · rw [Set.indicator_of_mem hmem, deg_of_mem ((hc p hp).2 hmem), hs]
      show (((SignType.sign (det4 (hermVec ∘ v)) : SignType) : ℤ) : ℂ) * _ = _
      rcases SignType.sign (det4 (hermVec ∘ v)) with _ | _ | _ <;> simp
    · rw [Set.indicator_of_notMem hmem, deg_of_notMem fun hh => hmem ((hc p hp).1 hh), Int.cast_zero, zero_mul]
  have hUm : MeasurableSet upperHalfSpace := (isOpen_lt continuous_const (continuous_apply 2)).measurableSet
  rw [setIntegral_congr_fun hmc h2, integral_const_mul, ← integral_image_eq_integral_abs_det_fderiv_smul volume hmc (fun q hq => (hL q hq).hasFDerivWithinAt) (hi hD),
    setIntegral_congr_fun hUm h4, setIntegral_indicator hm, Set.inter_eq_self_of_subset_right (by rintro _ ⟨q, hq, rfl⟩; exact hP q hq), integral_const_mul, neg_mul]

end QOU.HyperbolicVolume.Neumann
