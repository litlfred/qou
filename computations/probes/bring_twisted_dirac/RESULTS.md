# Results: S5 stabiliser action on the zero modes of Bring's odd spin structures

Run 2026-12-29 after PREREGISTRATION.md. Output: `results_stabiliser.txt`. All exact.

- **P1 held.** The odd spin structures form four orbits, 20, 20, 20, 60. In every stabiliser, the
  involutions are transpositions (identified by fixed-point count in the theta model: 10 transpositions
  fix 24 odd thetas each, 15 double transpositions fix none). So each 20-orbit's stabiliser is S3
  acting on three points, and the 60-orbit's stabiliser is one transposition.
- **The 20-orbit planes, exactly.** The planes fixed by S3 on {1,2,3} are x4 + t·x5 = 0. Such a plane
  is tritangent iff 16t⁶ − 24t⁵ + 35t⁴ − 50t³ + 35t² − 24t + 16 = 0 (the discriminant of the cubic
  whose roots are x1, x2, x3). With s = t + 1/t this is 16s³ − 24s² − 13s − 2 = 0: one orbit per
  root s. The cubic is irreducible with discriminant −80000 = −2⁷·5⁴, so its Galois group is S3: the
  three 20-orbits are Galois conjugates of one another. One root is real (s ≈ 1.9496) and two are
  complex conjugates, so complex conjugation fixes one 20-orbit and swaps the other two.
- **Charge (P2, no prediction made).** Both kinds of plane lie in the trivial eigenspace of their
  stabiliser (λ = 1; for the 60-orbit, the only other eigenplane, x1 = x2, is not tritangent). So
  χ = sign: every transposition in a stabiliser has χ = −1 and acts on the zero mode by ±i, with
  order 4 (spinorial). Every 3-cycle acts trivially. This is the same in all four orbits.

## Reading

The stabiliser charge does **not** distinguish the four orbits. It is the expected behaviour of a
spinor under a holomorphic involution with fixed points (a rotation by π acts on the spin fibre by
±i), so it is forced rather than sector-specific. What does distinguish them is arithmetic: the
three 20-orbits are one Galois orbit of the cubic field Q(s), and the real structure splits them as
1 + 2. Any sector assignment is a choice.
