import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.IsPontryaginIff
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.QFPtS
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.Structure

/-!
# Pontryagin's invariant is defined modulo twice the greatest common divisor of the degrees

`isPontryagin_iff`: for a map `g'` of the 3-torus to the 2-sphere with degrees `p`, `q`, `r` on the coordinate tori, the values `n` of
`ν(g, g')` form one residue class modulo `2 gcd (p, q, r)`, if there is one.

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/
