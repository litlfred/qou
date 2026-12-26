import QOU.Transcendental.Nuclear.CoulombBarrierReal.TransmissionGeTangent

/-!
# The Coulomb barrier integral over the reals

Real form of `QOU.Nuclear.CoulombBarrierArc`. With `b` the outer turning point and `R` the inner end
of the barrier, `barrier b R = b·arccos √(R/b) − √(R(b − R))`.

* `integral_eq_barrier`: `∫_R^b √(b/r − 1) dr = barrier b R` for `0 ≤ R ≤ b`, both end points
  included.
* `energy_integral`: `∫_R^{κ/Q} √(κ/r − Q) dr = √Q · barrier (κ/Q) R`.
* `barrier_scale`: `barrier (t·b) (t·R) = t · barrier b R`.
* `barrier_strictAntiOn`, `radius_determined`: for a given `b`, different radii give different
  barriers. So charge, mass and decay energy do not determine the radius.
* `energy_strictAnti`: at a given radius a larger decay energy gives a smaller integral.
* `halfLife_strictAntiOn`, `needed_radius_gt`: where `1 < c·R·√(b/R − 1)` the half-life falls as the
  radius grows, so a calculated half-life that is too long needs a larger radius, whatever the
  preformation `S ≤ 1` is.
* `transmission_le_average`: if the radius varies over directions with the average of its cube held
  fixed (fixed volume), the average transmission is at least that of the ball.

One statement per module, chained under `CoulombBarrierReal/`; this last one closes the chain.

Archimedean step: T3 transmission_le_average

No measured value appears in this file.

-- Ref: [gamow1928]
-/

open Real Set MeasureTheory intervalIntegral

namespace QOU.Transcendental.Nuclear.CoulombBarrierReal

/-- **Among shapes of equal volume the ball transmits least.** `ρ` is the surface radius as a
function of direction, over any probability space of directions; the volume is the average of `ρ³`.
If that average is `ρ₀³`, the average transmission is at least the transmission of the ball of
radius `ρ₀`. The hypothesis `hthick` says that the barrier is thick. -/
theorem transmission_le_average {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {c b a lo hi ρ₀ : ℝ} {ρ : Ω → ℝ} (hc : 0 ≤ c) (hlo : 0 < lo)
    (ha : 0 ≤ a) (hhi : hi + a < b)
    (hthick : ∀ ρ ∈ Ioo lo hi,
      2 / ρ + b / (2 * (ρ + a) * (b - (ρ + a))) ≤ c * √(b / (ρ + a) - 1))
    (hmeas : AEStronglyMeasurable ρ μ) (hρ : ∀ ω, ρ ω ∈ Icc lo hi) (hρ₀ : ρ₀ ∈ Icc lo hi)
    (hvol : ∫ ω, ρ ω ^ 3 ∂μ = ρ₀ ^ 3) :
    transmission c b a ρ₀ ≤ ∫ ω, transmission c b a (ρ ω) ∂μ := by
  have hb : 0 < b := by linarith [hρ₀.1, hρ₀.2]
  have hi3 : Integrable (fun ω => ρ ω ^ 3) μ := by
    refine Integrable.of_bound (hmeas.pow 3) (hi ^ 3) (Filter.Eventually.of_forall fun ω => ?_)
    have h0 : 0 ≤ ρ ω := hlo.le.trans (hρ ω).1
    rw [norm_of_nonneg (by positivity)]
    exact pow_le_pow_left₀ h0 (hρ ω).2 3
  have hiT : Integrable (fun ω => transmission c b a (ρ ω)) μ := by
    refine Integrable.of_bound ((transmission_continuous c b a).comp_aestronglyMeasurable hmeas) 1
      (Filter.Eventually.of_forall fun ω => ?_)
    rw [norm_of_nonneg (show 0 ≤ transmission c b a (ρ ω) from (exp_pos _).le)]
    refine exp_le_one_iff.mpr (neg_nonpos.mpr (mul_nonneg hc (barrier_nonneg hb ⟨?_, ?_⟩)))
    · linarith [(hρ ω).1]
    · linarith [(hρ ω).2]
  set m := c * volumeSlope c b a ρ₀ / 3 with hm
  have hL : Integrable (fun ω => transmission c b a ρ₀ + m * (ρ ω ^ 3 - ρ₀ ^ 3)) μ :=
    (integrable_const _).add ((hi3.sub (integrable_const _)).const_mul m)
  have hle := integral_mono hL hiT fun ω =>
    transmission_ge_tangent hc hlo ha hhi hthick (hρ ω) hρ₀
  have hval : ∫ ω, (transmission c b a ρ₀ + m * (ρ ω ^ 3 - ρ₀ ^ 3)) ∂μ = transmission c b a ρ₀ := by
    have h1 : ∫ ω, (ρ ω ^ 3 - ρ₀ ^ 3) ∂μ = 0 := by
      rw [integral_sub hi3 (integrable_const _), hvol]; simp
    have h2 : Integrable (fun ω => m * (ρ ω ^ 3 - ρ₀ ^ 3)) μ :=
      (hi3.sub (integrable_const _)).const_mul m
    rw [integral_add (integrable_const _) h2, MeasureTheory.integral_const_mul, h1]
    simp
  rwa [hval] at hle

end QOU.Transcendental.Nuclear.CoulombBarrierReal
