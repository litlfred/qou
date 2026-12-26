import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.Glue
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.PiecesEuler
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.PreimagePieces

/-!
# The Riemann–Hurwitz formula over a small convex set

Over a small open set `W` that is convex in a chart, the preimage under a holomorphic map is a disjoint
union of contractible pieces, and counting them gives the Riemann–Hurwitz formula over `W`
(`balanced_of_convex`).

Archimedean step: T3 balanced_of_convex
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.RiemannHurwitzHolomorphic

open Set

universe u

/-- **The formula over a small convex set.** -/
theorem balanced_of_convex (k : Type u) [CommRing k] [IsArtinianRing k] {S Y : Type u}
    [TopologicalSpace S] [ChartedSpace ℂ S] [TopologicalSpace Y] [ChartedSpace ℂ Y] {π : C(S, Y)}
    {y : Y} {F : Finset S} {α : S → OpenPartialHomeomorph S ℂ} {r : ℝ} {U : Set Y}
    (h : FibreCharts π y F α r U) {W : Set Y} (hWU : W ⊆ U) (hWo : IsOpen W) (hWn : W.Nonempty)
    (hWc : Convex ℝ (chartAt ℂ y '' W)) :
    Balanced k π (∑ x ∈ F, mult π x) (fun x => mult π x - 1) W := by
  obtain ⟨n, O, ho, hd, hc, hu, hn⟩ := preimage_pieces h hWU hWo hWn hWc
  obtain ⟨fE, ME, bE, hE⟩ := euler_pieces k O ho hd hc
  haveI : ContractibleSpace W := by
    haveI := hWc.contractibleSpace (hWn.image _)
    exact ((chartAt ℂ y).homeomorphOfImageSubsetSource (hWU.trans h.sub) rfl).contractibleSpace
  obtain ⟨fB, MB, bB, hB⟩ := euler_pieces k (fun _ : Fin 1 => W) (fun _ => hWo)
    (fun i j hij => (hij (Subsingleton.elim i j)).elim) fun _ => inferInstance
  rw [hu] at fE bE hE
  rw [iUnion_const] at fB bB hB
  refine ⟨fB, fE, max ME MB, bB.mono (le_max_right _ _), bE.mono (le_max_left _ _), fun M' hM' => ?_⟩
  rw [hE M' ((le_max_left _ _).trans hM'), hB M' ((le_max_right _ _).trans hM'), ← hn]
  push_cast
  ring

end MathlibExt.RiemannHurwitzHolomorphic

end
