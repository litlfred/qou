/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.RadialIntegral
import QOU.Transcendental.MathlibExt.BathtubBound
import QOU.Transcendental.MathlibExt.SchurTest

/-!
# DeTurck–Gluck, Theorem 7 on `S³` and `H³`, proved

The Biot–Savart operator on a compact `Ω` has norm at most `N(R)` on `L²(Ω)`, where `R` is the
radius of a ball of the volume of `Ω`. Parallel transport is an isometry and `∇_y d` a unit vector,
so the operator is bounded by the integral operator with kernel `|φ'(d(x, y))|`
(`enorm_biotSavartM_le`). As `|φ'|` decreases with the distance, its integral over `Ω` is largest
when `Ω` is the ball about the pole, where it is `N(R)` (`lintegral_absDeriv_le`). Schur's test
gives the bound.

-- Ref: [0406276v1] D. DeTurck, H. Gluck, §13, Thm 7.

Archimedean step: T3 `deTurckGluckS3H3`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set Filter

variable {g : Geometry} (X : ConstCurvature3Space g)

theorem ConstCurvature3Space.vol_singleton (x : X.M) : X.vol {x} = 0 := by
  have ht : Tendsto (fun r => ENNReal.ofReal (ballVolume g r)) (nhdsWithin 0 (Ioi 0)) (nhds 0) := by
    have hc : ContinuousAt (ballVolume g) 0 := (hasDerivAt_ballVolume g 0).continuousAt
    have h := (ENNReal.continuous_ofReal.continuousAt.comp hc).tendsto
    simp only [Function.comp_def, ballVolume_zero, ENNReal.ofReal_zero] at h
    exact h.mono_left nhdsWithin_le_nhds
  refine le_antisymm (ge_of_tendsto ht ?_) (zero_le _)
  filter_upwards [Ioo_mem_nhdsGT pi_pos] with r hr
  rw [← X.ball_volume x r hr.1 fun _ => hr.2.le]
  exact measure_mono (singleton_subset_iff.mpr (Metric.mem_ball_self hr.1))

/-- `|φ'|` at a distance at least `R` is at most `|φ'(R)|`, and the reverse below `R`. -/
theorem absDeriv_le_of_le {r s : ℝ} (hr : 0 < r) (hrs : r ≤ s) (hs : g = .sphere → s ≤ π) :
    |deriv (kernel g) s| ≤ |deriv (kernel g) r| := by
  have key : s ∈ distances g → |deriv (kernel g) s| ≤ |deriv (kernel g) r| := fun hms => by
    have hmr : r ∈ distances g := by
      rcases hrs.eq_or_lt with rfl | h
      · exact hms
      · exact mem_distances_of_lt hr h hs
    rw [absDeriv_eq g hms, absDeriv_eq g hmr]
    exact kernelDeriv_antitoneOn g hmr hms hrs
  cases g with
  | hyperbolic => exact key (hr.trans_le hrs)
  | sphere =>
    rcases (hs rfl).eq_or_lt with h | h
    · rw [h, deriv_kernel_sphere_pi, abs_zero]; exact abs_nonneg _
    · exact key ⟨hr.trans_le hrs, h⟩

