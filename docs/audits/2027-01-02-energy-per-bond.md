# Does the paper define an energy per bond?

Date: 2027-01-02. Status: research note. Thread "Find what pays for a nuclear bond". It continues `2027-01-02-action-on-allowed-states.md`. No page text, definition or number changes, and no measured value is used.

## 1. Plan, written before the computation

**Question.** The trace of a braid does not pay for a bond when exclusion holds. Does any energy that the paper already defines do so, without a new choice?

**List.** All energies with a definition or a stated law on main at 5914d4a3cec: the categorical Hamiltonian (both forms), the q-energy (rotational, translational, rest), the crossing energy, the block energies behind the confinement levels, the log of the trace with the ruled bond, the sorting energy, and the sum of Temperley–Lieb generators (the XXZ chain).

**Tests, the same for each.**

- *A. Apart.* The energy of two nucleons with nothing between them is the sum of the two energies.
- *B. Fixed.* Sign, unit, word and label follow from the definition as written.
- *C. Pays.* Some state of two nucleons has less energy than two nucleons apart.

It gives an energy per bond without a new choice if it passes all three. Separately I report, and do not use for choosing: proton–neutron against two neutrons, three and four nucleons, and whether binding stops.

**Known before this plan.** From reading: the audits of 2026-12-24 to 2026-12-27 on the two-nucleon Hamiltonian, which leave its clock momentum, level and range open; the ruled bond e = q − σ; and, worked out in my head while reading, the values of the rotational term for two nucleons of total label 0 and 1. So these are checks and not predictions. Not known: the block energies of two nucleons, and the lowest energies of three to six nucleons on touching places.

**To compute.** The block energies for colour, isospin and spin. The lowest energy of two to six nucleons on places of the face-centred network when the pair part of the rotational term counts only between touching nucleons (at leading order near q = 1). Nothing is chosen by the outcome.

## 2. Answer

**No.** No energy of the paper gives an energy per bond from definitions alone. Those that give a value do so through a word, a unit, a sign or a strength that the page itself records as chosen, ruled or open.

- **Nearest.** The rotational term of the q-energy, `[j][j+1] ħ_q`, is already defined. Read with isospin, it gives a pair of nucleons the energy `ħ_q (k − e)`, where e is the bond and `k = ([2]² − 2)/([2] + 2)`. So the gain and the cost of a bond, which I had put in by hand before, both come out with sign and size.
- **What is missing there** is small and can be named: that its label is the isospin of the nucleons, and that it is counted for nucleons that hold together, and not at any distance (section 7).
- The log of the trace with the bond e = q − σ is the energy per bond in use. Its word and its unit are rulings, not derivations.
- The crossing energy does not say which word is a bond, and the two words in use give opposite signs. It also cannot tell a deuteron from two neutrons.

## 3. The energies

Write `d = [2] = q + 1/q`, `ħ_q = 1 − 1/q`, and take real q > 1. First the seven of the plan.

| Energy | A. Apart | B. Fixed | C. Pays | What stops it |
|---|---|---|---|---|
| Categorical Hamiltonian | no | no | depends | The clock momentum and the level of a nucleus are not given, and the two forms disagree in sign (audit `2026-12-26-two-nucleon-hamiltonian-levels`) |
| q-energy, rest term | no | yes | not for a braid averaged over the states exclusion allows, when crossings may also sit inside a nucleon (previous note) | The trace of two separate pieces is a product, not a sum |
| q-energy, rotational term | no | no | yes, for total label 0 | Section 4 |
| q-energy, translational term | yes for the nucleon word, all values are zero | yes | no | It is a multiple of the square of the signed number of crossings, which is zero for the nucleon word and for every neutral bond |
| Crossing energy | yes | no | for some words | Section 5 |
| Block energies (confinement levels) | no | no | depends on the label | Section 6 |
| Log of the trace with the ruled bond | yes | by ruling only | yes | `ln [2]` for each bond that closes no cycle, times a unit. The word e is a ruling of 2026-12-07 and is not a braid, so the previous note does not apply. The page on the energy scale says the unit is not derived. On two neutrons e is zero, so this log has no value there |

The **sorting energy** and the gap of the confinement program are the distance `[2]` between the two channels of one crossing. A difference does not say which channel is lower. The **sum of Temperley–Lieb generators** is the Hamiltonian of the XXZ chain as an algebra, and the page says that nothing identifies its sites with a physical object.

The review added these. Their rows come from the reader. I read the first and the channel colour tube again.

