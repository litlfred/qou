import QOU.Transcendental.Observations.CoulombFormDomain.ToL2Core

/-!
# CoulombFormDomain: `core_inner`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 core_inner
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- **The weak equation**: `⟨v, w⟩ = ⟨(H + c) v, w⟩_{L²}`. -/
theorem core_inner (hκ : κ ≠ 0) {p : ℝ} (hp : 0 < p) (P : ℝ[X]) (w : formSpace ℓ β κ) :
    ⟪core ℓ β κ hp P, w⟫ = ⟪expL2 hp (X ^ ℓ * hamPoly ℓ β κ p P), toL2 ℓ β κ w⟫ := by
  have hκ' : (κ : ℂ) ≠ 0 := by exact_mod_cast hκ
  have h := w.2 p hp (lowPoly β p P)
  have e : X ^ ℓ * hamPoly ℓ β κ p P
      = dualPoly ℓ β p (lowPoly β p P) + C (κ ^ 2) * (X ^ (ℓ + 1) * P) := hamPoly_eq_dual ℓ β κ p P
  rw [Submodule.coe_inner, WithLp.prod_inner_apply, toL2_apply, e, expL2_add, expL2_smul]
  show ⟪(corePair ℓ β κ hp P).fst, (w : Pair).fst⟫ + ⟪(corePair ℓ β κ hp P).snd, (w : Pair).snd⟫ = _
  rw [corePair_fst, corePair_snd]
  simp only [inner_add_left, inner_smul_left, inner_smul_right, Complex.conj_ofReal]
  rw [← h]
  push_cast
  field_simp

end QOU.Transcendental.Observations.CoulombFormDomain
