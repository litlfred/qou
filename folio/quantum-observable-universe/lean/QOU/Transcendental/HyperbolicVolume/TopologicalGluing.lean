import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.FlatGluingNotHyperbolic

set_option autoImplicit false

/-!
# A glued space with flat shapes that is not hyperbolic

An ideal tetrahedron is a simplex without its vertices, and `GluedSimplices G` is the space glued from `n` of them along
the face pairings of a combinatorial gluing `G`. No shapes and no metric enter.

Suppose that `H³` covers the glued space by isometries. The tetrahedra lift to `H³`, each face pairing becomes an isometry
over the glued space, and these isometries generate the deck group. For the gluing `flatGluing` of two tetrahedra, whose
edge equations have the real solution `-1, 2`, two generators `a`, `b` with `a b a = b a b` are left. Then `(a b a)²` is
central. Either it is not `1`, and the volume is infinite, or the deck group is trivial, and the volume is that of `H³`.

The statements are split one per module, in this order:

* `GluedSimplices` (QOU.Transcendental.HyperbolicVolume.TopologicalGluing.Defs)
* `exists_pairing` (QOU.Transcendental.HyperbolicVolume.TopologicalGluing.ExistsPairing)
* `exists_simplex_lift` (QOU.Transcendental.HyperbolicVolume.TopologicalGluing.ExistsLift)
* `IsHyperbolicCover.deck_mem_of_lift` (QOU.Transcendental.HyperbolicVolume.TopologicalGluing.DeckMemOfLift)
* `flatGluing_not_hyperbolic` (QOU.Transcendental.HyperbolicVolume.TopologicalGluing.FlatGluingNotHyperbolic)
-/
