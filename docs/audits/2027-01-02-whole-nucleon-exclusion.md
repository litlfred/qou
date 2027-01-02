# Exclusion for whole nucleons, with the rotational term

Date: 2027-01-02. Status: research note. Thread "Find what pays for a nuclear bond". It continues `2027-01-02-energy-per-bond.md` and uses its premises R₀ and R. No page text, definition or number changes, and no measured value is used.

## 1. Plan, written before the computation

**Question.** Does exclusion for whole nucleons stop what should stop in R₀ and R: a fifth nucleon that joins helium-4, and a proton that holds four neutrons?

**A nucleon** is one strand with a spin of two states and an isospin of two states, four states together. Exclusion means: the state changes sign when two nucleons are exchanged with everything they carry.

**Where the nucleons are.** Exclusion says nothing until this is said. Three readings, all tried:

- *E1. Places.* Each nucleon of a piece has a place of its own, and the place is part of what is exchanged.
- *E2. One space state.* All nucleons of a connected piece share one space state.
- *E3. Contact.* Two nucleons that touch are in an even space state, so they are antisymmetric in spin and isospin. This is the assumption of `spin-isospin-edge-channel-split`.

**Energies.** R₀: `ħ_q [T][T+1]` for each connected piece. R: `ħ_q (k − e)` for each touching pair, at leading order near q = 1. Both are reported for each reading. Isospin is the label, as in both premises; with ordinary spin, and with one term for each, the numbers are reported too.

**For q other than 1** the same is asked with the crossing of a nucleon as one strand, for spin in both directions.

**Known before this plan.** The paper has `Λ^k` of the four states, zero for k > 4 (`wigner-spin-isospin-singlet`). From thinking before writing: E1 should change nothing, and E3 should give E2 on a connected piece, because exchanges along contacts generate all exchanges. So these are checks. Nothing is chosen by the outcome.

## 2. Answer

**Exclusion stops the growth in R, but only with a new premise, and then it also removes the extra binding of tritium and helium-4 in R. The values of R₀ do not change.**

1. *The sign follows at q = 1.* Suppose quarks are antisymmetric in all labels, place included, and every nucleon is the same state of three quarks apart from its place, spin and isospin. Then an exchange of two whole nucleons is nine exchanges of two quarks, so the sign is −1. This was known (`sq_add_triples_one` and `pair_at_one` in Lean). At other q, strand exclusion in that form leaves no pair of nucleons (`no_pair`).
2. *What exclusion forbids does not follow.* If each nucleon has a place of its own, as on the face-centred network, exclusion puts **no** condition on spin and isospin. Then a fifth nucleon still joins in R, and a proton still holds four neutrons.
3. *The new premise* is that all touching nucleons of a piece are at the same time in an even space state (E3), or that a piece shares one space state (E2). Then a connected piece has at most four nucleons, at most two protons and two neutrons. The fifth nucleon and the third neutron are stopped.
   A weaker form of E3 does not stop growth (section 3).
4. *Under that premise the best values of R₀ and R agree*, at leading order near q = 1: the deuteron 1.5, tritium 1.5 and helium-4 3, in units of ħ_q. Up to four nucleons can all touch, and then the sum over contacts is T(T+1) − ¾A for A nucleons. So for these best values nothing has to be chosen between R₀ and R. But tritium is then no better than a deuteron with a free neutron, and helium-4 no better than two deuterons. And no connected piece has more than four nucleons.

## 3. What exclusion says, by reading

**E1. Places.** Let each nucleon have a place of its own. For every state of spin and isospin there is a state of places, spins and isospins that changes sign under all exchanges and is the given one on these places (`places_allow_everything`). So the table of consequences in section 7 of the previous note stays as it is. The step to the energies is by hand.

