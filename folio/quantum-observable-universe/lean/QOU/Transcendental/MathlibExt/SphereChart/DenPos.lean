import Mathlib.Analysis.InnerProductSpace.ProdL2
import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# ℝ³ in the three-sphere: `den_pos`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MathlibExt.SphereChart`.

Archimedean step: T3 `den_pos`
-/

set_option autoImplicit false

open Metric Set Topology

namespace MathlibExt.SphereChart

/-- The three-sphere in `ℂ²`. -/
abbrev S3 := sphere (0 : WithLp 2 (ℂ × ℂ)) 1

/-- `1 + |p|²`. -/
def den (p : Fin 3 → ℝ) : ℝ := 1 + p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2

theorem den_pos (p : Fin 3 → ℝ) : 0 < den p := by unfold den; positivity

end MathlibExt.SphereChart
