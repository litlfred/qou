import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginMilnor.PontryaginEqTwoMilnor

/-!
# Pontryagin's invariant is twice Milnor's invariant

DeTurck, Gluck, Komendarczyk, Melvin, Shonkwiler and Vela-Vick, Theorem A, second statement, in the form of Remark 1 of the source:
`2 (μ(L) - μ(L')) ≡ ν(g_L, g_L')` modulo `2 gcd (p, q, r)` for two three-component links `L`, `L'` in `S³` with the same pairwise linking numbers
`p`, `q`, `r` (`pontryagin_eq_two_milnor`). The first statement is `QOU.TripleLinking.degrees_charMap`.

**Milnor's `μ`** (`IsMilnor`). Let `d = gcd (p, q, r)`. A map `φ` from the homotopy classes of loops in the complement of `X ∪ Y`, based at the point
`Z(0)`, to the truncated Magnus series `1 + aX + bY + zXY` over `ℤ/d`, multiplicative for the composition of loops, such that `a` and `b` are the linking
numbers with `X` and `Y`. Then `φ[Z] = 1 + μ XY`.

**Pontryagin's `ν`** (`IsPontryagin`). The source defines `ν(g, g')` by a difference cocycle with values in `π₃(S²) = ℤ`. Here `SU(2) = S³` acts on `S²`
by rotations: `ν(g, g') = n` if `g` is homotopic to `(s, t, u) ↦ w v w̄`, `v = g'(s, t, u)`, for a map `w : T³ → S³` of degree `-n`. The sign is the one for
which the Hopf integral `∫ α ∧ dα`, `dα = g^*(area)`, of `w ↦ w i w̄` is `-deg w`, where `S³` has the orientation of the basis `1, i, j, k`.

**The proof** is new. The characteristic maps of two links are conjugate by a map of the 3-torus into `S³`. Its degree is `ζ - ζ'` up to twice a multiple of
the linking numbers (`exists_law`), where `ζ` is an integer of the third component as a loop in the complement of the first two, and Milnor's number is
`-ζ / 2` (`Link3.isMilnor_iff`).

-- Ref: [dgkmsv2009] Theorem A and Remark 1.
-/