| Energy | What stops it |
|---|---|
| Binding cost in the colour–fidelity chart, and the energy of a word (`mass-tower-colour-fidelity`, `slot-cost`) | It adds up over pieces and pays for some words. The word, the sign of the cost of a slot (N18) and the unit are not fixed. This is the closest competitor |
| Canonical binding Lagrangian (`skein-binding-lagrangian`) | The paper's own binding energy: a selected unit times the log of traces of bond words, minus an imported Coulomb term. The page says it is not closed |
| n-body term of the log of the trace (`cluster-n-body-term`) | The general form of the log row: word and unit |
| Log of the two channel scalars (`isospin-singlet-binds-more`) | Both channels pay, two neutrons too. Unit and reading are not fixed |
| Deuteron counit (`deuteron-counit-skein-binding`) | One nucleus by a recorded choice, not a rule for bonds |
| Energy Σ(k − g e) (`gain-for-neutral-bonds`) | The same form as premise R below, with k, g and the set of pairs as premises |
| Seniority and isovector pairing | The strength G is not derived, and no distance occurs |
| Inter-nucleon colour tube | A recorded choice, and zero up to seven nucleons |
| Channel colour tube (`inter-nucleon-channel-color-tube`) | A recorded choice with free weights |
| One-cell kinetic binding | A recorded choice, a production formula |
| Word length, quantum free energy, pair energy with a kernel | A norm; no bond in it; charge and kernel not fixed |
| Network energy, Kirchhoff and Tellegen | The constant κ is open, and the reading is conditional |
| Bonds of shared electrons (`covalent-bond-types`) | A crossing energy per bond for molecules, with an open part |

## 4. The rotational term

`[j][j+1]` is the value of the q-Casimir on label j. For one nucleon of label ½ let `x = [½][3/2]`. Then `x = (d+1)/(d+2)` (`one_nucleon`). Two nucleons have total label 0, with value 0, or 1, with value d.

- **Total label 0 pays:** the gain is `2x ħ_q > 0` (`label_zero_pays`).
- **Total label 1 costs:** `d − 2x > 0` (`label_one_costs`).
- **As an energy of a pair** this is `ħ_q (k − e)`, where the bond e is d on label 0 and zero on label 1, and `k = d − 2x = (d² − 2)/(d + 2)` (`pair_cost`). At q = 1 one has `k = ½`, in units where e is 2 on label 0.

**What is not fixed.**

1. *Which label.* The definition speaks of the spin j of SU_q(2) that the projector on the strands determines. The strand of SU_q(2) in the paper is V, and V carries weak isospin. Nuclear isospin is a second copy F, and ordinary spin is not yet a label of a strand. The interpretation page gives one nucleon j = ½ and a link of A nucleons a total J. It calls J spin and does not say whether this is ordinary spin or isospin.
   - With isospin, a proton and a neutron of isospin 0 gain, and two neutrons do not.
   - With ordinary spin it is the other way: two neutrons of spin 0 gain, and the deuteron, of spin 1, costs.
   - With two terms, one for each, a deuteron and two neutrons in their allowed states both change by `4x − d`. This is a gain for [2] < 1 + √5, so for q below about 2.88. At q = 1 it is 1.
2. *Which component.* The definition also says `j = n/2` for n strands, the highest component. Then joining always costs, since n(n+2) grows faster than n (at q = 1, from `highest_label_costs`). The interpretation page does not use this for a nucleon: three strands have ½ there, not 3/2.
3. *Which nucleons.* The term depends on the total label only. Two nucleons far apart with total label 0 have the value 0 and not 2x, so the term is not a sum for separate nucleons. Taken literally, it would bind nucleons at any distance.

## 5. The crossing energy

It is `w cosh λ + d_z sinh λ` with q = e^λ, w the signed number of crossings and d_z a degree of the HOMFLY polynomial. It adds up over separate pieces. It is not the trace of a braid, so the previous note does not exclude it.

- *Words with one sign at each place, nucleons included.* A bond with p positive and m negative crossings changes the energy by `p q − m/q`. So a neutral bond costs (`neutral_letters_cost`), and a bond pays only when m > q² p.
- *The two bond words of the paper are not of this kind.* Joined to the nucleons (σ₀σ₁⁻¹)³(σ₃σ₄⁻¹)³ they have both signs at one place, so the degree decides:

| Six strands | d_z | Change of the energy |
|---|---|---|
| two nucleons | 12 | 0 |
| with (σ₂σ₃⁻¹)³ | 14 | costs q − 1/q |
| with σ₂σ₃⁻¹σ₁σ₂⁻¹ | 10 | **gains** q − 1/q |
| with σ₂σ₃⁻¹σ₁σ₂⁻¹ twice | 14 | costs q − 1/q |
| with a negative clasp σ₂⁻² | 14 | gains 2/q |

