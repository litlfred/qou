import QOU.Transcendental.MathlibExt.CompactSurface.Points.ConstOfOrdNonneg

/-!
# The order at a point is a discrete valuation: `finite_gaps`

One step towards `ord_mem`; see `Points.lean`.

Archimedean step: T3 finite_gaps
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
variable [CompactSpace X] [ConnectedSpace X]

/-- **Functions with one pole.** For all but finitely many `n` there is a meromorphic function whose
only pole is at `P`, of order `n + 1`. -/
theorem finite_gaps (P : X) :
    {n : ℕ | ¬∃ F : Mero X, (∀ x, x ≠ P → 0 ≤ ord x F) ∧ ord P F = -((n : ℤ) + 1)}.Finite := by
  obtain ⟨ι, _, C, o, hP, hP0⟩ := exists_discCover P
  refine (C.finite_gaps hP hP0).subset fun n hn h => hn ?_
  obtain ⟨f, hf, hpole⟩ := h
  have hev : ∀ x, x ≠ P → ∀ᶠ y in 𝓝 x, MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) f y := fun x hx => by
    filter_upwards [isOpen_ne.eventually_mem hx] with y hy
    exact hf y hy
  have h1 := hpole.ordAt
  have h2 := ordAt_eq (mdifferentiable_chart P) (C.md o) (mem_chart_source ℂ P) hP h1.1
  have hm : f ∈ merFun X := fun x => by
    by_cases hx : x = P
    · rw [hx]; exact h2.1
    · exact (merAt_of_holomorphic (hev x hx)).meromorphicAt
  refine ⟨mk ⟨f, hm⟩, fun x hx => ?_, ?_⟩
  · rw [ord_mk]
    exact WithTop.untop₀_nonneg.2 (ordAt_nonneg_of_holomorphic (hev x hx))
  · rw [ord_mk]
    change (CompactSurface.ordAt (chartAt ℂ P) f P).untop₀ = _
    rw [h2.2, h1.2, WithTop.untop₀_coe]
    push_cast; ring

end CompactSurface
