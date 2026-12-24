import QOU.Transcendental.Observations.CoulombLevels

/-!
# CoulombGap: `S_defect`

One archimedean statement of `QOU.Transcendental.Observations.CoulombGap`.

Archimedean step: T3 S_defect
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombGap

open MeasureTheory Set Polynomial InnerProductSpace
open QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution
open QOU.Transcendental.Observations.CoulombLevels

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- The Laguerre function `n` of scale `q` in the form space. -/
noncomputable abbrev lagState (ℓ : ℕ) (β κ : ℝ) {q : ℝ} (hq : 0 < q) (n : ℕ) : formSpace ℓ β κ :=
  core ℓ β κ hq (lg ℓ q n)

theorem S_defect (hκ : κ ≠ 0) {q : ℝ} (hq : 0 < q) (m n : ℕ) :
    ⟪lagState ℓ β κ hq m, lagState ℓ β κ hq n - (β ^ 2 + κ ^ 2 - q ^ 2) • green (toL2 ℓ β κ) (lagState ℓ β κ hq n)⟫
      = if m = n then ((defect ℓ β q n * radWt ℓ hq n : ℝ) : ℂ) else 0 := by
  rw [core_defect hκ, toL2_core hκ, lag_inner]
  split_ifs with h
  · rw [h]; push_cast; ring
  · rw [mul_zero]

end QOU.Transcendental.Observations.CoulombGap
