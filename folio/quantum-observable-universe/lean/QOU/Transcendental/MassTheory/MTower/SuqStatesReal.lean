import QOU.MassTheory.MTower.SuqStates
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal

/-!
# Archimedean `∑'` Specialisation of `SuqStates` (`ℝ`)

Archimedean boundary half (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/SuqStates.lean`.
-/

set_option autoImplicit false

namespace QOU.MTower.SuqStates

open QOU.MTower.ColourFidelity

noncomputable def stateApply (φ m : ℕ → ℝ) : ℝ := ∑' k, φ k * m k

theorem scalar_specialisation (q : ℝ) (x : ℕ → ℝ) :
    stateApply (markovState q) (massK0 (slotF q) x) = towerMassS q x := rfl

theorem towerMassS_eq_markov_slotMapS (q : ℝ) (x : ℕ → ℝ) :
    towerMassS q x = stateApply (markovState q) (slotMapS (slotF q) x) := rfl

theorem markovState_not_multiplicative (q : ℝ) (hq : 1 < q) :
    markovState q 1 * markovState q 1 ≠ markovState q 2 + markovState q 0 := by
  have hq0 : 0 < q := by linarith
  have hd : 0 < q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have h2 : (0 : ℝ) < q + q⁻¹ := by positivity
  have h1 : markovState q 1 = 1 := by
    unfold markovState colourWeight
    have e : q ^ (1 + 1) - q⁻¹ ^ (1 + 1) = (q - q⁻¹) * (q + q⁻¹) := by ring
    rw [e, pow_one, mul_div_cancel_left₀ _ hd.ne', div_self h2.ne']
  have hpos : 0 < markovState q 2 := by
    unfold markovState colourWeight
    have : 0 < q ^ (2 + 1) - q⁻¹ ^ (2 + 1) := by
      have : q⁻¹ ^ (2 + 1) < q ^ (2 + 1) := by
        apply pow_lt_pow_left₀ (by linarith [inv_lt_one_of_one_lt₀ hq]) (by positivity) (by norm_num)
      linarith
    positivity
  rw [h1, markovState_zero q hq]
  linarith

end QOU.MTower.SuqStates