/-- `∫_Ω |φ'(d(x, y))| dx ≤ N(R)` when `Ω` has the volume of a ball of radius `R`. -/
theorem lintegral_absDeriv_le {Ω : Set X.M} (hΩ : MeasurableSet Ω) {R : ℝ} (hR : 0 < R)
    (hRπ : g = .sphere → R ≤ π) (hvol : X.vol Ω = ENNReal.ofReal (ballVolume g R)) (y : X.M) :
    ∫⁻ x in Ω, ENNReal.ofReal |deriv (kernel g) (dist x y)| ∂X.vol
      ≤ ENNReal.ofReal (normBound g R) := by
  have hy : X.vol {y} = 0 := X.vol_singleton y
  have hball := X.ball_volume y R hR hRπ
  let k : X.M → ENNReal :=
    ({y}ᶜ : Set X.M).indicator fun x => ENNReal.ofReal |deriv (kernel g) (dist x y)|
  have hk : (fun x => ENNReal.ofReal |deriv (kernel g) (dist x y)|) =ᵐ[X.vol] k := by
    filter_upwards [compl_mem_ae_iff.mpr hy] with x hx
    exact (indicator_of_mem hx fun x => ENNReal.ofReal |deriv (kernel g) (dist x y)|).symm
  calc _ = ∫⁻ x in Ω, k x ∂X.vol := lintegral_congr_ae (ae_restrict_of_ae hk)
    _ ≤ ∫⁻ x in Metric.ball y R \ {y}, k x ∂X.vol := by
        refine MathlibExt.lintegral_le_of_level
          (c := ENNReal.ofReal |deriv (kernel g) R|) hΩ
          (Metric.isOpen_ball.measurableSet.diff (measurableSet_singleton y)) ?_ ?_ ?_ ?_
        · rw [measure_diff_null hy, hball, hvol]
        · rw [measure_diff_null hy, hball]; exact ENNReal.ofReal_ne_top
        · intro x hx
          simp only [k]
          rw [indicator_of_mem hx.2]
          exact ENNReal.ofReal_le_ofReal
            (absDeriv_le_of_le (dist_pos.mpr hx.2) (Metric.mem_ball.mp hx.1).le hRπ)
        · intro x hx
          by_cases hxy : x = y
          · simp only [k]
            rw [indicator_of_notMem (by simp [hxy])]
            exact zero_le _
          · have h1 : R ≤ dist x y := by
              by_contra h
              exact hx ⟨Metric.mem_ball.mpr (not_le.mp h), hxy⟩
            simp only [k]
            rw [indicator_of_mem (by simpa using hxy)]
            exact ENNReal.ofReal_le_ofReal
              (absDeriv_le_of_le hR h1 fun h => X.dist_le_pi h x y)
    _ ≤ ∫⁻ x in Metric.ball y R, k x ∂X.vol := lintegral_mono_set diff_subset
    _ = ∫⁻ x in Metric.ball y R, ENNReal.ofReal |deriv (kernel g) (dist x y)| ∂X.vol :=
        lintegral_congr_ae (ae_restrict_of_ae hk.symm)
    _ = _ := lintegral_ball_absDeriv hR hRπ fun r h0 hr =>
        X.ball_volume y r h0 fun h => hr.trans (hRπ h)

theorem norm_cross_le (u v : E3) : ‖cross u v‖ ≤ ‖u‖ * ‖v‖ := by
  refine le_of_sq_le_sq ?_ (by positivity)
  rw [mul_pow, EuclideanSpace.norm_sq_eq, EuclideanSpace.norm_sq_eq, EuclideanSpace.norm_sq_eq]
  simp only [cross, Fin.sum_univ_three, cross_apply]
  simp
  nlinarith [sq_nonneg (u 0 * v 0 + u 1 * v 1 + u 2 * v 2)]

/-- `|BS(V)(y)| ≤ ∫_Ω |V(x)| |φ'(d(x, y))| dx`. -/
theorem enorm_biotSavartM_le (Ω : Set X.M) (V : X.M → E3) (y : X.M) :
    ‖biotSavartM X Ω V y‖ₑ
      ≤ ∫⁻ x in Ω, ‖V x‖ₑ * ENNReal.ofReal |deriv (kernel g) (dist x y)| ∂X.vol := by
  refine (enorm_integral_le_lintegral_enorm _).trans (lintegral_mono_ae (ae_restrict_of_ae ?_))
  filter_upwards [compl_mem_ae_iff.mpr (X.vol_singleton y)] with x hx
  rw [← ofReal_norm, ← ofReal_norm, ← ENNReal.ofReal_mul (norm_nonneg _)]
  refine ENNReal.ofReal_le_ofReal ((norm_cross_le _ _).trans (le_of_eq ?_))
  rw [LinearIsometryEquiv.norm_map, norm_smul, X.gradDist_norm x y hx, mul_one, Real.norm_eq_abs]

/-- **DeTurck–Gluck Thm 7, the `S³` and `H³` clauses**: `|BS(V)|_{L²(Ω)} ≤ N(R) |V|_{L²(Ω)}`.

