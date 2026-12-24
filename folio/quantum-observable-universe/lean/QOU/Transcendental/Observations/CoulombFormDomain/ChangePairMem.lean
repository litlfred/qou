import QOU.Transcendental.Observations.CoulombFormDomain.ChangePairSnd

/-!
# CoulombFormDomain: `changePair_mem`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 changePair_mem
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

theorem changePair_mem (hκ : κ ≠ 0) (β' κ' : ℝ) {w : Pair} (hw : w ∈ formSpace ℓ β κ) :
    changePair β κ β' κ' w ∈ formSpace ℓ β' κ' := by
  intro q hq Q
  have hκ' : (κ : ℂ) ≠ 0 := by exact_mod_cast hκ
  have h := hw q hq Q
  have e : dualPoly ℓ β' q Q = dualPoly ℓ β q Q + C (β' - β) * (X ^ (ℓ + 1) * Q) := by
    simp only [dualPoly, C_add, C_sub]; ring
  rw [changePair_fst, changePair_snd, inner_add_right, inner_smul_right, inner_smul_right, e, expL2_add,
    expL2_smul, inner_add_left, inner_smul_left, ← h, Complex.conj_ofReal]
  push_cast
  field_simp

end QOU.Transcendental.Observations.CoulombFormDomain
