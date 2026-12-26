import QOU.MathlibExt.CoveringDeck.OrbitLoopHomotopic

/-!
# CoveringDeck: `orbitClass_eq`

* `translatePath`: a path from `e` to `g • e`, moved by `h`.
* `orbitClass`: the class of the image of a path from `e` to `g • e`.
* `orbitClass_eq`

Archimedean step: T3 `orbitClass_eq`
-/

open CategoryTheory SSet Topology unitInterval

universe u v

namespace TopCat

variable {G : Type v} [Group G] {E X : TopCat.{u}} [MulAction G E] [ContinuousConstSMul G E]
  (p : E ⟶ X) (orb : ∀ x y, p x = p y ↔ ∃ g : G, g • x = y) (e : E)

variable [SimplyConnectedSpace E]

/-- A path from `e` to `g • e`, moved by `h`. -/
def translatePath {g : G} (h : G) (γ : Path e (g • e)) : Path (h • e) ((h * g) • e) :=
  (γ.map (continuous_const_smul h)).cast rfl (mul_smul h g e)

/-- The class of the image of a path from `e` to `g • e`. -/
noncomputable def orbitClass (g : G) : KanPi (singVertex (p e)) 0 :=
  KanPi.mk (arc (orbitLoop p orb e (PathConnectedSpace.somePath e (g • e))))

omit [ContinuousConstSMul G E] in
theorem orbitClass_eq {g : G} (γ : Path e (g • e)) :
    orbitClass p orb e g = KanPi.mk (arc (orbitLoop p orb e γ)) :=
  mk_arc_eq (orbitLoop_homotopic p orb e _ _)

end TopCat
