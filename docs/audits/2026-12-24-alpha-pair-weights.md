# α formation with the arm's own level energies: the pair weights do not come out

Date: 2026-12-24. Bean `qou-o6v0`. Follows `2026-12-24-alpha-formation-norm.md`. No scored value changes.

## Answer

The formation factor `S` is not derived. The spectrum the production arm already has, with its pairing
gap `(3/2) w_tet/√A`, gives values that are too small for all six emitters if the well has a sharp edge, by a factor 2 for ²¹⁰Po, about
20 for ²¹²Po and ²¹⁴Po, and up to 120 for ²³⁸U. No single gap size repairs this. The
size of the shortfall depends on the edge of the well, which is not derived; the missing contrast between
²¹⁰Po and ²¹²Po hardly does. With the edge that the model's own bond implies, the needed values are close
to the sharp-edge ones.

## Preregistered test

Rule and predictions: `computations/probes/alpha_formation_budget/PREREGISTRATION-levels.md`, committed
before the code. Not blind: the needed values were known. BCS occupations over the arm's 30 spherical
subshells, exact pair overlaps and norm from the earlier note, nothing adjusted.

| Nuclide | `S` | Needed | log₁₀ ratio | with twice the gap |
|---|---:|---:|---:|---:|
| ²¹⁰Po | 0.00385 | 0.0091 | −0.37 | +0.34 |
| ²¹²Po | 0.00611 | 0.118 | −1.29 | −0.81 |
| ²¹⁴Po | 0.00811 | 0.172 | −1.33 | −0.90 |
| ²²²Rn | 0.00648 | 0.235 | −1.56 | −0.90 |
| ²²⁶Ra | 0.00446 | 0.217 | −1.69 | −0.88 |
| ²³⁸U | 0.00229 | 0.280 | −2.09 | −1.08 |

| Prediction | Result |
|---|---|
| E1: ²¹⁰Po falls by more than 0.3 from its equal-level value | held (−1.26) |
| E2: ²¹²Po and ²¹⁴Po within 0.5 | **failed** |
| E3: `S(²¹²Po)/S(²¹⁰Po)` between 3 and 30 | **failed** (1.59; needed 13) |
| E4: all six within 1 | **failed** |

Twice the gap is shown because the arm itself uses both: `(3/2) w_tet/√A` in its α step and `3 w_tet/√A` in
its binding table (audit 2026-12-17, item SH4). No rule picks between them.

## Why it fails

* **The weights are too concentrated.** With a gap of 0.35 MeV against splittings of 1.5 and 1.8 MeV,
  most of the open-shell occupation sits in 2f7/2 and 2g9/2. The size of `S` comes from many orbits adding up.
* **²¹²Po leaves little room inside these shells.** Two pairs with no correlation between protons and neutrons can reach at
  most 23/143 = 0.161 at 22 quanta, for any weights (`formation_le`, `alpha_pairs_share`). The needed
  0.118 is 73 % of that limit; equal energies give 37 % and this spectrum 4 %.
* **One gap cannot serve both.** In an exploratory scan (not preregistered) the ratio of ²¹²Po to
  ²¹⁰Po falls from 4.0 at half the gap to 0.9 at twice the gap and stays below 1 up to eight times. The
  needed ratio is 13. The ratio is highest where both values are far too small.

So a constant gap on this spectrum, inside shells 5 and 6, is the wrong rule. The table alone does not say
which missing part is responsible.

## What the literature says about it

Read through a machine summary of the two papers, not line by line.

* arXiv:1004.4523 finds the same contrast from data: the formation probability of ²¹²Po is 10.7 times
  that of ²¹⁰Po at 9 fm. It explains it by pairing over **high-lying orbits**, which neutron particles
  (²¹²Po) reach more easily than neutron holes (²¹⁰Po). It argues that the proton-neutron interaction
  matters little in these two nuclei, because their low orbits differ.
