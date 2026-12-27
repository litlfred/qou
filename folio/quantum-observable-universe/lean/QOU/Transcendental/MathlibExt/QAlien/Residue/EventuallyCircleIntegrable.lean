import QOU.Transcendental.MathlibExt.QAlien.Residue.Congr

/-!
# Residues of meromorphic functions: `eventually_circleIntegrable`

A step of `Residue`.

Archimedean step: T1 eventually_circleIntegrable
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Filter Topology Metric Set

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup F]
  [NormedSpace ℂ F]

namespace HasResidue

variable {f g : ℂ → E} {c : ℂ} {R R' : E}

/-- A meromorphic function is integrable over small circles. -/
theorem eventually_circleIntegrable [CompleteSpace E] (hf : MeromorphicAt f c) :
    ∀ᶠ r in 𝓝[>] (0 : ℝ), CircleIntegrable f c r := by
  obtain ⟨ε, hε, h⟩ := Metric.eventually_nhds_iff_ball.1
    (eventually_nhdsWithin_iff.1 hf.eventually_analyticAt)
  filter_upwards [Ioo_mem_nhdsGT hε] with r hr
  refine ContinuousOn.circleIntegrable hr.1.le fun z hz => ?_
  refine (h z ?_ ?_).continuousAt.continuousWithinAt
  · rw [mem_ball, mem_sphere.1 hz]; exact hr.2
  · rintro rfl
    rw [mem_sphere, dist_self] at hz
    exact hr.1.ne hz

end HasResidue

end MathlibExt.QAlien
