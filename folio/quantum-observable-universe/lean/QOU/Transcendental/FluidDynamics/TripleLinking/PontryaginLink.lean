import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink.PontryaginModEq

/-!
# Pontryagin's invariant of three-component links

`Link3.sphMap`: the characteristic map of a link in the 3-sphere with linking numbers `p`, `q`, `r` is a map with these degrees.
`pontryagin_modEq`: the values of `ν(g, g_L)` form one residue class modulo `2 gcd (p, q, r)`, if there is one.

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/
