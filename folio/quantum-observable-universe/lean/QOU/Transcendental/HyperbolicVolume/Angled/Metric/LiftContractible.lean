import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Homotopy.Lifting

/-!
# Lifting a map of a contractible space through a covering

A contraction of the space is a homotopy from a constant map, which lifts, to the given map.

Archimedean step: T3 exists_lift_of_contractible
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open unitInterval

/-- **Maps of a contractible space lift through a surjective covering.** -/
theorem exists_lift_of_contractible {E X A : Type*} [TopologicalSpace E] [TopologicalSpace X]
    [TopologicalSpace A] [ContractibleSpace A] {q : E → X} (hq : IsCoveringMap q)
    (hs : Function.Surjective q) (c : C(A, X)) : ∃ ψ : C(A, E), ∀ a, q (ψ a) = c a := by
  obtain ⟨a₀, ⟨H⟩⟩ := id_nullhomotopic A
  obtain ⟨e₀, h₀⟩ := hs (c a₀)
  let F : C(I × A, X) := c.comp H.symm.toContinuousMap
  have hF : ∀ a, F (0, a) = q (ContinuousMap.const A e₀ a) := fun a => by
    change c (H.symm (0, a)) = q e₀
    rw [H.symm.apply_zero, h₀]
    rfl
  refine ⟨(hq.liftHomotopy F (ContinuousMap.const A e₀) hF).comp
    ⟨fun a => (1, a), by fun_prop⟩, fun a => ?_⟩
  refine (congrFun (hq.liftHomotopy_lifts F (ContinuousMap.const A e₀) hF) (1, a)).trans ?_
  change c (H.symm (1, a)) = c a
  rw [H.symm.apply_one]
  rfl

end QOU.HyperbolicVolume.Angled
