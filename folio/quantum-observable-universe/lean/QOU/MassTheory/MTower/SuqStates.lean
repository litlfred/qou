import QOU.MassTheory.MTower.ColourFidelity
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# The su_q(2)-valued mass and its states (`def:mass-tower-su-q2-valued`, `prop:mass-states-classification`)

Owner, 2026-12-01: "can we fornaluize in paper in useful way? ulti-dimensional mass functional th.
w/ the suq2 or so". The mass of a word is the element of K₀(Rep U_q(sl₂)) ⊗ ℝ = ⊕_k ℝ·[V_k] whose
coefficient on [V_k] is the colour-`k` slot value `f(x_k) − f(1)`. A scalar mass is a state on it.
We record an element of K₀ ⊗ R, or a state, by its values on the basis `[V_k]` (a function `ℕ → R`).

Algebraic facts (generic commutative ring or field, AGENTS.md §7c):
* `multiplicative_state_forced`: a state that respects Clebsch–Gordan
  [V₁][V_{k+1}] = [V_{k+2}] + [V_k] and has φ[V₀] = 1 is forced by δ = φ[V₁]: φ[V_k] = [k+1]_δ.
* `qdim_bridge`: δ = q + q⁻¹ (the pivotal dimension of V₁) gives the quantum dimension.
* `classical_dim`: δ = 2 gives the classical dimension k + 1.
* `frobenius_h2_iff`: on H₂ = span{1, T}, a trace t with t(T) = z sends the symmetric idempotent
  (1 + qT)/(1 + q²) to 1/(1 + q²) iff z = 0, the symmetrising (Frobenius) axiom.
* `q_one_states_differ`: at q = 1 the Frobenius value 1/2 differs from the normalised dimension
  value qdim V₂ / qdim(V₁)² = 3/4.

Archimedean facts (ℝ, after the substrate wall):
* `scalar_specialisation`, `towerMassS_eq_markov_slotMapS`: the Markov state applied to
  `slotMapS q x = massK0 q x` (the S-form slot map on `Σ_k [V_k] ⊗ x_k`) is `towerMassS`, the
  scalar mass of `def:mass-tower-colour-fidelity`, with no change of value (definitional).
* `massK0_vacuum`: the vacuum has K₀-valued mass zero.
* `markovState_eq_qdim`: the Markov state is the quantum dimension normalised by δ^k.
* `markovState_zero`: it is a state (φ[V₀] = 1).
* `markovState_not_multiplicative`: it is additive but NOT a ring state (φ[V₁]² ≠ φ[V₂] + φ[V₀]).

No `sorry`, no axiom.
-/

namespace QOU.MTower.SuqStates

open QOU.MTower.ColourFidelity

