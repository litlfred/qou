# Which strand closes to the vacuum, and what splits the deuteron from two neutrons?

**Thread:** Find what pays for a nuclear bond. **Date:** 2027-01-02. **Before this:** `2027-01-02-energy-from-cap-and-cup-to-the-vacuum.md` (here "the first note"). Notes and Lean only: no page, number or named choice changes.

## 1. Plan (written before the work)

**What is known already.** The first note lists the gains of the four-state strand, the isospin strand and the spin strand for up to five nucleons, and for which weights the light nuclei come out. So the choices below are not blind. They are fixed here by a principle, and everything that comes out is reported.

**Question 1. Does closing in fours follow from the paper?** Use only the labels that a quark has by `def:quark-spin` (N77): colour W, isospin F and spin F'. A cell closes when it is a singlet in *every* label. Count closed cells for quarks in one space state, with exclusion, and for nucleons in one space state. Near q = 1. Compare with the recorded choice, which uses the group SU(4), and with the rank-12 strand of `2027-01-02-one-factor-exchange.md`. Also: can a strand with these labels be a rank-four strand for q ≠ 1?

**Question 2. What energy does it have, with no new strength?** Principle: each label strand has its own energy above the vacuum, the turn that closes it, in one common unit. Readings:

- *P.* An energy does not depend on the direction of the turn. Spin turns against isospin at the same q, so both count with weight +1.
- *N.* The turn keeps its sign. Isospin +1, spin −1.
- *General.* Weights u for isospin and v for spin. Only to see which ratio would be needed.

**Question 3. Do two closed fours hold each other?**

**Count** the choices at the end. No measured binding is used.

## 2. Results in short

1. **Closing in fours needs no SU(4).** A quark has colour, isospin and spin. In one space state, with exclusion, the only number of quarks that can be a singlet in all three is twelve: helium-4. Three, six and nine quarks cannot.
2. **The gains 1 : 3 : 6 need no ratio**, if the energy does not depend on the direction of a turn. Deuteron 2, tritium 6, helium-4 12, in the unit of one full turn.
3. **Two neutrons then tie with the deuteron, and this cannot be avoided in this way.** Any energy that treats isospin and spin alike gives the tie.
4. **The split would need spin to count less than isospin**, at most one third as much and more than zero. N77 gives the same size with opposite direction. That is either a tie or a wrong tritium.
5. **Two closed fours do not hold each other** through this energy. It is exactly zero. A bond between them is a separate term.

## 3. Closing in every label

*Rule.* A cell closes when it is a singlet in all its labels. This is the rule the q-ILP already uses for an inactive pair: "in the singlet of all its labels".

*Nucleons.* One space state holds the four states of isospin and spin. The labels (T, S) of k nucleons are (½, ½) for one, (0, 1) and (1, 0) for two, (½, ½) for three, and (0, 0) for four. So only the empty cell and four nucleons close (Lean `closes_iff`).

*Quarks.* One space state holds twelve quark states: three colours, two isospins, two spins. Among the states that are colour singlets:

| quarks | (T, S) | closed |
|---|---|---|
| 3 | (½, ½), (3/2, 3/2) | no |
| 6 | (0, 1), (1, 0), (0, 3), (3, 0), (1, 2), (2, 1) | no |
| 9 | (½, ½), (3/2, 3/2) | no |
| 12 | (0, 0) | yes |

Other numbers of quarks have no colour singlet. These are the standard tables for six quarks; here they were counted exactly.

*Compared with the recorded choice.* `closes-only-on-zero-weight` chooses SU(4), and it notes that spin alone would close two protons. Isospin and spin *together* give the same answer as SU(4), with a smaller group and with labels that N77 already gives to the quark. So the choice of SU(4) can be replaced by: N77, the rule above, exclusion, and one space state. Exclusion is needed here. Without it, two nucleons with T = 0 and S = 0 close too, and with SU(4) they do not.

*The rank-12 strand.* `2027-01-02-one-factor-exchange.md` shows that one factor for every exchange needs one strand of rank 12 made of colour, isospin and spin. Twelve such strands close by their determinant, and twelve quarks are helium-4. So the two agree on where closing happens. They differ in the symmetry: for q ≠ 1 the rank-12 strand does not keep the three labels apart, and N77 does.

