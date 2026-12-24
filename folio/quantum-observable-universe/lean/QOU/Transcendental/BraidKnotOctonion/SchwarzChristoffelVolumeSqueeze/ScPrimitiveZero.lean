import QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze.ConcaveHermiteHadamard

/-!
# `SchwarzChristoffelVolumeSqueeze`, step 2 of 12: `scPrimitive_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SchwarzChristoffelVolumeSqueeze.lean`.

Archimedean step: T1 scPrimitive_zero
-/

set_option autoImplicit false
namespace QOU.Knot.SchwarzChristoffelVolumeSqueeze
open Real MeasureTheory Filter Topology
open scoped BigOperators
open QOU.Core.ConcaveHermiteHadamardStagedCut
open QOU.Knot
open QOU.Knot.FigureEightVolume

/-! ## §2. Strict Concavity of $g(\theta) = \log(2\sin\theta)$ Across All of $(0, \pi)$ -/

/-- Unit-circle Schwarz–Christoffel half-log chord density $g(\theta) = \log(2\sin\theta)$. -/
noncomputable def scHalfLogChord (θ : ℝ) : ℝ :=
  Real.log (2 * Real.sin θ)

/-- Lobachevsky / Clausen primitive $G(x) = -\frac{1}{2}\mathrm{clausen}(2x)$ of `scHalfLogChord`. -/
noncomputable def scPrimitive (x : ℝ) : ℝ :=
  -clausen (2 * x) / 2

@[simp]
theorem scPrimitive_zero : scPrimitive 0 = 0 := by
  simp [scPrimitive]

end QOU.Knot.SchwarzChristoffelVolumeSqueeze
