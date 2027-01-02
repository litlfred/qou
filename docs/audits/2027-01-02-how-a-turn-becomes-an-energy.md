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

1. **The clock alone does not fix the function.** The time difference and the Reeb step give both |t − 1| and |1 − 1/t|, and these order the deuteron and two neutrons in opposite ways.
2. **The paper's own rule for an energy does fix it, if it may be used for turns.** N18 says: the energy is a logarithm of a weight, and it adds over independent parts. Used for turns, it leaves the exponent with its sign, up to one unit. |t − 1| and |1 − 1/t| are then excluded, also as sizes.
3. **That energy separates the two strongly,** by +4 and −4 units. But one nucleon, tritium and helium-4 then all have energy zero. So the stop at helium-4 is lost, and one of the two pairs lies below the vacuum.
4. **Both together need two units.** If isospin and spin are read apart, each with its own additive energy above the vacuum, helium-4 is kept. Then the ratio of spin to isospin is free. Two neutrons are unbound only when it is at most one third.
5. **Against all of this stands the mass of the paper,** which does not see a turn: an unknot has mass 1 with either framing. Read from the mass, a bare turn has no energy.

So the distance is not derived. What is derived is the alternative: one function for all turns, or helium-4, but not both.

## 3. Energies that add

**Setting.** Separate pieces each make their own turn. Their joint turn is T_X ⊗ T_Y, with the product of the two numbers as its value. It is not T of the pair, which also contains the meeting M. That the energy of several separate pieces is a function f of this joint turn is a premise. With it, "energies add" means f(xy) = f(x) + f(y).

**Three steps are assumed here,** and only the second is in the paper for other quantities.

1. The energy depends on the pieces only through their joint turn. Without this every f adds, because one may simply sum f over the pieces.
2. Energies of independent parts add. This is N18, stated for the cost of a slot and for pieces of a link, and `prop:binding-functional-is-the-log` for trace ratios.
3. It may be used for turns. No page says so. `prop:full-twist-two-row-isospin` gives the same number q^(2T(T+1)) and says that it does not claim a nuclear energy.

**They fix f up to a unit.** All turns here are powers of q^(1/2), and q is not a root of unity. An f that adds is then determined by its value on q^(1/2) (Lean `zpow_mul`): f is the exponent times a unit. The unit may depend on q. A direct way to see the ratio of the two labels: eight separate pieces of label ½ have isospin turn q¹², and so have three separate pieces of label one. So 3 f(q⁴) = 8 f(q^(3/2)) (`label_one`).

`thm:trace-energy-rule` has the same result for the trace: no polynomial of it adds, and with q as a variable the additive rule is q∂_q of the value divided by the value. For a power qⁿ that is n.

**What fails to add as a function of the joint turn:**

| candidate | defect for turns x and y |
|---|---|
| t − 1, the time difference | (x − 1)(y − 1) (Lean `difference_defect`) |
| 1 − 1/t | −(1 − 1/x)(1 − 1/y) (Lean `backward_defect`) |
| (t − 1)² | not zero |
| the size of the exponent | not zero when x and y turn in opposite directions |
| [j][j + 1] | not zero for q ≠ 1: [1][2] is not 8/3 of [½][3/2] |

## 4. What follows for nuclei

**One function for all turns.** Isospin turns by q^x and spin by q^(−y) (N77). Then f(q^(−y)) = −f(q^y). So it makes no difference whether the labels are read together or apart: a piece has the energy (x − y) times the unit.

- The deuteron and two neutrons have inverse turns and opposite energies (Lean `inverse_pair`). If neither is below the vacuum, both are zero, and then f is zero on every turn (Lean `inverse_zero`, and q not a root of unity). So "one function", "adds" and "the vacuum is lowest" cannot all hold, unless a turn costs nothing.
- One nucleon, tritium and helium-4 have energy zero. Four nucleons are best as two deuterons, or as two pairs of the other kind.
- *The sign.* The rule on the page is B = −α ln t with α > 0, and N18 has a positive scale too. If t is the turn of the joined piece divided by those of its parts, this gives the deuteron +4α ln q and two neutrons −4α ln q, for q > 1 and the clock in which isospin turns by a positive power. So with its sign the rule binds the deuteron and not two neutrons. It does not bind tritium or helium-4. I report this and do not use it to choose.

**One function for each label.** Isospin has its own additive energy with unit u, spin has its own with unit v, and both are at least zero. This gives up "one function for all turns". Within one label all turns go the same way, so the vacuum can be lowest. The gains are 3u − v, 3v − u, 3u + 3v and 6u + 6v for the deuteron, two neutrons, tritium and helium-4 (Lean `gains`).

