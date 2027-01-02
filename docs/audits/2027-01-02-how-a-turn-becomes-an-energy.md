# How does a turn become an energy?

**Thread:** Find what pays for a nuclear bond. **Date:** 2027-01-02. **Before this:** `2027-01-02-what-tells-two-neutrons-from-the-deuteron.md` ("the split note"). Notes and Lean only: no page, number or named choice changes.

## 1. Plan and criterion (written before the work)

**Question.** A joined piece has a turn t, a power of q. Which function f(t) is its energy above the vacuum? The split note used several, and they disagree on which of the deuteron and two neutrons is favoured. Does the paper fix f, or is it free?

**What counts as fixed.** f follows, up to the unit, from statements already in the paper: the clock, the time difference and the Reeb step, the categorical Hamiltonian and action, the trace, and the rule that turns a trace ratio into an energy. Each statement that is used is named.

**What counts as free.** Two functions that satisfy all of these statements and order the two pairs differently.

**Not used to decide:** which nuclei bind under a given f. This was known for several f before this note, so the choice is made by the statements above only. Everything that comes out is reported, also if it removes the split.

**Candidates in the paper.**

- *Forward difference* t − 1: the time difference `d_T = T − id`, and the Reeb derivation.
- *Backward difference* 1 − 1/t: the form of ħ_q = 1 − q⁻¹.
- *Square* (t − 1)²: the Hamiltonian is quadratic in the Reeb term.
- *Rotational term* [j][j + 1]ħ_q of `def:q-energy`.
- *Logarithm,* that is the exponent: `prop:binding-functional-is-the-log`, because energies of independent pieces add and trace ratios multiply.

**Questions.** (1) Which of these are energies that add over independent pieces? (2) Does adding fix f? (3) Is such an energy never below the vacuum? (4) What does each candidate give for two to five nucleons?

## 2. Results in short

1. **The function is not free if energies of independent pieces add.** The paper states this rule for trace ratios. Applied to turns it leaves only the exponent, up to one unit. So neither |t − 1| nor |1 − 1/t| is such an energy, and the split of the split note is lost.
2. **Without that rule it is free.** The clock, the time difference and the Hamiltonian contain both t − 1 and 1 − 1/t, and these two order the deuteron and two neutrons in opposite ways.
3. **An energy of the whole turn that adds cannot stay above the vacuum.** If it is never negative, it is zero.
4. **With isospin and spin read apart, one ratio is left.** Each label has its exponent and its own weight. Equal weights give the tie. Two neutrons are unbound only when spin counts at most a third of isospin. The paper does not fix this ratio.
5. So the open question is no longer which distance. It is **why spin should weigh less than isospin.**

## 3. Energies that add

**What the paper says.** `prop:binding-functional-is-the-log`: trace ratios of independent pieces multiply, "energy, on the other hand, is extensive", so the map from one to the other sends products to sums. The page says this of trace ratios. That it holds for turns too is the step taken here. The reason is the same: two pieces that do not meet have M = 1, so by `prop:categorical-time-calculus`, item 3, the turn of both together is the product of their turns.

**It fixes the function.** Let f be the energy as a function of the turn, with f(xy) = f(x) + f(y) for independent pieces.

- Label ½ has the turn q^(3/2), label one has q⁴. Eight separate pieces of label ½ have the turn q¹², and so have three separate pieces of label one. Hence 3 f(q⁴) = 8 f(q^(3/2)) (Lean `label_one`). These are the exponents 3/2 and 4, up to the unit.
- No logarithm, limit or continuity is used. It needs only that one function is applied to every turn.

**Which candidates add?**

| candidate | adds over independent pieces? |
|---|---|
| exponent with its sign | yes |
| size of the exponent, each label apart | yes, within one label |
| t − 1, the time difference and the Reeb derivation | no: the defect is (x − 1)(y − 1), exactly (Lean `difference_defect`) |
| 1 − 1/t, the form of ħ_q | no: the defect is −(1 − 1/x)(1 − 1/y) (Lean `backward_defect`) |
| (t − 1)², the form in the Hamiltonian | no |
| [j][j + 1]ħ_q, the rotational term | no for q ≠ 1: [1][2] is not 8/3 of [½][3/2]. It is at q = 1 |

The defect of t − 1 is the twist in the paper's twisted Leibniz rule for the Reeb derivation. `prop:reeb-derivation-weights` shows the link between the two: for a step u = 1 + ε with ε infinitesimal, the standard part of (uⁿ − 1)/ε is n. So the derivative of the clock is the exponent, and the difference is its finite form.

## 4. Two ways to use it

**The whole turn.** A piece has the turn q^(x − y), with x for isospin and y for spin (N77). Then f is a multiple of x − y.

