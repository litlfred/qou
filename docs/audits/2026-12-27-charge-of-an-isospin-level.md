# Where the protons sit when the strong energy depends only on isospin

Date: 2026-12-27. Bean: qou-ii93. Lean: `QOU/Nuclear/LevelAverageCharge.lean` and `QOU/Nuclear/ChargePerSiteNumbering.lean`, over any commutative ring, and `QOU/Nuclear/PairChargeForced.lean`, over any ring. No measured value enters, nothing is fitted and nothing was compared with data. No block, table or scored number changes.

## The question

`conj:site-packed-charge` assumes that every placement of the protons on the sites is equally likely. The [note of 2026-12-23](2026-12-23-nuclear-charge-distribution.md) showed that its mirror law needs only equal proton occupation of the sites, and listed a reason for that as missing. Does the energy of one word supply it?

## Assumptions

1. Each connected cluster of touching nucleons is one word, with a strong energy that depends on its total isospin only, plus a term per touching pair. litlfred adopted this on 27 December for the derivation from first principles; the paper is unchanged.
2. Every site of the cluster holds exactly one nucleon, and nucleons do not move. N47 supplies the lattice.
3. The charge of a nucleon is read on its site, 1 for a proton and 0 for a neutron.

## Answer

| Question | Answer | How |
|---|---|---|
| q = 1, the even mixture over one isospin level | Every placement of the Z protons is equally likely. The packed-charge law follows for every pair potential, with Z(Z−1)/(A(A−1)) of the sum over pairs | Lean: `diag_inv`, `eq_of_card_eq`, `pair_law`, `mirrorLaw` |
| q = 1, a single state of the level | Not in general. The strong energy leaves the level degenerate, and the Coulomb energy then selects a state with unequal occupations | computed below |
| Two, three or four touching nucleons | The state does not matter | `mirrorLaw_of_touching` (23 December) |
| q² ≠ 1 | The placements in a level depend on how the sites are numbered along the braid | Lean for two sites: `pair_level_iff`; computed for up to five |
| Any q, if the charge distribution must not depend on the numbering | All placements are equally likely | Lean: `eq_of_card_eq` |
| q² ≠ 1, a Coulomb energy with distances, five nucleons or more | Not independent of the word | Lean: `coulomb_const` |

Why it holds at q = 1: on filled sites the total isospin is a function of the sum of all exchanges of two nucleons. That sum does not see which site is which, and neither does the projector on a level. So the weight of a placement depends only on its number of protons.

So the premise of the conjecture is replaced by a smaller one: **the nucleus is the even mixture over its lowest isospin level.** This is not derived. It competes with a definite alternative, that the Coulomb energy picks the lowest state.

## How different the alternative is

The Coulomb energy was diagonalised inside the lowest isospin level at q = 1, with the conjecture's own potential (range a = d/3), in units of αħc/d. Numerical, double precision.

| Cluster | Z | Even mixture | Lowest state | Protons on the central site in the lowest state |
|---|---|---|---|---|
| Octahedron, A = 6 | 3 | 2.5065 | 2.4265 | none (no central site) |
| Centre and twelve neighbours, A = 13 | 6 | 10.803 | 10.006 | 0 |
| the same | 7 | 15.124 | 14.552 | 1/3 (average over three states) |

For the mirror pair at A = 13 the difference of the two Coulomb energies is 4.321 for the mixture and 4.545 for the lowest states, 5 % more. The protons move outward, as repulsion requires. The size of the effect is set by the same αħc/d as the law itself, so it does not become small.

## For q other than 1

For two sites the isospin-zero level is the image of the bond e = q − σ, with weights q and q⁻¹ for the proton on the first and on the second site. Averaging q with q⁻¹ repairs two sites but not three (computed: at q = 1.3 the occupations of three sites with two protons average to 0.674, 0.652, 0.674 and not to 2/3). By the ruling of 2026-12-13 no physical quantity may depend on the word chosen, and a numbering of the sites is part of that choice.

Write h = q − q⁻¹, and let a placement be the set of sites that hold a proton.

