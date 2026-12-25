import QOU.Transcendental.MathlibExt.StraightDegree.CountableDeck
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeDefs

/-!
# Two sections have the same volume

Archimedean step: T3 Quot.measure_eq

Two measurable subsets of `Y` that `p` maps injectively onto the same subset of `M` have the same
volume.

**Why.** Cut the first into countably many measurable pieces, each moved into the second by one
symmetry.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory Function

variable {d : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type*} [TopologicalSpace Y] {g : Geom d V Y} [MeasurableSpace Y] [BorelSpace Y]
  {M : Type*} [TopologicalSpace M] {p : C(Y, M)}

/-- **Two measurable sections over the same set have the same volume.** -/
theorem Geom.Quot.measure_eq [SecondCountableTopology Y] {ν : MeasureTheory.Measure Y}
    (h : g.Quot ν p) {S S' : Set Y} (hS : MeasurableSet S) (hS' : MeasurableSet S') (hi : InjOn p S) (hi' : InjOn p S')
    (he : p '' S = p '' S') : ν S = ν S' := by
  let ι := {f : Y ≃ₜ Y // g.Sym ν f ∧ ∀ z, p (f z) = p z}
  haveI : Nonempty ι := ⟨⟨Homeomorph.refl Y, ⟨MeasurePreserving.id ν, fun _ _ => rfl⟩,
    fun _ => rfl⟩⟩
  obtain ⟨e, he'⟩ := exists_countable_deck (f := fun i : ι => (i.1 : Y → Y))
    h.cov.isLocalHomeomorph.isLocallyInjective (fun i => i.1.continuous) (fun i => i.2.2)
    fun y y' hy => (h.deck y y' hy).elim fun f hf => ⟨⟨f, hf.1, hf.2.1⟩, hf.2.2⟩
  let F : ℕ → Y ≃ₜ Y := fun n => (e n).1
  have hF : ∀ n, g.Sym ν (F n) ∧ ∀ z, p (F n z) = p z := fun n => (e n).2
  have hFy : ∀ y y', p y = p y' → ∃ n, F n y = y' := he'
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

end MathlibExt.StraightDegree
