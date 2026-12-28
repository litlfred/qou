import QOU.Transcendental.MathlibExt.Rado.Punctured
import MathlibExt.RegularQuotient
import QOU.Transcendental.RadoBridge.InterOpenLocPath
import Mathlib.Analysis.Convex.Contractible
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Topology.Homotopy.Lifting

/-!
# Each face minus its corners lifts in `|G|` ways

Bean `qou-gu23`, step 3 of the Riemann–Hurwitz bridge over Radó (owner card 2026-12-27).

A closed face minus its corners is star-shaped about its barycentre
(`MathlibExt.Rado.starConvex_punctured`), hence contractible and simply connected, and it is
locally path connected (`locPathConnectedSpace_convex_inter_isOpen`). So for a covering map `p`
its lifts correspond, by evaluation at the barycentre, to the points of the fibre there
(`liftEquivFibre`). Through the orbit map of a free action that is a covering, the fibre has
`|G|` points, so the face lifts in exactly `|G|` ways (`card_faceLifts`).

Archimedean step: T3 MathlibExt.Rado.card_faceLifts

No axiom, no `sorry`.
-/

set_option autoImplicit false

namespace MathlibExt.Rado

variable {V : Type*} [DecidableEq V]

instance (s : Finset V) : LocallyPathConnectedSpace (punctured s) := by
  rw [punctured_eq]
  exact locPathConnectedSpace_convex_inter_isOpen (convex_convexHull ℝ _)
    ((s.finite_toSet.image _).isClosed.isOpen_compl)

/-- Lifts of a map from a face minus its corners correspond, by evaluation at the barycentre,
to the points of the fibre there. -/
noncomputable def liftEquivFibre (s : Finset V) (hs : 2 ≤ s.card) {E X : Type*}
    [TopologicalSpace E] [TopologicalSpace X] {p : E → X} (cov : IsCoveringMap p)
    (f : C(punctured s, X)) :
    {F : C(punctured s, E) // p ∘ F = f} ≃ p ⁻¹' {f ⟨bary s, bary_mem_punctured s hs⟩} := by
  haveI := (starConvex_punctured s hs).contractibleSpace ⟨_, bary_mem_punctured s hs⟩
  let a₀ : punctured s := ⟨bary s, bary_mem_punctured s hs⟩
  refine
    { toFun := fun F => ⟨F.1 a₀, congrFun F.2 a₀⟩
      invFun := fun e => ⟨(cov.existsUnique_continuousMap_lifts f a₀ e.1 e.2).exists.choose,
        (cov.existsUnique_continuousMap_lifts f a₀ e.1 e.2).exists.choose_spec.2⟩
      left_inv := fun F => ?_
      right_inv := fun e => ?_ }
  · have hu := cov.existsUnique_continuousMap_lifts f a₀ (F.1 a₀) (congrFun F.2 a₀)
    exact Subtype.ext (hu.unique hu.exists.choose_spec ⟨rfl, F.2⟩)
  · exact Subtype.ext (cov.existsUnique_continuousMap_lifts f a₀ e.1 e.2).exists.choose_spec.1

/-- **Each face minus its corners lifts in exactly `|G|` ways** through the orbit map of a free
action that is a covering map. -/
theorem card_faceLifts (s : Finset V) (hs : 2 ≤ s.card)
    {G E : Type*} [Group G] [MulAction G E] [TopologicalSpace E]
    (hfree : ∀ (g : G) (x : E), g • x = x → g = 1)
    (cov : IsCoveringMap (Quotient.mk (MulAction.orbitRel G E)))
    (f : C(punctured s, Quotient (MulAction.orbitRel G E))) :
    Nat.card {F : C(punctured s, E) // Quotient.mk _ ∘ F = f} = Nat.card G := by
  rw [Nat.card_congr (liftEquivFibre s hs cov f)]
  obtain ⟨x, hx⟩ := Quotient.exists_rep (f ⟨bary s, bary_mem_punctured s hs⟩)
  rw [← hx]
  exact MathlibExt.SingularSet.card_fibre_orbit_mk hfree x

end MathlibExt.Rado
