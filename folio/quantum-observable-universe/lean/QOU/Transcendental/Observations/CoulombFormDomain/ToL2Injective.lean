import QOU.Transcendental.Observations.CoulombFormDomain.CoreInner

/-!
# CoulombFormDomain: `toL2_injective`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 toL2_injective
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

theorem toL2_injective (hκ : κ ≠ 0) {w : formSpace ℓ β κ} (h : toL2 ℓ β κ w = 0) : w = 0 := by
  have hκ' : (κ : ℂ) ≠ 0 := by exact_mod_cast hκ
  have h2 : (w : Pair).snd = 0 := by
    rw [toL2_apply] at h; exact (eq_zero_or_eq_zero_of_smul_eq_zero h).resolve_left (inv_ne_zero hκ')
  have h1 : (w : Pair).fst = 0 := eq_zero_of_inner one_pos (ℓ + 1) fun Q => by
    have := w.2 1 one_pos Q
    rw [h2, inner_zero_right] at this
    exact (mul_eq_zero.1 this).resolve_left hκ'
  ext1
  exact WithLp.ofLp_injective 2 (Prod.ext h1 h2)

end QOU.Transcendental.Observations.CoulombFormDomain
