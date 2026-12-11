import QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate.WedgeAtSubLtChordBeta

/-!
# `ObtuseWedgeDegenerate`, step 13 of 18: `perp_three_angle_relation`

Split from `QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseWedgeDegenerate.lean`.

Archimedean step: T1 perp_three_angle_relation
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **The three-angle `perp` relation.**  Three linear functionals on a
two-dimensional space satisfy one relation; written at directions
`φ − p`, `φ`, `φ + q` its coefficients are `sin q`, `−sin(p+q)`, `sin p`.
`perp_sign_relation` is this identity at the triangle's own angles. -/
theorem perp_three_angle_relation (φ p q : ℝ) (w : ℝ × ℝ) :
    Real.sin q * (-(w.1 * Real.sin (φ - p)) + w.2 * Real.cos (φ - p))
      - Real.sin (p + q) * (-(w.1 * Real.sin φ) + w.2 * Real.cos φ)
      + Real.sin p * (-(w.1 * Real.sin (φ + q)) + w.2 * Real.cos (φ + q)) = 0 := by
  simp only [Real.sin_sub, Real.cos_sub, Real.sin_add, Real.cos_add]
  ring

end QOU.Archimedean.HyperbolicVolume