- Growth stops at helium-4, as in the closing note.
- The split is 4(u − v). Equal units give the tie, but that they are equal is a further choice.
- Two neutrons are unbound, or exactly at zero, for 3v ≤ u (Lean `neutrons_iff`). Nothing in the rule compares u and v.

## 5. Without N18 for turns

**The clock.** |t − 1| is the size of the eigenvalue of the time difference d_T = T − id. |1 − 1/t| is the same for the inverse clock. Both are zero at the vacuum and positive elsewhere. For t > 1 with inverse s, the first puts t further away than s, and the second puts s further away (Lean `forward_favours`, `backward_favours`). The pages on T, d_T and the Reeb step name no energy, so they do not decide between the two.

**The Hamiltonian.** Its page defines energy, and says that every energy in the paper is a projection of it. I have not shown that it gives |t − 1| or |1 − 1/t|. It is quadratic in the Reeb term, and its clock momentum is not fixed by the axioms (`2026-12-29-nucleus-clock-momentum-criterion.md`). The reading on two nucleons in `2026-12-26-two-nucleon-hamiltonian-levels.md` sees isospin only, and the order of isospin 0 and 1 there depends on that momentum. So the Hamiltonian does not decide as it stands.

**The mass.** In `def:mass-identity` the mass is taken relative to the vacuum loop, and by `def:neutrino-knot` the unknot has mass 1 with framing +1 and −1. So the energy read from it is zero for a bare turn. An energy of the turn therefore needs the framing that the mass leaves out. `2026-12-19-additive-energy-from-framed-trace.md` and the proof of mass–energy equivalence name the logarithm of the framed trace as an open candidate. This is the strongest argument in the paper against any energy of a turn.

**Crossings.** `def:crossing-energy` is an energy that sees direction, +q for a positive and −1/q for a negative crossing. It is a function of a braid word and not of the turn of a label, so it does not choose f.

**Rest energy.** The rest term of `def:q-energy` is a trace and does not add. The paper says so itself (`rem:q-energy-terms-and-limits`), and keeps it apart from the binding cost of N18.

## 6. What each reading gives

q = 1.11, one space state, exclusion at q = 1. Each row in its own unit. The energy of separate pieces is the sum over the pieces.

| reading | a function of the joint turn that adds | deuteron | two neutrons | tritium | helium-4 |
|---|---|---|---|---|---|
| exponent with sign | yes | 4 | −4 | 0 | 0 |
| exponent, a unit for each label, u = v | within each label | 2 | 2 | 6 | 12 |
| the same, v = 0 (isospin only) | within the label | 3 | −1 | 3 | 6 |
| the same, u = 0 (spin only) | within the label | −1 | 3 | 3 | 6 |
| forward difference | no | 0.288 | 0.111 | 0.629 | 1.257 |
| backward difference | no | 0.111 | 0.288 | 0.629 | 1.257 |
| square of the forward difference | no | −0.017 | −0.169 | 0.099 | 0.199 |
| rotational term, both labels | no | 0.098 | 0.098 | 0.298 | 0.595 |
| rotational term, spin only | no | −0.051 | 0.149 | 0.149 | 0.298 |
| rotational term, isospin only | no | 0.149 | −0.051 | 0.149 | 0.298 |

- In `def:q-energy` the rotational term is the angular momentum of one particle. Read literally for a nucleus, that is spin only. It binds two neutrons and not the deuteron.
- In the first row helium-4 gains nothing and two deuterons gain 8. In the rows with one label only, helium-4 gains no more than two of the better pair. In all rows a fifth nucleon adds nothing to the best set of four.

## 7. What is left to decide

1. May N18 be used for turns, that is steps 1 and 3 of section 3? If not, f is open.
2. If yes: one function for all turns, or one for each label. The first separates the deuteron from two neutrons and loses helium-4. The second keeps helium-4 and leaves one ratio free.
3. Whether a turn has an energy at all, since the mass does not see it.
4. The unit, for each q.
5. Closing in every label, one space state, exclusion at q = 1, N71 and N77, as in the notes before.

None of this is chosen here.

**What would close the gap.** A derivation of v/u, the cost of a spin turn against that of an isospin turn. Or a term besides the turn that holds tritium and helium-4 together when the turn alone gives zero.

## 8. Lean and scripts

`QOU/Nuclear/TurnEnergyAdds.lean`, over a commutative group of turns and a commutative ring of energies. By hand: the premises of section 3, the table of labels, the last two defects, and the readings of the paper's pages. Script `turn_energy.py` in the project folder `nuclear-bond-gain/vacuum`, floating point; the rows with one label only are by hand from section 4.

Reviewed once by an independent reader. Sixteen points were corrected, one of them a wrong conclusion, and the corrected text was not read again.
