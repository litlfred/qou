import MathlibExt.NestedSums
import Mathlib.Topology.Algebra.InfiniteSum.Basic

/-!
# The `q`-deformed multiple polylogarithms of Schlesinger

The series are sums in a commutative topological ring; an inverse of a non-unit is `0`.

-- Ref: [schlesinger2001] https://arxiv.org/abs/math/0111022 (§2, the definition)
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QPolylog

open Finset Filter Topology MathlibExt.NestedSum

/-- The sum of `f₁(k₁) ⋯ f_m(k_m)` over all `0 ≤ k₁ < ⋯ < k_m`. -/
noncomputable def nestedSum {A : Type*} [CommRing A] [TopologicalSpace A] {m : ℕ}
    (f : Fin m → ℕ → A) : A :=
  ∑' k : {k : Fin m → ℕ // StrictMono k}, ∏ i, f i (k.1 i)

/-- The `q`-deformed multiple polylogarithm
`Li_{n₁,…,n_m}(z₁,…,z_m; q) =
  ∑_{0<k₁<⋯<k_m} z₁^{k₁} ⋯ z_m^{k_m} / ((1-q^{k₁})^{n₁} ⋯ (1-q^{k_m})^{n_m})`. -/
noncomputable def qLi {A : Type*} [CommRing A] [TopologicalSpace A] (q : A) {m : ℕ}
    (n : Fin m → ℕ) (z : Fin m → A) : A :=
  ∑' k : {k : Fin m → ℕ // StrictMono k ∧ ∀ i, 0 < k i},
    ∏ i, z i ^ k.1 i * Ring.inverse (1 - q ^ k.1 i) ^ n i

/-- The summand of depth one, extended by `0` to the index `0`. -/
noncomputable def qTerm {A : Type*} [CommRing A] (q : A) (n : ℕ) (z : A) (k : ℕ) : A :=
  if k = 0 then 0 else z ^ k * Ring.inverse (1 - q ^ k) ^ n

/-- The product of two summands is a summand: the exponents add and the arguments multiply. -/
theorem qTerm_mul {A : Type*} [CommRing A] (q : A) (n n' : ℕ) (z z' : A) :
    qTerm q n z * qTerm q n' z' = qTerm q (n + n') (z * z') := by
  funext k
  simp only [Pi.mul_apply, qTerm]
  split_ifs
  · simp
  · ring

/-- The multiple polylogarithm is the nested sum of its depth-one summands. -/
theorem qLi_eq_nestedSum {A : Type*} [CommRing A] [TopologicalSpace A] (q : A) {m : ℕ}
    (n : Fin m → ℕ) (z : Fin m → A) : qLi q n z = nestedSum fun i => qTerm q (n i) (z i) := by
  unfold qLi nestedSum
  let e : {k : Fin m → ℕ // StrictMono k ∧ ∀ i, 0 < k i} → {k : Fin m → ℕ // StrictMono k} :=
    fun k => ⟨k.1, k.2.1⟩
  have he : Function.Injective e := fun a b h => by
    simpa [e, Subtype.ext_iff] using h
  rw [← he.tsum_eq]
  · exact tsum_congr fun k => prod_congr rfl fun i _ => by
      show _ = qTerm q (n i) (z i) (k.1 i)
      simp only [qTerm, if_neg (k.2.2 i).ne']
  · intro k hk
    refine ⟨⟨k.1, k.2, fun i => Nat.pos_of_ne_zero fun h0 => hk ?_⟩, rfl⟩
    exact prod_eq_zero (mem_univ i) (by simp only [qTerm, if_pos h0])

end QOU.SpecialFunctions.QPolylog
