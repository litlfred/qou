import QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap.ExistsIsLoopInv
import QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap.IsMilnorIff

/-!
# Milnor's invariant of a three-component link exists and is unique

For a link `X, Y, Z` with linking numbers divisible by `d` there is one homomorphism of the loops of the complement of `X, Y` into the unitriangular
group, up to a function that vanishes at `Z`, whose first two entries are linking numbers (`isMilnor_iff`). Its last entry at `Z` is `-ζ(Z) / 2`, where `ζ`
is the integer of a loop.

-- Ref: J. Milnor, *Link groups*, §5; [dgkmsv2009] §5.
-/
