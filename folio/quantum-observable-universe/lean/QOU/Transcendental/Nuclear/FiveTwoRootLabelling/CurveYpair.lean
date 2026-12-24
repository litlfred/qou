import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.CurveYreal

/-!
# `FiveTwoRootLabelling`, step 36 of 37: `curve_Ypair`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T1 curve_Ypair
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-- **`Y₂` and `Y₃` are roots of the curve.**

`unitCubic c Y = (Y − t)(Y² + βY + γ) + unitCubic c t` with `β = t − 2c`,
`γ = t² − 2ct + 2c + 1`; so a root of the cofactor (`pair_quadratic_zero`) is a root of
the cubic (`cubic_of_cofactor`), hence of the curve. -/
theorem curve_Ypair {x : ℂ} (hx : x.re ^ 2 + x.im ^ 2 = 1) {φ : ℝ}
    (hre : x.re = Real.cos φ) :
    curve x (Ypair φ).1 = 0 ∧ curve x (Ypair φ).2 = 0 := by
  obtain ⟨hs, hp, ht⟩ := Ypair_vieta φ
  obtain ⟨h1, h2⟩ := pair_quadratic_zero hs hp
  constructor
  · unfold curve; rw [curve_eq_unitCubic hx _, hre, cubic_of_cofactor ht h1, mul_zero]
  · unfold curve; rw [curve_eq_unitCubic hx _, hre, cubic_of_cofactor ht h2, mul_zero]

end QOU.QBeta.FiveTwoDeformedSaddle
