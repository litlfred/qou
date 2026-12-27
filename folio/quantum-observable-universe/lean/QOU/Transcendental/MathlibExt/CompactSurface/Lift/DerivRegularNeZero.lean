import QOU.Transcendental.MathlibExt.CompactSurface.Lift.EventuallyOrdNonneg

/-!
# Homogeneous coordinates as local holomorphic lifts: `deriv_regular_ne_zero`

One step towards `lift_change`; see `Lift.lean`.

Archimedean step: T3 deriv_regular_ne_zero
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- The derivative at a simple zero of `F - F x` is not zero. -/
theorem deriv_regular_ne_zero {F : Mero X} {x : X} (hF : F ≠ 0) (h : ord x F = 1) :
    deriv (fun w => regular F ((chartAt ℂ x).symm w)) (chartAt ℂ x x) ≠ 0 := by
  set g : ℂ → ℂ := fun w => regular F ((chartAt ℂ x).symm w) with hg
  have hga : AnalyticAt ℂ g (chartAt ℂ x x) := (regular_spec F (mk_rep F) x).2 (by omega)
  have ho : meromorphicOrderAt g (chartAt ℂ x x) = (1 : ℤ) := by
    refine Eq.trans (ordAt_congr (regular_spec F (mk_rep F) x).1) ?_
    rw [ordAt_eq_of_mk (mk_rep F) hF x, h]
  have h1 := order_deriv hga.meromorphicAt one_ne_zero ho
  obtain ⟨c, hc0, hc⟩ := (tendsto_ne_zero_iff_meromorphicOrderAt_eq_zero
    hga.deriv.meromorphicAt).2 (by rw [h1]; rfl)
  rw [tendsto_nhds_unique (hga.deriv.continuousAt.tendsto.mono_left
    (nhdsWithin_le_nhds (s := {chartAt ℂ x x}ᶜ))) hc]
  exact hc0

end CompactSurface
