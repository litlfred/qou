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

Item 1 is also stated on the one-dimensional blocks (`scalar_block_cubic`) and on the product
`K × K × M₂(K)` of the three blocks (`bs0`, `bs1` satisfy the Hecke relations there; `bV_eq`,
`bV_cubic`). The cubic in the Hecke algebra itself, for any two neighbouring generators,
is `braid_pair_cubic`.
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

/-! ### The one-dimensional blocks and the product of the three blocks -/

section Blocks

variable {K : Type*} [CommRing K]

local notation "inv" => Ring.inverse

/-- **One-dimensional block.** If `σ₀` and `σ₁` act by the same scalar `c` and `σ₁⁻¹` by `c'`
with `c · c' = 1`, then `V = σ₀σ₁⁻¹` acts by `1`, which satisfies the cubic for every `x`. -/
theorem scalar_block_cubic (c c' x : K) (hc : c * c' = 1) :
    c * c' = 1 ∧ (c * c') ^ 3 = 1 + x * (c * c') - x * (c * c') ^ 2 := by
  refine ⟨hc, ?_⟩; rw [hc]; ring

/-- The product of the three blocks of `H₃(q)`: trivial `(3)`, sign `(1,1,1)`, and `(2,1)`. -/
abbrev Blocks (K : Type*) [CommRing K] := K × K × Matrix (Fin 2) (Fin 2) K

/-- `σ₀` on the product of the blocks: `q` on `(3)`, `−q⁻¹` on `(1,1,1)`, `s0` on `(2,1)`. -/
noncomputable def bs0 (q : K) : Blocks K := (q, -inv q, s0 q)

/-- `σ₁` on the product of the blocks. -/
noncomputable def bs1 (q : K) : Blocks K := (q, -inv q, s1 q)

/-- `σ₁⁻¹ = σ₁ − h` on the product of the blocks. -/
noncomputable def bs1inv (q : K) : Blocks K := bs1 q - hq q • 1

/-- `V = σ₀σ₁⁻¹` on the product of the blocks. -/
noncomputable def bV (q : K) : Blocks K := bs0 q * bs1inv q

variable {q : K}

private theorem scalar_quad (hq0 : IsUnit q) (c : K) (hc : c = q ∨ c = -inv q) :
    c * c = hq q * c + 1 := by
  have e := Ring.mul_inverse_cancel _ hq0
  simp only [hq, QStep.stepTwo]
  rcases hc with rfl | rfl <;> linear_combination e

/-- The generators on the product of the blocks satisfy the Hecke quadratic. -/
theorem bs_quad (hq0 : IsUnit q) :
    bs0 q * bs0 q = hq q • bs0 q + 1 ∧ bs1 q * bs1 q = hq q • bs1 q + 1 := by
  refine ⟨Prod.ext ?_ (Prod.ext ?_ ?_), Prod.ext ?_ (Prod.ext ?_ ?_)⟩ <;>
    simp only [bs0, bs1, Prod.fst_mul, Prod.snd_mul, Prod.fst_add, Prod.snd_add,
      Prod.smul_fst, Prod.smul_snd, Prod.fst_one, Prod.snd_one, smul_eq_mul]
  · exact scalar_quad hq0 q (Or.inl rfl)
  · exact scalar_quad hq0 _ (Or.inr rfl)
  · exact s0_quad hq0
  · exact scalar_quad hq0 q (Or.inl rfl)
  · exact scalar_quad hq0 _ (Or.inr rfl)
  · exact s1_quad hq0

/-- The generators on the product of the blocks satisfy the braid relation. -/
theorem bs_braid (hq0 : IsUnit q) : bs0 q * bs1 q * bs0 q = bs1 q * bs0 q * bs1 q := by
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;>
    simp only [bs0, bs1, Prod.fst_mul, Prod.snd_mul]
  exact braid hq0

/-- `σ₁ · σ₁⁻¹ = 1` on the product of the blocks. -/
theorem bs1_mul_bs1inv (hq0 : IsUnit q) : bs1 q * bs1inv q = 1 := by
  have e := Ring.mul_inverse_cancel _ hq0
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;>
    simp only [bs1inv, bs1, Prod.fst_mul, Prod.snd_mul, Prod.fst_sub, Prod.snd_sub,
      Prod.smul_fst, Prod.smul_snd, Prod.fst_one, Prod.snd_one, smul_eq_mul, hq, QStep.stepTwo]
  · linear_combination e
  · linear_combination e
  · have := s1_mul_s1inv hq0
    simpa [s1inv, hq] using this

/-- **`V` on the product of the blocks** is `(1, 1, V_{(2,1)})`. -/
theorem bV_eq (hq0 : IsUnit q) : bV q = (1, 1, V q) := by
  have e := Ring.mul_inverse_cancel _ hq0
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;>
    simp only [bV, bs0, bs1inv, bs1, Prod.fst_mul, Prod.snd_mul, Prod.fst_sub, Prod.snd_sub,
      Prod.smul_fst, Prod.smul_snd, Prod.fst_one, Prod.snd_one, smul_eq_mul, hq, QStep.stepTwo]
  · linear_combination e
  · linear_combination e
  · rfl

