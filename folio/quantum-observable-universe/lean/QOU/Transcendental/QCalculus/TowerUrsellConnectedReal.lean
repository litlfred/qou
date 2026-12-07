import QCalculus.BraidKnot.TowerUrsellConnected
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Archimedean `Real.log` Instantiation of `TowerUrsellConnected`

Archimedean boundary half (§7c / `qou-dk7p`) of `QCalculus/BraidKnot/TowerUrsellConnected.lean`:
`c · Real.log` is log-additive on nonzero reals, so its Ursell pair defect vanishes there.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.TowerUrsellConnected

/-- Example: `c · log` is log-additive on nonzero reals, so its Ursell function vanishes
there. -/
theorem ursell_log (c x y : ℝ) (hx : x ≠ 0) (hy : y ≠ 0) :
    ursell (fun t => c * Real.log t) x y = 0 := by
  simp only [ursell, Real.log_mul hx hy]
  ring

end QOU.BraidKnot.TowerUrsellConnected
