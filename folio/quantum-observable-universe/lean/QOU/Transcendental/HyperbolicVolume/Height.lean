import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.RingTheory.Complex
import QOU.Transcendental.HyperbolicVolume.FanDisk

set_option autoImplicit false

open MeasureTheory Set
open scoped Real

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- `∫_c^∞ t⁻³ dt = 1/(2c²)` for `c > 0`. -/
theorem lintegral_Ici_inv_pow_three {c : ℝ} (hc : 0 < c) :
    ∫⁻ t in Ici c, ENNReal.ofReal ((t ^ 3)⁻¹) = ENNReal.ofReal (1 / (2 * c ^ 2)) := by
  have hrw : ∀ t ∈ Ioi c, (t ^ 3)⁻¹ = t ^ (-3 : ℝ) := by
    intro t ht
    have ht0 : 0 < t := hc.trans ht
    rw [Real.rpow_neg ht0.le, show (3:ℝ) = ((3:ℕ):ℝ) by norm_num, Real.rpow_natCast]
  rw [← setLIntegral_congr Ioi_ae_eq_Ici,
    setLIntegral_congr_fun measurableSet_Ioi (fun t ht => by rw [hrw t ht]),
    ← ofReal_integral_eq_lintegral_ofReal (integrableOn_Ioi_rpow_of_lt (by norm_num) hc),
    integral_Ioi_rpow_of_lt (by norm_num) hc]
  · congr 1
    rw [show (-3:ℝ) + 1 = -2 by norm_num, Real.rpow_neg hc.le,
      show (2:ℝ) = ((2:ℕ):ℝ) by norm_num, Real.rpow_natCast]
    field_simp
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
    exact Real.rpow_nonneg (hc.trans ht).le _

/-- The part of hyperbolic space above the hemisphere of centre `o`, radius `R`, over `S`. -/
def above (o : ℂ) (R : ℝ) (S : Set ℂ) : Set H3 :=
  {p | p.z ∈ S ∧ R ^ 2 ≤ ‖p.z - o‖ ^ 2 + p.t ^ 2}

/-- The density left after integrating out the height: `1/(2(R² − |w − o|²))`. -/
noncomputable def heightDensity (o : ℂ) (R : ℝ) (w : ℂ) : ENNReal :=
  ENNReal.ofReal (1 / (2 * (R ^ 2 - ‖w - o‖ ^ 2)))

