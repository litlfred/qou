import QOU.Transcendental.MathlibExt.StraightDegree.VolumeDefs

/-!
# Countably many symmetries suffice

Archimedean step: T3 Quot.exists_countable_deck

Countably many symmetries over `M` connect all points of each fibre of a quotient.

**Why.** The set of pairs of points in the same fibre is second countable, and a symmetry that
connects one pair connects all pairs near it.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory Function

variable {d : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type*} [TopologicalSpace Y] {g : Geom d V Y} [MeasurableSpace Y]
  {ν : Measure Y} {M : Type*} [TopologicalSpace M] {p : C(Y, M)}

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

end MathlibExt.StraightDegree
