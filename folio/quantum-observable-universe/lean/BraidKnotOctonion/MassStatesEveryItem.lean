import QOU.MassTheory.MTower.SuqStates
import HeckeTemperleyLieb.TauStructureConstants
import HeckeTemperleyLieb.TrivialCentralIdempotent
import Mathlib.Tactic.Module

/-!
# States on the representation ring and the symmetrising trace: every item

`prop:mass-states-classification`. The five items in one theorem, over commutative rings. The Hecke algebra
`H_{n+1}` is `IwahoriHecke R (q²) n`, whose generators are `σ_i = q T_i` for the page's `T_i`, `(T_i - q)(T_i + q⁻¹) = 0`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MassStates

open QOU.MTower.SuqStates QOU.Hecke.TwBasis QOU.BraidKnot.TrivialCentralIdempotent
open QOU.Hecke.SymmetricCoxeter (permCoxeterSystem s)
open QOU.Hecke.IwahoriHecke (σ)

universe u

section Hecke

variable {K : Type u} [CommRing K] {Q : K} {n : ℕ}

/-- The symmetrising trace of the symmetriser is `1`: only `T_1` counts. -/
theorem tau_x : tau K Q n (x K Q n) = 1 := by
  have hx : x K Q n = ∑ w : Equiv.Perm (Fin (n + 1)), Tw K Q n w := rfl
  rw [hx, map_sum, Finset.sum_congr rfl fun w _ => tau_Tw K Q n w, Finset.sum_ite_eq' Finset.univ, if_pos (Finset.mem_univ _)]

/-- The symmetrising trace of the symmetric idempotent of `H_{n+1}` is `1/P(Q)`. -/
theorem tau_e (pinv : K) : tau K Q n (e (q := Q) (n := n) pinv) = pinv := by
  rw [e, map_smul, tau_x, smul_eq_mul, mul_one]

theorem poincare_one : poincare K Q 1 = 1 + Q := by
  have h : (Finset.univ : Finset (Equiv.Perm (Fin 2))) = {1, s 1 0} := by decide
  unfold poincare
  rw [h, Finset.sum_pair (by decide), CoxeterSystem.length_one, ← permCoxeterSystem_simple, CoxeterSystem.length_simple,
    pow_zero, pow_one]

theorem x_one : x K Q 1 = 1 + σ K Q 1 0 := by
  have h : (Finset.univ : Finset (Equiv.Perm (Fin 2))) = {1, s 1 0} := by decide
  have hx : x K Q 1 = ∑ w : Equiv.Perm (Fin 2), Tw K Q 1 w := rfl
  rw [hx, h, Finset.sum_pair (by decide), Tw_simple, Tw_one]

/-- A linear functional on `H_2` is determined by its values on `1` and `σ`. -/
theorem h2_ext {t t' : QOU.Hecke.IwahoriHecke K Q 1 →ₗ[K] K} (h1 : t 1 = t' 1) (hσ : t (σ K Q 1 0) = t' (σ K Q 1 0)) :
    t = t' := by
  refine (basisTwOfField K Q 1).ext fun w => ?_
  rw [coe_basisTwOfField]
  have h : ∀ w : Equiv.Perm (Fin 2), w = 1 ∨ w = s 1 0 := by decide
  rcases h w with rfl | rfl
  · rw [Tw_one]; exact h1
  · rw [Tw_simple]; exact hσ

theorem tau_σ : tau K Q 1 (σ K Q 1 0) = 0 := by
  rw [← Tw_simple, tau_Tw, if_neg (by decide)]

end Hecke

/-- **`prop:mass-states-classification`, every item.** A state on `K₀(Rep U_q(sl₂))` that respects the product is a
sequence `φ k = φ[V_k]` with `φ 0 = 1` and `φ 1 φ (k+1) = φ (k+2) + φ k`.
(1) `φ k = [k+1]_δ` with `δ = φ 1`, over every commutative ring.
(2) If `δ = q + q⁻¹`, then `φ k (q - q⁻¹) = q^{k+1} - q^{-(k+1)}`, and `φ k / δ^k` is the Markov weight `τ(P_k)`. The equation
`τ(P_1)² = τ(P_2) + τ(P_0)` holds exactly when `q² + 1 + q⁻² = 0`, so never over an ordered ring.
(3) If `δ = 2`, then `φ k = k + 1`.
(4) On `H_2(q)`, with `T = q⁻¹ σ` and `(T - q)(T + q⁻¹) = 0`: a linear `t` with `t 1 = 1` sends the idempotent `(1 + qT)/(1 + q²)` to
`1/(1 + q²)` iff `t T = 0`, iff `t` is the symmetrising trace. On every `H_{n+1}(q)` the symmetrising trace is a trace with
`τ₀(T_w) = δ_{w,1}`, and it sends the idempotent `e = P⁻¹ ∑ q^{ℓ(w)} T_w` to `1/P`, `P = ∑ q^{2ℓ(w)}`.
(5) At `q = 1` over a nontrivial ring with `1/2`, the first value on `H_2` is `1/2`, and `φ 2 / (φ 1)² = 3/4` for `δ = 2`; they differ. -/
theorem mass_states_every_item :
    (∀ {R : Type u} [CommRing R] (φ : ℕ → R), φ 0 = 1 → (∀ k, φ 1 * φ (k + 1) = φ (k + 2) + φ k) →
      (∀ k, φ k = qi (φ 1) (k + 1)) ∧
      (∀ q : Rˣ, φ 1 = q + ((q⁻¹ : Rˣ) : R) →
        (∀ k, φ k * (q - ((q⁻¹ : Rˣ) : R)) = q ^ (k + 1) - ((q⁻¹ : Rˣ) : R) ^ (k + 1)) ∧
        (IsUnit ((q : R) - ((q⁻¹ : Rˣ) : R)) → ∀ k,
          markovState (q : R) ((q⁻¹ : Rˣ) : R) k = φ k * Ring.inverse (φ 1 ^ k))) ∧
      (φ 1 = 2 → ∀ k, φ k = k + 1)) ∧
    (∀ {R : Type u} [CommRing R] (q : Rˣ), IsUnit ((q : R) - ((q⁻¹ : Rˣ) : R)) → IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R)) →
      let τ := markovState (q : R) ((q⁻¹ : Rˣ) : R)
      (τ 1 * τ 1 = τ 2 + τ 0 ↔ (q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2 = 0) ∧
        (∀ [LinearOrder R] [IsStrictOrderedRing R], τ 1 * τ 1 ≠ τ 2 + τ 0)) ∧
    (∀ {R : Type u} [CommRing R] (q : Rˣ),
      (∀ p : R, (1 + (q : R) ^ 2) * p = 1 → ∀ t : QOU.Hecke.IwahoriHecke R ((q : R) ^ 2) 1 →ₗ[R] R, t 1 = 1 →
        let T := ((q⁻¹ : Rˣ) : R) • σ R ((q : R) ^ 2) 1 0
        let E := p • (1 + (q : R) • T)
        (T - (q : R) • 1) * (T + ((q⁻¹ : Rˣ) : R) • 1) = 0 ∧ E * E = E ∧ (t E = p ↔ t T = 0) ∧
          (t T = 0 ↔ t = tau R ((q : R) ^ 2) 1)) ∧
      ∀ n : ℕ, (∀ x y, tau R ((q : R) ^ 2) n (x * y) = tau R ((q : R) ^ 2) n (y * x)) ∧
        (∀ w, tau R ((q : R) ^ 2) n (Tw R ((q : R) ^ 2) n w) = if w = 1 then 1 else 0) ∧
        ∀ p : R, poincare R ((q : R) ^ 2) n * p = 1 →
          e (q := (q : R) ^ 2) (n := n) p * e p = e p ∧ tau R ((q : R) ^ 2) n (e p) = p) ∧
    ∀ {R : Type u} [CommRing R] [Nontrivial R] (h : R), 2 * h = 1 →
      tau R 1 1 (h • (1 + σ R 1 1 0)) = h ∧
      ∀ φ : ℕ → R, φ 0 = 1 → (∀ k, φ 1 * φ (k + 1) = φ (k + 2) + φ k) → φ 1 = 2 →
        φ 2 * (h * h) = 3 * (h * h) ∧ φ 2 * (h * h) ≠ h := by
  refine ⟨fun φ h0 hCG => ?_, fun {R} _ q hd hs => ?_, fun {R} _ q => ⟨fun p hp t ht => ?_, fun n => ⟨tau_mul_comm R _ n, tau_Tw R _ n,
    fun p hp => ⟨e_mul_e hp, tau_e p⟩⟩⟩, fun {R} _ _ h hh => ⟨?_, fun φ h0 hCG h1 => ?_⟩⟩
  · have hφ := multiplicative_state_forced φ h0 hCG
    refine ⟨hφ, fun q h1 => ⟨fun k => ?_, fun hd k => ?_⟩, fun h1 k => ?_⟩
    · rw [hφ k, h1, qdim_bridge_mul]
    · rw [markovState_eq_qdim q hd k, hφ k, h1, qi_two]
    · rw [hφ k, h1, classical_dim]; push_cast; rfl
  · have key : markovState (q : R) ((q⁻¹ : Rˣ) : R) 1 * markovState (q : R) ((q⁻¹ : Rˣ) : R) 1 =
          markovState (q : R) ((q⁻¹ : Rˣ) : R) 2 + markovState (q : R) ((q⁻¹ : Rˣ) : R) 0 ↔
        (q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2 = 0 := by
      rw [markovState_eq_qdim q hd, markovState_eq_qdim q hd, markovState_eq_qdim q hd, qi_two]
      have e3 : qi ((q : R) + ((q⁻¹ : Rˣ) : R)) 3 = (q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2 := by
        show ((q : R) + _) * qi _ 2 - qi _ 1 = _
        rw [qi_two]; show _ - (1 : R) = _
        linear_combination (2 : R) * q.mul_inv
      generalize (q : R) + ((q⁻¹ : Rˣ) : R) = δ at hs e3 ⊢
      show δ * Ring.inverse (δ ^ 1) * (δ * Ring.inverse (δ ^ 1)) =
        qi δ 3 * Ring.inverse (δ ^ 2) + qi δ 1 * Ring.inverse (δ ^ 0) ↔ _
      obtain ⟨u, hu⟩ := hs
      rw [e3, ← hu, pow_one, pow_zero, Ring.inverse_one, Ring.inverse_unit, ← Units.val_pow_eq_pow_val u 2, Ring.inverse_unit,
        Units.mul_inv, show qi (u : R) 1 = 1 from rfl, mul_one]
      rw [eq_comm, add_eq_right, Units.mul_left_eq_zero]
    refine ⟨key, fun h => ?_⟩
    have h1 := key.1 h
    have h2 := sq_nonneg (q : R)
    have h3 := sq_nonneg ((q⁻¹ : Rˣ) : R)
    linarith
  · have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    have hqT : (q : R) • (((q⁻¹ : Rˣ) : R) • σ R ((q : R) ^ 2) 1 0) = σ R ((q : R) ^ 2) 1 0 := by
      rw [smul_smul, hq, one_smul]
    have hE : p • (1 + (q : R) • (((q⁻¹ : Rˣ) : R) • σ R ((q : R) ^ 2) 1 0)) = e (q := (q : R) ^ 2) (n := 1) p := by
      rw [hqT, e, x_one]
    have hσ : σ R ((q : R) ^ 2) 1 0 * σ R ((q : R) ^ 2) 1 0 = ((q : R) ^ 2 - 1) • σ R ((q : R) ^ 2) 1 0 + ((q : R) ^ 2) • 1 := by
      have := Tw_simple_mul_self R ((q : R) ^ 2) 1 0
      rwa [Tw_simple] at this
    have hz : ∀ z : R, ((q⁻¹ : Rˣ) : R) * z = 0 ↔ z = 0 := fun z => Units.mul_right_eq_zero q⁻¹
    refine ⟨?_, ?_, ?_, ?_⟩
    · simp only [sub_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hσ]
      match_scalars <;> linear_combination (((q⁻¹ : Rˣ) : R) * q) * hq
    · rw [hE]; exact e_mul_e (by rw [poincare_one, hp])
    · rw [hqT, map_smul, map_add, ht, map_smul, smul_eq_mul, smul_eq_mul, hz]
      constructor
      · intro h1
        have h2 := congrArg (fun y => (1 + (q : R) ^ 2) * y) h1
        simp only [← mul_assoc, hp, one_mul] at h2
        exact left_eq_add.1 h2.symm |> fun h => by simpa using h
      · intro h1; rw [h1, add_zero, mul_one]
    · rw [map_smul, smul_eq_mul, hz]
      constructor
      · intro h1; exact h2_ext (by rw [ht, tau_one]) (by rw [h1, tau_σ])
      · rintro rfl; exact tau_σ
  · rw [← x_one, map_smul, tau_x, smul_eq_mul, mul_one]
  · have h2 : φ 2 = 3 := by have := hCG 0; rw [zero_add, zero_add, h1, h0] at this; linear_combination -this
    refine ⟨by rw [h2], fun h3 => ?_⟩
    rw [h2] at h3
    have : (1 : R) = 0 := by linear_combination 4 * h3 + (2 - 3 * (2 * h + 1)) * hh
    exact one_ne_zero this

end QOU.BraidKnot.MassStates
