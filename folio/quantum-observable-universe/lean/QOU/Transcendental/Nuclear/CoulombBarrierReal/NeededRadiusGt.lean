import QOU.Transcendental.Nuclear.CoulombBarrierReal.HalfLifeStrictAntiOn

/-!
Part of `QOU.Transcendental.Nuclear.CoulombBarrierReal`.

Archimedean step: T3 needed_radius_gt
-/

open Real Set MeasureTheory intervalIntegral

namespace QOU.Transcendental.Nuclear.CoulombBarrierReal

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

end QOU.Transcendental.Nuclear.CoulombBarrierReal
