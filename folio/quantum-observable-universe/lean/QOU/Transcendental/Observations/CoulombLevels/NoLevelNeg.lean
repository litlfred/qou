import QOU.Transcendental.Observations.CoulombLevels.NoLevel

/-!
# CoulombLevels: `no_level_neg`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLevels`.

Archimedean step: T3 no_level_neg
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombLevels

open MeasureTheory Set Polynomial InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- **No level at `−q²` off the ladder.** -/
theorem no_level_neg (hκ : κ ≠ 0) {q : ℝ} (hq : 0 < q) (hs : β ^ 2 + κ ^ 2 - q ^ 2 ≠ 0)
    (hn : ∀ n : ℕ, q * (n + ((ℓ : ℝ) + 1)) ≠ ((ℓ : ℝ) + 1) * β) {e : formSpace ℓ β κ}
    (he : green (toL2 ℓ β κ) e = (β ^ 2 + κ ^ 2 - q ^ 2)⁻¹ • e) : e = 0 := by
  refine toL2_injective hκ (eq_zero_of_lag (ℓ := ℓ) hq fun n => ?_)
  have h := core_defect hκ hq n e
  rw [eigen_defect hs he, inner_zero_right, eq_comm, mul_eq_zero, Complex.ofReal_eq_zero] at h
  exact h.resolve_left (mul_ne_zero two_ne_zero (sub_ne_zero.2 (hn n)))

end QOU.Transcendental.Observations.CoulombLevels
