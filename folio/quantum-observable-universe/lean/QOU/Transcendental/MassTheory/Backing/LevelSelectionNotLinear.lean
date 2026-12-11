import QOU.MassTheory.Backing.LevelSelectionNotLinear
import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Level selection is not linear (`prop:level-selection-not-linear`), at `r = √2`

The statement's constants are `r = √2`, `c = 1/30`.  Items 1 and 2 and the cleared form of
item 3 (`c·r^k ≤ M·A`) hold over any archimedean ordered commutative ring
(`QOU.MassTheory.Backing.LevelSelectionNotLinear.level_selection_not_linear`); here they are
read over `ℝ`, and item 3 is put in the logarithmic form `k ≤ log_r((M/c)·A)`.

Archimedean step: T2 level_selection_not_linear_sqrt2 (`log_{√2}` is the inverse of the
integer-power tower `k ↦ (√2)^k`, read at a real point).

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/level-selection-not-linear.md
-/

namespace QOU.Transcendental.MassTheory.Backing.LevelSelectionNotLinear

/-- **Proposition (`prop:level-selection-not-linear`)** with the statement's constants
`r = √2`, `c = 1/30`. -/
theorem level_selection_not_linear_sqrt2 {w : ℕ → ℝ}
    (hw : ∀ k, 3 ≤ k → (1 / 30 : ℝ) * Real.sqrt 2 ^ k ≤ w k) :
    (∀ M : ℝ, (∀ A : ℕ, 1 ≤ A → w A ≤ M * (A : ℝ)) → False)
    ∧ (∀ M : ℝ, (∀ A : ℕ, 3 ≤ A → w (A * (A - 1) / 2) ≤ M * (A : ℝ)) → False)
    ∧ (∀ (M : ℝ) (A k : ℕ), 3 ≤ k → w k ≤ M * (A : ℝ) →
        (k : ℝ) ≤ Real.logb (Real.sqrt 2) ((M / (1 / 30)) * A)) := by
  have hr : 1 < Real.sqrt 2 := by
    rw [show (1 : ℝ) = Real.sqrt 1 by simp]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  have hc : (0 : ℝ) < 1 / 30 := by norm_num
  obtain ⟨h1, h2, h3⟩ :=
    QOU.MassTheory.Backing.LevelSelectionNotLinear.level_selection_not_linear hr hc hw
  refine ⟨h1, h2, fun M A k hk hext => ?_⟩
  have hb := h3 M A k hk hext
  have hpow : 0 < Real.sqrt 2 ^ k := pow_pos (by linarith) k
  have hle : Real.sqrt 2 ^ k ≤ (M / (1 / 30)) * A := by
    rw [div_mul_eq_mul_div, le_div_iff₀ hc]; linarith
  rw [Real.le_logb_iff_rpow_le hr (hpow.trans_le hle), Real.rpow_natCast]
  exact hle

end QOU.Transcendental.MassTheory.Backing.LevelSelectionNotLinear
