import QOU.Transcendental.Representations.SU2Irreducibles.ExistsIsoRepV

/-!
# The irreducible representations of `SU(2)` are the `V(n)`

`exists_iso_repV`: let `G` be a compact group with a continuous injective homomorphism onto the
unitary elements of `SL₂(ℂ)`, so `G` is `SU(2)`. Every finite-dimensional irreducible continuous
complex representation of `G` is isomorphic to exactly one of the `V(n)`, the binary forms of
degree `n`.

The proof does not pass through the Lie algebra. The matrix coefficients of the `V(n)` span a
subalgebra of `C(G)`, by Clebsch–Gordan; it is closed under complex conjugation and separates the
points, so it is dense by Stone–Weierstrass (`dense_coeffs`). If `W` is irreducible and is no
`V(n)`, then averaging a linear map `V(n) → W` over `G` gives a map of representations, which is
`0`. So the matrix coefficients of `W` are orthogonal to those of all `V(n)`, hence to all of
`C(G)`, hence to themselves, and `W = 0`.

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-/
