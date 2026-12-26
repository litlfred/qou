# Which cell could supply the missing volume energy

> **Correction, 2026-12-24 02:25Z.** The bulk deficit of 0.32 to 0.36 MeV per nucleon used below came mostly from the
> choice of shape, not from a missing term. It used the surface energy of a ball cut from the lattice (20.476 MeV with a
> curvature term). The binding belongs to the shape of lowest energy, whose surface energy is 18.360 MeV
> (`computations/probes/bulk_coefficients_derived/wulff.py`). With it and the Coulomb energy at 1.172 fm the bulk
> residual is still constant per nucleon, but only 0.09 to 0.13 MeV, and the edge term of that shape is not yet
> derived, so it can still move. The two sides of the comparison below are therefore no longer similar: a one-site
> weight would be 0.09 to 0.13 MeV in the bulk against 0.41 MeV in the alpha particle (a ratio of about 3.7), and the
> edge, triangle and tetrahedron ratios grow to about 7.5. **No single cell supplies both deficits.** The probe's
> counting and its three predictions are unchanged; its conclusion about a one-site term does not survive. The audit
> of the alpha particle's two rules (last section) does not depend on the bulk figure, except its last paragraph.

**Date:** 2026-12-24. **Scope:** exploration. Nothing is wired and no predicted value changes.
Probe: `computations/probes/missing_volume_cell/` (preregistered before its first run; 3 of 3 predictions held).

## The deficit

With the exact volume, surface and curvature energies (PR 18666) and the Coulomb energy at one radius, the bulk
nuclei from A = 17 to 270 are underbound by a constant 0.32 to 0.36 MeV per nucleon, with no visible surface part.
The alpha particle, as a bare tetrahedron with the exact pair Coulomb energy, is 26.65 MeV against 28.30 MeV: it
lacks 0.41 MeV per nucleon. Both figures are a diagnosis read off the data, not values.

## The test

If one kind of cell with one weight supplied both, the weight would be the same in the bulk and in the alpha
particle. In the bulk each edge has share 1/[2] and every cell above an edge is capped at 1/4. In the alpha particle
every site has three neighbours, so every share and cap is 1.

| Cell | Count per nucleon, bulk | Count per nucleon, alpha | Weight needed, bulk (MeV) | Weight needed, alpha (MeV) | Alpha over bulk |
|---|---|---|---|---|---|
| Site | 1 | 1 | 0.320 to 0.360 | 0.412 | 1.21 |
| Edge | 6 (share 1/[2]) | 3/2 | 0.107 to 0.121 | 0.275 | 2.41 |
| Triangle | 8 (cap 1/4) | 1 | 0.160 to 0.180 | 0.412 | 2.43 |
| Tetrahedron | 2 (cap 1/4) | 1/4 | 0.640 to 0.720 | 1.650 | 2.43 |
| Hinge | 6 (cap 1/4) | 0 | 0.213 to 0.240 | absent | |
| Octahedron | 1 (cap 1/4) | 0 | 1.280 to 1.440 | absent | |
| Second neighbour | 3 | 0 | 0.107 to 0.120 | absent | |

## What it shows

- Hinges, octahedra and second neighbours are absent from the alpha particle, so none of them can supply both
  deficits.
- Every cell that the alpha particle has, edge, triangle and tetrahedron, needs about 2.4 times its bulk weight there.
  The reason is the same for all three: the bulk shares and caps (1/[2], 1/4) divide each of them by about 2.4
  relative to the alpha particle.
- Only a term counted once per site needs weights within 25 % (0.34 against 0.41 MeV).

So the missing operator is either a one-site term (a self-energy per nucleon, which the model does not have), or the
shares and caps themselves are wrong by the same factor in the bulk. The second reading points at gap 8 of the
pipeline note (the port cap and the half share per contact) rather than at a new cell.

## Open

Neither reading is derived. A one-site term would need an operator acting on one strand with no partner; the
remaining 0.07 MeV per nucleon between the two figures would then be a surface or Coulomb part. No weight is fitted
or proposed here.

