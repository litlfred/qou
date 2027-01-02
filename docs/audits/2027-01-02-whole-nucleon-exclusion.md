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

**Exclusion stops the growth, but only with a new premise, and then it also removes the extra binding of helium-4.**

1. *The sign follows from the paper, near q = 1.* If quarks are antisymmetric, an exchange of two whole nucleons is an exchange of three quarks with three others. That is nine exchanges of two quarks, so the sign is −1.
2. *What exclusion forbids does not follow.* If each nucleon has a place of its own, as on the face-centred network, exclusion puts **no** condition on spin and isospin. Then a fifth nucleon still joins in R, and a proton still holds four neutrons.
3. *The new premise* is that touching nucleons are in an even space state (E3), or that a piece shares one space state (E2). Then a connected piece has at most four nucleons, at most two protons and two neutrons. The fifth nucleon and the third neutron are stopped.
4. *Under that premise R₀ and R agree.* Both give the deuteron 1.5, tritium 1.5 and helium-4 3, in units of ħ_q near q = 1. So nothing has to be chosen between them. But tritium is then no better than a deuteron with a free neutron, and helium-4 no better than two deuterons. And no nucleus with more than four nucleons holds together.

## 3. What exclusion says, by reading

**E1. Places.** Let each nucleon have a place of its own. For every state of spin and isospin there is a state of places, spins and isospins that changes sign under all exchanges and is the given one on these places (`places_allow_everything`). So every table of the previous note stays as it is.

**E3. Contact.** Let the state change sign when the spins and isospins of two touching nucleons are exchanged. On a connected piece these exchanges generate all others, so the state changes sign for every pair (`all_pairs_of_contacts`), also for nucleons that do not touch. Then no two nucleons are in the same one of the four states (`no_two_alike`), and with five nucleons there is no state (`no_fifth`).

**E2. One space state** says this for all pairs from the start. So E2 and E3 allow the same states of spin and isospin on a connected piece: 4, 6, 4 and 1 for one to four nucleons. These are the counts of `wigner-spin-isospin-singlet`.

## 4. The energies under E2 or E3

With label isospin. For three and four nucleons all pairs have the same mean value of e, because the state is antisymmetric. So each contact gives the same, and the best arrangement is the one where all touch.

| Nucleons | Allowed total isospin | R₀, any q > 1 | R near q = 1, all touching | R near q = 1, other arrangements |
|---|---|---|---|---|
| deuteron, spin 1 | 0 | 2x | 1.5 | – |
| two neutrons, spin 0 | 1 | costs d − 2x | costs 0.5 | – |
| tritium | ½ | 2x | 1.5 | row 1 |
| helium-4 | 0 | 4x | 3 | square 2, row or star 1.5 |
| one proton, three neutrons | no state | – | – | – |
| five or more | no state | – | – | – |

Here `x = (d+1)/(d+2)`, `d = [2]`, and values are in units of ħ_q. The R₀ column needs the allowed states at q other than 1, see section 5.

*The square.* Without exclusion on contacts, R bound helium-4 by 4 in a square. That state is not antisymmetric on the contacts in spin and isospin, and under E3 the square gives 2.

*Heavier nuclei.* A piece of more than four nucleons does not exist under E2 or E3. Six nucleons then fall into separate pieces with 4.5 in all, at any distance. So there is no lithium, beryllium or carbon as one body. This is a serious limit of the premise and not a success.

**Other labels, for completeness.** With ordinary spin in place of isospin, two neutrons gain 1.5 and the deuteron costs 0.5. Tritium and helium-4 are unchanged. With one term for each label the energy near q = 1 is exactly −1 for every contact, since on allowed pairs the two exchanges are opposite. That is literally one energy per bond: 1 for the deuteron, 3 for tritium, 6 for helium-4. But two neutrons then also have 1. I do not choose a label by this.

## 5. For q other than 1

A nucleon is taken as one strand with isospin and spin. Allowed means as before: the crossings keep the states, and each neighbouring pair is antisymmetric as a whole.

| Nucleons | q = 1 | spin crosses like isospin | spin crosses the inverse way |
|---|---|---|---|
| 2 | 6 | 6 | 6 |
| 3 | 4 | 4 | **0** |
| 4 | 1 | 1 | **0** |
| 5 | 0 | 0 | 0 |

Counted at q = 1.05, 1.11 and 1.16. So at q other than 1, whole nucleons need spin in the same direction as isospin for tritium and helium-4 to exist. But for quarks the earlier note found the opposite: with the same direction not even one nucleon is allowed. So one direction for both is not possible at q other than 1. This is a further reason why exclusion for whole nucleons at q other than 1 is a new premise and not a consequence.

*Why the inverse direction fails for three.* All exchanges on allowed states are equal. Their value tells whether the pairs are antisymmetric in isospin or in spin, so all pairs are antisymmetric in the same label. Two states of a label do not allow this for three.

## 6. What follows and what is new

| Statement | Status |
|---|---|
| Two whole nucleons exchanged give −1, near q = 1 | follows, if quarks are antisymmetric and a nucleon is a fixed state of three quarks |
| Touching nucleons are in an even space state (E3) | **new premise.** The page `spin-isospin-edge-channel-split` states it as an assumption |
| A piece shares one space state (E2) | **new premise.** The page `twelve-quarks-fill-the-lowest-level` says that it does not show this |
| One nucleon on each place (E1) | the reading of the face-centred network |
| Exclusion for whole nucleons at q other than 1 | **new premise**, with a direction of spin that conflicts with the one for quarks |

E1 and E3 do not exclude each other: nucleons on separate places can still be asked to be even on contacts.

## 7. What is left

With isospin as the label, tritium ties with the deuteron and helium-4 with two deuterons, for R₀ and for R under E2 or E3. An energy that depends on the total isospin only cannot lift this: it was noted before (`2026-12-26-bond-to-energy`). What would have to come from elsewhere is

- something that binds three and four nucleons beyond pairs of isospin 0;
- a reason why more than four nucleons hold together, so states with more than one space state per piece, which needs the energy of motion.

## 8. Sources and limits

- That helium-4 closes the four states is Wigner's supermultiplet (1937), already cited on the page named above. Nothing here is new as physics.
- Lean: `QOU/Nuclear/WholeNucleonExclusion.lean`, no `sorry`: the statements of section 3, for any number of one-nucleon states. By hand: the sign of section 2, the equal mean values in section 4 and the last paragraph of section 5. Numerical: the energies of section 4 and the counts of section 5, scripts in the project folder `nuclear-bond-gain/whole-nucleon-exclusion/`.
- Motion is left out, and so is every energy besides the rotational term.
