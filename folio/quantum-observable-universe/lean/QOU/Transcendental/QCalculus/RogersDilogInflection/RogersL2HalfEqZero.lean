import QOU.Transcendental.QCalculus.RogersDilogInflection.RogersL2BracketReflect

/-!
# `RogersDilogInflection`, step 2 of 3: `rogersL2_half_eq_zero`

Split from `QOU.Transcendental.QCalculus.RogersDilogInflection` so that each module carries one archimedean step
(issue #12834). The file's overview is in `RogersDilogInflection.lean`.

Archimedean step: T1 rogersL2_half_eq_zero
-/

namespace QOU.MassTheory

open Real

/-- **The flat trefoil shape `z = 1/2` is an inflection point of the Rogers dilogarithm:**
`L''(1/2) = 0`.  Hence the single-tetrahedron bar-even (second-order) shape correction vanishes; the
μ₀ closure's `g₂` (order `h²`) cannot come from the single modulus and must be the octahedral
`e₂` pairwise term. -/
theorem rogersL2_half_eq_zero : rogersL2 (1 / 2) = 0 := by
  unfold rogersL2
  norm_num

end QOU.MassTheory
