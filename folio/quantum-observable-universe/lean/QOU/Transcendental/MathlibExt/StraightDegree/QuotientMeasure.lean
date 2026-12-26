import QOU.Transcendental.MathlibExt.StraightDegree.SectionVolume

/-!
# The volume of a quotient

Archimedean step: T3 Quot.exists_measure

There is a measure on `M` for which `p` is locally volume preserving, and it gives to `p(S)` the
volume of `S` for each measurable `S` on which `p` is injective. So the volume of `M` is that of
any fundamental domain.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory Function

variable {d : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type*} [TopologicalSpace Y] {g : Geom d V Y} [MeasurableSpace Y] [BorelSpace Y]
  {ν : Measure Y} {M : Type*} [TopologicalSpace M] [MeasurableSpace M] [BorelSpace M]
  {p : C(Y, M)}

/-- **The volume of a quotient.** There is a measure on `M` for which `p` is locally volume
preserving, and it gives every measurable section over all of `M` the volume of `M`. -/
theorem Geom.Quot.exists_measure [SecondCountableTopology Y] (h : g.Quot ν p) :
    ∃ μ : Measure M, Descends p ν μ ∧ ∀ S : Set Y, MeasurableSet S → InjOn p S →
      MeasurableSet (p '' S) → μ (p '' S) = ν S := by
  have hloc : ∀ y : Y, ∃ U : Set Y, IsOpen U ∧ y ∈ U ∧ InjOn p U := fun y => by
    obtain ⟨e, hy, he⟩ := h.cov.isLocalHomeomorph y
    exact ⟨e.source, e.open_source, hy, by rw [he]; exact e.injOn⟩
  choose U hUo hyU hUi using hloc
  rcases isEmpty_or_nonempty Y with hY | hY
  · refine ⟨0, fun V _ _ A _ hA => ?_, fun S _ _ _ => ?_⟩ <;>
      simp [Set.eq_empty_of_isEmpty]
  obtain ⟨t, ht, hcov⟩ := TopologicalSpace.countable_cover_nhds fun y => (hUo y).mem_nhds (hyU y)
  have htne : t.Nonempty := by
    obtain ⟨q⟩ := hY
    obtain ⟨x, hx, _⟩ := mem_iUnion₂.1 (hcov ▸ mem_univ q : q ∈ ⋃ x ∈ t, U x)
    exact ⟨x, hx⟩
  obtain ⟨e, he⟩ := ht.exists_eq_range htne
  let W : ℕ → Set M := disjointed fun n => p '' U (e n)
  have hWm : ∀ n, MeasurableSet (W n) := fun n => MeasurableSet.disjointed
    (fun n => (h.cov.isLocalHomeomorph.isOpenMap _ (hUo _)).measurableSet) n
  have hWs : ∀ n, W n ⊆ p '' U (e n) := fun n => disjointed_subset _ n
  have hWd : Pairwise (Disjoint on W) := disjoint_disjointed _
  have hWu : ⋃ n, W n = univ := by
    rw [iUnion_disjointed, eq_univ_iff_forall]
    intro z
    obtain ⟨y, rfl⟩ := h.surj z
    obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.1 (hcov ▸ mem_univ y : y ∈ ⋃ x ∈ t, U x)
    obtain ⟨n, rfl⟩ : x ∈ range e := he ▸ hx
    exact mem_iUnion.2 ⟨n, y, hxy, rfl⟩
  have hpm := p.continuous.measurable
  let μ : Measure M := Measure.sum fun n => (ν.restrict (U (e n) ∩ p ⁻¹' W n)).map p
  have hμ : ∀ S : Set Y, MeasurableSet S → InjOn p S → MeasurableSet (p '' S) →
      μ (p '' S) = ν S := by
    intro S hS hSi hSm
    rw [Measure.sum_apply _ hSm]
    have h1 : ν S = ∑' n, ν (S ∩ p ⁻¹' W n) := by
      rw [← measure_iUnion (fun i j hij => ((hWd hij).preimage p).mono inter_subset_right
        inter_subset_right) fun n => hS.inter (hpm (hWm n)), ← inter_iUnion, ← preimage_iUnion, hWu,
        preimage_univ, inter_univ]
    rw [h1]
    refine tsum_congr fun n => ?_
    rw [Measure.map_apply hpm hSm, Measure.restrict_apply (hpm hSm)]
    refine h.measure_eq ((hpm hSm).inter ((hUo _).measurableSet.inter (hpm (hWm n))))
      (hS.inter (hpm (hWm n))) ((hUi _).mono fun x hx => hx.2.1) (hSi.mono inter_subset_left) ?_
    ext z
    constructor
    · rintro ⟨x, ⟨⟨s, hs, hsx⟩, _, hxW⟩, rfl⟩
      exact ⟨s, ⟨hs, show p s ∈ W n from hsx ▸ hxW⟩, hsx⟩
    · rintro ⟨s, ⟨hs, hsW⟩, rfl⟩
      obtain ⟨u, hu, hus⟩ := hWs n hsW
      exact ⟨u, ⟨⟨s, hs, hus.symm⟩, hu, show p u ∈ W n from hus ▸ hsW⟩, hus⟩
  refine ⟨μ, fun V hV hVi A hA hAV => ?_, hμ⟩
  have e1 : p '' (p ⁻¹' A ∩ V) = A := by
    rw [inter_comm, image_inter_preimage]; exact inter_eq_right.2 hAV
  rw [← hμ (p ⁻¹' A ∩ V) ((hpm hA).inter hV.measurableSet) (hVi.mono inter_subset_right)
    (e1.symm ▸ hA), e1]

end MathlibExt.StraightDegree