Cited result: 0406276v1#theorem:7 -/
theorem deTurckGluckS3H3 : DeTurckGluckS3H3 X := by
  intro Ω hΩ _ R hR hRπ hvol V hV
  have hm : MeasurableSet Ω := hΩ.measurableSet
  have hN : 0 ≤ normBound g R := by
    cases g with
    | sphere =>
      have h1 := cos_le_one R
      have h2 := sin_nonneg_of_nonneg_of_le_pi hR.le (hRπ rfl)
      exact mul_nonneg (by positivity) (add_nonneg (by linarith)
        (mul_nonneg (sub_nonneg.mpr (hRπ rfl)) h2))
    | hyperbolic => exact (sinh_pos_iff.mpr hR).le
  have hV0 : 0 ≤ l2sq X.vol Ω V := integral_nonneg fun x => by positivity
  have hVm : AEStronglyMeasurable V (X.vol.restrict Ω) :=
    hV.aestronglyMeasurable_of_isCompact hΩ hm
  -- Schur's test on the compact metric space `Ω`
  haveI : CompactSpace Ω := isCompact_iff_compactSpace.mp hΩ
  let ν : Measure Ω := X.vol.comap Subtype.val
  haveI : IsFiniteMeasure ν := ⟨by
    rw [Measure.comap_apply _ Subtype.val_injective
      (fun s hs => (MeasurableEmbedding.subtype_coe hm).measurableSet_image.mpr hs) _
      MeasurableSet.univ, image_univ, Subtype.range_coe, hvol]
    exact ENNReal.ofReal_lt_top⟩
  have hsub : ∀ f : X.M → ENNReal, ∫⁻ x in Ω, f x ∂X.vol = ∫⁻ x : Ω, f x ∂ν :=
    fun f => (lintegral_subtype_comap hm f).symm
  let K : Ω → Ω → ENNReal := fun x y => ENNReal.ofReal |deriv (kernel g) (dist x y)|
  have hK : Measurable (Function.uncurry K) :=
    ((continuous_abs.measurable.comp (measurable_deriv _)).comp measurable_dist).ennreal_ofReal
  have h₁ : ∀ y : Ω, ∫⁻ x, K x y ∂ν ≤ ENNReal.ofReal (normBound g R) := fun y => by
    refine le_trans (le_of_eq ?_) (lintegral_absDeriv_le X hm hR hRπ hvol y)
    exact (hsub fun x => ENNReal.ofReal |deriv (kernel g) (dist x (y : X.M))|).symm
  have h₂ : ∀ x : Ω, ∫⁻ y, K x y ∂ν ≤ ENNReal.ofReal (normBound g R) := fun x => by
    refine le_trans (le_of_eq (lintegral_congr fun y => ?_)) (h₁ x)
    simp only [K, dist_comm x y]
  have hve : AEMeasurable (fun x : Ω => ‖V x‖ₑ) ν :=
    (continuousOn_iff_continuous_restrict.mp hV).enorm.measurable.aemeasurable
  have schur := MathlibExt.lintegral_sq_kernel_le hK hve h₁ h₂
  have hV2 : IntegrableOn (fun x => ‖V x‖ ^ 2) Ω X.vol := by
    obtain ⟨C, hC⟩ := hΩ.exists_bound_of_continuousOn (hV.norm.pow 2)
    haveI : IsFiniteMeasure (X.vol.restrict Ω) :=
      ⟨by rw [Measure.restrict_apply_univ, hvol]; exact ENNReal.ofReal_lt_top⟩
    exact Integrable.of_bound (hVm.norm.pow 2) C
      ((ae_restrict_iff' hm).mpr (Eventually.of_forall hC))
  have hVe : ∫⁻ x in Ω, ‖V x‖ₑ ^ 2 ∂X.vol = ENNReal.ofReal (l2sq X.vol Ω V) := by
    rw [l2sq, ofReal_integral_eq_lintegral_ofReal hV2
      (Eventually.of_forall fun x => by positivity)]
    refine lintegral_congr fun x => ?_
    rw [ENNReal.ofReal_pow (norm_nonneg _), ofReal_norm]
  have main : ∫⁻ y in Ω, ‖biotSavartM X Ω V y‖ₑ ^ 2 ∂X.vol
      ≤ ENNReal.ofReal (normBound g R ^ 2 * l2sq X.vol Ω V) := by
    calc _ ≤ ∫⁻ y in Ω, (∫⁻ x in Ω, ‖V x‖ₑ *
              ENNReal.ofReal |deriv (kernel g) (dist x y)| ∂X.vol) ^ 2 ∂X.vol :=
          lintegral_mono fun y => pow_le_pow_left' (enorm_biotSavartM_le X Ω V y) 2
      _ = ∫⁻ y : Ω, (∫⁻ x : Ω, ‖V x‖ₑ * K x y ∂ν) ^ 2 ∂ν := by
          rw [hsub]
          refine lintegral_congr fun y => ?_
          rw [hsub]
          rfl
      _ ≤ ENNReal.ofReal (normBound g R) ^ 2 * ∫⁻ x : Ω, ‖V x‖ₑ ^ 2 ∂ν := schur
      _ = _ := by
          rw [← hsub fun x => ‖V x‖ₑ ^ 2, hVe, ENNReal.ofReal_mul (by positivity),
            ENNReal.ofReal_pow hN]
  rw [← ENNReal.ofReal_le_ofReal_iff (by positivity)]
  refine le_trans ?_ main
  by_cases hi : IntegrableOn (fun y => ‖biotSavartM X Ω V y‖ ^ 2) Ω X.vol
  · rw [l2sq, ofReal_integral_eq_lintegral_ofReal hi
      (Eventually.of_forall fun x => by positivity)]
    refine le_of_eq (lintegral_congr fun x => ?_)
    rw [ENNReal.ofReal_pow (norm_nonneg _), ofReal_norm]
  · rw [l2sq, integral_undef hi, ENNReal.ofReal_zero]; exact zero_le _

end QOU.FluidDynamics.DeTurckGluck
