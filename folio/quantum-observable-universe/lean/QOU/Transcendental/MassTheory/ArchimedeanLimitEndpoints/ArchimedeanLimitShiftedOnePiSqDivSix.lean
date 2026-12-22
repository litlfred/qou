import QOU.Transcendental.MassTheory.ArchimedeanLimitEndpoints.ArchimedeanLimitShiftedOne
import QOU.Transcendental.MassTheory.ArchimedeanLimitNegative
import QOU.Transcendental.MassTheory.ArchimedeanLimitNegative.ArchimedeanLimitNegIoo

/-!
# `ArchimedeanLimitEndpoints`, step 5 of 5: `archimedeanLimit_shifted_one_pi_sq_div_six`

Split from `QOU.Transcendental.MassTheory.ArchimedeanLimitEndpoints` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 archimedeanLimit_shifted_one_pi_sq_div_six
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.QPochhammer

/-- **Basel-constant form of the shifted-index `x = 1` Faddeev limit (`ζ(2) = π²/6`).** -/
theorem archimedeanLimit_shifted_one_pi_sq_div_six :
    ∀ ε > (0 : ℝ),
      ∃ δ > (0 : ℝ), ∀ (q : ℝ) (n : ℕ),
        (1 - δ < q) ∧ (q < 1) ∧ (n : ℝ) * (1 - q) > δ⁻¹ →
          ‖(1 - q) * Real.log (partialProductShiftedOne q n) - Real.pi ^ 2 / 6‖ < ε := by
  rw [← LiTwo_one]
  exact archimedeanLimit_shifted_one


end QOU.Archimedean
