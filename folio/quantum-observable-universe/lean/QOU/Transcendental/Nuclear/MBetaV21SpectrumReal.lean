/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.Nuclear.MBetaV21SpectrumReal.ZCNeSeminormalD1AtFour
import QOU.Nuclear.MBetaV21Spectrum
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Trigonometric `UnitCirclePair` Exclusions for `MBetaV21` (`ℝ` Companion)

States `UnitCirclePair M α` (`M.trace = 2 * Real.cos α ∧ M.det = 1`) and proves the four
determinant exclusions (`not_unitCirclePair_T_pp`, `not_unitCirclePair_T_nn`,
`not_unitCirclePair_T_mix`, `not_unitCirclePair_Delta_beta`) plus `zC_ne_seminormal_d1_at_four`
(`epic qou-dk7p`).

This file is split into a chain under `MBetaV21SpectrumReal/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

Archimedean step: T3 not_unitCirclePair_of_det_ne_one
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.QBeta.MBetaV21

open Matrix

/-- `M` carries the unit-circle pair `{e^{±iα}}`. -/
def UnitCirclePair (M : Matrix (Fin 2) (Fin 2) ℝ) (α : ℝ) : Prop :=
  M.trace = 2 * Real.cos α ∧ M.det = 1

theorem not_unitCirclePair_of_det_ne_one
    {M : Matrix (Fin 2) (Fin 2) ℝ} (hM : M.det ≠ 1) :
    ¬ ∃ α, UnitCirclePair M α := by
  rintro ⟨α, -, hdet⟩; exact hM hdet
end QOU.QBeta.MBetaV21
