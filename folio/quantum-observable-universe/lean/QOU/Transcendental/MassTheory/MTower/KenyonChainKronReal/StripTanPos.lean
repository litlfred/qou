import QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal.StripTanMass

/-!
# `KenyonChainKronReal`, step 10 of 11: `stripTan_pos`

Split from `QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KenyonChainKronReal.lean`.

Archimedean step: T3 stripTan_pos
-/

namespace QOU.MassTheory.MTower.KenyonChainKron

open MathlibExt.Electrical.Ladder Filter Topology Real

variable {q : ℝ}
theorem stripTan_pos (hq : 1 < q) : 0 < stripTan q := by
  have hq0 : 0 < q := by linarith
  have hm : q + q⁻¹ - 2 = (q - 1) ^ 2 / q := by field_simp; ring
  apply Real.sqrt_pos.mpr
  rw [hm]
  have : 0 < q - 1 := by linarith
  positivity

end QOU.MassTheory.MTower.KenyonChainKron
