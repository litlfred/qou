import QOU.BringsSurface.BringsSurfaceRoot
import QOU.Transcendental.BringsSurface.CartanOrderedProductLimit

/-!
# The abelianisation class holds for multiplicative integrals along paths

The class `MISWAbelianisation` asks that a sequence of group elements be the exponentials of a
sequence of periods. Here it is derived for the multiplicative integrals of Cartan-valued
connections `a n (t) dt · H` along a path, one connection for each level `n`: the multiplicative
integral is the limit of the ordered products, and the period is the ordinary integral.

Archimedean step: T3 misw_abelianisation_path

## References
- [yekutieli2015] multiplicative integration as a limit of ordered products
- [leitner2026] brings-surface/mi-sw-abelianisation
-/

set_option autoImplicit false

open Set Filter Topology NormedSpace
open QOU.Transcendental.LiftingDescent.AnalyticChenKZODE

namespace QOU.Transcendental.BringsSurface

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

/-- The homomorphism `c ↦ exp (c H)` from the additive group of complex numbers. -/
noncomputable def cartanExp (H : A) : Multiplicative ℂ →* A where
  toFun c := exp (c.toAdd • H)
  map_one' := by simp
  map_mul' c d := by
    rw [toAdd_mul, add_smul]
    exact exp_add_of_commute_of_mem_ball (𝕂 := ℝ) (((Commute.refl H).smul_left _).smul_right _) (by simp [expSeries_radius_eq_top]) (by simp [expSeries_radius_eq_top])

/-- **Abelianisation along a path.** For every level `n` let `a n` be continuous on `[0, 1]`, and
let the ordered products of the connection `a n (t) dt · H` converge to `mi n`. Then
`mi n = exp ((∫ a n) H)` for every `n`. -/
-- Ref: [leitner2026] brings-surface/mi-sw-abelianisation
theorem misw_abelianisation_path [NormOneClass A] (H : A) (a : ℕ → ℝ → ℂ)
    (ha : ∀ n, ContinuousOn (a n) (Icc 0 1)) (mi : ℕ → A)
    (hmi : ∀ n, Tendsto (eulerOrderedProd fun t => a n t • H) atTop (𝓝 (mi n))) :
    QOU.BringsSurface.MISWAbelianisation (cartanExp H) (fun n => ∫ t in (0 : ℝ)..1, a n t) mi :=
  ⟨fun n => tendsto_nhds_unique (hmi n) (tendsto_orderedProd_cartan H (ha n))⟩

end QOU.Transcendental.BringsSurface
