import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected

/-!
# A homeomorphism preserves simple connectedness

Archimedean step: T3 `simplyConnectedSpace_of_homeomorph`
-/

/-- **A space homeomorphic to a simply connected space is simply connected.** -/
theorem simplyConnectedSpace_of_homeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (h : SimplyConnectedSpace X) : SimplyConnectedSpace Y := by
  refine simply_connected_iff_paths_homotopic'.mpr
    ⟨e.surjective.pathConnectedSpace e.continuous, fun {x y} p q => ?_⟩
  have h1 := (h.paths_homotopic (p.map e.symm.continuous) (q.map e.symm.continuous)).map
    ⟨e, e.continuous⟩
  have k (p : Path x y) : ∀ t, e (e.symm (p t)) = p t := fun t => e.apply_symm_apply _
  have c (p : Path x y) : ((p.map e.symm.continuous).map e.continuous).cast
      (e.apply_symm_apply x).symm (e.apply_symm_apply y).symm = p := Path.ext (funext (k p))
  rw [← c p, ← c q]
  obtain ⟨F⟩ := h1
  exact ⟨{ F with
    map_zero_left := F.map_zero_left
    map_one_left := F.map_one_left
    prop' := F.prop' }⟩
