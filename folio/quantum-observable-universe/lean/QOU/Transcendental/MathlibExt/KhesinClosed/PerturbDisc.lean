import QOU.Transcendental.MathlibExt.KhesinClosed.PerturbDisc.ExistsPerturb

/-!
# Discs in general position

An edge is a `C¹` curve `γ : [0, 1] → ℝ³` in a chart `k`. `Crosses k γ G`: the disc `G` crosses it
transversally, and not at its ends. Let the boundary of `G` miss the edges. Then `G` can be moved
inside, so that it crosses a further edge transversally, and still crosses the others transversally
(`exists_perturb`). The move is `k G + θ p` in the chart of the further edge, where `θ` is a bump
function and `p` is small and not a critical value of `(w, t) ↦ γ t - k G w`.

Archimedean step: T2 exists_crosses_all values of a map of `ℝ³` form a null set
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- **A disc that crosses finitely many edges transversally**, with a given boundary. -/
theorem exists_crosses_all [T2Space M] {G : ℂ → M} (hG : IsDisc I G) {ι : Type*} [Finite ι]
    {κ : ι → OpenPartialHomeomorph M R3} (hκ : ∀ i, SmoothChart I (κ i)) {γ : ι → ℝ → R3}
    (hγ : ∀ i, ContDiffOn ℝ 1 (γ i) (Icc 0 1))
    (hb : ∀ i, ∀ w ∈ Metric.closedBall (0 : ℂ) 1, w ∉ Metric.ball (0 : ℂ) 1 →
      ∀ t ∈ Icc (0 : ℝ) 1, G w ≠ (κ i).symm (γ i t)) :
    ∃ G', IsDisc I G' ∧ (∀ w ∉ Metric.ball (0 : ℂ) 1, G' w = G w) ∧
      ∀ i, Crosses (κ i) (γ i) G' := by
  obtain ⟨n, ⟨f⟩⟩ := Finite.exists_equiv_fin ι
  haveI : Fintype ι := Fintype.ofEquiv _ f.symm
  have key : ∀ s : Finset ι, ∃ G', IsDisc I G' ∧ (∀ w ∉ Metric.ball (0 : ℂ) 1, G' w = G w) ∧
      ∀ i ∈ s, Crosses (κ i) (γ i) G' := fun s => by
    induction s using Finset.cons_induction with
    | empty => exact ⟨G, hG, fun _ _ => rfl, fun i hi => absurd hi (Finset.notMem_empty i)⟩
    | cons j s _ ih =>
      obtain ⟨G₁, h1, h2, h3⟩ := ih
      obtain ⟨G₂, h4, h5, h6, h7⟩ := exists_perturb h1 s hκ hγ
        (fun i w hw hwb t ht => by rw [h2 w hwb]; exact hb i w hw hwb t ht) h3 j
      refine ⟨G₂, h4, fun w hw => (h5 w hw).trans (h2 w hw), fun i hi => ?_⟩
      rcases Finset.mem_cons.1 hi with rfl | hi
      · exact h6
      · exact h7 i hi
  obtain ⟨G', h1, h2, h3⟩ := key Finset.univ
  exact ⟨G', h1, h2, fun i => h3 i (Finset.mem_univ i)⟩

end MathlibExt.KhesinClosed