- The deuteron and two neutrons have inverse turns. So their energies are opposite (Lean `inverse_pair`): one of them is below the vacuum, or both are zero.
- More generally an energy that adds and is never below the vacuum is zero (Lean `never_below`). So "energy of the whole turn", "energies add" and "the vacuum is lowest" cannot all hold, unless nothing has an energy.
- One nucleon, tritium and helium-4 have turn 1 and energy zero. If the deuteron is the lower one, five nucleons are best as two deuterons and one nucleon. The sign of the unit is not fixed.

**Each label apart.** The isospin turn has an energy of its own, and so has the spin turn. Each adds and can stay above the vacuum, because within one label all turns go the same way. With u for the weight of isospin and v for that of spin the gains are 3u − v, 3v − u, 3u + 3v and 6u + 6v for the deuteron, two neutrons, tritium and helium-4 (Lean `gains`). This is the general column of the closing note. Helium-4 is where growth stops.

- Two neutrons are unbound exactly for 3v ≤ u (Lean `neutrons_iff`).
- If one function gives both, with the size of the exponent, then u = v and the two tie.
- Nothing in the rule compares the unit of isospin with that of spin.

## 5. If energies need not add

Then the paper leaves f free. To show this it is enough to give two functions that use only the clock and order the pairs differently:

- |t − 1| is the size of the eigenvalue of the time difference d_T = T − id.
- |1 − 1/t| is the same for the inverse clock, d = id − T⁻¹. The same backward form defines ħ_q = 1 − q⁻¹.

Both are zero at the vacuum and positive elsewhere. For t > 1 with inverse s, the first puts t further away than s, and the second puts s further away (Lean `forward_favours`, `backward_favours`). Every statement about T, d_T and the Reeb step is about maps and mentions no energy, so it holds whichever function is called the energy.

**The Hamiltonian does not decide either.** `def:categorical-hamiltonian` gives an energy at a clock momentum Π, and its page evaluates it at 2a₂ by convention. `2026-12-29-nucleus-clock-momentum-criterion.md` shows that the axioms do not fix Π. The reading of its operators on two nucleons in `2026-12-26-two-nucleon-hamiltonian-levels.md` sees isospin only, and the order of isospin 0 and 1 depends on Π.

**The trace.** One turn of a closed strand multiplies its trace by t. So the trace gives the number t and not a function of it. Its rule for an energy is the logarithm of section 3.

**A tension in the paper.** The rest term of `def:q-energy` is itself a trace. Traces of independent pieces multiply, so this term does not add, while the logarithm page says that energies do. Both are on main. I only note it.

## 6. What each reading gives

q = 1.11, one space state, exclusion at q = 1, each row in its own unit:

| reading | adds | deuteron | two neutrons | tritium | helium-4 |
|---|---|---|---|---|---|
| exponent, whole turn, sign for the deuteron | yes | 4 | −4 | 0 | 0 |
| exponent, labels apart, equal weights | yes | 2 | 2 | 6 | 12 |
| exponent, isospin only | yes | 3 | −1 | 3 | 6 |
| exponent, spin only | yes | −1 | 3 | 3 | 6 |
| forward difference | no | 0.288 | 0.111 | 0.629 | 1.257 |
| backward difference | no | 0.111 | 0.288 | 0.629 | 1.257 |
| square of the forward difference | no | −0.017 | −0.169 | 0.099 | 0.199 |
| rotational term, both labels | no | 0.098 | 0.098 | 0.298 | 0.595 |
| rotational term, spin only | no | −0.051 | 0.149 | 0.149 | 0.298 |
| rotational term, isospin only | no | 0.149 | −0.051 | 0.149 | 0.298 |

- In `def:q-energy` the rotational term is the angular momentum of one particle. Read literally for a nucleus, that is spin only. It binds two neutrons and not the deuteron.
- A fifth nucleon adds nothing to helium-4 in any row but the first. In the rows with one label only, helium-4 gains no more than two of the better pair.

## 7. What is left

1. The rule "energies of independent pieces add" for turns. The paper has it for trace ratios. If it is accepted, the function is the exponent.
2. Labels read apart, or the whole turn.
3. The ratio of spin to isospin, one number, if they are read apart. Or the sign, if the whole turn is read.
4. The unit, one number.
5. Closing in every label, one space state, exclusion at q = 1, N71 and N77, as in the notes before.

None of this is chosen here. I recommend to take the rule of point 1, because the paper already argues for it, and it removes the split that I had found before.

## 8. Lean and scripts

`QOU/Nuclear/TurnEnergyAdds.lean`, over a commutative group of turns and a commutative ring of energies. By hand: that pieces that do not meet multiply their turns, the table of labels, and the argument of section 5 that the paper's statements mention no energy. Script `turn_energy.py` in the project folder `nuclear-bond-gain/vacuum`, floating point.
