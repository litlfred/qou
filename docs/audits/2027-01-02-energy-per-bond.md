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

**No.** None of the energies the paper defines gives an energy per bond without a new choice.

- The only one that works as an energy per bond today is the log of the trace with the bond e = q − σ. Its word and its unit are rulings, not derivations, and it gives no value for two neutrons.
- The nearest one that is already defined is the **rotational term of the q-energy**, `[j][j+1] ħ_q`. Read with isospin, it gives a pair of nucleons the energy `ħ_q (k − e)`, with `k = ([2]² − 2)/([2] + 2)`. So the gain and the cost of a bond, which I had put in by hand before, both come out with sign and size. Two things are missing: that the label is isospin, and that only touching nucleons count.
- The crossing energy needs only one statement, which word is a bond. But then it cannot tell a deuteron from two neutrons.

## 3. The seven energies

Write `d = [2] = q + 1/q`, `ħ_q = 1 − 1/q`, and take real q > 1.

| Energy | A. Apart | B. Fixed | C. Pays | What stops it |
|---|---|---|---|---|
| Categorical Hamiltonian | no | no | depends | The clock momentum and the level of a nucleus are not given, and the two forms disagree in sign (audit `2026-12-26-two-nucleon-hamiltonian-levels`) |
| q-energy, rest term | no | yes | no | It is the trace of a braid. With exclusion this does not pay (previous note). The trace of two separate pieces is a product, not a sum |
| q-energy, rotational term | no | no | yes, for total label 0 | Section 4 |
| q-energy, translational term | no | yes | no | It is a multiple of the square of the signed number of crossings, which is zero for the nucleon word and for every neutral bond |
| Crossing energy | yes | no | only with more negative than positive crossings | Section 5 |
| Block energies (confinement levels) | no | no | depends on the label | Section 6 |
| Log of the trace with the ruled bond | yes | by ruling only | yes | It gives `ln [2]` for each bond that closes no cycle, times a unit. The word is a ruling of 2026-12-07. The unit is ruled, and the page on the energy scale says it is not derived. The bond e is zero on two neutrons, so the log has no value there |

The **sorting energy** is the distance between the two channels of one crossing, `[2]`. It is a difference and does not say which channel is lower. The **sum of Temperley–Lieb generators** is the Hamiltonian of the XXZ chain as an algebra. The page says that nothing identifies the sites of the chain with a physical object. So neither is an energy of a nucleus as written.

## 4. The rotational term

`[j][j+1]` is the value of the q-Casimir on label j. For one nucleon of label ½ let `x = [½][3/2]`. Then `x = (d+1)/(d+2)` (`one_nucleon`). Two nucleons have total label 0, with value 0, or 1, with value d.

- **Total label 0 pays:** the gain is `2x ħ_q > 0` (`label_zero_pays`).
- **Total label 1 costs:** `d − 2x > 0` (`label_one_costs`).
- **As an energy of a pair** this is `ħ_q (k − e)`, where the bond e is d on label 0 and zero on label 1, and `k = d − 2x = (d² − 2)/(d + 2)` (`pair_cost`). At q = 1 one has `k = ½` in units where e is 2.

**What is not fixed.**

1. *Which label.* The definition speaks of the spin j of SU_q(2) that the projector on the strands determines. The strand of SU_q(2) in the paper is V, and V carries weak isospin. Nuclear isospin is a second copy F, and ordinary spin is not yet a label of a strand.
   - With isospin, a proton and a neutron of isospin 0 bind, and two neutrons do not.
   - With ordinary spin it is the other way: two neutrons of spin 0 gain, and the deuteron, of spin 1, costs.
   - With the sum of both, a deuteron and two neutrons gain the same, `4x − d`, in their allowed states. That is 1 at q = 1.
2. *Which component.* The definition also says `j = n/2` for n strands, the highest component. Then joining always costs, since n(n+2) grows faster than n (`highest_label_costs`, at q = 1).
3. *Which nucleons.* The term depends on the total label only. Two nucleons far apart with total label 0 have the value 0 and not 2x, so the term is not a sum for separate nucleons (`total_label_is_not_additive`). Taken literally, it would bind nucleons at any distance. It also gives four nucleons of isospin 0 exactly two deuterons (audit `2026-12-26-bond-to-energy`).

