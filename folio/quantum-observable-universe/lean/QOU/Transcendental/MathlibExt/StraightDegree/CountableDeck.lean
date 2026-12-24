import Mathlib.Topology.Bases
import Mathlib.Topology.SeparatedMap

/-!
# Countably many deck maps suffice

Archimedean step: T3 exists_countable_deck

Let `p : Y → M` be locally injective and `Y` second countable. If a family of continuous maps of
`Y` over `M` connects any two points of each fibre, then countably many of its members do.

**Why.** The set of pairs of points in the same fibre is second countable, and a map that connects
one pair connects all pairs near it.
-/

set_option autoImplicit false

namespace MathlibExt.StraightDegree

open Set Filter Topology

/-- **Countably many deck maps suffice** to connect the points of each fibre. -/
theorem exists_countable_deck {Y M ι : Type*} [TopologicalSpace Y] [SecondCountableTopology Y]
    [Nonempty ι] {p : Y → M} (hp : IsLocallyInjective p) {f : ι → Y → Y}
    (hf : ∀ i, Continuous (f i)) (hpf : ∀ i z, p (f i z) = p z)
    (ht : ∀ y y', p y = p y' → ∃ i, f i y = y') :
    ∃ e : ℕ → ι, ∀ y y', p y = p y' → ∃ n, f (e n) y = y' := by
  let Z := {q : Y × Y // p q.1 = p q.2}
  choose i hi using fun q : Z => ht q.1.1 q.1.2 q.2
  let N : Z → Set Z := fun q => {q' | f (i q) q'.1.1 = q'.1.2}
  have hN : ∀ q q', q' ∈ N q → N q ∈ 𝓝 q' := by
    intro q q' hq'
    obtain ⟨U, hU, hqU, hinj⟩ := hp q'.1.2
    have h1 : ∀ᶠ z : Z in 𝓝 q', f (i q) z.1.1 ∈ U :=
      ((hf (i q)).comp (continuous_fst.comp continuous_subtype_val)).continuousAt.eventually
        (hU.mem_nhds (by
          show f (i q) q'.1.1 ∈ U; rw [show f (i q) q'.1.1 = q'.1.2 from hq']; exact hqU))
    have h2 : ∀ᶠ z : Z in 𝓝 q', z.1.2 ∈ U :=
      (continuous_snd.comp continuous_subtype_val).continuousAt.eventually (hU.mem_nhds hqU)
    filter_upwards [h1, h2] with z hz1 hz2
    exact hinj hz1 hz2 ((hpf (i q) _).trans z.2)
  haveI : SecondCountableTopology Z := inferInstanceAs (SecondCountableTopology
    {q : Y × Y | p q.1 = p q.2})
  obtain ⟨t, ht, hcov⟩ := TopologicalSpace.countable_cover_nhds fun q => hN q q (hi q)
  rcases t.eq_empty_or_nonempty with rfl | htne
  · refine ⟨fun _ => Nonempty.some ‹_›, fun y y' hy => ?_⟩
    have : (⟨(y, y'), hy⟩ : Z) ∈ ⋃ x ∈ (∅ : Set Z), N x := hcov ▸ mem_univ _
    simp at this
  obtain ⟨e, he⟩ := ht.exists_eq_range htne
  refine ⟨fun n => i (e n), fun y y' hy => ?_⟩
  have : (⟨(y, y'), hy⟩ : Z) ∈ ⋃ x ∈ t, N x := hcov ▸ mem_univ _
  obtain ⟨x, hx, hxN⟩ := mem_iUnion₂.1 this
  obtain ⟨n, rfl⟩ : x ∈ range e := he ▸ hx
  exact ⟨n, hxN⟩

end MathlibExt.StraightDegree
