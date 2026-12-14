import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric.GenericSegment

/-!
# General position in `Conf_{m+1}(ℂ)`

A configuration is *generic* (`Generic`) if at most one unordered pair of its points has equal
real parts.  The non-generic configurations lie in finitely many real-linear subspaces of real
codimension `2` (two independent real-part equalities), so they have Haar measure zero.  Two
consequences are proved here, by choosing points outside finitely many proper subspaces:

* every ball contains a generic configuration (`exists_generic_mem_ball`);
* two generic configurations `x, y` can be joined through a point `p` of any nonempty open set so
  that both segments `[x, p]` and `[p, y]` consist of generic configurations
  (`exists_generic_segments`).

The second uses, for each pair of pairs, the linear form
`φ_x(z) = L₁(x) L₂(z) − L₂(x) L₁(z)`: it vanishes on the subspace `L₁ = L₂ = 0` and at `x`, so a
segment from `x` that meets the subspace ends in `ker φ_x`.

The earlier steps of this file are a chain of modules under `ConfGeneric/`, one
archimedean step each (issue #12834).

Archimedean step: T1 exists_generic_segments
-/
set_option autoImplicit false

namespace KZHolonomy

open Set Complex MeasureTheory Metric

variable {m : ℕ}
/-- Two generic configurations are joined, through a point of any nonempty open set, by two
segments of generic configurations. -/
theorem exists_generic_segments {x y : Fin (m + 1) → ℂ} (hx : Generic x) (hy : Generic y)
    {O : Set (Fin (m + 1) → ℂ)} (hO : IsOpen O) (hne : O.Nonempty) :
    ∃ p ∈ O, (∀ t ∈ Icc (0 : ℝ) 1, Generic ((1 - t) • x + t • p)) ∧
      ∀ t ∈ Icc (0 : ℝ) 1, Generic ((1 - t) • p + t • y) := by
  obtain ⟨p, hp, hK⟩ := exists_avoid_submodules
    (fun i : PairPair m ⊕ PairPair m => Sum.elim (fun q => LinearMap.ker (phiForm x q))
      (fun q => LinearMap.ker (phiForm y q)) i)
    (fun i => by
      rcases i with q | q
      · exact ker_phiForm_ne_top hx q
      · exact ker_phiForm_ne_top hy q) hO hne
  refine ⟨p, hp, fun t ht => generic_segment hx (fun q h => hK (Sum.inl q) h) ht,
    fun t ht => ?_⟩
  have e : (1 - t) • p + t • y = (1 - (1 - t)) • y + (1 - t) • p := by
    rw [sub_sub_cancel]; exact add_comm _ _
  rw [e]
  exact generic_segment hy (fun q h => hK (Sum.inr q) h) ⟨by linarith [ht.2], by linarith [ht.1]⟩

end KZHolonomy
