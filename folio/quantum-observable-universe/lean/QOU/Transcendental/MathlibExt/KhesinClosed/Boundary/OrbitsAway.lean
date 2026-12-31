import QOU.Transcendental.MathlibExt.KhesinClosed.Boundary.CurveUnique

/-!
# Orbits that stay inside a compact set

For a set `K`, `orbitsIn g K` is the set of points whose whole orbit lies in `K`. It is invariant
under the flow (`orbitsIn_invariant`), so restricting the volume to it keeps the flow
measure-preserving. When `K` is a compact set of interior points, this is the piece of a manifold
with boundary on which the closed proof can run: the orbits there stay away from the boundary.
It lies in `K` (`orbitsIn_subset`), so asking every orbit to stay in such a `K` forces the
boundary to be empty; the restriction to `orbitsIn g K` is the non-vacuous form.

Archimedean step: T0 none (set algebra on the group law)
-/

set_option autoImplicit false
open Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- The points whose whole orbit lies in `K`. -/
def orbitsIn (g : ℝ → M → M) (K : Set M) : Set M := {x | ∀ t, g t x ∈ K}

omit [IsManifold I ∞ M] in
/-- These points lie in `K`. -/
lemma orbitsIn_subset {ξ : Field I M} {g : ℝ → M → M} (hg : IsFlow ξ g) (K : Set M) :
    orbitsIn g K ⊆ K := fun x hx => by simpa [hg.zero] using hx 0

/-- **The set is invariant under the flow.** -/
theorem orbitsIn_invariant [T2Space M] {ξ : Field I M} (hξ : SmoothField 1 ξ) {g : ℝ → M → M}
    (hg : IsFlow ξ g) (K : Set M) (s : ℝ) : g s ⁻¹' orbitsIn g K = orbitsIn g K := by
  ext x
  simp only [orbitsIn, mem_preimage, mem_setOf_eq]
  constructor
  · intro h t
    have := h (t - s)
    rwa [← flow_add_of_smooth hξ hg, sub_add_cancel] at this
  · intro h t
    rw [← flow_add_of_smooth hξ hg]
    exact h _

/-- If every orbit stays in a set of interior points, every point is interior. -/
lemma interior_of_orbitsIn_univ {ξ : Field I M} {g : ℝ → M → M} (hg : IsFlow ξ g) {K : Set M}
    (hK : ∀ x ∈ K, extChartAt I x x ∈ interior (range I)) (hall : orbitsIn g K = univ) :
    ∀ x : M, extChartAt I x x ∈ interior (range I) := fun x =>
  hK x (orbitsIn_subset hg K (hall ▸ mem_univ x))

end MathlibExt.KhesinClosed
