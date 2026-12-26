import QOU.Transcendental.MathlibExt.SingularLoops
import Mathlib.Topology.Homotopy.Lifting

/-!
# CoveringDeck: `orbitLoop`

* `orbitLoop`: the image of a path between two points of an orbit, as a loop.
* `orbitLoop_homotopic`
-/

open CategoryTheory SSet Topology unitInterval

universe u v

namespace TopCat

variable {G : Type v} [Group G] {E X : TopCat.{u}} [MulAction G E] [ContinuousConstSMul G E]
  (p : E ⟶ X) (orb : ∀ x y, p x = p y ↔ ∃ g : G, g • x = y) (e : E)

/-- The image of a path between two points of an orbit, as a loop. -/
def orbitLoop {g : G} (γ : Path e (g • e)) : Path (p e) (p e) :=
  (γ.map p.hom.continuous).cast rfl ((orb e (g • e)).2 ⟨g, rfl⟩)

variable [SimplyConnectedSpace E]

omit [ContinuousConstSMul G E] in
theorem orbitLoop_homotopic {g : G} (γ γ' : Path e (g • e)) :
    (orbitLoop p orb e γ).Homotopic (orbitLoop p orb e γ') :=
  (SimplyConnectedSpace.paths_homotopic γ γ').map p.hom

end TopCat
