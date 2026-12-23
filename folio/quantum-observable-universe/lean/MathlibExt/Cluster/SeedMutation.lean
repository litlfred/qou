import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.Int.Units
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Mutation of an exchange matrix and of both kinds of cluster coordinates, over a ring

The mutation of cluster coordinates divides, so over a commutative ring it is a relation between
the coordinates before and after:

* `mutE ε k` is the mutation of the exchange matrix `ε` at `k`;
* `IsMutA ε k A A'` is the exchange relation `A k * A' k = ∏ A j ^ [ε j k]₊ + ∏ A j ^ [-ε j k]₊`,
  with the other coordinates unchanged. The coordinates are arbitrary elements of the ring;
* `IsMutX ε k X X'` is `X' k = (X k)⁻¹`, `X' i = X i (1 + X k ^ (-sgn ε i k)) ^ (-ε i k)`, which is
  formula (40) of Goncharov and Kenyon. The coordinates are units.

`IsMutA.unique` and `IsMutX.unique` say that the coordinates after the mutation are determined, in
the first case when `A k` is not a zero divisor. Over a field these are the usual maps.

## References

* A. B. Goncharov, R. Kenyon, *Dimers and cluster integrable systems*, Ann. Sci. Éc. Norm.
  Supér. 46 (2013), (40). [goncharov-kenyon2013]
-/

namespace MathlibExt.Cluster.Seed

variable {I : Type*} [DecidableEq I] {R : Type*} [CommRing R]

/-- Mutation of an exchange matrix at `k`. -/
def mutE (ε : I → I → ℤ) (k : I) : I → I → ℤ := fun i j =>
  if i = k ∨ j = k then -ε i j else ε i j + (|ε i k| * ε k j + ε i k * |ε k j|) / 2

omit [DecidableEq I] in
/-- Mutation of `A`-coordinates at `k`: the exchange relation, and all other coordinates are
unchanged. -/
structure IsMutA [Fintype I] (ε : I → I → ℤ) (k : I) (A A' : I → R) : Prop where
  other : ∀ i, i ≠ k → A' i = A i
  exchange : A k * A' k = ∏ j, A j ^ (ε j k).toNat + ∏ j, A j ^ (-ε j k).toNat

/-- Mutation (40) of `X`-coordinates at `k`. -/
structure IsMutX (ε : I → I → ℤ) (k : I) (X X' : I → Rˣ) : Prop where
  centre : X' k = (X k)⁻¹
  zero : ∀ i, i ≠ k → ε i k = 0 → X' i = X i
  other : ∀ i, i ≠ k → ε i k ≠ 0 → ∃ u : Rˣ,
    (u : R) = 1 + ((X k ^ (-(ε i k).sign) : Rˣ) : R) ∧ X' i = X i * u ^ (-ε i k)

omit [DecidableEq I] in
theorem IsMutA.unique [Fintype I] {ε : I → I → ℤ} {k : I} {A A' A'' : I → R}
    (h : IsMutA ε k A A') (h' : IsMutA ε k A A'') (hk : IsLeftRegular (A k)) : A' = A'' := by
  funext i
  rcases em (i = k) with rfl | hi
  · exact hk (h.exchange.trans h'.exchange.symm)
  · rw [h.other i hi, h'.other i hi]

omit [DecidableEq I] in
theorem IsMutX.unique {ε : I → I → ℤ} {k : I} {X X' X'' : I → Rˣ} (h : IsMutX ε k X X')
    (h' : IsMutX ε k X X'') : X' = X'' := by
  funext i
  rcases em (i = k) with rfl | hi
  · rw [h.centre, h'.centre]
  · rcases em (ε i k = 0) with h0 | h0
    · rw [h.zero i hi h0, h'.zero i hi h0]
    · obtain ⟨u, hu, e⟩ := h.other i hi h0
      obtain ⟨u', hu', e'⟩ := h'.other i hi h0
      rw [e, e', Units.ext (hu.trans hu'.symm)]

omit [DecidableEq I] in
/-- For exchange numbers `0`, `1`, `-1`: the factors are `1`, `X k / w` and `w` with
`w = 1 + X k`. -/
theorem isMutX_of_sign {ε : I → I → ℤ} {k : I} {X X' : I → Rˣ} {w : Rˣ} (hw : (w : R) = 1 + X k)
    (hc : X' k = (X k)⁻¹)
    (h : ∀ i, i ≠ k → (ε i k = 0 ∧ X' i = X i) ∨ (ε i k = 1 ∧ X' i = X i * (X k * w⁻¹)) ∨
      (ε i k = -1 ∧ X' i = X i * w)) : IsMutX ε k X X' where
  centre := hc
  zero i hi h0 := by
    rcases h i hi with ⟨-, e⟩ | ⟨h1, -⟩ | ⟨h1, -⟩
    · exact e
    · rw [h1] at h0; exact absurd h0 (by decide)
    · rw [h1] at h0; exact absurd h0 (by decide)
  other i hi h0 := by
    rcases h i hi with ⟨h1, -⟩ | ⟨h1, e⟩ | ⟨h1, e⟩
    · exact absurd h1 h0
    · refine ⟨w * (X k)⁻¹, ?_, ?_⟩
      · have := (X k).mul_inv
        rw [h1]; push_cast [Int.sign_one, zpow_neg_one]
        rw [hw]; linear_combination this
      · rw [e, h1, zpow_neg_one, mul_inv_rev, inv_inv]
    · refine ⟨w, ?_, ?_⟩
      · rw [h1, hw]; simp
      · rw [e, h1, neg_neg, zpow_one]

end MathlibExt.Cluster.Seed