* arXiv:1208.1422 also calls that interaction minor for ²¹²Po. Its `S` for ²¹²Po rises from 0.00032 in
  a small space to 0.011 in a large one, and 0.011 gives nearly the measured width with their well.

Two consequences. The proton-neutron correlation is not the first suspect. And their `S` = 0.011 is ten
times below the 0.118 "needed" here with a flat interior, while ours is 0.006. So a large part of the
shortfall at ²¹²Po may be in the barrier and not in `S` (see the soft-edge test below). The two definitions of `S` have not
been shown to match, so this is a lead, not a result.

## What is missing, exactly

1. **An attraction strong enough to pair nucleons.** The model's bond, taken between the actual orbits,
   gives a gap 14 to 16 times smaller than the one production uses (pairing thread). Since the bond energies
   are net, they also do not say how strongly two nucleons attract. The constant gap is a reading. Strength alone is not enough: see item 2.
2. **The contrast between ²¹⁰Po and ²¹²Po.** No pairing force among like nucleons can give it (section on the
   hole pair).
3. **The edge of the well.** The needed `S` assumes a sharp edge at the touching radius. A soft edge
   lowers it by 3.6 powers of ten per fm. The model's bond fixes a width and a place that nearly cancel
   (bond-edge test below). The depth is not derived.
4. **The pairing strength.** `(3/2) w_tet/√A` and `3 w_tet/√A` are both readings.
5. **Projection to a fixed particle number.** BCS mixes numbers, and at a large gap `S` passes the limit
   of a single pair (0.247 against 0.161 at six times the gap), so large-gap values are not trustworthy.
6. **Partly filled daughter shells and deformation,** which matter from ²²²Rn upward. Left out here.
7. **Proton-neutron interaction between shells 5 and 6.** The repository has an odd-odd pairing term
   `6 w_tet/A`, but I found no operator between these shells. Minor for Po according to the papers above.

## Higher shells with the same gap add nothing

Preregistered in `PREREGISTRATION-high-orbits.md`; all three predictions held. Shells up to 12 are
included, shell pairs with equal quanta add as amplitudes with the most favourable signs, and each count
of quanta is divided by its proved weight.

| Highest shell | 6 | 7 | 8 | 10 | 12 |
|---|---:|---:|---:|---:|---:|
| `S(²¹²Po)` | 0.00535 | 0.00505 | 0.00501 | 0.00498 | 0.00496 |
| `S(²¹⁴Po)` | 0.00728 | 0.00714 | 0.00712 | 0.00710 | 0.00708 |

With shells up to 12, 99 % of the value sits at the lowest allowed count, 22 quanta. The orbit energies
above the arm's 30 subshells are an extrapolation of its formula.

## The needed value depends on the edge of the well

Preregistered in `PREREGISTRATION-soft-edge.md`. The well gets an edge of width `a` at the same radius, its
depth is fixed by the 11 interior nodes, and nothing is adjusted to a half-life. Needed `S`:

| Nuclide | sharp | `a` = 0.1 fm | 0.3 fm | 0.5 fm | half the pion length, 0.707 fm |
|---|---:|---:|---:|---:|---:|
| ²¹⁰Po | 0.0091 | 0.0039 | 0.0007 | 0.00012 | 2e-05 |
| ²¹²Po | 0.118 | 0.052 | 0.0099 | 0.0018 | 0.00031 |
| ²¹⁴Po | 0.172 | 0.075 | 0.014 | 0.0026 | 0.00043 |
| ²²²Rn | 0.235 | 0.1 | 0.019 | 0.0033 | 0.00054 |
| ²²⁶Ra | 0.217 | 0.093 | 0.017 | 0.003 | 0.00048 |
| ²³⁸U | 0.280 | 0.12 | 0.022 | 0.0038 | 0.00061 |

* F1 (within 0.3 of the sharp value at 0.1 fm) **failed**: the change is already 0.36 there. It is
  close to linear in `a` and tends to the sharp value.
