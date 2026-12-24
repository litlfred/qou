import QOU.Transcendental.FluidDynamics.TripleLinking.LinkInvariants.Defs

/-!
# Pontryagin's and Milnor's invariants of three-component links: definitions

The invariants of DeTurck, Gluck, Komendarczyk, Melvin, Shonkwiler and Vela-Vick, Theorem A, for three-component links in the 3-sphere.

**Milnor's `μ`** (`IsMilnor`). Let `d = gcd (p, q, r)`. A map `φ` from the homotopy classes of loops in the complement
of `X ∪ Y`, based at the point `Z(0)`, to the truncated Magnus series `1 + aX + bY + zXY` over `ℤ/d`, multiplicative for
the composition of loops, such that `a` and `b` are the linking numbers with `X` and `Y`. Then `φ[Z] = 1 + μ XY`.

**Pontryagin's `ν`** (`IsPontryagin`). The source defines `ν(g, g')` by a difference cocycle with values in `π₃(S²) = ℤ`.
Here `SU(2) = S³` acts on `S²` by rotations: `ν(g, g') = n` if `g` is homotopic to `(s, t, u) ↦ w v w̄`, `v = g'(s, t, u)`,
for a map `w : T³ → S³` of degree `-n`. The two definitions agree: up to homotopy `w` is constant on the 2-skeleton, and on
the 3-cell the action changes the map by `-deg w` times the class of the Hopf map. The sign is the one for which the Hopf
integral `∫ α ∧ dα`, `dα = g^*(area)`, of `w ↦ w i w̄` is `-deg w`, where `S³` has the orientation of the basis `1, i, j, k`.

-- Ref: [dgkmsv2009] Theorem A and Remark 1
-- Ref: [milnor1954] J. Milnor, *Link groups*
-/
