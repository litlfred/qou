import QOU.Transcendental.MathlibExt.SimplexGluing.Space
import Mathlib.Topology.Separation.Hausdorff

/-!
# SimplexGluing: the glued space is Hausdorff

* `Glue.t2Space`: simplices glued along faces, in any way and in any number, form a Hausdorff
  space, to which each simplex maps continuously.

Archimedean step: T3 `Glue.t2Space`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

namespace Glue

variable {T I : Type*} [Fintype I] [DecidableEq I] {R : Type*} [CommRing R] [LinearOrder R]
  [IsStrictOrderedRing R] [DenselyOrdered R] [TopologicalSpace R] [OrderTopology R] {c : ℕ}
  {G : Glue T I}

/-- **The glued space is Hausdorff**, and each simplex maps to it continuously. -/
theorem t2Space : T2Space (Space G R c) ∧
    ∀ t, Continuous (pt G t : Point I R c → Space G R c) := by
  refine ⟨⟨?_⟩, fun t => continuous_quot_mk.comp
    (continuous_sigmaMk (σ := fun _ : T => Point I R c) (i := t))⟩
  rintro ⟨s, p⟩ ⟨t, q⟩ hne
  obtain ⟨ε, hε, hp, hq, h⟩ := exists_disjoint (T := T) p q
  obtain ⟨heq, hop⟩ := isOpen_nbhdSet (G := G) (R := R) (c := c)
  obtain ⟨h1, h2, h3⟩ := hop ε s p hε hp
  obtain ⟨h4, h5, h6⟩ := hop ε t q hε hq
  refine ⟨_, _, h1, h4, h2, h5, Set.disjoint_left.2 ?_⟩
  rintro ⟨r, z⟩ hz hz'
  exact hne ((heq _ _ _ _).2 (h G s t (r, z) ((h3 _ _).1 hz) ((h6 _ _).1 hz')))

end Glue

end QOU.Core.SimplexGluing
