import QOU.Transcendental.MathlibExt.StraightDegree.Scratch3

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory Function

variable {d : ℕ} {Y : Type*} [TopologicalSpace Y] {g : Geom d Y} [MeasurableSpace Y] [BorelSpace Y]
  {ν : Measure Y} {M : Type*} [TopologicalSpace M] [MeasurableSpace M] [BorelSpace M] {p : C(Y, M)}

omit [BorelSpace Y] [MeasurableSpace M] [BorelSpace M] in
/-- Countably many symmetries over `M` suffice to connect the points of each fibre. -/
theorem Geom.Quot.exists_countable_deck [SecondCountableTopology Y] (h : g.Quot ν p) :
    ∃ F : ℕ → Y ≃ₜ Y, (∀ n, g.Sym ν (F n) ∧ ∀ z, p (F n z) = p z) ∧
      ∀ y y', p y = p y' → ∃ n, F n y = y' := by
  let Z := {q : Y × Y // p q.1 = p q.2}
  choose f hf hpf hfy using fun q : Z => h.deck q.1.1 q.1.2 q.2
  let N : Z → Set Z := fun q => {q' | f q q'.1.1 = q'.1.2}
  have hN : ∀ q q', q' ∈ N q → N q ∈ 𝓝 q' := by
    intro q q' hq'
    obtain ⟨U, hU, hqU, hinj⟩ := h.cov.isLocalHomeomorph.isLocallyInjective q'.1.2
    have h1 : ∀ᶠ z : Z in 𝓝 q', f q z.1.1 ∈ U :=
      ((f q).continuous.comp (continuous_fst.comp continuous_subtype_val)).continuousAt.eventually
        (hU.mem_nhds (by show f q q'.1.1 ∈ U; rw [show f q q'.1.1 = q'.1.2 from hq']; exact hqU))
    have h2 : ∀ᶠ z : Z in 𝓝 q', z.1.2 ∈ U :=
      (continuous_snd.comp continuous_subtype_val).continuousAt.eventually (hU.mem_nhds hqU)
    filter_upwards [h1, h2] with z hz1 hz2
    exact hinj hz1 hz2 ((hpf q _).trans z.2)
  haveI : SecondCountableTopology Z := inferInstanceAs (SecondCountableTopology
    {q : Y × Y | p q.1 = p q.2})
  rcases isEmpty_or_nonempty Z with hZ | hZ
  · have : IsEmpty Y := ⟨fun y => hZ.elim ⟨(y, y), rfl⟩⟩
    exact ⟨fun _ => Homeomorph.refl Y, fun _ => ⟨⟨MeasurePreserving.id ν, fun _ _ => rfl⟩,
      fun _ => rfl⟩, fun y => isEmptyElim y⟩
  obtain ⟨t, ht, hcov⟩ := TopologicalSpace.countable_cover_nhds fun q => hN q q (hfy q)
  have htne : t.Nonempty := by
    obtain ⟨q⟩ := hZ
    have : q ∈ ⋃ x ∈ t, N x := hcov ▸ mem_univ q
    obtain ⟨x, hx, _⟩ := mem_iUnion₂.1 this
    exact ⟨x, hx⟩
  obtain ⟨e, he⟩ := ht.exists_eq_range htne
  refine ⟨fun n => f (e n), fun n => ⟨hf _, hpf _⟩, fun y y' hy => ?_⟩
  have : (⟨(y, y'), hy⟩ : Z) ∈ ⋃ x ∈ t, N x := hcov ▸ mem_univ _
  obtain ⟨x, hx, hxN⟩ := mem_iUnion₂.1 this
  obtain ⟨n, rfl⟩ : x ∈ range e := he ▸ hx
  exact ⟨n, hxN⟩

/-- **Two measurable sections over the same set have the same volume.** -/
theorem Geom.Quot.measure_eq [SecondCountableTopology Y] (h : g.Quot ν p) {S S' : Set Y}
    (hS : MeasurableSet S) (hS' : MeasurableSet S') (hi : InjOn p S) (hi' : InjOn p S')
    (he : p '' S = p '' S') : ν S = ν S' := by
  obtain ⟨F, hF, hFy⟩ := h.exists_countable_deck
  let T : ℕ → Set Y := disjointed fun n => S ∩ F n ⁻¹' S'
  have hTm : ∀ n, MeasurableSet (T n) := fun n =>
    MeasurableSet.disjointed (fun n => hS.inter ((F n).continuous.measurable hS')) n
  have hTs : ∀ n, T n ⊆ S ∩ F n ⁻¹' S' := fun n => disjointed_subset _ n
  have hTd : Pairwise (Disjoint on T) := disjoint_disjointed _
  have hTu : ⋃ n, T n = S := by
    rw [iUnion_disjointed]
    refine subset_antisymm (iUnion_subset fun n => inter_subset_left) fun x hx => ?_
    obtain ⟨x', hx', hxx⟩ : p x ∈ p '' S' := he ▸ mem_image_of_mem p hx
    obtain ⟨n, hn⟩ := hFy x x' hxx.symm
    exact mem_iUnion.2 ⟨n, hx, by rw [mem_preimage, hn]; exact hx'⟩
  have hTu' : ⋃ n, F n '' T n = S' := by
    refine subset_antisymm (iUnion_subset fun n => ?_) fun x' hx' => ?_
    · rintro _ ⟨x, hx, rfl⟩; exact (hTs n hx).2
    · obtain ⟨x, hx, hxx⟩ : p x' ∈ p '' S := he ▸ mem_image_of_mem p hx'
      obtain ⟨n, hn⟩ := mem_iUnion.1 (hTu.symm ▸ hx : x ∈ ⋃ n, T n)
      refine mem_iUnion.2 ⟨n, x, hn, hi' (hTs n hn).2 hx' ?_⟩
      rw [(hF n).2, hxx]
  have hTd' : Pairwise (Disjoint on fun n => F n '' T n) := by
    intro i j hij
    rw [Function.onFun, Set.disjoint_left]
    rintro _ ⟨x, hx, rfl⟩ ⟨x', hx', e⟩
    have : x' = x := hi (hTs j hx').1 (hTs i hx).1 (by rw [← (hF j).2 x', e, (hF i).2])
    exact Set.disjoint_left.1 (hTd hij) hx (this ▸ hx')
  rw [← hTu, ← hTu', measure_iUnion hTd hTm, measure_iUnion hTd' fun n =>
    (F n).measurableEmbedding.measurableSet_image.2 (hTm n)]
  refine tsum_congr fun n => ?_
  conv_lhs => rw [← preimage_image_eq (T n) (F n).injective]
  exact (hF n).1.1.measure_preimage_emb (F n).measurableEmbedding _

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
