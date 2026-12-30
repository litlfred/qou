import MathlibContrib.Data.Nat.CellExpansion

/-!
# `QOU.Core.CellExpansion` (import shim)

This module moved to `MathlibContrib.Data.Nat.CellExpansion` in the `MathlibContrib` package of
litlfred/mathlib4 (epic qou-tcvs). This module re-exports it, so existing
`import QOU.Core.CellExpansion` lines keep working.
-/

open Finset
namespace QOU.Core.CellExpansion
variable {ι : Type*} [DecidableEq ι] {M : Type*} [AddCommGroup M]
section Connected
variable (apart : Finset ι → Finset ι → Prop)
variable {apart}
end Connected
/-- **Every item of the connected cell-expansion page.** For a hereditary apartness:
1. an observable is separable if and only if its cell term vanishes on every cluster that is not
   connected;
2. in that case it is the sum of its cell terms over the connected sub-clusters, on every cluster;
3. this is the only expansion over connected clusters;
4. if the observable is unchanged by a relabelling of the sites, so is every cell term. -/
theorem connected_expansion_every_item {apart : Finset ι → Finset ι → Prop} (hH : Hereditary apart)
    [DecidablePred (Connected apart)] (O : Finset ι → M) :
    (Separable apart O ↔ ∀ S, ¬ Connected apart S → cellTerm O S = 0) ∧
    (Separable apart O → (∀ X, O X = ∑ S ∈ X.powerset.filter (Connected apart), cellTerm O S) ∧
      ∀ ψ : Finset ι → M, (∀ X, O X = ∑ S ∈ X.powerset.filter (Connected apart), ψ S) →
        ∀ S, Connected apart S → ψ S = cellTerm O S) ∧
    ∀ g : ι ≃ ι, (∀ S, O (S.map g.toEmbedding) = O S) →
      ∀ S, cellTerm O (S.map g.toEmbedding) = cellTerm O S := by
  refine ⟨separable_iff_cellTerm hH, fun hO => ⟨fun X => (sum_connected_cellTerm hH hO X).symm,
    fun ψ h S hS => ?_⟩, cellTerm_map_equiv O⟩
  have : O = fun X => ∑ S ∈ X.powerset.filter (Connected apart), ψ S := funext h
  rw [this, cellTerm_cellSum, if_pos hS]

end QOU.Core.CellExpansion

