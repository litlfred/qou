import QOU.SpecialFunctions.QPolylogTerm
import Mathlib.Topology.Algebra.InfiniteSum.Basic

/-!
# The `q`-deformed multiple polylogarithms of Schlesinger

The series are sums in a commutative topological ring; an inverse of a non-unit is `0`.

-- Ref: [schlesinger2001] https://arxiv.org/abs/math/0111022 (§2, the definition)

Archimedean step: T3 `hasQLi_iff`
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QPolylog

open Finset Filter Topology MathlibExt.NestedSum

/-- `s` is the sum of `f₁(k₁) ⋯ f_m(k_m)` over all `0 ≤ k₁ < ⋯ < k_m`. -/
def HasNestedSum {A : Type*} [CommRing A] [TopologicalSpace A] {m : ℕ}
    (f : Fin m → ℕ → A) (s : A) : Prop :=
  HasSum (fun k : {k : Fin m → ℕ // StrictMono k} => ∏ i, f i (k.1 i)) s

/-- `s` is the value of the `q`-deformed multiple polylogarithm
`Li_{n₁,…,n_m}(z₁,…,z_m; q) =
  ∑_{0<k₁<⋯<k_m} z₁^{k₁} ⋯ z_m^{k_m} / ((1-q^{k₁})^{n₁} ⋯ (1-q^{k_m})^{n_m})`. -/
def HasQLi {A : Type*} [CommRing A] [TopologicalSpace A] (q : A) {m : ℕ}
    (n : Fin m → ℕ) (z : Fin m → A) (s : A) : Prop :=
  HasSum (fun k : {k : Fin m → ℕ // StrictMono k ∧ ∀ i, 0 < k i} =>
    ∏ i, z i ^ k.1 i * Ring.inverse (1 - q ^ k.1 i) ^ n i) s

/-- The multiple polylogarithm is the nested sum of its depth-one summands. -/
theorem hasQLi_iff {A : Type*} [CommRing A] [TopologicalSpace A] (q : A) {m : ℕ}
    (n : Fin m → ℕ) (z : Fin m → A) (s : A) :
    HasQLi q n z s ↔ HasNestedSum (fun i => qTerm q (n i) (z i)) s := by
  unfold HasQLi HasNestedSum
  let e : {k : Fin m → ℕ // StrictMono k ∧ ∀ i, 0 < k i} → {k : Fin m → ℕ // StrictMono k} :=
    fun k => ⟨k.1, k.2.1⟩
  have he : Function.Injective e := fun a b h => by
    simpa [e, Subtype.ext_iff] using h
  rw [← he.hasSum_iff (f := fun k => ∏ i, qTerm q (n i) (z i) (k.1 i))]
  · refine iff_of_eq (congrArg (HasSum · s) (funext fun k => prod_congr rfl fun i _ => ?_))
    show _ = qTerm q (n i) (z i) (k.1 i)
    simp only [qTerm, if_neg (k.2.2 i).ne']
  · intro k hk
    by_contra h
    refine hk ⟨⟨k.1, k.2, fun i => Nat.pos_of_ne_zero fun h0 => h ?_⟩, rfl⟩
    exact prod_eq_zero (mem_univ i) (by simp only [qTerm, if_pos h0])

end QOU.SpecialFunctions.QPolylog
