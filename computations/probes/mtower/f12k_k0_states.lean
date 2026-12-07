/-
F12k: the mass as an element of K₀(Rep U_q(sl₂)), and the classification of its scalar states.

K₀ has basis [V_k], k ∈ ℕ, with Clebsch–Gordan [V₁]·[V_{k+1}] = [V_{k+2}] + [V_k]. A state is an
additive map φ with φ[V₀] = 1; we record it by its values φ k := φ[V_k].

Proved here (sorry-free):
* S1 `multiplicative_state_forced`: if φ respects the product (CG) and φ 0 = 1, then
  φ k = [k+1]_δ with δ = φ 1. A multiplicative state is FORCED by its value on V₁.
* S2 `qdim_bridge`: with δ = q + q⁻¹, [k+1]_δ = (q^{k+1} − q^{−(k+1)})/(q − q⁻¹) = qdim V_k.
  Pivotal dimension of V₁ ⇒ quantum dimension of every V_k.
* S3 `classical_dim`: δ = 2 (q = 1) gives [k+1]_2 = k + 1, the classical dimension.
* S4 (cited, not repeated): F12h `F12h.trz_e_eq_iff` (computations/probes/mtower/
  f12h_trace_h2.lean, merged #10587). On H₂ the symmetric idempotent gets 1/P_{S₂}(q²) iff
  t(T) = 0, the symmetrising (Frobenius) axiom. That state lives on H₂, not on K₀.
* S5 `q_one_states_differ`: at q = 1 the Frobenius value on the symmetric idempotent of H₂ is
  1/2, while the normalised dimension state there is qdim V₂ / qdim(V₁)² = 3/4. They differ, so
  "the states coincide at q = 1" FAILS for τ₀ and holds only for qdim versus classical dim (S3).
-/
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

namespace F12k

/-- Chebyshev q-integers: [0] = 0, [1] = 1, [n+2] = δ[n+1] − [n]. -/
def qi {R : Type*} [CommRing R] (δ : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => δ * qi δ (n + 1) - qi δ n

/-- S1: a K₀-multiplicative state is determined by δ = φ 1. -/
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

/-- S2: the pivotal value δ = q + q⁻¹ gives the quantum dimension. -/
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

/-- S3: at δ = 2 (q = 1) the state is the classical dimension. -/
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

/-- S5: at q = 1 the Frobenius value 1/2 differs from the normalised dimension value
qdim V₂ / qdim(V₁)² = 3/4. -/
theorem q_one_states_differ :
    (1 : ℚ) / (1 + 1 ^ 2) ≠ (qi (2 : ℚ) 3) / (qi (2 : ℚ) 2) ^ 2 := by
  rw [classical_dim, classical_dim]; norm_num

end F12k
