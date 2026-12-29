import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# Filling a contractible loop by small cells: `exists_near`

One step towards `exists_subdivision`; see `GridFilling.lean`.

Archimedean step: T1 exists_near
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.KhesinClosed

variable {M : Type*} [MetricSpace M]

/-- Points of a dense set near given points; points of the set are kept. -/
lemma exists_near {T : Set M} (hT : Dense T) {δ : ℝ} (hδ : 0 < δ) :
    ∃ u : M → M, (∀ x, u x ∈ T ∧ dist (u x) x < δ) ∧ ∀ x ∈ T, u x = x := by
  have h1 : ∀ x : M, ∃ y, (y ∈ T ∧ dist y x < δ) ∧ (x ∈ T → y = x) := fun x => by
    by_cases hx : x ∈ T
    · exact ⟨x, ⟨hx, by rwa [dist_self]⟩, fun _ => rfl⟩
    · obtain ⟨y, hy, hyT⟩ := hT.exists_mem_open Metric.isOpen_ball ⟨x, Metric.mem_ball_self hδ⟩
      exact ⟨y, ⟨hy, hyT⟩, fun h => absurd h hx⟩
  choose u hu using h1
  exact ⟨u, fun x => (hu x).1, fun x hx => (hu x).2 hx⟩

end MathlibExt.KhesinClosed
