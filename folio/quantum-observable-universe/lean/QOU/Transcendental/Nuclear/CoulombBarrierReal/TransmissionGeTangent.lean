import QOU.Transcendental.Nuclear.CoulombBarrierReal.VolumeSlopeMonotoneOn

/-!
Part of `QOU.Transcendental.Nuclear.CoulombBarrierReal`.

Archimedean step: T3 transmission_ge_tangent
-/

open Real Set MeasureTheory intervalIntegral

namespace QOU.Transcendental.Nuclear.CoulombBarrierReal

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

end QOU.Transcendental.Nuclear.CoulombBarrierReal
