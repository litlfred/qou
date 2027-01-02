/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.CisMemSphere
import QOU.Transcendental.MathlibExt.Rado.Assembly.NormCis

/-!
# The boundary loop of a cycle of arcs: `cis_mem_closedBall`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `cis_mem_closedBall`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

theorem cis_mem_closedBall (θ : ℝ) : cis θ ∈ closedBall (0 : ℂ) 1 :=
  sphere_subset_closedBall (cis_mem_sphere θ)

end MathlibExt.Rado
