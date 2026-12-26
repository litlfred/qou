# Bond symmetry energy of the canted state: preregistration (2026-12-24)

Follows `PREREGISTRATION.md`. Diagnostic only, nothing wired, no parameter chosen. Written before the arms below were scored.

## The state

Production's `N = Z` placement alternates protons and neutrons on two halves `A`, `B` of the sites. Read it as isospin
directions, up on `A` and down on `B`. Bonds that do not single out a direction of isospin leave the pair of directions free
to turn. Put the staggered direction across the proton-neutron axis and tilt both halves by the same angle until the
average is `x = |N − Z|/A`. Every site then holds a proton with the same chance `Z/A`.

- An `A`–`B` edge and a mixed face keep the fraction `1 − x²`; a tetrahedron with two sites on each half keeps `(1 − x²)²`.
- At `x = 0` this is exactly production's bond energy, so size and slope come from one state.
- On a tetrahedron it is the best product state for a given total (`CantedIsospinTetrahedron.singlet_le`).
- At fixed isospin `x²` is replaced by `y = D(D+2)/A²`. This is exact for the pair part averaged over a rotation and a reading
  for the quartic part.

Assumed rule: the nucleus is in the lowest state in which each site has one isospin direction (a product state), projected on
isospin. Assumed operators: the isospin-symmetric lifts of the bond counts (`2026-12-07-beta-analog-isospin-split.md`).

## Term

    E_bond = −[ y (W_e + W_f) + (2y − y²) W_t ]

`W_e, W_f, W_t`: production's unlike-edge excess, mixed faces and 2p2n tetrahedra on the ball of `A` sites at the alternating
placement. Hinges are left out: their operator is a reading. Kinetic part as before, `a_kin D²/A` (`KC`) or with `2 a_kin D/A`
(`K1C`), no surface factor. All else production.

## Predictions

- **R1** The bond coefficient of `D(D+2)/A` at small `x` is between 1.4 and 1.8 times that of the average over placements, median
  over `A ≥ 40`.
- **R2** Both beta errors are below those of `KB` and `K1B` (30.4 and 21.7 %).
- **R3** Both binding errors are below those of `KB` and `K1B` (1.35 and 0.95 %).
- **R4** Neither has a beta error below production's 12.0 %.

Known beforehand: all earlier scores; the bulk value, 9.91 MeV against 6.16 for the average, computed by hand; and the evaluation
thread's estimate that heavy nuclei ask for 3 to 5 MeV more than `KB`. So R1 to R3 are not blind. The state was found by asking for
the lowest product state, and no alternative state was scored.