## 5. The crossing energy

On the words the paper uses, it is q for each positive crossing and −1/q for each negative one. It adds up over separate pieces. It is not the trace of a braid, so the previous note does not exclude it.

- A bond with as many positive as negative crossings costs, when its letters have at each place one sign (`neutral_letters_cost`). Each of the two bond words in the paper, `(σ₂σ₃⁻¹)³` and `σ₂σ₃⁻¹σ₁σ₂⁻¹`, has as many of one as of the other.
- A negative clasp gains 2/q. But one more clasp gains again (`clasps_have_no_floor`). So there is no lowest energy, unless one says how often a pair may be clasped.
- The energy reads the word only. A deuteron and two neutrons get the same.

For words with both signs at one place the definition uses a degree of a polynomial instead of the count. I did not test whether such a word can lower the energy of two nucleons.

## 6. The block energies

A block λ of k strands has the energy `|dim_q λ − 1| / [k]!`. Nucleons are the blocks (111) in colour and (21) in isospin or in spin. Two nucleons are (222) in colour, and (33) or (42) for total label 0 or 1.

| Gain of two nucleons | q = 1 | q = 1.11 |
|---|---|---|
| Colour block | −0.0056 | −0.0053 |
| Isospin or spin block, total label 0 | 0.3278 | 0.3250 |
| Isospin or spin block, total label 1 | 0.3222 | 0.3200 |

So the sign depends on the label whose block is used. With isospin everything gains, two neutrons too, because of the factor 1/[k]!: the more strands, the smaller the energy. The energy knows nothing of contact either.

## 7. The smallest premise

There are two candidates, and I do not choose between them.

**R. One premise with two parts, for the rotational term.** *The rotational term of the q-energy is taken with the nuclear isospin of the nucleons, and its part for pairs counts only for nucleons that touch.* Then each touching pair has the energy `ħ_q (k − e)`. Sign, gain and cost follow, and no number is free in this chart. The step to MeV stays open.

**X. One premise for the crossing energy.** *A bond is one negative clasp, and a pair has at most one.* Then each bond gains 2/q.

*What R gives*, at leading order near q = 1, where the energy is `ħ_q (½ − e)` for each touching pair. Places are those of the face-centred network, each arrangement is allowed, motion and ordinary spin are left out. Binding in units of ħ_q:

| Nucleons | Lowest arrangement | Binding |
|---|---|---|
| two neutrons, or any number of them | – | none |
| deuteron | one contact | 1.5 |
| tritium | a row, neutron–proton–neutron | 2 |
| helium-4 | a square | 4 |
| one proton, four neutrons | a star | 3 |
| helium-5 | five contacts | 4.40 |
| six nucleons, three protons | seven contacts | 6.26 |

Helium-4 is bound more than two deuterons. But a fifth nucleon joins it, and one proton holds four neutrons. So R does not give the pattern of light nuclei, and it is not offered for that reason.

*What X gives.* All pairs gain alike, so two neutrons bind as well as a deuteron.

**A limit on R.** For q other than 1, an earlier step proved that no rule for all pairs can keep the spin symmetry, be self-adjoint, be the usual bond on neighbours and ignore the nucleons in between. So R in this form holds at leading order near q = 1, or for nucleons in a row. Elsewhere it also needs a rule for passing.

## 8. Whole-nucleon exclusion

It was to come after this question. It is still open. R and X are not traces of braids, so they do not depend on it.

## 9. Sources and limits

- The form `k − e` at q = 1 is the product of the two isospins, the exchange force of Heisenberg (1932) up to a constant. Nothing here is new as physics. The lowest state on a square and on a row is that of the Heisenberg antiferromagnet.
- Lean: `QOU/Nuclear/EnergyPerBond.lean`, no `sorry`. It has the algebra of sections 4 and 5. By hand: that the values are those of the q-Casimir, the comparison of labels, and the table in section 3.
- The table in section 7 is numerical: all arrangements of two to six touching places, script `nuclear-bond-gain/energy-per-bond/run.py` in the project folder. Equal graphs were sorted out by a fingerprint that could merge two different ones.
- The list in section 3 comes from a search of definitions and laws by name and by word. An energy under an unusual name could be missing.
