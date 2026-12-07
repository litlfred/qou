# The strong-volume binding deficit: where it sits, what already touches it, and a preregistered test (2026-12-05)

Beans `qou-h1e0`, `qou-brng`; issue #11836. Diagnostic only: nothing is wired, nothing enters a
proof, and AME2020 is the comparison boundary. Probes in
`computations/probes/strong_volume_inter_quartet/` (preregistration pushed in `f9c5eeb8c` before
any AME row was scored).

## 1. Literature first

| source | what it says | bearing here |
|---|---|---|
| Weizsäcker 1935 (`weizsacker1935`), Bethe–Bacher 1936 (`bethe1936`) | B = a_v A − a_s A^(2/3) − … ; a_v ≈ 15.4–15.8 MeV, a_s/a_v ≈ 1.1 | comparison only |
| Wigner 1937 (`wigner1937`) | SU(4) supermultiplets: a nucleon saturates against the 3 partners of its spin–isospin quartet (the alpha particle) | this is what the production cap `min(1, 3/deg)` reproduces |
| Hafstad–Teller 1938 (`hafstad-teller1938`) | binding of 4n nuclei beyond their alphas is a constant per alpha–alpha contact | the term production has no analogue of |
| Cook–Dallacasa 1987 (`cook-dallacasa1987`); Cook, arXiv 1101.4251 | FCC lattice nuclei: binding is a count of nearest-neighbour bonds, with no per-nucleon cap | the uncapped count has the liquid-drop shape (below) |
| Coester et al. 1970 (Phys. Rev. C 1, 769) | two-body forces fitted to two-body data scatter nuclear-matter binding along a line | a deuteron-selected bond weight (`b_pair`) leaving the bulk short is expected |
| Skyrme / Brueckner–HF volume energy | a_v is a cancellation of ≈ −38 MeV potential against ≈ +22 MeV Fermi kinetic energy | the corpus binding has no kinetic term; the outside kinetic route was scope-(a) negative (PR #11764) |

## 2. Where the deficit sits

From `docs/audits/2026-12-05-binding-error-structure.md` (2484 nuclides, A ≥ 16): production
a_v = 9.68 MeV against AME 15.41 (ratio 0.63), carried by faces 5.15, edges 3.15, tetrahedra 1.10.
The volume term alone is +65 % to +73 % of B_AME at every landmark from ¹⁶O to ²⁰⁸Pb; the
surface penalty (a_s 5.71 vs 16.86) hands part of it back, which is why the net error is ≈ 31 %.
So the deficit is **in the per-nucleon bulk term, uniformly for A ≥ 17**; A ≤ 16 is a different
problem (asymmetry and pairing, `qou-o16c`, `qou-r6r0`).

Geometry (new, `quartet_geometry_probe.py`, no AME):

| count over production clusters, A 16–300 | per-nucleon volume | surface/volume |
|---|---:|---:|
| raw nearest-neighbour contacts | 5.92 (bulk 6) | 1.27 |
| capped edges, `min(1, 3/deg)` | 1.50 (bulk 3/2) | **0.06** |
| intra-quartet contacts (tiling 000) | 1.52 | 1.39 |
| inter-quartet contacts (tiling 000) | 4.40 (bulk 9/2) | 1.23 |

Two exact readings follow. (i) The cap removes 3/4 of every bulk contact and almost all of the
edge surface term: capped edges have surface/volume 0.06 while the raw count has 1.27, close to
AME's 1.09. (ii) In the bulk the capped edges weigh exactly the intra-quartet bonds (3/2 per
nucleon = 6 bonds per Wigner quartet / 4) and the 9 inter-quartet contacts per nucleon carry
nothing. So production has Wigner's saturation and lacks Hafstad–Teller's inter-alpha term.

## 3. What already touches it (do not duplicate)

| item | route | status |
|---|---|---|
| PR #11260 (merged), `qou-brng` | residual is a constant per raw contact above A = 40 (0.58 MeV); W6 reading (edges on the 6-port cap) | W6 wired as a **Conditional** row; Lean class `BondUsesOneFundamentalPort`, no instance; derivation of the port count open |
| PR #11792 (merged) | contact-dependent bond budget R-b | Conditional row `binding_contact_budget`, mean 13.08 %; class `BondShareIsContactCount`, no instance |
| PR #11745 (merged), `qou-h1e0` | octahedral cavities: χ = 1 + O_A; under the Wigner colouring the octahedra get zero quartet weight | next derivable step named: q-6j / Turaev–Viro weight of an octahedron with a repeated colour |
| PRs #11330, #11353, #11454, #11491, #11603 (`qou-brng`) | strand routing: pair bonds reach half the merge ceiling; nothing passes the pin above ⌊3A/2⌋ for A ≤ 5 | scope-(a) negatives; A = 6 and q-6j basis open |
| PR #11613 (merged) | saturated fraction = ℏ_q² | refuted at the pin for every derived form |
| PR #11764 (merged) | kinetic (Fermi-gas / ETF) route | scope-(a) negative |
| PR #11828 (open, `qou-3q7t`) | Pauli cap on the connected channel | negative; binding lives only in the symmetric block |
| PR #11819 (open) | Coulomb site-pair sum | Coulomb only, does not touch the strong volume |
| PR #11829 (open) | surface width from the strand-pair range | surface only, not the volume |

## 4. Preregistered reading C1: inter-quartet contacts (scored)

Residual R = B_AME + E_C − B_strong, rows A ≥ 16, tiling fixed in advance as the one whose first
tile is the production fill's first quartet.