* F2 (falls with `a`), F3 (1 to 3 powers of ten at half the pion length: 2.6) and F4 (spread between
  emitters below 0.4: 0.08) held.

So the size of `S` cannot be compared with a half-life until the edge is derived: the computed values
0.004 to 0.008 for polonium are too small for a sharp edge and too large for the pion-length edge. A width
picked to match would be a fit and is not proposed. The ratio of ²¹²Po to ²¹⁰Po depends on the edge much
less: 13 to 16 over this range, and 9.5 with the edge of the next section. The constant gap gives 1.6, so
that failure stands.

**Correction.** An earlier version said that a real interior might lower the needed value through the
α's speed. By `AlphaAssaultReal.flat_well_fastest` (PR #18378) it is the other way round: at a fixed
interior phase the flat interior already gives the least needed value. The edge lowers it, not the speed.

## The edge that follows from the bond between neighbours

Preregistered in `PREREGISTRATION-bond-edge.md`. The bond acts at one site spacing `d` = 2.12 fm. Averaging it
over the α's four sites and the daughter ball gives a well with no free length: it starts to fall inside the
daughter's surface and is zero beyond `R_d + √(3/8)·d + d`. The closed form was checked against random
sampling. The depth comes from the 11 nodes.

| Nuclide | needed `S`, sharp edge at the touching radius | needed `S`, bond edge | shift in powers of ten |
|---|---:|---:|---:|
| ²¹⁰Po | 0.0091 | 0.0073 | −0.10 |
| ²¹²Po | 0.118 | 0.069 | −0.23 |
| ²¹⁴Po | 0.172 | 0.111 | −0.19 |
| ²²²Rn | 0.235 | 0.202 | −0.07 |
| ²²⁶Ra | 0.217 | 0.213 | −0.01 |
| ²³⁸U | 0.280 | 0.339 | +0.08 |

* K1 (within 1.5), K2 (spread below 0.4) and K4 (no `S` above 1) held. K3 (ratio of ²¹²Po to ²¹⁰Po
  between 11 and 18) **failed**: it is 9.5.
* So the touching radius is not an extra assumption about the barrier's size: the bond's reach gives the
  same half-lives to within a factor 1.7. This is a numerical agreement, not a proof.
* **The depth cannot be checked against the bonds.** The 11 nodes require 184 to 191 MeV. The bond energies
  are net energies that already include the nucleons' motion (owner ruling, 2026-12-24), so their sum is not
  the depth of a potential. An earlier version compared the two and called the bonds too weak; that
  comparison is withdrawn. The depth is not derived.
* The α is assumed to keep its shape, and blocking and exchange are left out.

## With the model's own pairing force

Preregistered in `PREREGISTRATION-model-force.md`. The pairing thread computed the matrix elements of the
model's isospin-1 bond between these orbits (branch `claude/project-thread-tlhozq`). No gap is put in.

| Nuclide | `S` | needed, bond edge |
|---|---:|---:|
| ²¹⁰Po | 0.0073 | 0.0073 |
| ²¹²Po | 0.0023 | 0.069 |

* L1, L2 and L4 held: each pair sits to more than 99.98 % in one orbit, and ²¹²Po is 30 times too small.
* L3 (ratio of ²¹²Po to ²¹⁰Po above 1.6) **failed**: the ratio is 0.32, against 9.5 needed. The order is
  reversed. A pair in 2f7/2 with a hole pair in 3p1/2 overlaps an α better than one in 2f7/2 with 2g9/2.
* The match at ²¹⁰Po is therefore no evidence for the model.
* The arm's levels put 2f7/2 below 1h9/2 for protons above 82. In ²⁰⁹Bi the ground state is 9/2⁻, so the real
  order is the opposite (textbook fact, not re-read). `S` with one orbit per species depends strongly on it.

