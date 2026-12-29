import Mathlib.Topology.Homotopy.Lifting
import QOU.Transcendental.MathlibExt.CompactLocalHomeoCovering

/-!
# A local homeomorphism from a compact simply connected space is a finite quotient map

Let `E` be compact, Hausdorff, simply connected and locally path connected, let `X` be connected and
Hausdorff, and let `p : E → X` be a local homeomorphism. Then `p` is surjective, and its fibres are
the orbits of a finite set of homeomorphisms of `E` that commute with `p`
(`exists_finite_deck`).

A deck transformation is the lift of `p` through the covering map `p`. It is determined by its value
at one point, which lies in a finite fibre.

Archimedean step: T3 `IsLocalHomeomorph.exists_finite_deck`
-/

open Topology

namespace IsLocalHomeomorph

/-- **A local homeomorphism from a compact simply connected space is a finite quotient map.** -/
theorem exists_finite_deck {E X : Type*} [TopologicalSpace E] [TopologicalSpace X]
    [CompactSpace E] [T2Space E] [T2Space X] [SimplyConnectedSpace E] [LocallyPathConnectedSpace E]
    [ConnectedSpace X] {p : E → X} (hp : IsLocalHomeomorph p) :
    Function.Surjective p ∧ ∃ F : Set (E ≃ₜ E), F.Finite ∧ (∀ f ∈ F, ∀ y, p (f y) = p y) ∧
      ∀ a b, p a = p b → ∃ f ∈ F, f a = b := by
  have cov : IsCoveringMap p := fun x => (hp.isCoveringMap_of_compact x).2
  have fin (x : X) := (hp.isCoveringMap_of_compact x).1
  obtain ⟨e₀⟩ : Nonempty E := inferInstance
  refine ⟨Set.range_eq_univ.mp (IsClopen.eq_univ
    ⟨(isCompact_range hp.continuous).isClosed, hp.isOpenMap.isOpen_range⟩ ⟨p e₀, e₀, rfl⟩),
    {f | ∀ y, p (f y) = p y}, ?_, fun f hf => hf, fun a b hab => ?_⟩
  · refine Set.Finite.of_finite_image ((fin (p e₀)).subset ?_) (f := fun f => f e₀) ?_
    · rintro - ⟨f, hf, rfl⟩
      exact hf e₀
    · intro f hf g hg h
      exact DFunLike.coe_injective (cov.eq_of_comp_eq f.continuous g.continuous
        (funext fun y => (hf y).trans (hg y).symm) e₀ h)
  · obtain ⟨F, ⟨h1, h2⟩, -⟩ :=
      cov.existsUnique_continuousMap_lifts ⟨p, hp.continuous⟩ a b hab.symm
    obtain ⟨G, ⟨k1, k2⟩, -⟩ :=
      cov.existsUnique_continuousMap_lifts ⟨p, hp.continuous⟩ b a hab
    have h2' (y) : p (F y) = p y := congrFun h2 y
    have k2' (y) : p (G y) = p y := congrFun k2 y
    have hGF : (G ∘ F : E → E) = id := cov.eq_of_comp_eq (G.continuous.comp F.continuous)
      continuous_id (funext fun y => (k2' _).trans (h2' y)) a (by simp [h1, k1])
    have hFG : (F ∘ G : E → E) = id := cov.eq_of_comp_eq (F.continuous.comp G.continuous)
      continuous_id (funext fun y => (h2' _).trans (k2' y)) b (by simp [h1, k1])
    exact ⟨⟨⟨F, G, congrFun hGF, congrFun hFG⟩, F.continuous, G.continuous⟩, h2', h1⟩

end IsLocalHomeomorph
