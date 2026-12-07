import QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal.DirectRungClosureFails

/-!
# `KenyonChainKronReal`, step 8 of 11: `direct_rung_closure_fails_q`

Split from `QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KenyonChainKronReal.lean`.

Archimedean step: T3 direct_rung_closure_fails_q
-/

namespace QOU.MassTheory.MTower.KenyonChainKron

open MathlibExt.Electrical.Ladder Filter Topology Real

variable {q : ℝ}
theorem direct_rung_closure_fails_q (hq : 1 < q) (hq2 : q ≤ 3 / 2) :
    Real.arctan 1 + 2 * Real.arctan (q + q⁻¹ - 2) < π / 2 := by
  have hq0 : 0 < q := by linarith
  have hm : q + q⁻¹ - 2 = (q - 1) ^ 2 / q := by field_simp; ring
  have hm0 : 0 ≤ q + q⁻¹ - 2 := by rw [hm]; positivity
  have hm1 : q + q⁻¹ - 2 ≤ 1 / 4 := by
    rw [hm, div_le_iff₀ hq0]; nlinarith
  apply direct_rung_closure_fails hm0
  nlinarith

/-! ### The strip angle (K4)

The critical rectangular strip of `KenyonChainKron.lean` (K4) needs `2 tan² θ = [2] − 2`. For
`q > 1` the root `t = √(([2] − 2)/2) > 0` exists (`stripTan_pos`, `stripTan_mass`), and the angle
`θ = arctan t` has `cos² θ = 2/[2] = 1/cosh(ln q)` (`cos_sq_stripAngle`): `cos² θ = sin Π(λ)`,
with `Π` the angle of parallelism of the block's item 3 (`sin Π(λ) = sech λ`). -/

end QOU.MassTheory.MTower.KenyonChainKron
