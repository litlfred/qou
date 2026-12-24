import MathlibExt.ChartDenominator
import Mathlib.Analysis.InnerProductSpace.ProdL2
import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# ℝ³ in the three-sphere: the sphere

The definition used by the modules of `QOU.Transcendental.MathlibExt.SphereChart`; no statement is proved here.
-/

set_option autoImplicit false

namespace MathlibExt.SphereChart

/-- The three-sphere in `ℂ²`. -/
abbrev S3 := Metric.sphere (0 : WithLp 2 (ℂ × ℂ)) 1

end MathlibExt.SphereChart
