import QOU.Transcendental.MathlibExt.CompactSurface.Lift.ValComb

/-!
# Homogeneous coordinates as local holomorphic lifts

For functions `z₀, …, zₙ`, not all zero, on a compact Riemann surface, `lift z x₀` is the map
`y ↦ (zᵢ / zⱼ)(y)`, where `zⱼ` has the smallest order at `x₀`. It is holomorphic near `x₀`, and
`lift z x₀ y` and `lift z y y` differ by a factor.

Archimedean step: T3 lift_change
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]
variable {n : ℕ}
variable {z : Fin (n + 1) → Mero X} {j : X → Fin (n + 1)} (hj : ∀ x, IsMin z x (j x))
include hj

/-- **The lifts at different points agree up to a factor.** -/
theorem lift_change (x₀ : X) : ∀ᶠ x in 𝓝 x₀, (∀ i, 0 ≤ ord x (z i / z (j x₀))) ∧
    ∃ c : ℂ, c ≠ 0 ∧ lift z j x₀ x = c • lift z j x x := by
  have h1 : ∀ᶠ x in 𝓝 x₀, ∀ i, 0 ≤ ord x (z i / z (j x₀)) :=
    eventually_all.2 fun i => eventually_ord_nonneg ((hj x₀).nonneg i)
  filter_upwards [h1] with x hx
  have h2 : ∀ i, lift z j x₀ x i = lift z j x₀ x (j x) * lift z j x x i := fun i => by
    have h3 := (val_regular (hx (j x))).mul (val_lift hj x i)
    rw [mul_comm, div_mul_div_cancel₀ (hj x).1] at h3
    exact (val_regular (hx i)).unique h3
  refine ⟨hx, lift z j x₀ x (j x), fun h0 => ?_, funext h2⟩
  have h3 := h2 (j x₀)
  rw [h0, zero_mul] at h3
  have h4 : lift z j x₀ x (j x₀) = 1 := by
    refine (val_regular (hx (j x₀))).unique ?_
    have := Val.const x 1
    rwa [map_one, ← div_self (hj x₀).1] at this
  exact one_ne_zero (h4.symm.trans h3)

end CompactSurface
