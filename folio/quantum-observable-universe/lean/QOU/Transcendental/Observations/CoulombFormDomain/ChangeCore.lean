import QOU.Transcendental.Observations.CoulombFormDomain.ChangePairMem

/-!
# CoulombFormDomain: `change_core`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 change_core
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- The change of norm, on the form spaces: the same functions `u`. -/
noncomputable def change (hκ : κ ≠ 0) (β' κ' : ℝ) : formSpace ℓ β κ →L[ℂ] formSpace ℓ β' κ' :=
  ((changePair β κ β' κ').comp (formSpace ℓ β κ).subtypeL).codRestrict _
    fun w => changePair_mem hκ β' κ' w.2

theorem change_core (hκ : κ ≠ 0) (β' κ' : ℝ) {p : ℝ} (hp : 0 < p) (P : ℝ[X]) :
    change hκ β' κ' (core ℓ β κ hp P) = core ℓ β' κ' hp P := by
  have hκ' : (κ : ℂ) ≠ 0 := by exact_mod_cast hκ
  ext1
  refine WithLp.ofLp_injective 2 (Prod.ext ?_ ?_)
  · show (changePair β κ β' κ' (corePair ℓ β κ hp P)).fst = _
    rw [changePair_fst, corePair_fst, corePair_snd, smul_smul]
    show _ = (corePair ℓ β' κ' hp P).fst
    rw [corePair_fst, show (((β' - β) / κ : ℝ) : ℂ) * κ = ((β' - β : ℝ) : ℂ) by push_cast; field_simp, ← expL2_smul,
      ← expL2_add]
    congr 1
    simp only [lowPoly, C_sub]; ring
  · show (changePair β κ β' κ' (corePair ℓ β κ hp P)).snd = _
    show _ = (corePair ℓ β' κ' hp P).snd
    rw [changePair_snd, corePair_snd, corePair_snd, smul_smul]
    congr 1; push_cast; field_simp

end QOU.Transcendental.Observations.CoulombFormDomain
