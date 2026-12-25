import QOU.Transcendental.MathlibExt.CompactSurface.Points.OrdAtNonnegOfHolomorphic

/-!
# The order at a point is a discrete valuation: `HasPole.ordAt`

One step towards `ord_mem`; see `Points.lean`.

Archimedean step: T3 HasPole.ordAt
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]

section local_

/-- The order at a pole. -/
theorem HasPole.ordAt {e : OpenPartialHomeomorph X ℂ} {P : X} {n : ℕ} {f : X → ℂ}
    (h : HasPole e P n f) : MerAt e f P ∧ ordAt e f P = (-(n : ℤ) : ℤ) := by
  obtain ⟨g, hg, hg0, hfg⟩ := h
  have e1 : ∀ᶠ w in 𝓝[≠] (e P), f (e.symm w) = (w - e P) ^ (-(n : ℤ)) • g w := by
    filter_upwards [hfg] with w hw
    rw [hw, zpow_neg, zpow_natCast, smul_eq_mul]
  have hm : MeromorphicAt (fun w => f (e.symm w)) (e P) := by
    refine MeromorphicAt.congr (f := fun w => (w - e P) ^ (-(n : ℤ)) • g w) ?_
      (e1.mono fun w hw => hw.symm)
    exact (((MeromorphicAt.id _).sub (MeromorphicAt.const _ _)).zpow _).smul hg.meromorphicAt
  exact ⟨hm, (meromorphicOrderAt_eq_int_iff hm).2 ⟨g, hg, hg0, e1⟩⟩

end local_

end CompactSurface
