import QOU.Transcendental.MathlibExt.CompactSurface.DiscCover.ExistsDisc

/-!
# Finite covers of a compact Riemann surface by coordinate discs: `exists_discCover`

One step towards `exists_discCover`; see `DiscCover.lean`.

Archimedean step: T3 exists_discCover
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology Metric
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X]

section existence

variable [IsManifold 𝓘(ℂ) 1 X]

theorem exists_discCover [CompactSpace X] (p : X) :
    ∃ (ι : Type u) (_ : Fintype ι) (C : DiscCover X ι) (i : ι),
      p ∈ (C.e i).source ∧ C.e i p = 0 := by
  choose e h1 h2 h3 h4 using exists_disc (X := X)
  let U : X → Set X := fun x => (e x).source ∩ e x ⁻¹' ball 0 (1 / 2)
  have hU : ∀ x, IsOpen (U x) := fun x =>
    (e x).continuousOn.isOpen_inter_preimage (e x).open_source isOpen_ball
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover U hU fun x _ =>
    mem_iUnion.2 ⟨x, h3 x, by rw [mem_preimage, h4]; exact mem_ball_self (by norm_num)⟩
  let c : Option t → X := fun i => i.elim p Subtype.val
  refine ⟨Option t, inferInstance,
    ⟨fun i => e (c i), fun i => h1 _, fun i => h2 _, fun x => ?_⟩, none, h3 p, h4 p⟩
  obtain ⟨y, hy, hx⟩ := mem_iUnion₂.1 (ht (mem_univ x))
  exact ⟨some ⟨y, hy⟩, hx.1, mem_ball_zero_iff.1 hx.2⟩

end existence

end CompactSurface
