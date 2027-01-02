/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.MemImageCircleLoopIff
import QOU.Transcendental.MathlibExt.Rado.Assembly.NormCis

/-!
# The boundary loop of a cycle of arcs: `cis_mem_sphere`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `cis_mem_sphere`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

/-- The unit circle, as the image of `circleLoop`. -/
noncomputable def sphereHomeo : sphere (0 : ℂ) 1 ≃ₜ ↥(circleLoop '' I) :=
  cplx.toHomeomorph.subtype (p := (· ∈ sphere (0 : ℂ) 1)) (q := (· ∈ circleLoop '' I))
    mem_image_circleLoop_iff

theorem cis_mem_sphere (θ : ℝ) : cis θ ∈ sphere (0 : ℂ) 1 := by simp [CellStructure.norm_cis]

end MathlibExt.Rado
