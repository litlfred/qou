import QOU.MassTheory.SubsetCumulantRecursion

/-!
# `prop:subset-cumulant-recursion` — the three items in one statement

Bundles `sum_powerset_cum` (reconstruction), `cum_eq_sizeCum` (the `c_k`-only recursion) and
`cum_eq_zero_of_additive_split` (mixed cumulants vanish) of
`QOU.Mass.SubsetCumulantRecursion`, for set functions with values in any commutative ring.

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/subset-cumulant-recursion.md
-/

namespace QOU.MassTheory.Backing.SubsetCumulantRecursionBundle

open QOU.Mass.SubsetCumulantRecursion

variable {ι : Type*} [DecidableEq ι] {R : Type*} [CommRing R]

/-- **`prop:subset-cumulant-recursion`.** For the Möbius cumulants
`cum L S = L S - Σ_{T ⊊ S} cum L T` of a set function `L` on the finite subsets of a ground set
`A ⊔ B` with `L ∅ = 0`:
1. `Σ_{T ⊆ S} cum L T = L S`;
2. if `L S = f |S|`, then `cum L S = c_{|S|}` with `c_k = f k - Σ_{j<k} C(k,j) c_j`;
3. if `L S = L (S ∩ A) + L (S ∩ B)` for all `S ⊆ A ∪ B`, then `cum L S = 0` for every
   `S ⊆ A ∪ B` meeting both `A` and `B`. -/
theorem subset_cumulant_recursion (L : Finset ι → R) (A B : Finset ι) (hAB : Disjoint A B)
    (h0 : L ∅ = 0) :
    (∀ S, ∑ T ∈ S.powerset, cum L T = L S) ∧
    (∀ f : ℕ → R, (∀ S, L S = f S.card) →
      (∀ k, sizeCum f k = f k - ∑ j ∈ Finset.range k, (k.choose j : R) * sizeCum f j) ∧
      ∀ S, cum L S = sizeCum f S.card) ∧
    ((∀ S, S ⊆ A ∪ B → L S = L (S ∩ A) + L (S ∩ B)) →
      ∀ S, S ⊆ A ∪ B → (S ∩ A).Nonempty → (S ∩ B).Nonempty → cum L S = 0) :=
  ⟨sum_powerset_cum L, fun f hL => ⟨sizeCum_eq f, cum_eq_sizeCum L f hL⟩,
    fun hadd => cum_eq_zero_of_additive_split L A B hAB h0 hadd⟩

end QOU.MassTheory.Backing.SubsetCumulantRecursionBundle
