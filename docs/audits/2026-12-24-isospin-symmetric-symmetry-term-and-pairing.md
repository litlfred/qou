# The linear symmetry energy and the pairing strength, from the model's own pieces (2026-12-24)

Beans `qou-o16c`, `qou-r6r0`; issue #18350. Gaps 3 and 6 of the pipeline evaluation of the same day. Diagnostic: nothing is
wired, no predicted value changes, no parameter is chosen, and no measured value enters a proof.

## Result

1. **The linear part is fixed by isospin symmetry, where the energy comes from bonds or from pairing.** It is twice the
   quadratic coefficient: `D² + 2D = 4T(T+1)`, `D = |N − Z| = 2T`. For bond counts this is one rule: replace `N` by `N + 1`.
   So production's shape `D(D+2)` is right for these parts, and its split into `D² + D(D+4)` has no meaning of its own.
2. **The second half of production's coefficient can be replaced by the model's bonds.** Production doubles `a_kin`
   (13.14 MeV) and divides by `1 + κA^(-1/3)`; neither step has a source. The bonds give 4.4, 4.8 and 5.0 MeV at
   `A` = 40, 100 and 208. With the kinetic part this is 18.1 at 208, against production's 19.6.
3. **One state gives both the size and the slope of the bond energy** (section "The canted state"). It is the lowest state in
   which every site has one isospin direction. Its bond coefficient is 6.4, 7.4 and 7.8 MeV at `A` = 40, 100 and 208. With the
   derived kinetic `D²`, and nothing else, binding is 0.60 %, beta 22.2 % and alpha 18.4 %, against production's
   0.54, 12.0 and 17.9. **But this sum takes bonds and motion from two states that exclude each other** (section "Bonds and motion
   from one state"). In any one state tried, the bulk coefficient is 8 to 11 MeV, not 23.
4. **The kinetic linear part is still a premise.** Filling levels gives `D²` only. It becomes `D² + 2D` if the pairing
   field turns rigidly in isospin space, which needs strong pairing.
5. **The pairing strength is not derived, and the bond cannot supply it.** The isospin-1 bond gives `G·A = 0.20 MeV`; the
   odd-even gap would need 13.2 MeV. The cost of sharing a site, 410 MeV for this pair, enters the same average with
   the opposite sign, so the total is repulsive. Between the valence orbits of a finite nucleus the bond does better, but is still
   14 to 16 times too weak at `A` = 208. With the triangles, tetrahedra and octahedra that a pair completes with its surroundings
   it reaches 40 to 43 % of production's value, with no new constant, as long as the cost of sharing a site is left out. If a pair may never share a site, only a pair whose amplitude changes
   sign with direction keeps a gap, 0.27 MeV in uniform matter.

## Effect on each printed error

Medians, in percent, bulk-rule nuclei only (2477 bindings, 982 beta from binding differences, 1051 alpha). Every other
production term is unchanged.

| Symmetry term | Binding | Beta | Alpha | Mean residual, A ≥ 200 (MeV) |
|---|---|---|---|---|
| Production | 0.54 | 12.0 | 17.9 | −30 |
| Kinetic `D²` | 3.27 | 117.8 | 15.4 | −98 |
| Kinetic `D² + 2D` | 2.73 | 102.7 | 16.1 | −93 |
| Kinetic `D²` + bonds | 1.35 | 30.4 | 16.7 | −51 |
| **Kinetic `D² + 2D` + bonds** | **0.95** | **21.7** | **17.7** | **−45** |
| The same, with production's `κ` on the kinetic part | 2.40 | 86.8 | 16.4 | −77 |

A negative residual means the nucleus is bound too strongly. The row in bold rests on the premise in point 4;
the row "Kinetic `D²` + bonds" does not. Either should be judged together with the exact volume, surface, curvature and radius terms, which also act on heavy nuclei.

**Together with the other derived terms** (run by the evaluation thread, not preregistered here; volume, surface, curvature and
the Coulomb energy at one radius replaced as well): binding, beta and alpha are 4.17, 33.7 and 59.1 with production's symmetry
term, 3.45, 55.7 and 61.1 with kinetic `D²` + bonds, and 3.91, 47.2 and 59.2 with the kinetic linear part added. So the symmetry
energy built here is too soft for the beta energies in both settings.

Preregistered predictions (`computations/probes/isospin_symmetric_symmetry_term/PREREGISTRATION.md`, committed first):
P2, P3 and P4 held. **P1 failed:** the bonds give 27 % of production's linear part (median), not under 15 %.
The first run used a wrong `ħ` (`q − 1/q` in place of `1 − 1/q`), which made the bonds 9.4 times too small. It was found by
comparing with the recorded edge weight, 0.483 MeV, not by its scores. The probe now stops unless its weights reproduce the
exact volume energy, 15.378765 MeV. With the wrong weights P1 held.

## The canted state

Production's `N = Z` placement alternates protons and neutrons on two halves of the sites. For bonds that do not single out a
direction of isospin, that is a staggered direction, free to turn. Put it across the proton-neutron axis and tilt both halves
until the average is `x = |N − Z|/A`. Then a mixed edge or face keeps the fraction `1 − x²` and a 2p2n tetrahedron keeps `(1 − x²)²`:

    E_bond = −[ y (W_e + W_f) + (2y − y²) W_t ],   y = D(D+2)/A²

with `W_e, W_f, W_t` production's own unlike-edge, mixed-face and 2p2n-tetrahedron energies at `N = Z`.

- **It lies between the two earlier readings.** The average over placements gives 6.16 MeV in the bulk, this state 9.91. The best
  fixed placement costs energy in proportion to `|N − Z|`, which is much more near `N = Z`.
- **It is the best product state on every tetrahedron** for a given total isospin (Lean, `singlet_le`), for the pair part and the
  isospin-0 part together. In the bulk every bond, face and tetrahedron belongs to such tetrahedra.
- **At `N = Z` it is production's bond energy exactly.** The audits of 7 December had to take the size from one placement and the slope
  from another (`2026-12-07-beta-average-vs-arranged.md`); here one state gives both.
- **Every site holds a proton with the same chance**, so it goes with the uniform Coulomb energy. The best fixed placement did
  not (`2026-12-07-strong-ground-state-coulomb.md`).

| Symmetry term | Binding | Beta | Alpha | Mean residual, A ≥ 200 (MeV) |
|---|---|---|---|---|
| Kinetic `D²` + canted bonds | 0.60 | 22.2 | 18.4 | −24 |
| Kinetic `D² + 2D` + canted bonds | 0.77 | 33.7 | 20.0 | −19 |

Preregistered (`PREREGISTRATION-3-canted.md`). R1, R3 and R4 held. **R2 failed:** with the kinetic linear part the beta error rises, from
21.7 to 33.7 %. The predictions were not blind. With the kinetic `D²` alone the beta energies come out too large by
0.6 to 1.1 MeV on average in every mass range above `A` = 40, and by 1.8 MeV below it; so what is left there is close to constant.

**Assumed, not derived:** that the nucleus is in the lowest product state; that the isospin-symmetric lifts of the bond counts are
the operators; and `D² → D(D+2)`, which is exact for pairs only when all sites are in contact. Hinges are left out.

**With the evaluation thread's other derived terms** (its run and preregistration): binding, beta and alpha go from 0.432, 29.5 and 47.6 to
0.411, 28.7 and 45.1, and to 0.341, 25.0 and 43.5 with the linear part. What is missing there grows with `A`.

## Bonds and motion from one state

If each site has one isospin direction, a hop carries the overlap of the two directions: 1 inside a layer, `x = (N − Z)/A` between layers
(Lean, `overlap_across`). The energy of motion is then even in `x` and never above its value at `x = 0` (Lean, `motion_never_raises`). So in the
tilted state motion lowers the energy as `N − Z` grows, while `a_kin D²/A` raises it. The two cannot be added.

Mean-field energies on the infinite lattice, with the hop `t = ħ²/(4md²)` and bulk bond weights (`computations/probes/kinetic_in_canted_state/`,
preregistered; K1 to K3 held). Coefficients are for `x²`, per nucleon, in MeV, from `x` = 0 and 0.2:

| State | Motion | Bonds | Total | Energy at `x = 0` |
|---|---|---|---|---|
| Uniform mixture, levels filled | 4.8 | 6.1 | 11.0 | −17.2 |
| Tilted, one direction per site, free to move | −1.9 | 9.8 | 8.0 | −12.0 |
| Packed, one nucleon held on each site | 0 | 9.9 | 9.9 | not comparable |
| Recipe scored above: `a_kin` + tilted bonds | 13.1 | 9.9 | 23.1 | none |

- These energies leave out the constant `12 t = 27.7` MeV that makes a nucleon at rest have energy 0. With it the first two rows are +10.5 and
  +15.7 MeV: neither is bound (`2026-12-24-finer-spacing.md`).
- Of the two states free to move, the uniform one is lower, and no partial alternation is better. So the rule "lowest state with one direction
  per site" does not hold once nucleons move freely. The bonds would then also lose 2.7 MeV per nucleon at `N = Z` against production.
- The cost of two nucleons on one site is left out of the first two rows. Without correlation the uniform state has 6/16 pairs sharing
  a site per nucleon, at 319 MeV or more each, so over 100 MeV per nucleon. That rules it out as it stands. That leaves the packed state, where motion vanishes (`PackedNetworkNoTransfer`), and a coefficient of 9.9.
- On the lattice the uniform state gives 4.8 for motion, not 13.1, because the band is narrow and heavy near a quarter filling.

So the errors near 0.6 % for binding are not evidence for the tilted state plus `a_kin`. The low coefficient of every consistent state is the real gap:
the present premises give less than half of the bulk symmetry energy that the scored recipe has.

## Pairing between the orbits of a finite nucleus

The isospin-1 bond as a force, `−v Ω (12/(4πd²)) δ(r − d)`, was evaluated between pairs in oscillator orbits at `A` = 208
(`computations/probes/model_pairing_force/`, preregistered; P1 and P2 held). The largest eigenvalue `λ` of the pair matrix bounds the gap of
a degenerate shell by about `λ/2`:

| Shell | `λ/2` (MeV) | Production `3w/√A` (MeV) | Ratio |
|---|---|---|---|
| Protons 82 to 126 | 0.049 | 0.706 | 0.070 |
| Neutrons 126 to 184 | 0.044 | 0.706 | 0.063 |

This is 4.7 (protons) and 3.2 (neutrons) times the uniform-matter figure, and still far too small. The cost of sharing a site is
left out, and in first order it only lowers these values. The orbits in
each shell are an input. Coupling to other shells is not included.

**With the surroundings.** Two like nucleons on neighbouring sites also complete triangles, tetrahedra and octahedra with the nucleons around
them. Averaged over those, the attraction between neighbours is

    b_like/[2] + w_face/2 + w_tet/8 + w_oct/2 = 5.23 MeV

in place of 0.89, and second neighbours attract by `w_oct/4 = 1.26` MeV. Preregistered in `PREREGISTRATION-2-background.md`, not blind; P3 to P5 held.

| `λ/2` (MeV) | Bond | + triangles, tetrahedra | + octahedra | Production | Site-sharing cost, first order |
|---|---|---|---|---|---|
| Protons | 0.049 | 0.149 | 0.306 | 0.706 | 12.7 |
| Neutrons | 0.044 | 0.134 | 0.281 | 0.706 | 13.6 |

So the attraction that was missing is largely in the model already. What prevents its use is the cost of sharing a site, some 40 times larger in first
order. A cost that large keeps the two nucleons apart, so first order is not the right treatment. The surroundings are taken as full and random, which overstates the effect at the surface.

**When the two never share a site** (`PREREGISTRATION-3-exclusion.md`; infinite lattice, each kind filling a quarter of its band, zero
temperature, spin 0 and isospin 1):

| Pair symmetry | Largest gap (MeV) |
|---|---|
| Alike in all directions, sharing allowed | 0.000 |
| Alike in all directions, sharing forbidden | 0.000 |
| `Eg` | 0.015 |
| `T2g` | 0.27 |

The attraction survives, but only in a pair whose amplitude changes sign with direction. Such a pair never has both nucleons on one site,
so the cost does not touch it. In uniform matter the pair alike in all directions, the usual one in nuclei, gets no gap even when sharing is
free. P7 held. P6 held only trivially, since both gaps are zero (below 0.01 MeV).

This is not yet a pairing term for nuclei. The calculation lets nucleons of different kinds share sites. With all sharing forbidden and one
nucleon per site, nothing moves and there is no pairing. Whether a sign-changing pair fits finite nuclei, whose even ground states
have angular momentum 0, was not examined.

## A surface factor for the kinetic part: the sign depends on two premises

Filling levels in a box with hard walls (Weyl's count to the surface term) at fixed central density gives
`a_kin/(1 + κ_w A^(-1/3))`, `κ_w = (9π/8)^(2/3)/3 = 0.773`. That is production's shape with a smaller constant (production: 2.027).
Preregistered as `PREREGISTRATION-2-kinetic-surface.md`, not blind; Q1 and Q2 held, so it makes both errors larger:

| Symmetry term | Binding | Beta | Alpha |
|---|---|---|---|
| Kinetic `D²` with the factor + bonds | 2.01 | 60.1 | 16.4 |
| Kinetic `D² + 2D` with the factor + bonds | 1.58 | 49.3 | 17.2 |

The factor is not derived from the model. Holding the radius fixed instead of the central density flips its sign
(`2026-12-06-heavy-asymmetry-a-shape.md`, Result 4, had tested that case), and so does a free wall in place of a hard one. Neither the
boundary condition nor the fixed quantity follows from the present premises (`2026-12-06-discrete-ladder-heavy-drift.md`), so
no sign should be chosen by its score. Curvature is dropped; the correction is 0.31 at `A` = 16.

## The term

For `Z ≤ N`, `A = Z + N`, `(A)_k = A(A−1)…(A−k+1)`:

    E_sym(Z, N) = −a_kin D(D+2)/A − [W(A/2, A/2) − W(Z, N)]
    W(Z, N) = [2 S_e (b_pair − b_like) + 3 S_f w_face] · Z(N+1)/(A)₂ + 6 S_t w_tet · Z(Z−1)N(N+1)/(A)₄

`S_e, S_f, S_t` are production's edge shares, triangle caps and tetrahedron caps summed over the ball of `A` sites; the values
for each `A` are in the witness. The surface dependence comes from these sums, so no `κ` is needed.

## Derivation

**Bonds.** The strong force does not single out a direction of isospin, so the unlike-pair count is replaced by the
operator that has it on its diagonal: `1 − P` for an edge, `(3/2)(1 − Π_sym)` for a triangle, `3Π₀` for a tetrahedron
(`2026-12-07-beta-analog-isospin-split.md`). Averaged over all placements at fixed `T`, such an operator depends on `T` only.
The average is a ratio of numbers of ways to couple isospins, which gives `Z(N+1)/(A)₂` where fixed `(Z, N)` gives
`ZN/(A)₂`. A tetrahedron can reach isospin 0 in two ways; that gives `2Z(Z−1)N(N+1)/(A)₄`.

**Pairing on one shell.** With isovector pairs, `2Σ P†_a P_a = m(2Ω + 3 − m) − T(T+1)` on any state of `m` pairs, so
`−GΣP†P` contains `(G/2)T(T+1)`. The strength that opens the odd-even gap `GΩ/2` therefore also makes a linear
symmetry term. Gaps 3 and 6 share this one unknown.

**Pairing strength.** For plane waves on the sites at one nucleon per site, `k_F d = (3π²√2/2)^(1/3) = 2.756` whatever the
spacing. The bond between neighbours, `v = b_like/[2]`, averaged over the Fermi surface is `G·A = 12 v (sin x/x)²` with
`x = k_F d`. Since `(sin x/x)² = 0.0186`, it nearly cancels.

## What is still a reading

- In the averaged term, the dependence on `N − Z` follows the average over placements while the size at `N = Z` stays that of the ordered
  placement. The ordered placement alone makes the beta step too large (`2026-12-07-beta-average-vs-arranged.md`).
- The kinetic linear part (point 4). With the pairing strength found here, pairing does not support it. For
  the averaged term the row to read is then "Kinetic `D²` + bonds"; for the canted state see that section.
- `a_kin` rests on the spacing, gap 1.
- Hinges and octahedra carry no isospin dependence here.

## What is needed next

Both gaps now wait on one premise: whether nucleons can move. One nucleon per site and a cost far above the hop hold every nucleon in place, and then the
kinetic part and the pairing both vanish. The uniform state, where they do not vanish, breaks that cost. More sites than nucleons do not help:
motion then costs more than all the bonds give (`2026-12-24-finer-spacing.md`).

## Lean (new, no `sorry`)

| File in `QOU/Nuclear/` | Statements |
|---|---|
| `IsospinSectorBondCount.lean` | `pair_ratio`, `quartet_ratio` (integers), `pair_ratio_ring`, `linear_twice_quadratic` (any commutative ring) |
| `CantedIsospinTetrahedron.lean` | `two_mul_gaps`, `singlet_canted` (any commutative ring), `singlet_le` (ordered commutative ring) |
| `CantedHopOverlap.lean` | `overlap_across`, `overlap_within`, `cross_sq` (any commutative ring), `motion_never_raises` (ordered commutative ring) |
| `IsovectorPairingIsospin.lean` | `invariant_comm`, `pairing_energy`, `isospin_shape` (any commutative ring) |

Not in Lean: that the ballot count is the multiplicity of isospin `T`; that averages at fixed `T` are ratios of these counts;
that the expressions in `CantedIsospinTetrahedron` are expectation
values in a product state; that fermion pairs satisfy the relations of `PairAlgebra`, which are hypotheses; the plane-wave average.

## Literature

- Neergård, nucl-th/0201009 and nucl-th/0304060 (both read): equal level spacing, isovector pairing and a
  symmetry force give a symmetry energy close to `T(T+1)`. The interaction alone gives the linear part of its own quadratic
  term; the kinetic linear part needs
  a pair gap comparable to the level spacing, and below the threshold of pair condensation it is mostly absent. The first paper quotes Talmi for one shell and Bohr and
  Mottelson for `t_i·t_j` forces.
- The model of a symmetric antiferromagnet on the face-centred cubic sites is studied for spins in arXiv 2007.00376 (found by
  search, not read). No source was found that uses it for isospin in nuclei.
- Corpus: `IsospinBondClassAsymmetry` has the average at fixed `(Z, N)`; `complete_graph_casimir`
  (`BetaAverageVsArranged`) has the edge case of the `N + 1` rule on the complete graph; `QuasiSpinSeniorityStaggering` has
  the gap for a given `G` and one species.
