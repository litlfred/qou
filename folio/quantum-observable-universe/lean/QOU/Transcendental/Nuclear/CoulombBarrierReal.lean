import QOU.Nuclear.CoulombBarrierArc
import Mathlib.Analysis.SpecialFunctions.Trigonometric.InverseDeriv
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.MeanValue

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

No measured value appears in this file.

-- Ref: [gamow1928]
-/

open Real Set MeasureTheory intervalIntegral

namespace QOU.Transcendental.Nuclear.CoulombBarrierReal

/-- Closed form of the barrier integral: an arc minus a chord. -/
noncomputable def barrier (b R : ℝ) : ℝ := b * arccos (√(R / b)) - √(R * (b - R))

theorem barrier_continuous (b : ℝ) : Continuous (barrier b) := by
  unfold barrier; fun_prop

/-- The barrier vanishes at the turning point. -/
theorem barrier_self {b : ℝ} (hb : 0 < b) : barrier b b = 0 := by
  simp [barrier, div_self hb.ne']

/-- From the origin the integral is `πb/2`. -/
theorem barrier_zero (b : ℝ) : barrier b 0 = π * b / 2 := by
  simp [barrier]; ring

theorem hasDerivAt_barrier {b r : ℝ} (hr : 0 < r) (hrb : r < b) :
    HasDerivAt (barrier b) (-√(b / r - 1)) r := by
  have hb : 0 < b := hr.trans hrb
  obtain ⟨s, hs⟩ : ∃ s, s = √(r / b) := ⟨_, rfl⟩
  obtain ⟨c, hc⟩ : ∃ c, c = √(1 - r / b) := ⟨_, rfl⟩
  have hq : 0 < r / b := div_pos hr hb
  have hq1 : 0 < 1 - r / b := sub_pos.mpr ((div_lt_one hb).mpr hrb)
  have hs0 : 0 < s := hs ▸ sqrt_pos.mpr hq
  have hc0 : 0 < c := hc ▸ sqrt_pos.mpr hq1
  have hs2 : s ^ 2 = r / b := by rw [hs, sq_sqrt hq.le]
  have hc2 : c ^ 2 = 1 - r / b := by rw [hc, sq_sqrt hq1.le]
  have hr' : r = b * s ^ 2 := by rw [hs2]; field_simp
  have hbr : b - r = b * c ^ 2 := by rw [hc2]; field_simp
  have hw : √(r * (b - r)) = b * s * c := by
    rw [hbr, show r * (b * c ^ 2) = (b * s * c) ^ 2 by rw [hr']; ring]
    exact sqrt_sq (by positivity)
  have hy : √(b / r - 1) = c / s := by
    rw [show b / r - 1 = (c / s) ^ 2 by
      rw [div_pow, div_sub_one hr.ne', hbr, hr']; field_simp]
    exact sqrt_sq (by positivity)
  have hs1 : s < 1 := by nlinarith
  have h1 : HasDerivAt (fun x => √(x / b)) (1 / b / (2 * √(r / b))) r :=
    ((hasDerivAt_id r).div_const b).sqrt hq.ne'
  have h2 := (hasDerivAt_arccos (x := √(r / b)) (by rw [← hs]; linarith)
    (by rw [← hs]; exact hs1.ne)).comp r h1
  have h3 : HasDerivAt (fun x => x * (b - x)) (1 * (b - r) + r * (0 - 1)) r :=
    (hasDerivAt_id r).mul ((hasDerivAt_const r b).sub (hasDerivAt_id r))
  have h4 := h3.sqrt (mul_pos hr (sub_pos.mpr hrb)).ne'
  have h5 := (h2.const_mul b).sub h4
  refine h5.congr_deriv ?_
  have hcs : √(1 - √(r / b) ^ 2) = c := by rw [sq_sqrt hq.le, hc]
  rw [hcs, hw, hy, ← hs, hbr, hr']
  have hsc : s ^ 2 = 1 - c ^ 2 := by rw [hs2, hc2]; ring
  field_simp
  rw [hsc]; ring

theorem barrier_strictAntiOn {b : ℝ} : StrictAntiOn (barrier b) (Icc 0 b) := by
  refine strictAntiOn_of_deriv_neg (convex_Icc 0 b) (barrier_continuous b).continuousOn ?_
  intro r hr
  rw [interior_Icc] at hr
  rw [(hasDerivAt_barrier hr.1 hr.2).deriv, neg_lt_zero, sqrt_pos, sub_pos, one_lt_div hr.1]
  exact hr.2

/-- **The barrier is a one-to-one function of the radius.** Two radii with the same turning point
and the same barrier are equal; so data that fix only `b` leave the radius open. -/
theorem radius_determined {b R R' : ℝ} (hR : R ∈ Icc 0 b) (hR' : R' ∈ Icc 0 b)
    (h : barrier b R = barrier b R') : R = R' :=
  barrier_strictAntiOn.injOn hR hR' h

theorem barrier_nonneg {b R : ℝ} (hb : 0 < b) (hR : R ∈ Icc 0 b) : 0 ≤ barrier b R := by
  rw [← barrier_self hb]
  exact barrier_strictAntiOn.antitoneOn hR (right_mem_Icc.mpr hb.le) hR.2

/-- **The barrier integral in closed form**, for `0 ≤ R ≤ b`. -/
theorem integral_eq_barrier {b R : ℝ} (hb : 0 < b) (hR : R ∈ Icc 0 b) :
    ∫ r in R..b, √(b / r - 1) = barrier b R := by
  have hd : ∀ r ∈ Ioo R b, HasDerivAt (fun x => -barrier b x) (√(b / r - 1)) r := fun r hr => by
    simpa using (hasDerivAt_barrier (hR.1.trans_lt hr.1) hr.2).neg
  have hc : ContinuousOn (fun x => -barrier b x) (Icc R b) := (barrier_continuous b).neg.continuousOn
  have hi : IntervalIntegrable (fun r => √(b / r - 1)) volume R b :=
    (intervalIntegrable_iff_integrableOn_Ioc_of_le hR.2).mpr
      (integrableOn_deriv_of_nonneg hc hd fun _ _ => sqrt_nonneg _)
  rw [integral_eq_sub_of_hasDerivAt_of_le hR.2 hc hd hi, barrier_self hb]
  ring

/-- The integral in terms of the Coulomb strength `κ` and the decay energy `Q`. -/
theorem energy_integral {κ Q R : ℝ} (hκ : 0 < κ) (hQ : 0 < Q) (hR : R ∈ Icc 0 (κ / Q)) :
    ∫ r in R..κ / Q, √(κ / r - Q) = √Q * barrier (κ / Q) R := by
  rw [← integral_eq_barrier (div_pos hκ hQ) hR, ← intervalIntegral.integral_const_mul]
  refine integral_congr fun r _ => ?_
  show √(κ / r - Q) = √Q * √(κ / Q / r - 1)
  rw [← sqrt_mul hQ.le]
  congr 1
  rw [mul_sub, mul_one, div_right_comm, mul_div_cancel₀ _ hQ.ne']

/-- Lengths scale out. -/
theorem barrier_scale {t : ℝ} (ht : 0 < t) (b R : ℝ) : barrier (t * b) (t * R) = t * barrier b R := by
  unfold barrier
  rw [mul_div_mul_left _ _ ht.ne', show t * R * (t * b - t * R) = t ^ 2 * (R * (b - R)) by ring,
    sqrt_mul (sq_nonneg t), sqrt_sq ht.le]
  ring

/-- **A larger decay energy lowers the barrier integral** at a given radius. The integral runs to
any common end `M`; beyond the turning point the root of a negative number is `0`. -/
theorem energy_strictAnti {κ Q Q' R M : ℝ} (hR : 0 < R) (hM : R < M) (hQ : Q < Q')
    (hsub : Q < κ / R) :
    ∫ r in R..M, √(κ / r - Q') < ∫ r in R..M, √(κ / r - Q) := by
  have hc : ∀ q : ℝ, ContinuousOn (fun r => √(κ / r - q)) (Icc R M) := fun q =>
    ((continuousOn_const.div continuousOn_id fun r hr => (hR.trans_le hr.1).ne').sub
      continuousOn_const).sqrt
  refine integral_lt_integral_of_continuousOn_of_le_of_exists_lt hM (hc Q') (hc Q)
    (fun r _ => sqrt_le_sqrt (by linarith)) ⟨R, left_mem_Icc.mpr hM.le, ?_⟩
  exact sqrt_lt_sqrt_iff_of_pos (by linarith) |>.mpr (by linarith)

/-! ### The half-life as a function of the radius -/

/-- The radius-dependent part of the half-life: assault time `∝ R`, times `exp(c·barrier)`. -/
noncomputable def halfLife (c b R : ℝ) : ℝ := R * exp (c * barrier b R)

theorem halfLife_strictAntiOn {c b lo hi : ℝ} (hlo : 0 < lo) (hhi : hi < b)
    (hthick : ∀ R ∈ Ioo lo hi, 1 < c * R * √(b / R - 1)) :
    StrictAntiOn (halfLife c b) (Icc lo hi) := by
  refine strictAntiOn_of_deriv_neg (convex_Icc lo hi) ?_ ?_
  · unfold halfLife
    exact (continuous_id.mul (continuous_const.mul (barrier_continuous b)).rexp).continuousOn
  · intro R hR
    rw [interior_Icc] at hR
    have hd := (hasDerivAt_id R).mul
      ((hasDerivAt_barrier (hlo.trans hR.1) (hR.2.trans hhi)).const_mul c).exp
    have hd' : HasDerivAt (halfLife c b) _ R := hd
    rw [hd'.deriv]
    have := hthick R hR
    have he := exp_pos (c * barrier b R)
    simp only [id]
    nlinarith

/-- **A half-life calculated too long needs a larger radius**, whatever the preformation `S ≤ 1`. -/
theorem needed_radius_gt {c b lo hi R R' S T : ℝ} (hlo : 0 < lo) (hhi : hi < b)
    (hthick : ∀ R ∈ Ioo lo hi, 1 < c * R * √(b / R - 1)) (hR : R ∈ Icc lo hi) (hR' : R' ∈ Icc lo hi)
    (hS : 0 < S) (hS1 : S ≤ 1) (hlong : T < halfLife c b R) (hfit : halfLife c b R' / S = T) :
    R < R' := by
  by_contra h
  have h1 := (halfLife_strictAntiOn hlo hhi hthick).antitoneOn hR' hR (not_lt.mp h)
  have h0 : 0 ≤ halfLife c b R' := mul_nonneg (hlo.le.trans hR'.1) (exp_pos _).le
  have h2 : halfLife c b R' ≤ T := hfit ▸ le_div_self h0 hS hS1
  linarith

/-! ### Shapes of equal volume -/

/-- Transmission through the barrier that starts at `ρ + a`: surface at `ρ`, α radius `a`. -/
noncomputable def transmission (c b a ρ : ℝ) : ℝ := exp (-(c * barrier b (ρ + a)))

theorem transmission_continuous (c b a : ℝ) : Continuous (transmission c b a) := by
  unfold transmission
  exact (continuous_const.mul
    ((barrier_continuous b).comp (continuous_id.add continuous_const))).neg.rexp

/-- The slope of the transmission with respect to the volume `ρ³` (without the constant `c/3`). -/
noncomputable def volumeSlope (c b a ρ : ℝ) : ℝ :=
  transmission c b a ρ * √(b / (ρ + a) - 1) / ρ ^ 2

theorem hasDerivAt_transmission {c b a ρ : ℝ} (h0 : 0 < ρ + a) (h1 : ρ + a < b) :
    HasDerivAt (transmission c b a) (c * (transmission c b a ρ * √(b / (ρ + a) - 1))) ρ := by
  have h := (((hasDerivAt_barrier h0 h1).comp_add_const ρ a).const_mul c).neg.exp
  refine h.congr_deriv ?_
  simp only [transmission, Pi.neg_apply]
  ring

theorem volumeSlope_monotoneOn {c b a lo hi : ℝ} (hlo : 0 < lo) (ha : 0 ≤ a) (hhi : hi + a < b)
    (hthick : ∀ ρ ∈ Ioo lo hi,
      2 / ρ + b / (2 * (ρ + a) * (b - (ρ + a))) ≤ c * √(b / (ρ + a) - 1)) :
    MonotoneOn (volumeSlope c b a) (Icc lo hi) := by
  have hc : ContinuousOn (volumeSlope c b a) (Icc lo hi) := by
    refine ((transmission_continuous c b a).continuousOn.mul (ContinuousOn.sqrt
      ((continuousOn_const.div (by fun_prop) ?_).sub continuousOn_const))).div (by fun_prop) ?_
    · intro ρ hρ
      have : 0 < ρ := hlo.trans_le hρ.1
      positivity
    · intro ρ hρ
      have : 0 < ρ := hlo.trans_le hρ.1
      positivity
  have hd : ∀ ρ ∈ Ioo lo hi, HasDerivAt (volumeSlope c b a)
      (volumeSlope c b a ρ * (c * √(b / (ρ + a) - 1)
        - (2 / ρ + b / (2 * (ρ + a) * (b - (ρ + a)))))) ρ := by
    intro ρ hρ
    have hρ0 : 0 < ρ := hlo.trans hρ.1
    have hR0 : 0 < ρ + a := by linarith
    have hRb : ρ + a < b := by linarith [hρ.2]
    have hy2 : 0 < b / (ρ + a) - 1 := by rw [sub_pos, one_lt_div hR0]; exact hRb
    have hin : HasDerivAt (fun x => b / (x + a) - 1) (-b / (ρ + a) ^ 2) ρ := by
      have := ((hasDerivAt_const ρ b).div ((hasDerivAt_id ρ).add_const a) hR0.ne').sub_const 1
      refine this.congr_deriv ?_
      simp
    have h := ((hasDerivAt_transmission (c := c) hR0 hRb).mul (hin.sqrt hy2.ne')).div
      (hasDerivAt_pow 2 ρ) (by positivity)
    refine h.congr_deriv ?_
    obtain ⟨y, hy⟩ : ∃ y, y = √(b / (ρ + a) - 1) := ⟨_, rfl⟩
    have hy0 : 0 < y := hy ▸ sqrt_pos.mpr hy2
    have hysq : y ^ 2 * (ρ + a) = b - (ρ + a) := by
      rw [hy, sq_sqrt hy2.le]; field_simp
    simp only [volumeSlope, Pi.mul_apply, ← hy, ← hysq]
    field_simp
    ring
  refine monotoneOn_of_deriv_nonneg (convex_Icc lo hi) hc ?_ ?_
  · rw [interior_Icc]; exact fun ρ hρ => (hd ρ hρ).differentiableAt.differentiableWithinAt
  · rw [interior_Icc]
    intro ρ hρ
    rw [(hd ρ hρ).deriv]
    refine mul_nonneg ?_ (sub_nonneg.mpr (hthick ρ hρ))
    unfold volumeSlope transmission
    positivity

/-- Tangent line in the volume `ρ³`: the transmission lies above it. -/
theorem transmission_ge_tangent {c b a lo hi ρ ρ₀ : ℝ} (hc : 0 ≤ c) (hlo : 0 < lo) (ha : 0 ≤ a)
    (hhi : hi + a < b)
    (hthick : ∀ ρ ∈ Ioo lo hi,
      2 / ρ + b / (2 * (ρ + a) * (b - (ρ + a))) ≤ c * √(b / (ρ + a) - 1))
    (hρ : ρ ∈ Icc lo hi) (hρ₀ : ρ₀ ∈ Icc lo hi) :
    transmission c b a ρ₀ + c * volumeSlope c b a ρ₀ / 3 * (ρ ^ 3 - ρ₀ ^ 3) ≤
      transmission c b a ρ := by
  have hmono := volumeSlope_monotoneOn hlo ha hhi hthick
  set m := c * volumeSlope c b a ρ₀ / 3 with hm
  let F : ℝ → ℝ := fun x => transmission c b a x - m * x ^ 3
  have hFc : Continuous F := by
    have := transmission_continuous c b a
    fun_prop
  have hFd : ∀ x ∈ Icc lo hi,
      HasDerivAt F (c * x ^ 2 * (volumeSlope c b a x - volumeSlope c b a ρ₀)) x := by
    intro x hx
    have hx0 : 0 < x := hlo.trans_le hx.1
    have h := (hasDerivAt_transmission (c := c) (b := b) (a := a) (ρ := x) (by linarith)
      (by linarith [hx.2])).sub ((hasDerivAt_pow 3 x).const_mul m)
    refine h.congr_deriv ?_
    rw [hm]
    unfold volumeSlope
    field_simp
    ring
  have key : F ρ₀ ≤ F ρ := by
    rcases le_total ρ₀ ρ with h | h
    · refine monotoneOn_of_deriv_nonneg (convex_Icc ρ₀ ρ) hFc.continuousOn ?_ ?_
        (left_mem_Icc.mpr h) (right_mem_Icc.mpr h) h
      all_goals
        rw [interior_Icc]; intro x hx
        have hx' : x ∈ Icc lo hi := ⟨hρ₀.1.trans hx.1.le, hx.2.le.trans hρ.2⟩
      · exact (hFd x hx').differentiableAt.differentiableWithinAt
      · rw [(hFd x hx').deriv]
        exact mul_nonneg (by positivity) (sub_nonneg.mpr (hmono hρ₀ hx' hx.1.le))
    · refine antitoneOn_of_deriv_nonpos (convex_Icc ρ ρ₀) hFc.continuousOn ?_ ?_
        (left_mem_Icc.mpr h) (right_mem_Icc.mpr h) h
      all_goals
        rw [interior_Icc]; intro x hx
        have hx' : x ∈ Icc lo hi := ⟨hρ.1.trans hx.1.le, hx.2.le.trans hρ₀.2⟩
      · exact (hFd x hx').differentiableAt.differentiableWithinAt
      · rw [(hFd x hx').deriv]
        exact mul_nonpos_of_nonneg_of_nonpos (by positivity)
          (sub_nonpos.mpr (hmono hx' hρ₀ hx.2.le))
  simp only [F] at key
  linarith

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
