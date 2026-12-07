/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Confinement.PhotonPairPolygon
import Mathlib.RingTheory.Polynomial.Chebyshev

/-!
# Content-Block Formalisation: `prop:photon-pair-cubic`

Items 1–4 of the proposition in one declaration, from `QOU.Confinement.PhotonPairPolygon`:

1. on the two-dimensional block `V_{(2,1)}` (explicit matrices `s0`, `s1` over any commutative
   ring with `q` a unit): `tr V = −(1+h²)`, `det V = 1`, `V² + (1+h²)V + 1 = 0`, and the cubic
   `V³ = 1 + h²V − h²V²`;
2. `pow_eq_coeff`: an element satisfying the cubic with central `x` has
   `X^k = A_k + B_k X + C_k X²`;
3. `pow_mul_pow_mul_pow_expand`: the 27-word expansion of `X^a Y^b Z^c W`;
4. `V_trace_rec` and, new here, `V_trace_chebyshev`: `tr V^k = 2·T_k(t)` for any `t` with
   `2t = −(1+h²)`.

Not formalised here: that `V` acts by `1` on the two one-dimensional blocks, and the passage from
the blocks to `H₃(q)` itself, which the proof block takes from the split semisimplicity of the
generic Hecke algebra [geckpfeiffer2000].
-/

set_option autoImplicit false

namespace QOU.Confinement

open QOU.Confinement.PhotonPairPolygon Polynomial

/-- **Item 4, Chebyshev form.** If `2t = −(1+h²)` then `tr V^k = 2·T_k(t)`. -/
theorem V_trace_chebyshev {K : Type*} [CommRing K] (q : K) (hq0 : IsUnit q) (t : K)
    (ht : 2 * t = -(1 + hq q ^ 2)) (k : ℕ) :
    (V q ^ k).trace = 2 * (Chebyshev.T K (k : ℤ)).eval t := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k, ih with
    | 0, _ => simp [Matrix.trace_one]
    | 1, _ => simp [V_trace hq0, ht]
    | k + 2, ih =>
      rw [V_trace_rec hq0 k, ih (k + 1) (by omega), ih k (by omega)]
      have h2 : ((k + 2 : ℕ) : ℤ) = (k : ℤ) + 2 := by push_cast; ring
      have h1 : ((k + 1 : ℕ) : ℤ) = (k : ℤ) + 1 := by push_cast; ring
      rw [h2, h1, Chebyshev.T_add_two]
      simp only [eval_sub, eval_mul, eval_X, eval_ofNat]
      rw [← ht]; ring

/-- **`prop:photon-pair-cubic`, items 1–4.** -/
theorem photon_pair_cubic :
    -- (1) the two-dimensional block
    (∀ {K : Type*} [CommRing K] (q : K), IsUnit q →
      (V q).trace = -(1 + hq q ^ 2) ∧ (V q).det = 1 ∧
      V q * V q + (1 + hq q ^ 2) • V q + 1 = 0 ∧
      V q ^ 3 = 1 + hq q ^ 2 • V q - hq q ^ 2 • V q ^ 2) ∧
    -- (2) powers of a root of the cubic
    (∀ {S : Type*} [Ring S] {R : Type*} [CommRing R] [Algebra R S] (x : R) (X : S),
      X ^ 3 = 1 + algebraMap R S x * X - algebraMap R S x * X ^ 2 → ∀ k : ℕ,
      X ^ k = algebraMap R S (photonPairCoeff x k).1 +
        algebraMap R S (photonPairCoeff x k).2.1 * X +
        algebraMap R S (photonPairCoeff x k).2.2 * X ^ 2) ∧
    -- (3) the 27-word expansion
    (∀ {S : Type*} [Ring S] {R : Type*} [CommRing R] [Algebra R S] (x : R) (X Y Z W : S),
      X ^ 3 = 1 + algebraMap R S x * X - algebraMap R S x * X ^ 2 →
      Y ^ 3 = 1 + algebraMap R S x * Y - algebraMap R S x * Y ^ 2 →
      Z ^ 3 = 1 + algebraMap R S x * Z - algebraMap R S x * Z ^ 2 → ∀ a b c : ℕ,
      X ^ a * Y ^ b * Z ^ c * W =
        ∑ i : Fin 3, ∑ j : Fin 3, ∑ l : Fin 3,
          algebraMap R S (coeffAt x a i * coeffAt x b j * coeffAt x c l) *
            (X ^ (i : ℕ) * Y ^ (j : ℕ) * Z ^ (l : ℕ) * W)) ∧
    -- (4) trace recurrence and Chebyshev form
    (∀ {K : Type*} [CommRing K] (q : K), IsUnit q →
      (∀ k : ℕ, (V q ^ (k + 2)).trace =
        -(1 + hq q ^ 2) * (V q ^ (k + 1)).trace - (V q ^ k).trace) ∧
      (∀ t : K, 2 * t = -(1 + hq q ^ 2) → ∀ k : ℕ,
        (V q ^ k).trace = 2 * (Chebyshev.T K (k : ℤ)).eval t)) :=
  ⟨fun _ hq0 => ⟨V_trace hq0, V_det hq0, V_quadratic hq0, V_cubic hq0⟩,
    fun x X hX k => pow_eq_coeff x X hX k,
    fun x X Y Z W hX hY hZ a b c => pow_mul_pow_mul_pow_expand x X Y Z W hX hY hZ a b c,
    fun q hq0 => ⟨V_trace_rec hq0, fun t ht k => V_trace_chebyshev q hq0 t ht k⟩⟩

end QOU.Confinement
