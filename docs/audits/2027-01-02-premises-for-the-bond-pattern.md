# Which premises give the pattern of the light nuclei?

**Thread:** Find what pays for a nuclear bond. **Date:** 2027-01-02. **Before this:** `2027-01-02-how-a-turn-becomes-an-energy.md`. Notes and Lean only: no page, number or named choice changes.

**Question.** From which premises does a bond follow that

1. binds the deuteron,
2. does not bind two neutrons,
3. binds tritium more than the deuteron,
4. binds helium-4 more than tritium and more than two deuterons, and binds no fifth nucleon to it?

What is the status of each premise, and which ratio of spin to isospin gives which outcome? This note is an accounting. It chooses no value and uses no measured binding energy. The pattern is used here only as the question. *Convention:* a gain of exactly zero counts as not bound.

**Literature.** Wigner (Phys. Rev. 51, 106, 1937) treats forces that do not see spin or isospin. They have the group SU(4), and there the deuteron labels and the two-neutron labels have the same energy. So that they must be split by something outside SU(4) is old. I made no new literature search for this note.

## 1. Results in short

1. **Four premises are enough** (section 2). A: the energy of a piece depends only on its isospin and spin, and is zero when it is closed in both. B: energies of separate pieces add. C: a piece has the labels of one space state with exclusion. D: one inequality on the energies. To read the energy as a turn, a fifth premise C′ is needed.
2. **Given A, B and C, the inequality D cannot be weakened.** The pattern holds exactly when 0 < E(0,1) < 2 E(½,½) ≤ E(1,0). Its three parts restate outcomes 3, 1 and 2. So D describes those three and does not explain them.
3. **Helium-4 is the one outcome that follows.** It comes from A, B, C and outcomes 1 and 3, with nothing further put in.
4. **If isospin and spin have separate energies in proportion to T(T+1) and S(S+1),** with units u and v, which is one more premise, the pattern holds exactly for u > 0 and 0 < v/u ≤ ⅓.
5. **No premise is derived in the form needed.** The ratio v/u is free under the properties I listed from the paper.

## 2. The premises

Write E(T, S) for the energy of a piece with isospin T and spin S. A piece is taken in its lowest allowed state.

| | premise | status |
|---|---|---|
| A | E is a function of T and S alone, and E(0, 0) = 0 | **Assumed.** The full turn is such a function, and the vacuum has no turn. That the turn is an energy is not derived, and the mass of the paper does not see a turn. A also leaves out charge, motion, and any other cost of sharing a space state |
| B | Energies of separate pieces add | **Assumed.** The nearest statement is the named choice N18, for the logarithm of weights of independent parts |
| C | The labels are those of one space state with exclusion: a pair has (0, 1) or (1, 0), three nucleons (½, ½), four (0, 0), five none | **Derived at q = 1, under conditions:** quarks antisymmetric in all labels, all nucleons in the same three-quark state, labels as in the named choices N71 and N77. That a nucleus is one space state is **assumed** |
| C′ | The labels of q = 1 are kept near q = 1, with an energy in units that vanish at q = 1 | **Assumed,** and needed only if the energy is a function of the turn, because every turn is trivial at q = 1. If the crossings must keep the allowed states, it is in conflict with the inverse crossing of spin from three nucleons on |
| D | 0 < E(0,1) < 2 E(½,½) ≤ E(1,0) | **Assumed.** With separate units it is the range of v/u in section 3, and that ratio is free in the sense below |

**What "free" means for D.** It is proved only against a list of properties. The function with two slopes (`TurnEnergyAdds.lean`, `twoSlope`), applied to each label and summed, is never below the vacuum, adds over turns of the same direction and obeys the mirror between the labels. It takes every positive ratio. So these properties do not fix v/u. A further property could.

**If energies had to add over all turns,** which is the strongest reading of N18, then v = −u. One nucleon, tritium and helium-4 have energy zero, and D fails. Under that reading D is refuted and not free.

## 3. The whole range of the ratio

Gains, in units in which T has energy 2T(T+1) u and S has energy 2S(S+1) v: deuteron 3u − v, two neutrons 3v − u, tritium 3u + 3v, helium-4 6u + 6v.

Each outcome alone (Lean):

| outcome | condition |
|---|---|
| deuteron bound | v < 3u |
| two neutrons not bound | 3v ≤ u |
| pair (0, 1) more bound than pair (1, 0) | v < u |
| tritium above the deuteron | v > 0 |
| helium-4 above tritium (and, by hand, tritium above three separate nucleons) | u + v > 0 |
| helium-4 above two deuterons | v > 0 |

