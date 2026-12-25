import MathlibExt.Electrical.ElectricalLieAlgebra
import MathlibExt.Electrical.ElectricalSymplectic

/-!
# Electrical generators from an alternating form

Let `ω` be an alternating form on a module `V`, and let `T : V → L` and `S : V → V → L` be maps to a
Lie algebra with `S` symmetric, `S(x, x) = 2 T(x)`, `[T(x), T(u)] = ω(x, u) S(x, u)` and
`[T(x), S(u, v)] = ω(x, v) S(u, x) + ω(x, u) S(v, x)` (`IsQuadratic`). In other words `T(x)` behaves
as half the square of `x` in the Lie algebra of quadratic Hamiltonians. If
`ω(xᵢ, xᵢ₊₁) = 1` and `ω(xᵢ, xⱼ) = 0` for `|i - j| > 1`, then the elements `(-1)ⁱ T(xᵢ)` satisfy the
relations of the electrical Lie algebra (`IsQuadratic.isElectrical`, `IsQuadratic.isMiddle`), and
the iterated bracket of the `i`-th to the `j`-th of them is `±S(xᵢ, xⱼ)` (`IsQuadratic.chain_eq`).

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Section 3. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical

open ExpBraid

variable {k V L : Type*} [CommRing k] [AddCommGroup V] [Module k V] [LieRing L] [LieAlgebra k L]

/-- The brackets of quadratic Hamiltonians. -/
structure IsQuadratic (ω : LinearMap.BilinForm k V) (T : V → L) (S : V → V → L) : Prop where
  comm : ∀ u v, S u v = S v u
  self : ∀ x, S x x = (2 : ℤ) • T x
  lie_sq : ∀ x u, ⁅T x, T u⁆ = ω x u • S x u
  lie_sym : ∀ x u v, ⁅T x, S u v⁆ = ω x v • S u x + ω x u • S v x

/-- The signed generators. -/
def signed (k : Type*) [CommRing k] [Module k V] [LieAlgebra k L] (T : V → L) {m : ℕ}
    (x : Fin m → V) (i : Fin m) : L := (-1 : k) ^ (i : ℕ) • T (x i)

theorem neg_one_pow_mul_self (i : ℕ) : (-1 : k) ^ i * (-1 : k) ^ i = 1 := by
  rw [← mul_pow]; simp

namespace IsQuadratic

variable {ω : LinearMap.BilinForm k V} {T : V → L} {S : V → V → L} (h : IsQuadratic ω T S)
  {m : ℕ} {x : Fin m → V}
include h

/-- The bracket of two consecutive generators. -/
theorem lie_next (hx : IsPath ω x) {i j : Fin m} (hij : (i : ℕ) + 1 = j) :
    ⁅signed k T x i, signed k T x j⁆ = -S (x i) (x j) := by
  have s : (-1 : k) ^ (i : ℕ) * (-1 : k) ^ (j : ℕ) = -1 := by
    rw [← hij, pow_succ, ← mul_assoc, neg_one_pow_mul_self, one_mul]
  rw [signed, signed, smul_lie, lie_smul, smul_smul, s, h.lie_sq, hx.next i j hij, one_smul,
    neg_one_smul]

theorem isElectrical (hω : ω.IsAlt) (hx : IsPath ω x) : IsElectrical (signed k T x) where
  far i j hij := by
    have h0 : ω (x i) (x j) = 0 := hij.elim (hx.far i j) fun hj => by
      rw [← hω.neg_eq, hx.far j i hj, neg_zero]
    rw [signed, signed, smul_lie, lie_smul, h.lie_sq, h0, zero_smul, smul_zero, smul_zero]
  near i j hij := by
    have h1 : ω (x i) (x j) * ω (x i) (x j) = 1 := by
      rcases hij with hj | hj
      · rw [hx.next i j hj, one_mul]
      · rw [← hω.neg_eq, hx.next j i hj]; ring
    have s : (-1 : k) ^ (j : ℕ) = -(-1 : k) ^ (i : ℕ) := by
      rcases hij with hj | hj <;> rw [← hj, pow_succ] <;> ring
    have h2 := hω (x i)
    simp only [signed, smul_lie, lie_smul, h.lie_sq, h.lie_sym, h2, zero_smul, add_zero, s,
      h.self]
    have h3 : (-1 : k) ^ (i : ℕ) * (-1 : k) ^ (i : ℕ) = 1 := neg_one_pow_mul_self _
    match_scalars
    linear_combination -2 * (-1 : k) ^ (i : ℕ) * (ω (x i) (x j) * ω (x i) (x j)) * h3
      - 2 * (-1 : k) ^ (i : ℕ) * h1

theorem isMiddle (hω : ω.IsAlt) (hx : IsPath ω x) : IsMiddle (signed k T x) := by
  intro i j l hij hjl
  have h1 := hx.next i j hij
  have h2 := hx.next j l hjl
  have h3 := hx.far i l (by omega)
  have h4 : ω (x j) (x i) = -1 := by rw [← hω.neg_eq, h1]
  have s : (-1 : k) ^ (j : ℕ) * (-1 : k) ^ (i : ℕ) = -1 := by
    rw [← hij, pow_succ, mul_right_comm, neg_one_pow_mul_self, one_mul]
  rw [h.lie_next hx hij, h.lie_next hx hjl, lie_neg, lie_neg, signed, signed]
  simp only [smul_lie, lie_smul, smul_smul, mul_comm _ ((-1 : k) ^ (j : ℕ)), s]
  rw [h.lie_sym, h1, h3, zero_smul, zero_add, one_smul, h.lie_sym, h2, h4, h.comm (x l) (x j)]
  module

/-- The chains of length at least two. -/
theorem chain_eq (hx : IsPath ω x) (d : ℕ) : ∀ i j : Fin m, (i : ℕ) + d + 1 = j →
    ∃ s : k, s * s = 1 ∧ chain (extend (signed k T x)) i (d + 1) = s • S (x i) (x j) := by
  induction d with
  | zero =>
    intro i j hij
    refine ⟨-1, by ring, ?_⟩
    rw [chain_succ, chain_zero, show (i : ℕ) + 1 = j from hij, extend_of_lt _ i.2,
      extend_of_lt _ j.2, neg_one_smul]
    exact h.lie_next hx hij
  | succ d ih =>
    intro i j hij
    have hi : (i : ℕ) + 1 < m := by have := j.2; omega
    obtain ⟨s, hs, hc⟩ := ih ⟨i + 1, hi⟩ j (by simp only; omega)
    refine ⟨(-1 : k) ^ (i : ℕ) * s, ?_, ?_⟩
    · rw [mul_mul_mul_comm, neg_one_pow_mul_self, hs, one_mul]
    · rw [chain_succ]
      simp only at hc
      rw [hc, extend_of_lt _ i.2, signed, smul_lie, lie_smul, h.lie_sym,
        hx.far i j (by omega), hx.next i ⟨i + 1, hi⟩ rfl, zero_smul, zero_add, one_smul, smul_smul,
        h.comm]

omit h in
/-- The chains of length one. -/
theorem chain_zero_eq (i : Fin m) :
    chain (extend (signed k T x)) i 0 = (-1 : k) ^ (i : ℕ) • T (x i) := by
  rw [chain_zero, extend_of_lt _ i.2]; rfl

end IsQuadratic

end MathlibExt.Electrical
