import QOU.Transcendental.Observations.CoulombFormDomain.SndLApply

/-!
# CoulombFormDomain: `isClosed_formSpace`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 isClosed_formSpace
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- **The form space**: `(x, y)` with `x = (D₀ + β) u`, `y = κ u` in the weak sense. -/
noncomputable def formSpace (ℓ : ℕ) (β κ : ℝ) : Submodule ℂ Pair where
  carrier := {w | ∀ (q : ℝ) (hq : 0 < q) (Q : ℝ[X]),
    (κ : ℂ) * ⟪expL2 hq (X ^ (ℓ + 1) * Q), w.fst⟫ = ⟪expL2 hq (dualPoly ℓ β q Q), w.snd⟫}
  add_mem' h1 h2 q hq Q := by
    simp only [WithLp.add_fst, WithLp.add_snd, inner_add_right, mul_add, h1 q hq Q, h2 q hq Q]
  zero_mem' q hq Q := by simp
  smul_mem' a w h q hq Q := by
    simp only [WithLp.smul_fst, WithLp.smul_snd, inner_smul_right]
    linear_combination a * h q hq Q

theorem isClosed_formSpace : IsClosed (formSpace ℓ β κ : Set Pair) := by
  have : (formSpace ℓ β κ : Set Pair) = ⋂ (q : ℝ) (hq : 0 < q) (Q : ℝ[X]),
      {w | (κ : ℂ) * ⟪expL2 hq (X ^ (ℓ + 1) * Q), w.fst⟫ = ⟪expL2 hq (dualPoly ℓ β q Q), w.snd⟫} := by
    ext w; simp [formSpace]
  rw [this]
  exact isClosed_iInter fun q => isClosed_iInter fun hq => isClosed_iInter fun Q =>
    isClosed_eq (by fun_prop) (by fun_prop)

end QOU.Transcendental.Observations.CoulombFormDomain
