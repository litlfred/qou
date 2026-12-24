import Mathlib.Analysis.Convex.Star
import Mathlib.Order.Interval.Set.UnorderedInterval

/-!
# The contraction of a star-shaped set to its centre

* `Poincare.ray`: the map `(x, t) ↦ p + t(x - p)`.
* `Poincare.ray_mem`: it maps `U × [0, 1]` to `U` if `U` is star-shaped about `p`.
* `Set.uIoc_subset_Icc_of_le`: `Ι a b ⊆ [a, b]` for `a ≤ b`.
-/

theorem Set.uIoc_subset_Icc_of_le {α : Type*} [LinearOrder α] {a b : α} (h : a ≤ b) :
    Set.uIoc a b ⊆ Set.Icc a b := by
  rw [Set.uIoc_of_le h]
  exact Set.Ioc_subset_Icc_self

namespace MathlibExt.Poincare

variable {𝕜 E : Type*} [Ring 𝕜] [PartialOrder 𝕜] [IsOrderedRing 𝕜] [AddCommGroup E] [Module 𝕜 E]

/-- The contraction `(x, t) ↦ p + t(x - p)` to `p`. -/
def ray (p : E) (z : E × 𝕜) : E := p + z.2 • (z.1 - p)

theorem ray_mem {p : E} {U : Set E} (hp : StarConvex 𝕜 p U) {x : E} (hx : x ∈ U) {t : 𝕜}
    (ht : t ∈ Set.Icc (0 : 𝕜) 1) : (x, t) ∈ ray p ⁻¹' U :=
  hp.add_smul_sub_mem hx ht.1 ht.2

end MathlibExt.Poincare
