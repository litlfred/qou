import QOU.Transcendental.MathlibExt.QAlien.Residue.Add

/-!
# Residues of meromorphic functions

Archimedean step: T1 eq_zero
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Filter Topology Metric Set

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup F]
  [NormedSpace ℂ F]

namespace HasResidue

variable {f g : ℂ → E} {c : ℂ} {R R' : E}

/-- The residue at a point where the function is analytic is `0`. -/
theorem eq_zero [CompleteSpace E] (hf : AnalyticAt ℂ f c) (h : HasResidue f c R) : R = 0 := by
  obtain ⟨ε, hε, h1⟩ := Metric.eventually_nhds_iff_ball.1 hf.eventually_analyticAt
  obtain ⟨r, hr, hrε⟩ := (h.and (Ioo_mem_nhdsGT hε)).exists
  have hsub : closedBall c r ⊆ ball c ε := closedBall_subset_ball hrε.2
  rw [← hr, Complex.circleIntegral_eq_zero_of_differentiable_on_off_countable hrε.1.le
    countable_empty (fun z hz => (h1 z (hsub hz)).continuousAt.continuousWithinAt)
    fun z hz => (h1 z (hsub (ball_subset_closedBall hz.1))).differentiableAt, smul_zero]

end HasResidue

end MathlibExt.QAlien