| prediction | result |
|---|---|
| Q1 R fits inter-quartet contacts better than raw contacts and A | **fails**: R² 0.9833 vs 0.9849 (raw) vs 0.9813 (A); the data do not separate the readings |
| Q2 R per inter contact flat within 3 % above A = 40 | **fails**: 0.796, 0.764, 0.743 MeV (spread 7.0 %) |
| Q3 positive surface coefficient, inter surface/volume in [1.0, 1.6] | holds: m_V 3.86, m_S 6.82; 1.23 |
| Q4 weight spread over the 8 tilings below 5 % | holds: 2.2 % (0.747–0.764 MeV) |
| Q5 does not fix A ≤ 16 | holds: light band goes from −17.8 % to −41.4 % (more over-bound) |

The measured weight is w_x = 0.747 MeV = 0.328 b_pair per inter-quartet contact. With that one
measured constant the mean absolute strong residual over A ≥ 16 drops from 30.0 % to 2.5 %
(signed: −4.6 % A 17–56, +1.0 % A 57–150, −0.1 % A > 150). That is a measurement of how much a
derived term must carry, not a result: one constant chosen against AME is a fit. The
preregistration's guess (≈ 1.27 MeV, near b_pair/2) was wrong by a factor 1.7 because it took the
liquid-drop a_v gap without the cell terms' surface share; recorded so it is not reused.

**Scope (a).** The inter-quartet split is not preferred by the data over raw contacts (Q1, Q2
fail). What stands is the shape: the missing strong binding is extensive, contact-proportional
and carries its own surface term, about 0.75 MeV per inter-quartet contact or 0.58 MeV per raw
contact. Every reading on file (W6, R-b, C1, octahedral O-c) supplies roughly this amount; none
has a derived weight.

## 5. What would resolve it

A corpus weight, not read off AME, for the contact the strand-pair cap does not count. Three
definite objects, each a separate derivation:

1. **Junction between two quartets** (C1 derived): the trace of the junction word joining two
   tetrahedral (alpha) words that share no vertex, i.e. the Hafstad–Teller contact in braid form.
   Target to check against: 0.33 b_pair per contact.
2. **Octahedral cell** (`qou-h1e0` next step): the q-6j / Turaev–Viro weight of an octahedron with
   opposite corners of the same colour. Target: about 4 tetrahedron weights per octahedron.
3. **Port count of a bond** (W6, `qou-brng`): show a bond draws one fundamental port of the
   6-port density web rather than a strand pair (an instance of `BondUsesOneFundamentalPort`).

These are alternative routes to one deficit; at most one can be the right one, and choosing by
error would be selection against the target.

## 6. The three assertions, stated (owner card 2026-12-05, option A "State all three, derive blind")

Lean: `QOU/Nuclear/StrongVolumeDeficitAssertions.lean` (lean-direct exit 0, no `sorryAx`; classes have no instance).

| route | assertion | where | label |
|---|---|---|---|
| 1 junction | `JunctionWeightFormula`: strong = b·capped + junction·inter-quartet contacts | new file | Conditional, no instance |
| 2 octahedron | `OctahedralCellFormula`: strong = b·capped + oct·cells | new file | Conditional, no instance |
| 3 one port | `BondUsesOneFundamentalPort` (W6) | `BondFundamentalPortConjecture.lean` | Conditional, no instance |

`junction_mul_eq_oct_mul` proves that routes 1 and 2 cannot both hold unless their extra terms agree on every cluster, so at most one is right. No measured value appears in any statement; the fitted 0.747 MeV stays in the probe. Each weight is to be derived from the corpus before it is compared with that constant. Downstream if an instance is later proved: the binding row and every row using the three-strand cap are re-scored; exposition gains one remark per route; no existing proof changes.

## 7. Route 1 (quartet junction), blind derivation: negative, scope (b)

**Result: Negative (scope b).** Invariant: the ruled `T3` colour-valence cap (a proper 3-coloured
bond graph on `4m` nucleons has at most `6m` bonds,
`QOU.MassTheory.NucleusBondValence.card_le_of_proper_colouring`). The `m` disjoint quartets already
carry `6m` bonds, so any bond set containing them has no inter-quartet bond:
`QOU.Nuclear.JunctionBondsVanishUnderT3.inter_quartet_bonds_empty` (lean-direct exit 0; axioms
propext, Classical.choice, Quot.sound; no `sorryAx`). A junction weight therefore cannot come from a
single-strand bond. What this does **not** exclude: a junction that is not a `T3` bond, for example a
colour-singlet exchange across two strands. The corpus has no object for it, so the weight
`JunctionWeightFormula` asks for is **Open**, not refuted. No measured value was used. Route 3 (W6) is the
route that changes the valence count itself, so it is derived next; route 2 after it.

## 8. Route 3 (one fundamental port per bond, W6), blind derivation: Open, with the distinguishing region proved

**Result: Open (no derivation of the port count), plus a Derived comparison.** The number of
density-web ports one bond draws is not fixed by anything in the corpus, and I did not find an
invariant that fixes it. What is proved, unconditionally and without choosing between the rules
(`QOU.Nuclear.PortCapOneVsTwoDistinguish`, lean-direct exit 0, axioms propext, Classical.choice,
Quot.sound):
- for `0 < d ≤ 3` the W6 share equals the production share, so every alpha-quartet clique and every
  nucleus with at most 3 contacts per nucleon (`A ≤ 4`) is unchanged by W6;
- for `d > 3` the W6 share is strictly larger.

So the two rules are told apart only by nucleons with 4 or more contacts. The open question is whether
a nucleon's binding budget is 3 (it saturates against the 3 partners of its quartet, the Wigner
reading, which the production cap implements) or 6 (all density-web ports). No measured value was used,
and choosing by which fits AME2020 would be selection against the target.