**E3. Contact.** Let the state change sign when the spins and isospins of two touching nucleons are exchanged. On a connected piece these exchanges generate all others, so the state changes sign for every pair (`all_pairs_of_contacts`), also for nucleons that do not touch. Then no two nucleons are in the same one of the four states (`no_two_alike`), and with five nucleons there is no state (`no_fifth`).

**E2. One space state** says this for all pairs from the start. So E2 and E3 allow the same states of spin and isospin on a connected piece: 4, 6, 4 and 1 for one to four nucleons. These are the counts of `wigner-spin-isospin-singlet`. E3 does not give E2 itself: the space part is symmetric, but the nucleons can still be on different places. E2 and E1 exclude each other. E3 and E1 do not, for up to four nucleons in a piece.

**How strong E3 is.** It is asked of every contact of a piece at the same time, and it restricts the states. This is stronger than the page `spin-isospin-edge-channel-split`, which speaks of one pair. A weaker form lets touching pairs also be in other states, and lets the contact energy act only on the antisymmetric part. That form does not stop growth. Near q = 1, on the face-centred network, the best gains are then

| deuteron | tritium | one proton, three neutrons | helium-4 | one proton, four neutrons | helium-5 |
|---|---|---|---|---|---|
| 1.5 | 2.25 | 3 | 4.5 | 3.75 | 6 |

## 4. The energies under E2 or E3

With label isospin. Helium-3 is as tritium, and two protons are as two neutrons (electric charge is left out). Three or more nucleons of one kind have no state. For three and four nucleons all pairs have the same mean value of e, because the state is antisymmetric. So each contact gives the same, and the best arrangement is the one where all touch.

| Nucleons | Allowed total isospin | R₀, any q > 1 | R near q = 1, all touching | R near q = 1, other arrangements (E3 only) |
|---|---|---|---|---|
| deuteron, spin 1 | 0 | 2x | 1.5 | – |
| two neutrons, spin 0 | 1 | costs d − 2x | costs 0.5 | – |
| tritium | ½ | 2x | 1.5 | row 1 |
| helium-4 | 0 | 4x | 3 | diagonal square 2.5, square 2, triangle with a tail 2, row or star 1.5 |
| one proton, three neutrons | no state | – | – | – |
| five or more | no state | – | – | – |

Here `x = (d+1)/(d+2)`, `d = [2]`, and values are in units of ħ_q. For three and four nucleons the R₀ column at q other than 1 needs spin in the same direction as isospin, see section 5. In the last column the values are mean values in the allowed states, except for the star: the energy of these contacts alone leads out of those states. With all touching, the values are exact.

*The square.* Without exclusion on contacts, R bound helium-4 by 4 in a square. That state is not antisymmetric on the contacts in spin and isospin, and under E3 the square gives 2.

*Heavier nuclei.* A piece of more than four nucleons does not exist under E2 or E3. Three protons and three neutrons then fall into separate pieces with 4.5 in all, and the pieces must not touch. So there is no lithium, beryllium or carbon as one body. This is a consequence of the strong form of E3, and a serious limit of the premise. It is not a success.

**Other labels, for completeness.** With ordinary spin in place of isospin, two neutrons gain 1.5 and the deuteron costs 0.5. Tritium and helium-4 are unchanged. With one term for each label the energy near q = 1 is exactly −1 for every contact, since on allowed pairs the two exchanges are opposite. That is literally one energy per bond: 1 for the deuteron, and 3 for tritium and 6 for helium-4 when all touch. But two neutrons then also gain 1, so they are bound. I do not choose a label by this.

## 5. For q other than 1

A nucleon is taken as one strand with isospin and spin. Allowed means as before: the crossings keep the states, and each neighbouring pair is antisymmetric as a whole.

| Nucleons | q = 1 | spin crosses like isospin | spin crosses the inverse way |
|---|---|---|---|
| 2 | 6 | 6 | 6 |
| 3 | 4 | 4 | **0** |
| 4 | 1 | 1 | **0** |
| 5 | 0 | 0 | 0 |

