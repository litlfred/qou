import MathlibExt.LinearSimplices

/-!
# The standard simplex is compact

`Δ^p` is a closed subset of the compact cube `[0, 1]^{p+1}` (`isCompact_univ_toTopObj`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.LinearSimplices

open SimplexCategory NNReal Simplicial Set

/-- The standard simplex is compact. -/
theorem isCompact_univ_toTopObj (p : ℕ) : IsCompact (univ : Set (Δ p)) := by
  rw [Subtype.isCompact_iff, image_univ, Subtype.range_coe]
  refine (isCompact_univ_pi fun _ => isCompact_Icc (a := (0 : ℝ≥0)) (b := 1)).of_isClosed_subset
    ?_ ?_
  · exact isClosed_eq (continuous_finset_sum _ fun j _ => continuous_apply j) continuous_const
  · intro x hx
    simp only [mem_pi, mem_univ, mem_Icc, zero_le, true_and, forall_const]
    intro j
    have hx' : ∑ i : Fin (p + 1), x i = 1 := hx
    rw [← hx']
    exact Finset.single_le_sum (fun i _ => zero_le (x i)) (Finset.mem_univ j)

instance (p : ℕ) : CompactSpace (Δ p) := ⟨isCompact_univ_toTopObj p⟩

end MathlibExt.LinearSimplices

end
