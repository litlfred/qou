/-
Copyright (c) 2026 litlfred. All rights reserved.
Audit: docs/audits/2026-12-18-muon-conditional-six-step.md
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! Attack A (muon conditional, 2026-12-18): algebraic part only.
The polynomial part of log|T_N(4₁)| is Vol·(N²−1)/(4π) (Park 2019; exact data N ≤ 60).
These lemmas record, ring-first and without fractions, what the two dimension charts do to it. -/

namespace QOU.MassTheory.MuonConditional.TorsionChart


/-- The second difference (step 2) of N² − 1 is the constant 8: it kills every
sub-leading polynomial term, leaving only the exponentially small remainder. -/
theorem attackA_second_diff (N : ℤ) :
    ((N + 2) ^ 2 - 1) - 2 * (N ^ 2 - 1) + ((N - 2) ^ 2 - 1) = 8 := by
  ring

/-- Chart C1 (N·ħ = 1): ħ²·(N² − 1) = 1 − ħ², i.e. the polynomial part carries an
exact relative correction −ħ² before the torsion constant is added. -/
theorem attackA_chart_C1 {R : Type*} [CommRing R] (N h : R) (hN : N * h = 1) :
    h ^ 2 * (N ^ 2 - 1) = 1 - h ^ 2 := by
  linear_combination (N * h + 1) * hN

/-- Chart C2 (m·ħ = 1 with N = m + 1): ħ²·((m+1)² − 1) = 1 + 2ħ, a first-order correction. -/
theorem attackA_chart_C2 {R : Type*} [CommRing R] (m h : R) (hm : m * h = 1) :
    h ^ 2 * ((m + 1) ^ 2 - 1) = 1 + 2 * h := by
  linear_combination (m * h + 1 + 2 * h) * hm

end QOU.MassTheory.MuonConditional.TorsionChart
