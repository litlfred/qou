import QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare.ExistsCompare

/-!
# The composition law for two pairs of curves

Let `X, Y` and `X', Y'` be two pairs of closed curves with the same linking number, with loops `cx`, `cy` and `cx'`, `cy'` that link one curve once. For loops
`c`, `c'` with the same linking numbers `p`, `q` the two characteristic maps are conjugate by a map of the degree `ζ(c) - ζ'(c') + q i + p j`, where `i` and `j`
are the degrees for `cx`, `cx'` and `cy`, `cy'` (`exists_compare`).

-- Ref: [dgkmsv2009] §5; [milnor1954] J. Milnor, *Link groups*.
-/
