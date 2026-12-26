import Mathlib.Algebra.Lie.Rank
import Mathlib.LinearAlgebra.Charpoly.ToMatrix

/-!
# The rank of a Lie algebra is invariant under Lie algebra equivalence

Mathlib defines `LieAlgebra.rank R L` through the characteristic polynomial of `ad`, with a
chosen basis, but states no invariance under `L ≃ₗ⁅R⁆ L'`. This file proves it over an
infinite integral domain, basis-free: `ad (e x)` is the conjugate of `ad x` by `e`, so the two
characteristic polynomials agree, and a regular element of `L` (which exists over an infinite
domain) maps to an element of `L'` with the same trailing degree.

It is the transport step for the restatement of the rank computations of `𝔰𝔩`, `𝔰𝔭` and `𝔰𝔬`
over `Module.End` (owner ruling 2026-12-19): a basis-free Lie algebra such as
`skewAdjointLieSubalgebra B` has the rank of any Lie algebra it is equivalent to.

Tier: proved.
-/

namespace QOU.Atomicity.LieRank

open LieAlgebra

variable {R L L' : Type*} [CommRing R] [IsDomain R] [Infinite R]
  [LieRing L] [LieAlgebra R L] [Module.Free R L] [Module.Finite R L]
  [LieRing L'] [LieAlgebra R L'] [Module.Free R L'] [Module.Finite R L']

omit [IsDomain R] [Infinite R] in
theorem charpoly_ad_map (e : L ≃ₗ⁅R⁆ L') (x : L) :
    (ad R L' (e x)).charpoly = (ad R L x).charpoly := by
  rw [← conj_ad_apply e x, LinearEquiv.charpoly_conj]

theorem rank_le_of_equiv (e : L ≃ₗ⁅R⁆ L') : rank R L' ≤ rank R L := by
  obtain ⟨x, hx⟩ := exists_isRegular R L
  rw [← (isRegular_iff_natTrailingDegree_charpoly_eq_rank R x).mp hx, ← charpoly_ad_map e x]
  exact rank_le_natTrailingDegree_charpoly_ad R (e x)

/-- **Lie algebra rank is invariant under Lie algebra equivalence.** -/
theorem rank_eq_of_equiv (e : L ≃ₗ⁅R⁆ L') : rank R L = rank R L' :=
  le_antisymm (rank_le_of_equiv e.symm) (rank_le_of_equiv e)

end QOU.Atomicity.LieRank