*A rank-four strand from N77?* No, for q ≠ 1. A crossing that keeps isospin and spin apart and has two eigenvalues, one on (0, 0) and (1, 1) and one on (0, 1) and (1, 0), satisfies the braid relation only if it is a scalar. This was computed exactly for the pairs (q of isospin, q of spin) = (2, 2), (2, ½), (2, 3), (1, 2), and not proved for all q. At (1, 1) the plain exchange is a solution. So the four-state strand of the first note is an extra premise for q ≠ 1, and it is not needed for the closing.

## 4. The energy, with no new strength

The turn of isospin T has exponent 2T(T + 1), and that of spin 2S(S + 1), with the opposite sign by N77. Gains for weights u and v:

| | General | P: direction does not matter (u = v = 1) | N: sign kept (u = 1, v = −1) |
|---|---|---|---|
| deuteron | 3u − v | 2 | 4 |
| two neutrons | 3v − u | 2 | −4 |
| tritium | 3u + 3v | 6 | 0 |
| helium-4 | 6u + 6v | 12 | 0 |
| a fifth nucleon adds | 0 | 0 | 0 |

- **P** gives four fifths of the gains of the four-state strand, for every allowed cell. So that column of the first note needs only the closing of isospin and of spin. The energy is never below the vacuum, and an odd number of nucleons has at least the energy of one (Lean `odd_cell`). So a fifth nucleon adds nothing to helium-4.
- **The tie is general.** Exchanging isospin and spin turns the deuteron into two neutrons. Any energy of the form f(T) + f(S), for any function f and any q, gives both the same (Lean `tie`). For example [j][j + 1] does not change under q → 1/q, so the rotational term ties them too.
- **N** separates them but gives tritium and helium-4 nothing.
- **What would be needed.** The deuteron binds, two neutrons do not, tritium gains more than the deuteron and helium-4 more than two deuterons, exactly when 0 < v ≤ u/3 (Lean `pattern_iff`). This is the range 5a/8 ≤ b < 5a/4 of the first note in other letters. We do not choose a value.
- **With isospin alone added to P** (weight one more, so u = 2, v = 1) two neutrons still gain 1. So adding the isospin energy once more at the same strength does not split them enough.

So the split must come from something that treats isospin and spin differently. Candidates in the paper: colour, which breaks the exchange of the two labels at q ≠ 1 (`2027-01-02-spin-from-the-action.md`, for the full-trace action), and the charge, which acts on isospin only. Neither has been turned into an energy in this unit.

## 5. Two closed fours

A closed piece is a map to the vacuum, and the vacuum takes no meeting time. So the meeting of two closed pieces has exponent zero, and eight nucleons gain at most what two helium-4 gain. This holds for every weight that is not negative. A bond between two helium-4 must come from a term that looks inside them, such as an energy for each touching pair. With premise R of the earlier notes, eight nucleons held on a 2 × 4 patch of a square layer have −8.59 against −8 for two separate squares, in units of ħ_q and before any energy of motion.

## 6. Choices that are left

1. Energy is the turn, more turn is more energy, and the vacuum is zero.
2. The direction of a turn does not matter (P).
3. The unit, one number.
4. A nucleus is one space state, and exclusion acts on it. This is E2 and E3 of `2027-01-02-whole-nucleon-exclusion.md`.
5. N77, already named in the paper.

And one result that does not fit: two neutrons bind as strongly as the deuteron. So this is not yet a bond rule.

## 7. Lean, scripts, literature

Lean `QOU/Nuclear/ClosedInEveryLabel.lean`: the table for nucleons, the gains, the tie, the range. The quark table and the braid relation are exact computations outside Lean: `closed_cells.py`, `rank_four.py` in the project folder `nuclear-bond-gain/vacuum`; the 2 × 4 patch is `space-states/fixed.py`, floating point.

The six-quark labels (0,1), (1,0), (0,3), (3,0), (1,2), (2,1) are those of F. Dyson and N.-H. Xuong, Phys. Rev. Lett. 13 (1964) 815, cited from general knowledge and not read for this note.