/-- **The photon-pair cubic on the product of the three blocks of `H₃(q)`.** -/
theorem bV_cubic (hq0 : IsUnit q) :
    bV q ^ 3 = 1 + hq q ^ 2 • bV q - hq q ^ 2 • bV q ^ 2 := by
  rw [bV_eq hq0]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;>
    simp only [Prod.pow_fst, Prod.pow_snd, Prod.fst_add, Prod.snd_add, Prod.fst_sub,
      Prod.snd_sub, Prod.smul_fst, Prod.smul_snd, Prod.fst_one, Prod.snd_one, smul_eq_mul]
  · ring
  · ring
  · exact V_cubic hq0

end Blocks

/-- **The cubic in the Hecke algebra itself.** In any algebra over a commutative ring, let `a`, `b`
satisfy the relations of two neighbouring generators, `a² = h a + 1`, `b² = h b + 1`, `aba = bab`.
Then `V = a b⁻¹`, `b⁻¹ = b - h`, satisfies `V³ = 1 + h² V - h² V²`.

With `d = a - b`, the element `d²` commutes with `a` and `b`, and `d³ = (h² + 3) d`. Since
`V + V⁻¹ + 1 + h² = h² + 3 - d²` and `V - 1 = d b⁻¹`, the product of the two is `0`. -/
theorem braid_pair_cubic {R S : Type*} [CommRing R] [Ring S] [Algebra R S] (h : R) (a b : S)
    (ha : a * a = h • a + 1) (hb : b * b = h • b + 1) (hab : a * b * a = b * a * b) :
    b * (b - h • 1) = 1 ∧ (b - h • 1) * b = 1 ∧
    (a * (b - h • 1)) ^ 3
      = 1 + h ^ 2 • (a * (b - h • 1)) - h ^ 2 • (a * (b - h • 1)) ^ 2 := by
  have hbi : b * (b - h • 1) = 1 := by rw [mul_sub, hb]; simp
  have hib : (b - h • 1) * b = 1 := by rw [sub_mul, hb]; simp
  have hai : a * (a - h • 1) = 1 := by rw [mul_sub, ha]; simp
  refine ⟨hbi, hib, ?_⟩
  have ha' : ∀ x, a * (a * x) = h • (a * x) + x := fun x => by
    rw [← mul_assoc, ha, add_mul, smul_mul_assoc, one_mul]
  have hc : b * (a * b) = a * (b * a) := by rw [← mul_assoc, ← hab, mul_assoc]
  simp only [pow_succ, pow_zero, one_mul, mul_sub, sub_mul, mul_add, add_mul, mul_smul_comm,
    smul_mul_assoc, mul_one, mul_assoc, ha, hb, ha', hc, smul_add, smul_sub, smul_smul]
  module

/-- **`prop:photon-pair-cubic`, items 1–4.** -/
theorem photon_pair_cubic :
    -- (1) the two-dimensional block
    (∀ {K : Type*} [CommRing K] (q : K), IsUnit q →
      (V q).trace = -(1 + hq q ^ 2) ∧ (V q).det = 1 ∧
      V q * V q + (1 + hq q ^ 2) • V q + 1 = 0 ∧
      V q ^ 3 = 1 + hq q ^ 2 • V q - hq q ^ 2 • V q ^ 2) ∧
    -- (1') the one-dimensional blocks and the product of the three blocks
    (∀ {K : Type*} [CommRing K] (c c' x : K), c * c' = 1 →
      c * c' = 1 ∧ (c * c') ^ 3 = 1 + x * (c * c') - x * (c * c') ^ 2) ∧
    (∀ {K : Type*} [CommRing K] (q : K), IsUnit q →
      (bs0 q * bs0 q = hq q • bs0 q + 1 ∧ bs1 q * bs1 q = hq q • bs1 q + 1) ∧
      bs0 q * bs1 q * bs0 q = bs1 q * bs0 q * bs1 q ∧ bs1 q * bs1inv q = 1 ∧
      bV q = (1, 1, V q) ∧ bV q ^ 3 = 1 + hq q ^ 2 • bV q - hq q ^ 2 • bV q ^ 2) ∧
    -- (1'') two neighbouring generators of any Hecke algebra, in particular of `H₃(q)`
    (∀ {R S : Type*} [CommRing R] [Ring S] [Algebra R S] (h : R) (a b : S),
      a * a = h • a + 1 → b * b = h • b + 1 → a * b * a = b * a * b →
      b * (b - h • 1) = 1 ∧ (b - h • 1) * b = 1 ∧
      (a * (b - h • 1)) ^ 3
        = 1 + h ^ 2 • (a * (b - h • 1)) - h ^ 2 • (a * (b - h • 1)) ^ 2) ∧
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
    fun c c' x hc => scalar_block_cubic c c' x hc,
    fun _ hq0 => ⟨bs_quad hq0, bs_braid hq0, bs1_mul_bs1inv hq0, bV_eq hq0, bV_cubic hq0⟩,
    fun h a b ha hb hab => braid_pair_cubic h a b ha hb hab,
    fun x X hX k => pow_eq_coeff x X hX k,
    fun x X Y Z W hX hY hZ a b c => pow_mul_pow_mul_pow_expand x X Y Z W hX hY hZ a b c,
    fun q hq0 => ⟨V_trace_rec hq0, fun t ht k => V_trace_chebyshev q hq0 t ht k⟩⟩

end QOU.Confinement