## A stronger candidate force, and why strength alone is not enough

Preregistered in `PREREGISTRATION-cell-force.md`; all three predictions held. **Conditional:** the pairing
thread's candidate adds the triangles, tetrahedra and octahedra that a pair completes with its neighbours,
and leaves out the cost of two nucleons on one site, which in first order is far larger and repulsive.
**Since withdrawn:** with that cost included the pairing thread finds no gap (PR #18747), so the second row
is not a derived force. It is kept only to show what a gap of that size would do.

| Pairing | `S(²¹⁰Po)` | `S(²¹²Po)` | ratio |
|---|---:|---:|---:|
| Bond alone | 0.0073 | 0.0023 | 0.32 |
| Bond and cells (conditional) | 0.0103 | 0.0029 | 0.28 |
| Equal level energies, the limit of very strong pairing (earlier note) | 0.070 | 0.059 | 0.84 |
| Needed, bond edge | 0.0073 | 0.069 | 9.5 |

The candidate gives 40 % of production's gap, but the arm's orbits are 1.5 to 1.8 MeV apart, so each pair
still sits to more than 99 % in one orbit. **The last two rows matter more.** Inside these shells the ratio is
below 1 for weak pairing, for the candidate and in the strong limit. Only the constant-gap rule goes above 1
(up to 4.0, at half the gap), where `S` is far too small, and that rule does not keep the particle number
fixed. So a stronger attraction can bring ²¹²Po to the right size but would then make ²¹⁰Po about ten times
too large. A second mechanism has to hold ²¹⁰Po back. arXiv:1004.4523 names one: neutron holes reach fewer
high orbits than neutron particles do.

## The norm with a hole pair: pairing cannot give the contrast at all

The tables above use the closed-shell norm for ²¹⁰Po too. That is not right: its neutrons come out of a filled
shell, and the daughter ²⁰⁶Pb has two holes.

* **Proved** (`QOU/Nuclear/AlphaHolePair.lean`, commutative rings): two particles added to any two-hole state of
  a filled shell give back the filled shell and nothing else (`addPair_eq_zero`). The neutron factor then
  cancels from the normalised formation probability (`hole_pair_share`), whatever force pairs the neutrons.
* **Step not in Lean:** that only neutron pairs with zero angular momentum contribute, so that the proton and
  neutron amplitudes are a product. It follows because parent and daughter both have spin 0.

So `S(²¹⁰Po) = F²_p/P_p`, the proton factor alone: 0.177 for a pure 2f7/2 pair, not 0.007. For ²¹²Po the same
proton factor is multiplied by the neutron factor and by 23/143. With the same proton pair, therefore,

`S(²¹²Po)/S(²¹⁰Po) ≤ 23/143 = 0.161` for every pairing force,

where 9.5 is needed. If the α from ²¹⁰Po has 20 quanta and so 10 nodes, which its neutrons from shell 5
suggest, the needed ratio is 6.1 (exploratory, not preregistered). Either way the normalised `S` of this model
misses by a factor of 38 or more, and in the wrong direction. **No pairing force can repair that.** The
contrast has to come from the α's wave near the surface, from the energy of its well, or from a proton-neutron
correlation in the parent, none of which is derived. This replaces item 2 of the list above.

The value 0.0073 for ²¹⁰Po in the previous tables, which matched the needed one, came from the wrong norm.

## Limits of this calculation

The needed values in the first table assume a flat interior with a sharp edge and rest on PR #18378, which is not merged. For ²¹⁰Po the
neutrons leave a filled shell with 20 or 22 quanta; the closed-shell norm used for it in the tables is corrected in the section on the hole pair.

## Sources

* [arXiv:1004.4523](https://arxiv.org/abs/1004.4523), α decay systematics and pairing modes.
* [arXiv:1208.1422](https://arxiv.org/abs/1208.1422), α decay in the complex-energy shell model.

No novelty is claimed.
