import QOU.MassTheory.MTower.ChebyshevStates
import QOU.MassTheory.MTower.ColourFidelity

/-!
# The su_q(2)-valued mass and its states (`def:mass-tower-su-q2-valued`, `prop:mass-states-classification`)

Algebraic core (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/SuqStates.lean`,
re-exporting `ChebyshevStates` (`qi`, `multiplicative_state_forced`, `qdim_bridge`,
`classical_dim`, `frobenius_h2_iff`, `q_one_states_differ`) and proving the generic
`[CommRing R]` `K₀`-valued mass and Markov-state identities (`massK0`,
`slotMapS`, `massK0_eq_slotMapS`, `massK0_vacuum`, `stateApplyTrunc`, `markovState`,
`markovState_eq_qdim`, `markovState_zero`).

The infinite-sum evaluation layer (`stateApply`, `scalar_specialisation`,
`towerMassS_eq_markov_slotMapS`, `markovState_not_multiplicative`) lives in
`QOU/Transcendental/MassTheory/MTower/SuqStatesReal.lean`. No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.MTower.SuqStates

open QOU.Core.DenominatorFreeCommRingFormulations
open QOU.MTower.ColourFidelity

/-- **`def:mass-tower-su-q2-valued`**: the coefficient of the mass of `W` on `[V_k]`
for any slot functional `f : R → R` over `[CommRing R]`. -/
def massK0 {R : Type*} [CommRing R] (f : R → R) (x : ℕ → R) : ℕ → R :=
  fun k => f (x k) - f 1

/-- The vacuum-subtracted slot map of form S, applied coefficientwise. -/
def slotMapS {R : Type*} [CommRing R] (f : R → R) (a : ℕ → R) : ℕ → R :=
  fun k => f (a k) - f 1

theorem massK0_eq_slotMapS {R : Type*} [CommRing R] (f : R → R) (x : ℕ → R) :
    massK0 f x = slotMapS f x := rfl

theorem massK0_vacuum {R : Type*} [CommRing R] (f : R → R) :
    massK0 f (fun _ => 1) = 0 := by
  funext k; simp [massK0]

/-- Truncated stage-`N` state pairing `∑_{k < N} φ k * m k` over `[CommRing R]`. -/
def stateApplyTrunc {R : Type*} [CommRing R] (φ m : ℕ → R) (N : ℕ) : R :=
  ∑ k ∈ Finset.range N, φ k * m k

theorem scalar_specialisation_trunc {R : Type*} [CommRing R]
    (I : QouUniversalInput R) (f : R → R) (x : ℕ → R) (N : ℕ) :
    stateApplyTrunc (colourWeightUniv I) (massK0 f x) N =
      towerMassSTrunc I f x N := rfl

/-- The Markov (normalised pivotal) state `φ[V_k] = τ(P_k)` over any commutative ring
(`qi = q⁻¹`). -/
noncomputable def markovState {K : Type*} [CommRing K] (q qi : K) : ℕ → K := colourWeight q qi

/-- The Markov state is the normalised quantum dimension `[k+1] / [2]^k`, for a unit `q` with
`q − q⁻¹` a unit (over an ordered field: `1 < q`). -/
theorem markovState_eq_qdim {K : Type*} [CommRing K] (q : Kˣ) (hd : IsUnit ((q : K) - ↑q⁻¹))
    (k : ℕ) :
    markovState (q : K) ↑q⁻¹ k =
      qi ((q : K) + ↑q⁻¹) (k + 1) * Ring.inverse ((qi ((q : K) + ↑q⁻¹) 2) ^ k) := by
  rw [qdim_bridge q hd (k + 1), qi_two]
  rfl

theorem markovState_zero {K : Type*} [CommRing K] (q qi : K) (hd : IsUnit (q - qi)) :
    markovState q qi 0 = 1 := by
  simp only [markovState, colourWeight, zero_add, pow_one, pow_zero, Ring.inverse_one, mul_one]
  exact Ring.mul_inverse_cancel _ hd

end QOU.MTower.SuqStates
