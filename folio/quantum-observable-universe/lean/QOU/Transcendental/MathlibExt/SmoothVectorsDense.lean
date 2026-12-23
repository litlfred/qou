import QOU.Transcendental.MathlibExt.SmoothVectorsDense.SmoothingMem

/-!
# The smooth vectors of a representation are dense

Let `A` be a real Banach algebra of finite dimension and let `π` be a strongly continuous
representation of the group `Aˣ` by continuous linear operators of a Banach space `H`.  Let `f` be a
smooth function on `A` that vanishes outside a compact set of units.  For each vector `v` the mean
`∫ f(w) π(w) v dw` for the Haar measure of `Aˣ` is a smooth vector.  Consequently the smooth vectors
are dense.

* `SmoothVectors.smoothing`: the mean of an orbit.
* `SmoothVectors.smoothing_mem`: it is a smooth vector.
* `SmoothVectors.dense_smoothVectors`: the smooth vectors are dense.

Archimedean step: T3 `SmoothVectors.dense_smoothVectors`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory UnitsMeasurable
open scoped ContDiff Topology Convolution

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} [MeasurableSpace A] [BorelSpace A]

variable {l : Measure Aˣ} {f : A → ℝ} {K : Set A}

/-- **The smooth vectors are dense.** -/
theorem dense_smoothVectors [FiniteDimensional ℝ A] [CompleteSpace H]
    (hπ : ∀ v, Continuous fun g => π g v) : Dense (smoothVectors π : Set H) := by
  have := borelSpace_units (A := A)
  have : ProperSpace A := FiniteDimensional.proper_real A
  have : LocallyCompactSpace Aˣ := (Units.isOpenEmbedding_val (R := A)).locallyCompactSpace
  refine Metric.dense_iff.2 fun v ε hε => ?_
  have h₁ : ∀ᶠ x in 𝓝 (1 : A), IsUnit x ∧ ‖orbit π v x - v‖ < ε / 2 := by
    have h₂ : ∀ᶠ x in 𝓝 (1 : A), IsUnit x := (isOpen_isUnit A).mem_nhds isUnit_one
    refine h₂.and ?_
    have h := (continuousOn_orbit hπ v).continuousAt ((isOpen_isUnit A).mem_nhds isUnit_one)
    have h₀ : orbit π v 1 = v := by
      refine (orbit_coe π v 1).trans ?_
      rw [map_one]
      rfl
    have h' := Metric.tendsto_nhds.1 h.tendsto (ε / 2) (half_pos hε)
    simpa only [h₀, dist_eq_norm] using h'
  obtain ⟨r, hr, hr'⟩ := Metric.nhds_basis_closedBall.mem_iff.1 h₁
  let φ : ContDiffBump (1 : A) := ⟨r / 2, r, half_pos hr, half_lt_self hr⟩
  let l : Measure Aˣ := Measure.haar
  have hK := isCompact_closedBall (1 : A) r
  have hKu : Metric.closedBall (1 : A) r ⊆ {x | IsUnit x} := fun x hx => (hr' hx).1
  have hφK (x : A) (hx : x ∉ Metric.closedBall (1 : A) r) : φ x = 0 :=
    φ.zero_of_le_dist (not_le.1 fun h => hx h).le
  have hφi : Integrable (fun w : Aˣ => φ (w : A)) l := by
    refine Continuous.integrable_of_hasCompactSupport (φ.continuous.comp Units.continuous_val) ?_
    exact HasCompactSupport.intro ((Units.isOpenEmbedding_val (R := A)).isInducing.isCompact_preimage'
      hK fun x hx => hKu hx) fun w hw => hφK w hw
  have hpos : 0 < ∫ w : Aˣ, φ (w : A) ∂l := by
    refine (φ.continuous.comp Units.continuous_val).integral_pos_of_hasCompactSupport_nonneg_nonzero
      (x := 1) ?_ (fun w => φ.nonneg) ?_
    · exact HasCompactSupport.intro
        ((Units.isOpenEmbedding_val (R := A)).isInducing.isCompact_preimage'
          hK fun x hx => hKu hx) fun w hw => hφK w hw
    · change φ ((1 : Aˣ) : A) ≠ 0
      rw [Units.val_one, φ.one_of_mem_closedBall (Metric.mem_closedBall_self φ.rIn_pos.le)]
      exact one_ne_zero
  let c : ℝ := ∫ w : Aˣ, φ (w : A) ∂l
  refine ⟨c⁻¹ • smoothing π l φ v, ?_, (smoothVectors π).smul_mem _
    (smoothing_mem hπ v φ.contDiff hK hKu hφK)⟩
  have h₂ : ‖smoothing π l φ v - c • v‖ < c * ε := by
    have h₄ : smoothing π l φ v - c • v = ∫ w : Aˣ, φ (w : A) • (π w v - v) ∂l := by
      rw [smoothing, ← integral_smul_const, ← integral_sub
        (integrable_smul_apply hπ v φ.continuous hK hKu hφK) (hφi.smul_const v)]
      exact integral_congr_ae (Filter.Eventually.of_forall fun w => (smul_sub _ _ _).symm)
    have h₅ : ‖∫ w : Aˣ, φ (w : A) • (π w v - v) ∂l‖ ≤ ∫ w : Aˣ, φ (w : A) * (ε / 2) ∂l := by
      refine norm_integral_le_of_norm_le (hφi.mul_const _)
        (Filter.Eventually.of_forall fun w => ?_)
      rw [norm_smul, Real.norm_of_nonneg φ.nonneg]
      by_cases hw : (w : A) ∈ Metric.closedBall (1 : A) r
      · refine mul_le_mul_of_nonneg_left ?_ φ.nonneg
        rw [← orbit_coe π v w]
        exact (hr' hw).2.le
      · rw [hφK w hw, zero_mul, zero_mul]
    rw [h₄]
    refine h₅.trans_lt ?_
    rw [integral_mul_const]
    exact mul_lt_mul_of_pos_left (half_lt_self hε) hpos
  rw [Metric.mem_ball, dist_eq_norm]
  have h₃ : c⁻¹ • smoothing π l φ v - v = c⁻¹ • (smoothing π l φ v - c • v) := by
    rw [smul_sub, inv_smul_smul₀ hpos.ne']
  rw [h₃, norm_smul, Real.norm_of_nonneg (inv_nonneg.2 hpos.le), inv_mul_lt_iff₀ hpos]
  exact h₂

end MathlibExt.SmoothVectors
