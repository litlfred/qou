import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.ExistsIsLk

/-!
# The linking numbers of a loop as additive functions

The linking numbers of a loop with `X` and `Y` do not change under homotopies of closed loops (`LoopDegs.free`), they are additive
(`LoopDegs.concat`), and so they extend to additive functions of all paths in the complement (`exists_degree_hom`).

-- Ref: [dgkmsv2009] §2; J. Milnor, *Link groups*.
-/