/-- Chebyshev q-integers: `[0] = 0`, `[1] = 1`, `[n+2] = δ[n+1] − [n]`. -/
def qi {R : Type*} [CommRing R] (δ : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => δ * qi δ (n + 1) - qi δ n

/-- A state that respects the K₀ product (Clebsch–Gordan) is forced by `δ = φ[V₁]`. -/
theorem multiplicative_state_forced {R : Type*} [CommRing R] (φ : ℕ → R) (h0 : φ 0 = 1)
    (hCG : ∀ k, φ 1 * φ (k + 1) = φ (k + 2) + φ k) : ∀ k, φ k = qi (φ 1) (k + 1) := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k, ih with
    | 0, _ => simp [qi, h0]
    | 1, _ => simp [qi]
    | n + 2, ih =>
      have e := hCG n
      have a := ih n (by omega)
      have b := ih (n + 1) (by omega)
      show φ (n + 2) = qi (φ 1) (n + 3)
      rw [show qi (φ 1) (n + 3) = φ 1 * qi (φ 1) (n + 2) - qi (φ 1) (n + 1) from rfl, ← a, ← b]
      linear_combination -e

/-- The pivotal value `δ = q + q⁻¹` gives the quantum dimension. -/
theorem qdim_bridge {R : Type*} [Field R] (q : R) (hq : q ≠ 0) (hd : q - q⁻¹ ≠ 0) :
    ∀ n, qi (q + q⁻¹) n = (q ^ n - (q ^ n)⁻¹) / (q - q⁻¹) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [qi]
    | 1, _ => simp [qi, div_self hd]
    | m + 2, ih =>
      rw [show qi (q + q⁻¹) (m + 2) = (q + q⁻¹) * qi (q + q⁻¹) (m + 1) - qi (q + q⁻¹) m from rfl,
        ih (m + 1) (by omega), ih m (by omega)]
      field_simp
      ring

/-- `δ = 2` (q = 1) gives the classical dimension. -/
theorem classical_dim {R : Type*} [CommRing R] : ∀ n, qi (2 : R) n = n := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [qi]
    | 1, _ => simp [qi]
    | m + 2, ih =>
      rw [show qi (2 : R) (m + 2) = 2 * qi 2 (m + 1) - qi 2 m from rfl, ih (m + 1) (by omega),
        ih m (by omega)]
      push_cast; ring

/-- On H₂ a trace with t(1) = 1, t(T) = z sends the symmetric idempotent `(1 + qT)/(1 + q²)` to
`(1 + qz)/(1 + q²)`. It is `1/(1 + q²) = 1/P_{S₂}(q²)` iff z = 0, the symmetrising axiom. -/
theorem frobenius_h2_iff {R : Type*} [Field R] (q z : R) (hq : q ≠ 0) (hP : 1 + q ^ 2 ≠ 0) :
    (1 + q * z) / (1 + q ^ 2) = 1 / (1 + q ^ 2) ↔ z = 0 := by
  constructor
  · intro h
    rw [div_eq_div_iff hP hP] at h
    have h2 : 1 + q * z = 1 := mul_right_cancel₀ hP h
    have : q * z = 0 := by linear_combination h2
    exact (mul_eq_zero.mp this).resolve_left hq
  · rintro rfl; simp

/-- At q = 1: the Frobenius value `1/2` ≠ the normalised dimension value `3/4`. -/
theorem q_one_states_differ :
    (1 : ℚ) / (1 + 1 ^ 2) ≠ (qi (2 : ℚ) 3) / (qi (2 : ℚ) 2) ^ 2 := by
  rw [classical_dim, classical_dim]; norm_num

/-- **`def:mass-tower-su-q2-valued`**: the coefficient of the mass of `W` on `[V_k]`. -/
noncomputable def massK0 (q : ℝ) (x : ℕ → ℝ) : ℕ → ℝ :=
  fun k => slotF q (x k) - slotF q 1

/-- The vacuum-subtracted slot map of form S, applied coefficientwise to an element
`Σ_k [V_k] ⊗ a_k` of K₀ ⊗ (slot arguments). -/
noncomputable def slotMapS (q : ℝ) (a : ℕ → ℝ) : ℕ → ℝ :=
  fun k => slotF q (a k) - slotF q 1

/-- The K₀-valued mass is the slot map applied to `Σ_k [V_k] ⊗ x_k(W)`. -/
theorem massK0_eq_slotMapS (q : ℝ) (x : ℕ → ℝ) : massK0 q x = slotMapS q x := rfl

/-- The vacuum `x_k = 1` for all k has K₀-valued mass zero. -/
theorem massK0_vacuum (q : ℝ) : massK0 q (fun _ => 1) = 0 := by
  funext k; simp [massK0]

/-- A state applied to an element of K₀ ⊗ ℝ. -/
noncomputable def stateApply (φ m : ℕ → ℝ) : ℝ := ∑' k, φ k * m k

/-- The Markov (normalised pivotal) state: `φ[V_k] = τ(P_k)`. -/
noncomputable def markovState (q : ℝ) : ℕ → ℝ := colourWeight q

theorem scalar_specialisation (q : ℝ) (x : ℕ → ℝ) :
    stateApply (markovState q) (massK0 q x) = towerMassS q x := rfl

/-- **Restatement of `def:mass-tower-colour-fidelity`.** The scalar mass is
`φ_Markov ∘ (slot map S)` applied to `Σ_k [V_k] ⊗ x_k(W)`; it is equal, not merely
equivalent, to the current scalar definition `towerMassS`. -/
theorem towerMassS_eq_markov_slotMapS (q : ℝ) (x : ℕ → ℝ) :
    towerMassS q x = stateApply (markovState q) (slotMapS q x) := rfl

theorem qi_two {R : Type*} [CommRing R] (δ : R) : qi δ 2 = δ := by simp [qi]

theorem markovState_eq_qdim (q : ℝ) (hq : 1 < q) (k : ℕ) :
    markovState q k = qi (q + q⁻¹) (k + 1) / (qi (q + q⁻¹) 2) ^ k := by
  have hq0 : q ≠ 0 := by positivity
  have hd : q - q⁻¹ ≠ 0 := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  rw [qdim_bridge q hq0 hd, qi_two]
  unfold markovState colourWeight
  rw [inv_pow]

theorem markovState_zero (q : ℝ) (hq : 1 < q) : markovState q 0 = 1 := by
  have hd : q - q⁻¹ ≠ 0 := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  simp [markovState, colourWeight, div_self hd]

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