Counted at q = 1.05, 1.11 and 1.16. The zeros of the last column hold for every real q > 0 other than 1, by the argument below.

*The zeros depend on the demand that the crossings keep the states.* If one asks only that each neighbouring pair is antisymmetric, the reader counted 6, 4, 1 and 0 for both directions. In the inverse case a crossing then leads out of these states.

So under this definition, at q other than 1, whole nucleons need spin in the same direction as isospin for tritium and helium-4 to exist. But for quarks the earlier note found that with the same direction not even one nucleon is allowed. With the inverse direction one nucleon is allowed for quarks, but no state of two nucleons. So if the crossings must keep the allowed states for quarks and for nucleons, one direction for both is not possible at q other than 1. This is a further reason why exclusion for whole nucleons at q other than 1 is a new premise and not a consequence.

*Why the inverse direction fails for three.* All exchanges on allowed states are equal. Their value tells whether the pairs are antisymmetric in isospin or in spin, so all pairs are antisymmetric in the same label. Two states of a label do not allow this for three.

## 6. What follows and what is new

| Statement | Status |
|---|---|
| Two whole nucleons exchanged give −1, at q = 1 | follows, under the conditions of section 2 |
| Exclusion inside one tetrahedral cell | already a recorded choice (`closes-only-on-zero-weight`) |
| All touching nucleons of a piece are in an even space state at once (E3) | **new premise.** `spin-isospin-edge-channel-split` assumes it for one pair at contact |
| A piece shares one space state (E2) | **new premise.** `twelve-quarks-fill-the-lowest-level` says that it does not show this. For more than four nucleons it disagrees with the pages that fill levels (`level-filling-symmetry-energy`, `pauli-ladder-fermi-spacing`) |
| One nucleon on each place (E1) | a premise of the bond network (`fixed-occupation-no-hopping`) |
| Exclusion for whole nucleons at q other than 1 | **new premise**, with a direction of spin that conflicts with the one for quarks when crossings must keep the states |

E1 and E3 do not exclude each other for up to four nucleons: nucleons on separate places can still be asked to be even on contacts.

*How the paper keeps large pieces.* On the face-centred network touching places carry different ones of the four states, and equal states come again at the next distance (`four-states-on-every-close-packing`). "Different on contacts" does not pass along contacts. "Antisymmetric on contacts" does. So these two readings of exclusion are not the same, and only the second stops at four.

## 7. What is left

With isospin as the label, tritium ties with the deuteron and helium-4 with two deuterons, for R₀ and for R under E2 or E3. An energy that depends on the total isospin only, and is zero at isospin 0, cannot lift this (`2026-12-26-bond-to-energy`). A constant c for each piece would: the gains become 1.5 + c, 1.5 + 2c and 3 + 3c, and c − 0.5 for two neutrons. The paper gives no such constant, and I do not propose one. What would have to come from elsewhere is

- something that binds three and four nucleons beyond pairs of isospin 0, or an energy for each piece that does not vanish at isospin 0;
- a reason why more than four nucleons hold together, so states with more than one space state per piece, which needs the energy of motion.

## 8. Sources and limits

- That helium-4 closes the four states is Wigner's supermultiplet (1937), already cited on the page named above. Nothing here is new as physics.
- Lean: `QOU/Nuclear/WholeNucleonExclusion.lean`, no `sorry`: the statements of section 3, for any number of one-nucleon states. The sign of section 2 is in Lean from before. By hand: the equal mean values in section 4 and the last paragraph of section 5. Numerical: the energies of section 4 and the counts of section 5, scripts in the project folder `nuclear-bond-gain/whole-nucleon-exclusion/`.
- An independent reader asked for ten corrections, among them the weaker form of E3. All are made. I checked the numbers of the weaker form with my own script (`weak.py`). The corrected text was not read again.
- Motion is left out, and so is every energy besides the rotational term.
