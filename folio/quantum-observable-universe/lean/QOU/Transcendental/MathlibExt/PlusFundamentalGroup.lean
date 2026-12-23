import QOU.Transcendental.MathlibExt.PlusFundamentalGroup.KOneEquivClassOf

/-!
# The fundamental group of the plus construction, and `K₁`

The fundamental group of `BP⁺` is `P ⧸ N`, for the largest perfect subgroup `N` of `P`
(`plusSpace.piOneEquiv`). For a ring `R` this gives `π₁(BGL(R)⁺) = GL(R) ⧸ E(R)`
(`KTheory.kOneEquiv`): Quillen's `K₁(R)` is the group `K₁(R)` of Bass.

Archimedean step: T3 `kOneEquiv_naturality`
-/

open CategoryTheory Opposite Simplicial SSet Topology

universe u

namespace KTheory

/-- **The isomorphism `K₁(R) = GL(R) ⧸ E(R)` is natural in `R`.** -/
theorem kOneEquiv_naturality {R S : Type u} [Ring R] [Ring S] (f : R →+* S) (a : KGroupSucc R 0) :
    kOneEquiv S (kGroupSuccMap f 0 a) = kOneMap f (kOneEquiv R a) := by
  obtain ⟨g, rfl⟩ := plusSpace.classOf_surjective a
  rw [kOneEquiv_classOf]
  exact (congrArg (kOneEquiv S) (plusSpace.map_classOf (mapStableGL f) g)).trans (kOneEquiv_classOf _)

end KTheory