Together, for u > 0 and ρ = v/u:

| ρ | pair (0, 1), the deuteron | pair (1, 0): nn, pp, and pn with T = 1 | tritium | helium-4 |
|---|---|---|---|---|
| ρ < −1 | bound | no | no | no |
| ρ = −1 | bound | no | gain zero | gain zero |
| −1 < ρ < 0 | bound | no | gains, but less than the deuteron | gains, but less than two deuterons |
| ρ = 0 | bound | no | the same as the deuteron | the same as two deuterons |
| **0 < ρ < ⅓** | **bound** | **no** | **above the deuteron** | **above all** |
| **ρ = ⅓** | **bound** | **gain exactly zero** | **above the deuteron** | **above all** |
| ⅓ < ρ < 1 | bound | bound, less | above | above all |
| ρ = 1 | bound | bound, the same | above | above all |
| 1 < ρ < 3 | bound | bound, more | above both pairs | above all |
| ρ = 3 | gain zero | bound | above both pairs | above all |
| ρ > 3 | no | bound | above both pairs | above all |

For ρ > 1 the lowest state of a proton and a neutron is the pair (1, 0), so "the deuteron" would then not be the lowest one. If two neutrons must be strictly unbound, the range is 0 < ρ < ⅓.

For u ≤ 0 the pattern never occurs, because two neutrons are unbound only for 3v ≤ u ≤ 0, and tritium needs v > 0.

**Five nucleons.** C forbids a fifth nucleon in the piece. For u, v > 0 a fifth would add nothing even if it were allowed, because an odd piece has T and S at least ½ and so gains at most 4 E(½,½), the gain of helium-4 (`five_no_gain`).

**A limit.** C forbids every joined piece of more than four nucleons, and so every heavier nucleus. This set of premises is about the lightest nuclei only.

**Energies that are not linear.** D needs no linear law. Two examples, each taken on the isospin turn q^x and the spin turn q^(−y) and summed, for q > 1:

- |t − 1| satisfies D for q above about 1.218 and not below. Below it two neutrons are still bound.
- |1 − 1/t| never does: two neutrons are then bound for every q > 1.

## 4. Can a premise be dropped?

B is part of what "gain" means, so it is not tested. For the others, an example in which the rest holds and the pattern fails:

| dropped | example |
|---|---|
| A: three nucleons have the energy of one | let three nucleons have an energy of at least E(½,½) + E(0,1). Then tritium is not above the deuteron |
| A: E(0, 0) = 0 | let E(0, 0) be at least 2 E(½,½) or 2 E(0,1). Then helium-4 is not above tritium, or not above two deuterons |
| C | let a pair be closed in both labels. Its gain is 2 E(½,½), as much as three nucleons, and two such pairs gain as much as four (`closed_pair`). It is then the lowest pn pair, so tritium is not above the deuteron, and nothing is special about four |
| D | every row of section 3 outside 0 < ρ ≤ ⅓ |

**A is more than is needed.** Let e, d, n, t, a be the energies of a nucleon, the pair (0, 1), the pair (1, 0), three and four nucleons, with no relation between them. The pattern holds exactly when (Lean `general`)

> d < 2e ≤ n, t < e + d, a < e + t, a < 2d.

A puts t = e and a = 0 into this. It saves two numbers and makes the result for helium-4 a consequence. So no premise of the set can simply be left out, but A can be weakened, and the set is not proved to be the smallest of all. A quite different set is also possible, such as an energy for each touching pair, or an energy of motion.

## 5. What this says about the gap

These things would have to be derived:

1. that a turn is an energy,
2. that it adds between separate pieces,
3. that a light nucleus is one space state,
4. how exclusion and the inverse crossing of spin live together at q ≠ 1,
5. why spin costs more than nothing and at most a third of isospin.

The first four hold for the whole approach. The fifth separates the deuteron from two neutrons and puts tritium above the deuteron. The fourth may bear on the fifth: if a rule of exclusion at q ≠ 1 changes the allowed labels, the energies in D change, and the range of the ratio with them. I have not done this.

## 6. Lean

`QOU/Nuclear/BondPremises.lean`, over an ordered commutative ring: `pattern_iff`, `closing_free`, `general`, `linear_iff`, the single conditions, `five_no_gain` and `closed_pair`. By hand: the labels of C, which are quoted from the earlier notes, the table of section 3 put together from the single conditions, and the two examples that are not linear, which are floating point.

Reviewed once by an independent reader, who recomputed both tables of section 3 and found no error in them. Twenty-one points were corrected, mostly on the status of the premises, and the corrected text was not read again.