## The alpha particle's two special rules (pipeline items 6 and 3)

Read from `computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py` on main; numbers at q₀, weights
from the production witness (b_pair 2.2783, b_like 1.7955, w_face 2.7803, w_tet 3.3931 MeV).

**Item 6, the added (3/4) w_tet.** It is `kramers_scale / 2` with `kramers_scale = 3 w_tet / 2` (line 1011). It
is not a rule for this nucleus alone: it is the light-nucleus pairing term `kramers_scale / √A` (line 793), which
every even-even light nucleus gets, evaluated at A = 4. The bulk pairing is `3 w_tet / √A` (line 1079), twice as
large: at A = 4 it would give 5.09 MeV instead of 2.54. So item 6 reduces to gap 6 of the pipeline note (the pairing
strength), plus one more unexplained factor: why the light pairing is half the bulk pairing.

**Item 3, share 1 when both ends have at most 3 neighbours.** In the alpha particle every bond lies in one
tetrahedron and no octahedron, so the general rule gives share z q^(−1/2) = 0.5815 (with z = q³/(q² + 1); in the
bulk z q^(−2) = 1/[2] = 0.4973 exactly). With that share the six bonds give 7.39 MeV instead of 12.70, and the bare
tetrahedron is 21.90 MeV instead of 27.22. The special rule is therefore worth 5.32 MeV, more than three times the
whole alpha deficit. For the bare tetrahedron with the exact pair Coulomb energy to reach 28.30 MeV with no pairing
term, the bonds would need share 1.130: no value of the general rule reaches it.

**What this means for the missing 0.34 MeV.** The rule that makes the alpha particle come close, share 1 at three
neighbours, is the same kind of rule as the bulk share 1/[2] and cap 1/4 that the counting above points at. If one
rule fixed the share from the number of neighbours, it would have to give 1 at three neighbours and about
1.05 / [2] in the bulk (the bulk bonds give 6.32 MeV per nucleon, and 0.34 MeV is 5.4 % of that; with the corrected
bulk residual of 0.09 to 0.13 MeV, about 1.014 to 1.021 / [2]). Nothing here derives such a rule; it is the next thing to look for.

## Can one rule give the share from the number of neighbours?

**Where the share comes from.** The production share is s_k = z q^(−k/2) = q^(2 − k/2) / [2], with k the number of
tetrahedra and octahedra on the bond and z = q³/(q² + 1). It is copied unchanged into fourteen nuclear probes and is
derived in none of them. `docs/audits/2026-12-17-accuracy-conditional-rows-audit.md` (row 581) records it as an
interpolation between two endpoints, z at k = 0 and 1/[2] at k = 4, under the conjecture
`conj:tfcg-half-twist-k2-pion-sphere-unification`, and rates it Cannot-tell. The port cap is different. The cap
min(1, 3/deg) is proved in `QOU/Nuclear/ThreeStrandPortCapDerivation.lean`, and the cap is already 1 when a site
has at most three neighbours.

**What follows.** For q > 1, s_k decreases in k, and s_0 = z = 0.6127 < 1. So no k gives share 1: the share-1
rule at three neighbours is outside the range of s_k. It is not the cap either, because the proved cap is already 1
there and is applied separately. The rule is a third, independent choice. Any single rule that depends on the number
of neighbours would have to reach 1 at three neighbours, with k = 1, and 1/[2] in the bulk, with k = 4. The two
endpoints of s_k are 0.6127 and 0.4973, so a form q^(a − bk) with s = 1 at k = 1 and s = 1/[2] at k = 4 needs
q^(3b) = [2], about q^6.7. Nothing in the corpus has that exponent. The pairing work found that bulk bonds may not
count as net binding at r0 = 1.172 fm (`docs/audits/2026-12-24-finer-spacing.md`, branch
`claude/project-thread-tlhozq`). The owner has since ruled, as a working conjecture, that bond energies are net: they already include the nucleons' motion. Only the change of the motion energy with N − Z may be added, and it must be derived (card 2026-12-24 07:09Z; row in PR 18747). Nothing in this audit adds motion energy, so the ruling changes none of its counts.

