import QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal.TurningLimitPos

/-!
# `KenyonChainKronReal`, step 7 of 11: `direct_rung_closure_fails`

Split from `QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KenyonChainKronReal.lean`.

Archimedean step: T3 direct_rung_closure_fails
-/

namespace QOU.MassTheory.MTower.KenyonChainKron

open MathlibExt.Electrical.Ladder Filter Topology Real

variable {q : ℝ}
theorem direct_rung_closure_fails {x : ℝ} (hx : 0 ≤ x) (h : x ^ 2 + 2 * x < 1) :
    Real.arctan 1 + 2 * Real.arctan x < π / 2 := by
  have hxx : x * x < 1 := by nlinarith
  have hsum := Real.arctan_add hxx
  have hden : 0 < 1 - x * x := by linarith
  have hy : (x + x) / (1 - x * x) < 1 := by
    rw [div_lt_one hden]; nlinarith
  have h1 : (1 : ℝ) * ((x + x) / (1 - x * x)) < 1 := by linarith
  have := Real.arctan_add_arctan_lt_pi_div_two h1
  rw [← hsum] at this
  linarith

end QOU.MassTheory.MTower.KenyonChainKron