/-- **Integrating out the height.** Over a measurable shadow `S` inside the open disc, the
hyperbolic volume above the hemisphere is `∫_S 1/(2(R² − |w − o|²))`. -/
theorem vol_above {o : ℂ} {R : ℝ} {S : Set ℂ} (hS : MeasurableSet S)
    (hSR : S ⊆ Metric.ball o R) :
    H3.vol (above o R S) = ∫⁻ w in S, heightDensity o R w := by
  set E : Set (ℂ × ℝ) := {x | 0 < x.2 ∧ x.1 ∈ S ∧ R ^ 2 ≤ ‖x.1 - o‖ ^ 2 + x.2 ^ 2}
  have hE : H3.coords '' above o R S = E := by
    ext x
    constructor
    · rintro ⟨q, hq, rfl⟩; exact ⟨q.pos, hq.1, hq.2⟩
    · rintro ⟨h1, h2, h3⟩; exact ⟨⟨x.1, x.2, h1⟩, ⟨h2, h3⟩, rfl⟩
  have hEm : MeasurableSet E := by
    refine (measurableSet_lt measurable_const measurable_snd).inter
      ((measurable_fst hS).inter (measurableSet_le (f := fun _ : ℂ × ℝ => R ^ 2)
        (g := fun x : ℂ × ℝ => ‖x.1 - o‖ ^ 2 + x.2 ^ 2) measurable_const
        ((by fun_prop : Continuous fun x : ℂ × ℝ => ‖x.1 - o‖ ^ 2 + x.2 ^ 2).measurable)))
  rw [H3.vol, H3.measurableEmbedding_coords.comap_apply, hE, H3.coordVol, withDensity_apply _ hEm,
    ← lintegral_indicator hEm]
  have hdens : Measurable fun x : ℂ × ℝ => ENNReal.ofReal ((x.2 ^ 3)⁻¹) := by fun_prop
  rw [lintegral_prod _ (hdens.indicator hEm).aemeasurable, ← lintegral_indicator hS]
  congr 1; funext w
  by_cases hw : w ∈ S
  · rw [indicator_of_mem hw]
    have hd : ‖w - o‖ < R := by
      have := hSR hw; rwa [Metric.mem_ball, Complex.dist_eq] at this
    have hpos : 0 < R ^ 2 - ‖w - o‖ ^ 2 := by nlinarith [norm_nonneg (w - o)]
    set c := √(R ^ 2 - ‖w - o‖ ^ 2)
    have hc : 0 < c := Real.sqrt_pos.mpr hpos
    have e : ∀ t : ℝ, E.indicator (fun x => ENNReal.ofReal ((x.2 ^ 3)⁻¹)) (w, t)
        = (Ici c).indicator (fun t => ENNReal.ofReal ((t ^ 3)⁻¹)) t := by
      intro t
      have : (w, t) ∈ E ↔ t ∈ Ici c := by
        simp only [E, mem_setOf_eq, mem_Ici, c]
        constructor
        · rintro ⟨h1, -, h3⟩
          exact Real.sqrt_le_iff.mpr ⟨h1.le, by linarith⟩
        · intro h
          have ht : 0 < t := hc.trans_le h
          refine ⟨ht, hw, ?_⟩
          nlinarith [Real.sq_sqrt hpos.le, pow_le_pow_left₀ hc.le h 2]
      by_cases ht : (w, t) ∈ E
      · rw [indicator_of_mem ht, indicator_of_mem (this.1 ht)]
      · rw [indicator_of_notMem ht, indicator_of_notMem fun h => ht (this.2 h)]
    simp only [e]
    rw [lintegral_indicator measurableSet_Ici, lintegral_Ici_inv_pow_three hc, heightDensity,
      Real.sq_sqrt hpos.le]
  · rw [indicator_of_notMem hw]
    have e : ∀ t : ℝ, E.indicator (fun x => ENNReal.ofReal ((x.2 ^ 3)⁻¹)) (w, t) = 0 :=
      fun t => indicator_of_notMem (fun h => hw h.2.1) _
    simp only [e, lintegral_zero]

