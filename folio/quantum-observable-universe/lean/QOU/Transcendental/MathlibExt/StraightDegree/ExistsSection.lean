import QOU.Transcendental.MathlibExt.StraightDegree.VolumeDefs

/-!
# A measurable section of a covering

Let `p : Y → M` be a covering of a quotient of a geometry. There is a measurable subset of `Y` that `p` maps bijectively
to `M`: cover `Y` by countably many open sets on which `p` is injective, and take from each the points over the part of
`M` that the earlier ones do not reach.

Archimedean step: T1 Geom.Quot.exists_section
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory Function

/-- **A measurable section.** -/
theorem Geom.Quot.exists_section {d : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    {Y : Type*} [TopologicalSpace Y] {g : Geom d V Y} [MeasurableSpace Y] [BorelSpace Y] [SecondCountableTopology Y]
    [Nonempty Y] {M : Type*} [TopologicalSpace M] {p : C(Y, M)} {ν : MeasureTheory.Measure Y} (h : g.Quot ν p) :
    ∃ T : Set Y, MeasurableSet T ∧ InjOn p T ∧ p '' T = univ := by
  letI : MeasurableSpace M := borel M
  haveI : BorelSpace M := ⟨rfl⟩
  have hloc : ∀ y : Y, ∃ U : Set Y, IsOpen U ∧ y ∈ U ∧ InjOn p U := fun y => by
    obtain ⟨e, hy, he⟩ := h.cov.isLocalHomeomorph y
    exact ⟨e.source, e.open_source, hy, by rw [he]; exact e.injOn⟩
  choose U hUo hyU hUi using hloc
  obtain ⟨t, ht, hcov⟩ := TopologicalSpace.countable_cover_nhds fun y => (hUo y).mem_nhds (hyU y)
  have htne : t.Nonempty := by
    obtain ⟨q⟩ := ‹Nonempty Y›
    obtain ⟨x, hx, _⟩ := mem_iUnion₂.1 (hcov ▸ mem_univ q : q ∈ ⋃ x ∈ t, U x)
    exact ⟨x, hx⟩
  obtain ⟨e, he⟩ := ht.exists_eq_range htne
  let W : ℕ → Set M := disjointed fun n => p '' U (e n)
  have hWm : ∀ n, MeasurableSet (W n) := fun n => MeasurableSet.disjointed
    (fun n => (h.cov.isLocalHomeomorph.isOpenMap _ (hUo _)).measurableSet) n
  have hWs : ∀ n, W n ⊆ p '' U (e n) := fun n => disjointed_subset _ n
  have hWd : Pairwise (Disjoint on W) := disjoint_disjointed _
  refine ⟨⋃ n, U (e n) ∩ p ⁻¹' W n, MeasurableSet.iUnion fun n =>
    (hUo _).measurableSet.inter (p.continuous.measurable (hWm n)), ?_, eq_univ_iff_forall.2 fun z => ?_⟩
  · intro x hx y hy hxy
    obtain ⟨n, hn, hn'⟩ := mem_iUnion.1 hx
    obtain ⟨m, hm, hm'⟩ := mem_iUnion.1 hy
    have hnm : n = m := by
      by_contra hne
      exact Set.disjoint_left.1 (hWd hne) hn' (by show p x ∈ W m; rw [hxy]; exact hm')
    subst hnm
    exact hUi _ hn hm hxy
  · have : z ∈ ⋃ n, W n := by
      rw [iUnion_disjointed]
      obtain ⟨y, rfl⟩ := h.surj z
      obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.1 (hcov ▸ mem_univ y : y ∈ ⋃ x ∈ t, U x)
      obtain ⟨n, rfl⟩ : x ∈ range e := he ▸ hx
      exact mem_iUnion.2 ⟨n, y, hxy, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 this
    obtain ⟨y, hy, rfl⟩ := hWs n hn
    exact ⟨y, mem_iUnion.2 ⟨n, hy, hn⟩, rfl⟩

end MathlibExt.StraightDegree