| Statement | Lean |
|---|---|
| The crossing of two neighbours carries the proton number of one site to that of the other exactly when h = 0 | `carries_iff` |
| Crossing the same two strands twice brings both back to their sites, but still mixes the two placements, with entry h | `double_entry` |
| If h is not a zero divisor, an energy that is a number on each placement and does not change under the double crossings is the same on all placements with the same number of protons | `free_of_double` |
| So a Coulomb energy summed over pairs of sites is independent of the word only if all pairs of sites have the same potential | `coulomb_const` |

All pairs of sites are equally far apart only for up to four nucleons. **So from five nucleons on, one word, a Coulomb energy with distances between sites, and independence of the word cannot all hold when q² ≠ 1.** At q = 1 there is no conflict. This is the same obstruction that the first-principles thread found for a bond with a range (`commute_of_sq` in its `RangeAndWord.lean`, not in the repository); here it is proved for the charge, with the charge read as a number on each placement.

Two ways out. litlfred was asked on 27 December and chose to adopt neither yet (see the next section):

1. **Average over the numberings.** Then only the even weight is left, and the Coulomb energy is Z(Z−1)/(A(A−1)) times the sum over pairs, for every q (`pair_law`). The question of which state of the level is meant no longer arises, because the energy is one number on the level. This is the law of `conj:site-packed-charge`.
2. **Treat the Coulomb energy as a correction at q = 1.** Then the word does not matter, the level splits, and the lowest state is the one computed above.

## The even law without averaging

Lean: `QOU/Nuclear/PairChargeForced.lean`, over any ring. The conflict above comes from reading the charge as a number on each placement. Drop that reading, and ask only how a charge observable has to behave. Let P_ij be the observable "both sites i and j are charged", an element of any ring that contains the crossings, with h central and not a zero divisor.

| Requirement | Where it comes from |
|---|---|
| Covariance: the crossing of sites i and i + 1 carries P of a pair to P of the exchanged pair | the crossing exchanges the two strands. This is what makes P belong to a site |
| Independence of the word: P commutes with every double crossing | the ruling of 2026-12-13, if the energy Σ V_ij P_ij obeys it for every potential V |
| Count: Σ P_ij over ordered pairs is Z(Z−1) | the number of ordered pairs of protons |

**Then P_ij is forced:** A(A−1)·P_ij = Z(Z−1) for every pair, and the energy is Z(Z−1)/(A(A−1)) times the sum over pairs (`pair_forced`, `energy_forced`). In the same way each single site carries the charge Z/A (`site_forced`). Reason: an observable that commutes with double crossings commutes with the crossings, because s² = h s + 1. A crossing then carries it to itself, so all pairs have the same observable.

No averaging and no choice of state is used, and the result is the same number as the first way out. What it costs:

* The three requirements are assumptions about the charge. Covariance is not in the postulates, and nothing here shows that the model contains such observables.
* The charge of a site is then the same number in every state. It no longer says where a proton is, so nothing can move outward.
* At h = 0 the second requirement is empty and nothing is forced. So the law for q² ≠ 1 does not go over into the law at q = 1, where the lowest state differs from the even mixture.

## What stays open

* Whether the charge of a nucleus is of this covariant kind, or the Coulomb energy is a correction at q = 1. The second leaves open which state of the level the nucleus is in.
* The spacing d (N47), and motion of the nucleons. With motion the sites are not all filled and assumption 2 fails.

## Literature

The multiplet structure of an energy that depends only on isospin and permutation symmetry goes back to Wigner (Phys. Rev. 51 (1937) 106), cited from memory. That the Coulomb force polarises the protons outward and mixes isospin is standard; see the review [arXiv:2405.04946](https://arxiv.org/abs/2405.04946), of which I read only the search entry. A web search on 27 December found no source for the statement on filled sites. It is elementary and no novelty is claimed.

For the forced pair charge: that local densities of a quantum-group symmetry are not strictly local and braid with one another is known (Bernard and LeClair, [hep-th/9109020](https://arxiv.org/abs/hep-th/9109020); recently [arXiv:2410.24142](https://arxiv.org/abs/2410.24142)). I know these from memory and from search entries of 27 December, and did not read them for this note. I found no source for `energy_forced` itself.