- So the sign depends on the word, and the definition does not name one. The word that gains exchanges strands between the nucleons. Among about 14,600 random products of clasps that leave each nucleon as it is when the other is removed, the reader found no neutral one below 12. This is a search, not a proof.
- One more negative clasp on words with one sign at each place gains again (`clasps_have_no_floor`). So there is no lowest energy, unless one says how often a pair may be clasped.
- The energy reads the word only. A deuteron and two neutrons get the same.

## 6. The block energies

A block λ of k strands has the energy `|dim_q λ − 1| / [k]!`. Nucleons are the blocks (111) in colour and (21) in isospin or in spin. Two nucleons are (222) in colour, and (33) or (42) for total label 0 or 1.

| Gain of two nucleons | q = 1 | q = 1.11 |
|---|---|---|
| Colour block | −0.0056 | −0.0053 |
| Isospin or spin block, total label 0 | 0.3278 | 0.3250 |
| Isospin or spin block, total label 1 | 0.3222 | 0.3200 |

So the sign depends on the label whose block is used. With isospin two neutrons gain too, because for these blocks 1/[k]! falls faster than the dimension grows. The energy knows nothing of contact either.

## 7. The smallest premises

I do not choose between these.

**R₀. Pieces.** *The rotational term of the q-energy is taken with the nuclear isospin of the nucleons, for each connected piece, and pieces add up.* The energy of a piece of total isospin T is then `ħ_q [T][T+1]`. Two things are added to the definition: the label, and the sum over pieces. It needs no lattice and no rule for passing, and it holds for every q > 1. It does not say what a connected piece is made of, and it gives one energy for a piece, not one for each contact.

**R. Contacts.** *As R₀, but the part for pairs counts only for nucleons that touch.* Each touching pair then has the energy `ħ_q (k − e)`. This is an energy per bond. It is the form Σ(k − g e) of `gain-for-neutral-bonds`, with k = ½ and g = 1 at q = 1.

**X. Crossings.** *A bond is one negative clasp of neighbouring strands, a pair has at most one, and bonds add up.* Each bond then gains 2/q.

All three assume that the rest term of the q-energy, or whatever else the energy contains, does not change when nucleons join. They give no MeV: the unit is still open.

*Consequences, at leading order near q = 1, binding in units of ħ_q.* For R the places are those of the face-centred network (N48), with one nucleon on each place and no motion. Every arrangement is allowed, and ordinary spin is left out.

| Nucleons | R₀ | R | Arrangement in R |
|---|---|---|---|
| two or more neutrons alone | none | none | |
| deuteron | 1.5 | 1.5 | one contact |
| tritium | 1.5 | 2 | a row, neutron–proton–neutron |
| helium-4 | 3 | 4 | a square |
| one proton, four neutrons | – | 3 | a star |
| helium-5 | 3 | 4.40 | five contacts |
| six nucleons, three protons | 4.5 | 6.26 | seven contacts |

- **R₀** gives tritium the energy of a deuteron and helium-4 that of two deuterons. A third or a fifth nucleon gains nothing.
- **R** binds helium-4 more than two deuterons. But a fifth nucleon joins it, and one proton holds four neutrons. Here k < g, which is outside the window g < k < 2g in which each strand has one bond.
- **X** binds two neutrons as well as a deuteron.

So none of them gives the pattern of light nuclei, and none is offered for its pattern.

**A limit on R.** For q other than 1, an earlier step proved that no rule for all pairs can keep the spin symmetry, be self-adjoint, be the usual bond on neighbours and ignore the nucleons in between. So R holds at leading order near q = 1, or for nucleons in a row. Elsewhere it also needs a rule for passing.

## 8. Whole-nucleon exclusion

It was to come after this question, and it is still open. R₀, R and X are not traces of braids, so they do not depend on it.

## 9. Sources and limits

- The form `k − e` at q = 1 is the product of the two isospins, up to a factor. This is the isospin part of the exchange force that Heisenberg introduced in 1932 (from memory, not looked up). Nothing here is new as physics.
- Lean: `QOU/Nuclear/EnergyPerBond.lean`, no `sorry`. It has the identities for x and k, the two signs for label 0 and 1, and the crossing count for words with one sign at each place. It does not cover the two bond words of the paper. By hand or numerical: `[1][2] = d`, `4x − d`, the degree of the polynomial, and everything about nuclei.
- Scripts in the project folder `nuclear-bond-gain/energy-per-bond/`: `run.py` (blocks, arrangements) and `degree.py` (degree in section 5). The reader got the same numbers with other code, and the same graphs with an exact test: 1, 2, 6, 15 and 58 for two to six nucleons. The run takes connected arrangements. Separate pieces are better only for neutrons alone and for one proton with five neutrons.
- An independent reader found one wrong row, the missing energies of the second table, and premise R₀. All thirteen corrections are made. The corrected text was not read again.
- The list of energies is not claimed to be complete.