/-- **Change of variables under a complex similarity** `u ↦ o + c u`: the Jacobian is `|c|²`. -/
theorem lintegral_image_affine (o c : ℂ) (hc : c ≠ 0) {S : Set ℂ} (hS : MeasurableSet S)
    (g : ℂ → ENNReal) :
    ∫⁻ w in (fun u => o + c * u) '' S, g w
      = ∫⁻ u in S, ENNReal.ofReal (Complex.normSq c) * g (o + c * u) := by
  have hf' : ∀ x ∈ S, HasFDerivWithinAt (fun u : ℂ => o + c * u)
      (ContinuousLinearMap.mul ℝ ℂ c) S x := by
    intro x _
    have : HasFDerivAt (fun u : ℂ => c * u) (ContinuousLinearMap.mul ℝ ℂ c) x :=
      (ContinuousLinearMap.mul ℝ ℂ c).hasFDerivAt
    exact (this.const_add o).hasFDerivWithinAt
  have hinj : InjOn (fun u : ℂ => o + c * u) S := by
    intro x _ y _ h
    simpa [hc] using h
  rw [lintegral_image_eq_lintegral_abs_det_fderiv_mul volume hS hf' hinj]
  congr 1; funext u
  congr 2
  have : LinearMap.det (ContinuousLinearMap.mul ℝ ℂ c : ℂ →ₗ[ℝ] ℂ) = Complex.normSq c := by
    rw [← Algebra.norm_complex_apply, Algebra.norm_apply]; rfl
  rw [ContinuousLinearMap.det, this, abs_of_nonneg (Complex.normSq_nonneg c)]

/-- The height density is carried to `1/(2(1 − |u|²))` by `u ↦ o + c u`, with its Jacobian. -/
theorem normSq_mul_heightDensity (o c u : ℂ) (hc : c ≠ 0) :
    ENNReal.ofReal (Complex.normSq c) * heightDensity o ‖c‖ (o + c * u) = shadowDensity u := by
  rw [heightDensity, shadowDensity, ← ENNReal.ofReal_mul (Complex.normSq_nonneg c)]
  congr 1
  have hn : ‖o + c * u - o‖ = ‖c‖ * ‖u‖ := by rw [add_sub_cancel_left, norm_mul]
  rw [hn, Complex.normSq_eq_norm_sq]
  have hc' : 0 < ‖c‖ := norm_pos_iff.mpr hc
  by_cases h : 1 - ‖u‖ ^ 2 = 0
  · have : ‖c‖ ^ 2 - (‖c‖ * ‖u‖) ^ 2 = 0 := by rw [mul_pow]; nlinarith
    rw [h, this]; simp
  · have : ‖c‖ ^ 2 - (‖c‖ * ‖u‖) ^ 2 = ‖c‖ ^ 2 * (1 - ‖u‖ ^ 2) := by ring
    rw [this]; field_simp

theorem measurableSet_above (o : ℂ) (R : ℝ) {S : Set ℂ} (hS : MeasurableSet S) :
    MeasurableSet (above o R S) := by
  have e : above o R S = H3.coords ⁻¹' {x : ℂ × ℝ | x.1 ∈ S ∧ R ^ 2 ≤ ‖x.1 - o‖ ^ 2 + x.2 ^ 2} := rfl
  rw [e]
  refine H3.isOpenEmbedding_coords.continuous.measurable ((measurable_fst hS).inter ?_)
  exact measurableSet_le (f := fun _ : ℂ × ℝ => R ^ 2)
    (g := fun x : ℂ × ℝ => ‖x.1 - o‖ ^ 2 + x.2 ^ 2) measurable_const
    ((by fun_prop : Continuous fun x : ℂ × ℝ => ‖x.1 - o‖ ^ 2 + x.2 ^ 2).measurable)

/-- The region above a set of the boundary circle is null. -/
theorem vol_above_sphere (o : ℂ) (R : ℝ) {S : Set ℂ} (hS : S ⊆ Metric.sphere o R) :
    H3.vol (above o R S) = 0 := by
  apply measure_mono_null (t := H3.coords ⁻¹' (Metric.sphere o R ×ˢ univ))
  · intro p hp; exact ⟨hS hp.1, trivial⟩
  rw [H3.vol, H3.measurableEmbedding_coords.comap_apply]
  apply measure_mono_null (image_preimage_subset _ _)
  rw [H3.coordVol]
  apply withDensity_absolutelyContinuous
  rw [Measure.prod_prod, Measure.addHaar_sphere, zero_mul]

/-- `vol_above` for shadows in the closed disc. -/
theorem vol_above' {o : ℂ} {R : ℝ} {S : Set ℂ} (hS : MeasurableSet S)
    (hSR : S ⊆ Metric.closedBall o R) :
    H3.vol (above o R S) = ∫⁻ w in S, heightDensity o R w := by
  have hsplit : above o R S = above o R (S ∩ Metric.ball o R) ∪ above o R (S ∩ Metric.sphere o R) := by
    ext p; simp only [above, mem_union, mem_setOf_eq, mem_inter_iff]
    constructor
    · rintro ⟨h1, h2⟩
      have := hSR h1
      rw [Metric.mem_closedBall] at this
      rcases this.lt_or_eq with h | h
      · exact Or.inl ⟨⟨h1, h⟩, h2⟩
      · exact Or.inr ⟨⟨h1, h⟩, h2⟩
    · rintro (⟨⟨h1, _⟩, h2⟩ | ⟨⟨h1, _⟩, h2⟩) <;> exact ⟨h1, h2⟩
  have hnull : H3.vol (above o R (S ∩ Metric.sphere o R)) = 0 :=
    vol_above_sphere o R inter_subset_right
  have hle : H3.vol (above o R S) = H3.vol (above o R (S ∩ Metric.ball o R)) := by
    apply le_antisymm
    · rw [hsplit]; exact (measure_union_le _ _).trans (by rw [hnull, add_zero])
    · exact measure_mono (fun p hp => ⟨hp.1.1, hp.2⟩)
  rw [hle, vol_above (hS.inter Metric.isOpen_ball.measurableSet) inter_subset_right]
  apply setLIntegral_congr
  have : (S ∩ Metric.ball o R : Set ℂ) =ᵐ[volume] (S ∩ Metric.ball o R ∪ S ∩ Metric.sphere o R : Set ℂ) :=
    (union_ae_eq_left_of_ae_eq_empty (ae_eq_empty.mpr (measure_mono_null inter_subset_right
      (Measure.addHaar_sphere volume o R)))).symm
  refine this.trans (Filter.EventuallyEq.of_eq ?_)
  ext w
  constructor
  · rintro (⟨h, _⟩ | ⟨h, _⟩) <;> exact h
  · intro h
    have := hSR h
    rw [Metric.mem_closedBall] at this
    rcases this.lt_or_eq with h' | h'
    · exact Or.inl ⟨h, h'⟩
    · exact Or.inr ⟨h, h'⟩

theorem fanTri_subset_closedBall {θ : ℝ} (h0 : 0 < θ) (hθ : θ < π / 2) :
    fanTri θ ⊆ Metric.closedBall 0 1 := by
  intro w ⟨h1, h2⟩
  have hc : 0 < Real.cos θ := Real.cos_pos_of_mem_Ioo ⟨by linarith, hθ⟩
  have ht : Real.tan θ = Real.sin θ / Real.cos θ := Real.tan_eq_sin_div_cos θ
  have hre : 0 ≤ w.re := by
    have := (abs_nonneg w.im).trans h1
    have htp : 0 < Real.tan θ := Real.tan_pos_of_pos_of_lt_pi_div_two h0 hθ
    exact nonneg_of_mul_nonneg_left this htp
  rw [Metric.mem_closedBall, dist_zero_right]
  have him : w.im ^ 2 * Real.cos θ ^ 2 ≤ w.re ^ 2 * Real.sin θ ^ 2 := by
    have h1' : |w.im| * Real.cos θ ≤ w.re * Real.sin θ := by
      rw [ht] at h1; rwa [mul_div_assoc', le_div_iff₀ hc] at h1
    have := mul_self_le_mul_self (mul_nonneg (abs_nonneg _) hc.le) h1'
    nlinarith [sq_abs w.im]
  have hsq : ‖w‖ ^ 2 ≤ 1 := by
    rw [Complex.sq_norm, Complex.normSq_apply]
    have hs := Real.sin_sq_add_cos_sq θ
    have : w.re ^ 2 ≤ Real.cos θ ^ 2 := pow_le_pow_left₀ hre h2 2
    have hc2 : 0 < Real.cos θ ^ 2 := by positivity
    have key : (w.re * w.re + w.im * w.im) * Real.cos θ ^ 2 ≤ 1 * Real.cos θ ^ 2 := by nlinarith
    exact le_of_mul_le_mul_right key hc2
  nlinarith [norm_nonneg w]

/-- **The fan volume.** Above the image of the fan triangle under `u ↦ o + c u` (apex at the
centre `o` of the hemisphere of radius `|c|`, base vertices `o + c e^{±iθ}` on its boundary
circle), the hyperbolic volume is `Л(θ) = Cl₂(2θ)/2`. -/
theorem vol_above_fan (o c : ℂ) (hc : c ≠ 0) {θ : ℝ} (h0 : 0 < θ) (hθ : θ < π / 2) :
    H3.vol (above o ‖c‖ ((fun u => o + c * u) '' fanTri θ))
      = ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (2 * θ) / 2) := by
  let h : ℂ ≃ₜ ℂ := (Homeomorph.mulLeft₀ c hc).trans (Homeomorph.addLeft o)
  have hfun : (h : ℂ → ℂ) = fun u => o + c * u := rfl
  have hmeas : MeasurableSet ((fun u => o + c * u) '' fanTri θ) := by
    rw [← hfun]; exact h.measurableEmbedding.measurableSet_image.mpr (measurableSet_fanTri θ)
  have hsub : (fun u => o + c * u) '' fanTri θ ⊆ Metric.closedBall o ‖c‖ := by
    rintro _ ⟨u, hu, rfl⟩
    have := fanTri_subset_closedBall h0 hθ hu
    rw [Metric.mem_closedBall, dist_zero_right] at this
    rw [Metric.mem_closedBall, dist_eq_norm, add_sub_cancel_left, norm_mul]
    exact mul_le_of_le_one_right (norm_nonneg c) this
  rw [vol_above' hmeas hsub, lintegral_image_affine o c hc (measurableSet_fanTri θ)]
  simp only [normSq_mul_heightDensity o c _ hc]
  exact lintegral_fanTri h0 hθ

end QOU.HyperbolicVolume
