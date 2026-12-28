import QOU.Transcendental.MathlibExt.KhesinClosed.Cones

/-!
# Paths from all points into an open set: `exists_index`

One step towards `exists_legs`; see `Legs.lean`.

Archimedean step: T1 exists_index
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- A measurable choice from a finite cover. -/
lemma exists_index {X : Type*} [MeasurableSpace X] {n : ℕ} {B : ℕ → Set X}
    (hB : ∀ i, MeasurableSet (B i)) (hcov : ∀ x, ∃ i, i < n ∧ x ∈ B i) :
    ∃ j : X → ℕ, Measurable j ∧ ∀ x, j x < n ∧ x ∈ B (j x) := by
  have h1 : ∀ x, ∃ i, x ∈ B i ∧ ∀ l < i, x ∉ B l := fun x => by
    obtain ⟨i, -, hi⟩ := hcov x
    obtain ⟨l, hl, hmin⟩ := Nat.lt_wfRel.wf.has_min {i | x ∈ B i} ⟨i, hi⟩
    exact ⟨l, hl, fun l' h h' => hmin l' h' h⟩
  choose j hj hmin using h1
  refine ⟨j, measurable_to_countable' fun i => ?_, fun x => ⟨?_, hj x⟩⟩
  · have h2 : j ⁻¹' {i} = B i \ ⋃ l ∈ Finset.range i, B l := by
      ext x
      simp only [mem_preimage, mem_singleton_iff, mem_diff, mem_iUnion, Finset.mem_range,
        exists_prop, not_exists, not_and]
      constructor
      · rintro rfl; exact ⟨hj x, hmin x⟩
      · rintro ⟨h3, h4⟩
        rcases lt_trichotomy (j x) i with h | h | h
        · exact absurd (hj x) (h4 _ h)
        · exact h
        · exact absurd h3 (hmin x _ h)
    rw [h2]
    exact (hB i).diff (Finset.measurableSet_biUnion _ fun l _ => hB l)
  · obtain ⟨i, hi, hx⟩ := hcov x
    by_contra h
    exact hmin x i (hi.trans_le (not_lt.1 h)) hx

end

end MathlibExt.KhesinClosed
