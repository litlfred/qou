import QOU.Transcendental.FluidDynamics.DSSSingularSet.SubsetOfBound
import QOU.Transcendental.FluidDynamics.DSSSingularSet.MemSingularSet
import QOU.Transcendental.FluidDynamics.DSSSingularSet.BoundOfSubset

/-!
# When a self-similar blow-up is singular at one point only

Bean qou-8wbk (item 6 of qou-innq): the space-time singular set of a backward discretely
self-similar field, as in Part B of `conj:regularity-breakdown`.

Let `u(t, x)`, `t < T`, satisfy `L u(T - L²(T - t), x₀ + L y) = u(t, x₀ + y)` for some `L > 1`, and
let `u` be nonzero somewhere. A point is singular when `u` is unbounded near it.

**Theorem** (`IsBackwardDSS.singularSet_eq_singleton_iff`). The singular set is `{(T, x₀)}` if and
only if `(|y|² + (T - t)) |u(t, x₀ + y)|² ≤ C` for some `C`. For the Leray profile
`V(y, s) = √(T - t) u(t, x₀ + √(T - t) y)`, `s = -log (T - t)`, the bound reads
`(1 + |y|²)|V|² ≤ C` (`profile_bound_eq`): the decay class `|V| = O(|y|⁻¹)` of Part B.

**Why.** Put `g = |y|² + (T - t)`. Rescaling by `Lᵏ` multiplies `g` by `L²ᵏ` and leaves `g |u|²`
unchanged.
* Bound to point: away from `(T, x₀)`, `g` is bounded below, so `u` is bounded. At `(T, x₀)`
  rescaling a nonzero value gives values that tend to infinity.
* Point to bound: the annulus `1 ≤ g ≤ L²` is compact and does not contain `(T, x₀)`, so `u` is
  bounded on it. Every point with `t < T` can be rescaled into it.

A single point lies well inside the Caffarelli-Kohn-Nirenberg bound (parabolic dimension at most 1).

**What this does not say.** The Navier-Stokes equation is not used, so the theorem holds for any
field with this symmetry. Symmetry alone does not give the bound: `dss_not_scaleCritical` is a
self-similar field that violates it, so its singular set is larger than a point. Whether a nonzero
Navier-Stokes solution of this kind exists is Part B itself and stays open.

The witnesses `isBackwardDSS_radial` and `scaleCriticalBound_radial` show that the hypotheses are met
by a nonzero field.

Base ring: `ℝ`, because the argument uses compactness and limits.

Archimedean step: T3 IsBackwardDSS.singularSet_eq_singleton_iff
-/

namespace QOU.FluidDynamics.DSSSingularSet

open Filter Topology Set

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- **The singular set of a nonzero backward discretely self-similar field is the single point
`(T, x₀)` if and only if the field obeys the scale-critical bound.** -/
theorem _root_.QOU.FluidDynamics.IsBackwardDSS.singularSet_eq_singleton_iff [ProperSpace E] {u : ℝ → E → F} {L T : ℝ}
    {x₀ : E} (h : IsBackwardDSS u L T x₀) (hL : 1 < L)
    (hu : ∃ t < T, ∃ x, u t x ≠ 0) :
    singularSet u T = {(T, x₀)} ↔ ScaleCriticalBound u T x₀ := by
  obtain ⟨t, ht, x, hx⟩ := hu
  refine ⟨fun e => h.bound_of_singularSet_subset hL e.subset, fun hb => ?_⟩
  exact (singularSet_subset_of_bound hb).antisymm
    (singleton_subset_iff.2 (h.mem_singularSet hL ht hx))

end QOU.FluidDynamics.DSSSingularSet
