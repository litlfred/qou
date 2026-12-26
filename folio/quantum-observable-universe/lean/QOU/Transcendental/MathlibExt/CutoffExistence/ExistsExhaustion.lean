import QOU.Transcendental.MathlibExt.CutoffExistence.ContDiffOnFinsum

/-!
# A properly discontinuous action has a cutoff function, step 2 of 5: `exists_exhaustion`

The overview is in `QOU.Transcendental.MathlibExt.CutoffExistence`.

Archimedean step: T3 `SmoothForms.exists_exhaustion`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace
open scoped Topology ContDiff

section Sum

variable {E G ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup G]
  [NormedSpace ℝ G] {U : Set E}

/-- An open subset of a finite-dimensional space is exhausted by compact sets, each in the
interior of the next.  The first two are taken to be empty. -/
theorem exists_exhaustion [FiniteDimensional ℝ E] (hU : IsOpen U) :
    ∃ K : ℕ → Set E, (∀ n, IsCompact (K n)) ∧ (∀ n, K n ⊆ U) ∧ (∀ n, K n ⊆ interior (K (n + 1))) ∧
      K 1 = ∅ ∧ ∀ x ∈ U, ∃ n, x ∈ K n := by
  haveI := FiniteDimensional.proper_real E
  haveI : LocallyCompactSpace U := hU.locallyCompactSpace
  let K : CompactExhaustion U := default
  refine ⟨fun n => match n with
    | 0 => ∅
    | 1 => ∅
    | n + 2 => (↑) '' K n, ?_, ?_, ?_, rfl, fun x hx => ?_⟩
  · rintro (_ | _ | n)
    exacts [isCompact_empty, isCompact_empty, (K.isCompact n).image continuous_subtype_val]
  · rintro (_ | _ | n)
    exacts [empty_subset _, empty_subset _, Subtype.coe_image_subset _ _]
  · rintro (_ | _ | n)
    · exact empty_subset _
    · exact empty_subset _
    · refine (image_mono (K.subset_interior_succ n)).trans (interior_maximal
        (image_mono interior_subset) (hU.isOpenMap_subtype_val _ isOpen_interior))
  · obtain ⟨n, hn⟩ := K.exists_mem ⟨x, hx⟩
    exact ⟨n + 2, _, hn, rfl⟩

end Sum

end MathlibExt.SmoothForms
