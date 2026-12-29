import Mathlib.MeasureTheory.Group.FundamentalDomain

/-!
# A fundamental domain of a covering action

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`. Every point of an invariant set `Ω` has a neighbourhood that is
disjoint from its translates. Countably many of these neighbourhoods cover `Ω`, and from each one the translates of the earlier ones are removed.

Archimedean step: T1 exists_isFundamentalDomain_of_cover
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Topology
open scoped Pointwise

/-- **A covering action has a measurable fundamental domain.** -/
theorem exists_isFundamentalDomain_of_cover {G X : Type*} [Group G] [Countable G] [TopologicalSpace X] [SecondCountableTopology X] [MeasurableSpace X]
    [OpensMeasurableSpace X] [MulAction G X] [MeasurableConstSMul G X] {μ : Measure X} {Ω : Set X} (hΩ : MeasurableSet Ω) (h0 : μ Ωᶜ = 0)
    (hG : ∀ g : G, ∀ p ∈ Ω, g • p ∈ Ω) (hc : ∀ p ∈ Ω, ∃ U ∈ 𝓝 p, ∀ g : G, ∀ q ∈ U, g • q ∈ U → g = 1) :
    ∃ D ⊆ Ω, MeasurableSet D ∧ IsFundamentalDomain G D μ := by
  have hc' : ∀ p : X, ∃ U : Set X, IsOpen U ∧ (p ∈ Ω → p ∈ U) ∧ ∀ g : G, ∀ q ∈ U, g • q ∈ U → g = 1 := fun p => by
    by_cases hp : p ∈ Ω
    · obtain ⟨U, hU, h1⟩ := hc p hp
      obtain ⟨V, hV, hVo, hpV⟩ := mem_nhds_iff.1 hU
      exact ⟨V, hVo, fun _ => hpV, fun g q hq hgq => h1 g q (hV hq) (hV hgq)⟩
    · exact ⟨∅, isOpen_empty, fun h => (hp h).elim, fun g q hq => hq.elim⟩
  choose U hU hpU hfree using hc'
  obtain ⟨t, -, ht, hcov⟩ := TopologicalSpace.countable_cover_nhdsWithin (s := Ω) (f := U) fun p hp =>
    mem_nhdsWithin_of_mem_nhds ((hU p).mem_nhds (hpU p hp))
  haveI := ht.to_subtype
  obtain ⟨e, he⟩ := exists_injective_nat t
  let D : Set X := ⋃ x : t, (Ω ∩ U x) \ ⋃ y : t, ⋃ (_ : e y < e x), ⋃ g : G, (fun q => g • q) ⁻¹' U y
  have hD : ∀ q, q ∈ D ↔ ∃ x : t, (q ∈ Ω ∧ q ∈ U x) ∧ ∀ y : t, e y < e x → ∀ g : G, g • q ∉ U y := fun q => by
    simp only [D, mem_iUnion, mem_diff, mem_inter_iff, mem_preimage, not_exists]
  have hDm : MeasurableSet D := MeasurableSet.iUnion fun x => (hΩ.inter (hU x).measurableSet).diff <| MeasurableSet.iUnion fun y =>
    MeasurableSet.iUnion fun _ => MeasurableSet.iUnion fun g => measurable_const_smul g (hU y).measurableSet
  have hone : ∀ g : G, ∀ q ∈ D, g • q ∈ D → g = 1 := fun g q hq hgq => by
    obtain ⟨x, ⟨-, h1⟩, h2⟩ := (hD q).1 hq
    obtain ⟨y, ⟨-, h3⟩, h4⟩ := (hD _).1 hgq
    rcases lt_trichotomy (e x) (e y) with h5 | h5 | h5
    · exact absurd h1 (by simpa using h4 x h5 g⁻¹)
    · obtain rfl := he h5
      exact hfree x g q h1 h3
    · exact absurd h3 (h2 y h5 g)
  refine ⟨D, fun q hq => by obtain ⟨x, h1, -⟩ := (hD q).1 hq; exact h1.1, hDm, hDm.nullMeasurableSet, ?_, fun g g' hg => ?_⟩
  · filter_upwards [measure_eq_zero_iff_ae_notMem.1 h0] with p hp
    have hp : p ∈ Ω := not_not.1 hp
    have h1 : ∃ n, ∃ x : t, e x = n ∧ ∃ g : G, g • p ∈ U x := by
      obtain ⟨x, hx, h2⟩ := mem_iUnion₂.1 (hcov hp)
      exact ⟨_, ⟨x, hx⟩, rfl, 1, by rwa [one_smul]⟩
    obtain ⟨n, ⟨x, rfl, g, hg⟩, hmin⟩ := wellFounded_lt.has_min {n | ∃ x : t, e x = n ∧ ∃ g : G, g • p ∈ U x} h1
    exact ⟨g, (hD _).2 ⟨x, ⟨hG g p hp, hg⟩, fun y hy g' h3 => hmin _ ⟨y, rfl, g' * g, by rwa [mul_smul]⟩ hy⟩⟩
  · refine Disjoint.aedisjoint (disjoint_left.2 ?_)
    rintro _ ⟨q, hq, rfl⟩ ⟨q', hq', e1⟩
    have e2 : (g'⁻¹ * g) • q = q' := by rw [mul_smul, inv_smul_eq_iff]; exact e1.symm
    exact hg (inv_mul_eq_one.1 (hone _ q hq (e2 ▸ hq'))).symm

end QOU.HyperbolicVolume.Neumann