**Result.** The share has no derivation in the model now. Both its bulk value and its value at three neighbours
are open, and the second cannot come from the first. Deriving the share is the gap, not choosing a rule for it.

## The octahedron exponent (pipeline item 2)

**What is already proved.** `QOU/Nuclear/OctahedralShelling.lean` (thread "Derive the octahedral binding term",
2026-12-07) proves a conditional result. Suppose a cell's weight is a product over its vertices, taken in any
order, of a factor that depends on how many earlier vertices each one touches (the class `ShellingProductWeight`,
which has no instance). Suppose also that the edge weight is b, the face weight bρ and the tetrahedron weight bρ².
Then the octahedron's weight is forced to bρ⁴ (`shelling_oct_weight`), and the weight bρ² by dimension is excluded.
`ACCURACY.md` row A6 records that the face and tetrahedron pattern alone does not force the exponent. The exponent
is therefore open in exactly one place: whether weights are built vertex by vertex. The tetrahedron's ρ² is not
derived either.

**What the choice costs.** At q₀, ρ = 1.2204, so bρ⁴ = 5.053 MeV and bρ² = 3.393 MeV. In the bulk there is one
octahedron per nucleon, with cap 1/4, so the two readings differ by 0.415 MeV per nucleon in the volume energy.
That is 2.7 % of a_vol, and it is larger than the whole remaining bulk residual of 0.09 to 0.13 MeV per nucleon.
A nucleus with A ≤ 5 has no octahedron, so the choice does not touch the alpha particle. The residual is a
diagnosis and does not choose between the readings. Deriving the vertex-by-vertex rule, or ruling it out, would
settle a term four times the size of the remaining bulk gap.

### Can the vertex-by-vertex hypothesis be derived? Which premise is missing

Literature and corpus first. Three routes are on record, and none of them gives `ShellingProductWeight`:

| Route | Where | What it gives for the octahedron |
|---|---|---|
| Kenyon ladder, the one derived ratio, continued by telescoping | `computations/probes/octahedral_weight_derivation/PREREGISTRATION.md` A3 | b √([3][5]/[7]) = 3.289 MeV. Its tetrahedron is b [3]/√[5] = 3.035, not bρ² = 3.393 |
| Cable cut law | same, A4 | no constant factor per vertex: the ratios [2][k+1]/[k+2] increase strictly |
| Turaev–Viro state sum | `docs/audits/2026-12-05-octahedral-turaev-viro-weight.md` | 1.7 to 3.0 tetrahedron weights, depending on the labels, in units of a 6j tetrahedron that is not the production one |

A Turaev–Viro sum is invariant under Pachner moves. So it cannot charge a constant factor for each added vertex,
which is what the shelling hypothesis does. The one state sum in the corpus therefore argues against the
hypothesis, not for it. Even that is weak, because the labels on the edges are not yet tied to the nucleons.

**The missing premise.** It sits one step earlier than the octahedron. Only the face factor ρ is derived (the
Kenyon ratio). The tetrahedron's ρ² is an ansatz (`docs/audits/2026-12-06-binding-term-origins.md`, rows 5 and 6),
and the only derived continuation, the Kenyon ladder, does not give it. The shelling theorem takes the
tetrahedron's ρ² as input. A derivation of bρ⁴ would need two things:

1. a reason why each vertex adds the same factor whatever it attaches to (the shelling hypothesis), and
2. a reason why that factor is ρ for the tetrahedron, where the ladder gives [3]/(ρ√[5]) instead.

Neither has a route in the corpus now. The next derivable step on record is the one the Turaev–Viro audit names:
the rule that gives a pair of nucleons its edge labels.

**Size, for scale only.** If the derived Kenyon ladder replaced both the tetrahedron and the octahedron, with the
hinge following the tetrahedron, the volume energy would change by −0.677 MeV per nucleon. That is a
counterfactual, not a proposal. It shows that the bulk energy depends on the undecided cell rule at five times the
size of the remaining residual.
