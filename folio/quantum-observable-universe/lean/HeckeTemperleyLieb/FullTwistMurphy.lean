import HeckeTemperleyLieb.MurphyProductScalar
import HeckeTemperleyLieb.BraidMonoidTwist

/-!
# In the Hecke algebra the full twist is the product of the Murphy elements

`HeckeTemperleyLieb.BraidMonoidTwist` proves `Δ_{n+1}² = L₀ L₁ ⋯ L_n` in every monoid whose elements satisfy
the braid relations. Here it is applied to the generators of `H_{n+1}(q)`, over any commutative
ring: `hecke_halfTwist_sq_eq_murphyProduct`.

Combined with `MurphyProductScalar` (the Murphy eigenvalues multiply to `q^{2c(μ)}` on every
tableau, and the same eigenvalue on a basis is a scalar), the full twist `Δ²` acts on the
seminormal channel of every shape `μ` as `q^{2c(μ)}`.

Refs: [jucys1974]; [murphy1992]; [kassel2008] (braid groups, the Garside element).
-/

namespace QOU.SchurWeyl

/-! ## In the Hecke algebra -/

open BraidMonoidTwist SeminormalRep Hecke

/-- The Hecke generators as a sequence, frozen to `1` beyond the last one. -/
noncomputable def heckeGen (K : Type*) [CommRing K] (q qi : K) (n : ℕ) (i : ℕ) : Hecke K q qi n :=
  if h : i < n then σ K q qi n ⟨i, h⟩ else 1

theorem heckeGen_braid (K : Type*) [CommRing K] (q qi : K) (n : ℕ) :
    ∀ i, i + 1 < n → heckeGen K q qi n i * heckeGen K q qi n (i + 1) * heckeGen K q qi n i
      = heckeGen K q qi n (i + 1) * heckeGen K q qi n i * heckeGen K q qi n (i + 1) := by
  intro i hi
  simp only [heckeGen, dif_pos hi, dif_pos (show i < n by omega)]
  exact σ_braid K q qi n ⟨i, by omega⟩ hi

theorem heckeGen_far (K : Type*) [CommRing K] (q qi : K) (n : ℕ) :
    ∀ i j, j + 2 ≤ i → i < n → heckeGen K q qi n i * heckeGen K q qi n j
      = heckeGen K q qi n j * heckeGen K q qi n i := by
  intro i j hij hi
  simp only [heckeGen, dif_pos hi, dif_pos (show j < n by omega)]
  exact σ_commute K q qi n ⟨i, hi⟩ ⟨j, by omega⟩ hij

/-- The abstract Murphy elements are the Hecke ones. -/
theorem murphy_heckeGen (K : Type*) [CommRing K] (q qi : K) (n : ℕ) :
    ∀ k, k ≤ n → murphy (heckeGen K q qi n) k = qJM K q qi n k
  | 0, _ => rfl
  | k + 1, hk => by
      rw [qJM_succ K q qi n (show k < n by omega), murphy, murphy_heckeGen K q qi n k (by omega)]
      simp only [heckeGen, dif_pos (show k < n by omega)]

theorem murphyProd_heckeGen (K : Type*) [CommRing K] (q qi : K) (n : ℕ) :
    ∀ m, m ≤ n + 1 →
      murphyProd (heckeGen K q qi n) m = ((List.range m).map (qJM K q qi n)).prod
  | 0, _ => by simp [murphyProd]
  | m + 1, hm => by
      rw [murphyProd, murphyProd_heckeGen K q qi n m (by omega), List.range_succ, List.map_append,
        List.prod_append, murphy_heckeGen K q qi n m (by omega)]
      simp

/-- **In `H_{n+1}(q)` the full twist is the Murphy product**: `Δ² = L₀ L₁ ⋯ L_n`. -/
theorem hecke_halfTwist_sq_eq_murphyProduct (K : Type*) [CommRing K] (q qi : K) (n : ℕ) :
    halfTwist (heckeGen K q qi n) (n + 1) * halfTwist (heckeGen K q qi n) (n + 1)
      = murphyProduct K q qi n := by
  rw [halfTwist_sq_eq_murphy (heckeGen_braid K q qi n) (heckeGen_far K q qi n) (n + 1) le_rfl,
    murphyProd_heckeGen K q qi n (n + 1) le_rfl, murphyProduct]

end QOU.SchurWeyl
