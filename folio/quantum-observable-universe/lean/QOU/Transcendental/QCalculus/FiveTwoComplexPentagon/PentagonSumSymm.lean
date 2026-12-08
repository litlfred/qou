import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.PentagonSumEqPiSqDivTwoOfRegion

/-!
# `FiveTwoComplexPentagon`, step 25 of 43: `pentagonSum_symm`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T1 pentagonSum_symm
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo

/-! ### The `x ↔ y` symmetry

The pentagon's five arguments are permuted, not changed, by `x ↔ y`
(`[x, y, a₃, a₄, a₅] ↦ [y, x, a₅, a₄, a₃]`), so the sum is symmetric. Transport
in the *second* variable is therefore the same theorem, not a new one — which
matters because reaching the 5₂ saddle needs both variables to move. -/

theorem pentagonSum_symm (y x : ℂ) : pentagonSum y x = pentagonSum x y := by
  unfold pentagonSum
  rw [mul_comm x y]
  ring

end QOU.QBeta.FiveTwoComplexPentagon
