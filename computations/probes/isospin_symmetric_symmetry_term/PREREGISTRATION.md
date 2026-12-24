# Symmetry term from the model's own pieces: preregistration (2026-12-24)

Beans `qou-o16c`, `qou-r6r0`; issue #18350. Diagnostic only: nothing is wired, no parameter is chosen, and no measured
value enters a proof. Written before any arm below was scored.

## Question

Production charges `2 a_kin/(1 + κ A^(-1/3)) · D(D+2)/A` with `D = |N − Z|`. Only `a_kin D²/A` is derived. What do the
printed errors become if the term is built only from pieces with a stated origin?

## The pieces (Z ≤ N, A = Z + N)

- **Kinetic, quadratic:** `a_kin D²/A` (`PauliKineticSymmetryShape.lean`), no surface factor, because `κ = 9/(4q₀)` has
  no source.
- **Kinetic, linear:** `2 a_kin D/A`. Premise: the pairing field turns rigidly in isospin space (Neergård,
  nucl-th/0201009, nucl-th/0304060). This is a premise, not a result.
- **Bonds at fixed isospin:** `W(A, 0) − W(A, T)` with
  `W = S_e (b_pair − b_like) · 2Z(N+1)/(A)₂ + S_f w_face · 3Z(N+1)/(A)₂ + S_t w_tet · 6Z(Z−1)N(N+1)/(A)₄`,
  `(A)_k` the falling factorial, `W(A, 0)` the same formula at `Z = N = A/2`. `S_e, S_f, S_t` are production's edge shares,
  triangle caps and tetrahedron caps summed over the ball of `A` sites. The factors `N + 1` come from averaging at fixed
  isospin (`IsospinSectorBondCount.lean`). Reading: the `N − Z` dependence follows the average over placements, while the
  size at `N = Z` stays production's. Hinges and octahedra are left out of `W`.

## Arms (every other production term unchanged)

| Arm | Term |
|---|---|
| P | production |
| K | kinetic quadratic only |
| K1 | kinetic quadratic + linear |
| KB | K + bonds |
| K1B | K1 + bonds |
| K1Bκ | K1B with production's `1/(1 + κ A^(-1/3))` on the kinetic part (diagnosis) |

Scores: medians of the relative error of binding, of the beta energy taken from the binding differences, and of the alpha
energy, over nuclei under the bulk rule. Double precision, from the evaluation thread's per-term production run
(`/mnt/project-files/pipeline-evaluation-2026-12-24/diag.json`).

## Predictions

- **P1** The part of the bond term linear in `D` is under 15 % of production's linear part, median over nuclei.
- **P2** KB and K1B both have a larger beta error than P.
- **P3** K1B has a smaller beta error than K1, and KB a smaller one than K.
- **P4** K1B has a larger binding error than P.

No arm is adopted whatever the outcome.

Known beforehand: production's scores; that production with the linear part removed scores 21 % on beta (evaluation thread);
the bond coefficient of about 4 MeV at large `A` (`2026-12-05-isospin-bond-classes.md`). So P2 is only partly blind.

## Pairing strength (a calculation, no score)

Premise: nucleons fill plane waves on the sites, one nucleon per site on average, and feel the isospin-1 bond
`v = b_like/[2]` between neighbours. For a pair of zero momentum the matrix element averaged over the Fermi surface is
`G·A = 12 v (sin x/x)²`, `x = k_F d = (3π²√2/2)^(1/3)`. It is compared with the 13.2 MeV that the odd-even gap would need
(`2026-12-11-derived-pairing-gap.md`). A hand estimate, about 0.2 MeV, was made before this was written, so it is not blind.
