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
4. **Both together need two units.** If isospin and spin each have their own additive energy above the vacuum, or if one function with its own slope in each direction is applied to each label and the results are summed (section 8), helium-4 is kept. Then the ratio of spin to isospin is free. Two neutrons are unbound only when it is at most one third.
5. **I found nothing that derives that ratio** (section 8). The mirror between the two labels relates the ratio at q to the ratio at 1/q, and leaves its value free at every q ≠ 1. At q = 1 the ratio is undefined. Its limit there is one only if it is continuous and positive.
6. **The paper's own ordering of the two isospin channels does not decide it** (section 9). It is an order of isospin alone. If spin is weighted by the same rule, the two pairs tie at every q.
7. **Against all of this stands the mass of the paper,** which does not see a turn: an unknot has mass 1 with either framing. Read from the mass, a bare turn has no energy.

So the distance is not derived. What is derived is the alternative: one function that adds over all turns, or helium-4, but not both.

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

**One function that adds over all turns.** Isospin turns by q^x and spin by q^(−y) (N77). Then f(q^(−y)) = −f(q^y). So it makes no difference whether the labels are read together or apart: a piece has the energy (x − y) times the unit.

- The deuteron and two neutrons have inverse turns and opposite energies (Lean `inverse_pair`). If neither is below the vacuum, both are zero, and then f is zero on every turn (Lean `inverse_zero`, and q not a root of unity). So "one function", "adds" and "the vacuum is lowest" cannot all hold, unless a turn costs nothing.
- One nucleon, tritium and helium-4 have energy zero. Four nucleons are best as two deuterons, or as two pairs of the other kind.
- *The sign.* The rule on the page is B = −α ln t with α > 0, and N18 has a positive scale too. If t is the turn of the joined piece divided by those of its parts, this gives the deuteron +4α ln q and two neutrons −4α ln q, for q > 1 and the clock in which isospin turns by a positive power. So with its sign the rule binds the deuteron and not two neutrons. It does not bind tritium or helium-4. I report this and do not use it to choose.

**One function for each label.** Isospin has its own additive energy with unit u, spin has its own with unit v, and both are at least zero. This gives up "one function that adds over all turns". Within one label all turns go the same way, so the vacuum can be lowest. The gains are 3u − v, 3v − u, 3u + 3v and 6u + 6v for the deuteron, two neutrons, tritium and helium-4 (Lean `gains`).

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
2. If yes: one function that adds over all turns, or one for each label, which may be one function that adds only within a direction (section 8). The first separates the deuteron from two neutrons and loses helium-4. The second keeps helium-4 and leaves one ratio free.
3. Whether a turn has an energy at all, since the mass does not see it.
4. The unit, for each q.
5. Closing in every label, one space state, exclusion at q = 1, N71 and N77, as in the notes before.

None of this is chosen here.

**What would close the gap.** A derivation of v/u, the cost of a spin turn against that of an isospin turn (section 8). Or a term besides the turn that holds tritium and helium-4 together when the turn alone gives zero.

## 8. Can the ratio of spin to isospin be derived?

Here u and v are the units of isospin and spin, as in the second part of section 4, and ρ = v/u.

**The mirror between the labels.** By N77 isospin crosses by c and spin by the inverse of c, at the same q. Putting 1/q for q turns c into its inverse, under two conditions: the two states of the doublet are exchanged as well, and the scale of c goes to its inverse. The scale fixed by a cup and a cap, r² = 1/q, does this. *Premises:* the energy is one of the two labels alone, with colour left out. One recipe makes it from both crossings, it does not see which state of the doublet is up, and q enters in no other way than through a common factor κ. Then

> E(T, S; q) = κ(q) E(S, T; 1/q).

**What follows.**

1. *If the recipe does not change under q → 1/q,* then κ = 1 for an energy that is not negative and not zero, and the deuteron and two neutrons tie at every q (Lean `swap_tie`).
2. *For the units,* the ratios satisfy ρ(q) ρ(1/q) = 1 where the units are invertible (`unit_ratio`). This is a relation between two different values of q. It does not fix ρ at one q.
3. *Every positive ratio occurs.* Let a turn t cost a · ln t for t > 1 and b · |ln t| for t < 1, with a, b > 0. *Further premise:* it is applied to the isospin turn and to the spin turn separately, and the two are summed. This is the case of section 4 with a function for each label, now made from one function. It is never below the vacuum and adds over turns of the same direction. It obeys the mirror with κ = 1, because at 1/q the two labels exchange their directions. For q > 1 the gains are 3a − b for the deuteron and 3b − a for two neutrons, in units of ln q (`twoSlope_deuteron`, `twoSlope_neutrons`, which count half steps and so give twice this). Here a and b are free.

Applied to the joint turn of both labels instead, the same function gives zero for one nucleon, tritium and helium-4, and holds nothing.

**Near q = 1.** An energy that is a function of the turn is zero at q = 1 for both labels, so ρ has no value there. If ρ is continuous and positive through q = 1, the mirror makes its limit one. The two-slope function escapes this, because its ratio jumps from a/b to b/a. |t − 1| does not escape: it costs the same to leading order in both directions, and it is linear to that order, so it binds two neutrons near q = 1.

**What else in the paper treats the labels differently?** I searched the nuclear pages, the quark pages, the mass pages and the time calculus.

| | what it does | does it give the ratio? |
|---|---|---|
| direction of the clock | exchanges a and b | no |
| order of the isospin channels, `prop:isospin-singlet-binds-more` | isospin zero has the smaller weight | no, see section 9 |
| channel split, `prop:spin-isospin-edge-channel-split` | separate strengths for (S, T) = (1, 0) and (0, 1) | this is the place where a difference enters, but the strengths come from the two edge weights, which are inputs |
| rotational term of `def:q-energy` | sees spin only | no: section 6 |
| charge | the product of the total charges is zero for both pairs | no. The quarks carry charge and moments, so a magnetic energy could tell the pairs apart. I found no such pair energy in the paper |
| weak isospin, the map ι of N71 | ties isospin to left-handed quarks | I found no energy for it |
| colour | F is coherent with colour, F′ is its mirror | it splits the action of the two pairs when quarks are exchanged, in a trace without exclusion. That is not a ratio of units |

So I found nothing that derives v/u.

## 9. The paper's own ordering of the isospin channels

The paper has an answer of its own to "deuteron against two neutrons". The weights of isospin zero and one are μ₋ and μ₊, with sum one and μ₋ < μ₊ for every q > 0, and the remark `rem:isospin-singlet-binds-more-two-nucleon-reading` reads the binding as B = −α log μ. This is a logarithm of a weight, so it has the form of N18, and it uses no turn. Can it replace the turn?

**What the weights are.** μ₋ is one over the square of the loop value q + 1/q (Lean `singlet_share`). So μ₋ = 1/[2]² and μ₊ = [3]/[2]². They are the shares of isospin zero and one in the quantum trace of two doublets. At q = 1 they are 1/4 and 3/4, the shares of the states.

**With spin there is a tie.** *Premise:* spin is weighted by the same rule, and the weight of (T, S) is the product of the two. The paper gives no weight for spin. The inverse crossing has the same eigenspaces and the same quantum dimensions, so spin has the same shares. The deuteron, with T = 0 and S = 1, has the weight μ₋ μ₊, and two neutrons, with T = 1 and S = 0, have μ₊ μ₋. They are equal at every q. The order of the two pairs appears only when spin is left out.

**Larger pieces at q = 1, with exclusion and one space state.** The share of the allowed states:

| piece | allowed states | all states | −log of the share |
|---|---|---|---|
| deuteron labels | 3 | 16 | 1.67 |
| two-neutron labels (all of T = 1, S = 0) | 3 | 16 | 1.67 |
| three nucleons | 4 | 64 | 2.77 |
| four nucleons | 1 | 256 | 5.55 |
| five nucleons | none | 1024 | no state |

Read as a gain, this holds tritium and helium-4, and no fifth nucleon is allowed. It needs no unit other than α. But it has four defects.

1. The deuteron and two neutrons tie.
2. For two nucleons the share belongs to the labels and not to being joined: two nucleons far apart with T = 0 and S = 1 have the same share. From three nucleons on, joining changes the share only because exclusion removes states.
3. It counts states. One fixed state of A nucleons has the share 1/4^A, whatever the state is. This is A times the value of one nucleon in a fixed state, so the gain is zero when single states are compared.
4. It rewards every loss of states. At share zero the formula gives +∞ and not "unbound". So the stop at helium-4 comes from exclusion, which is put in separately, and not from the formula.

So this reading gives no gain from joining when single states are compared. The proposition is not affected: it states an order of two weights, and that order holds. What is affected is the remark. It says that the isospin label picks out the deuteron, and that is lost if spin is weighted by the same rule.

## 10. Lean and scripts

`QOU/Nuclear/TurnEnergyAdds.lean`, over a commutative group of turns and a commutative ring of energies. By hand: the premises of section 3, the table of labels, the last two defects, the readings of the paper's pages, the mirror identity, the mirror of the two-slope function and the remark near q = 1 in section 8, and the shares and the state counts of section 9. Script `turn_energy.py` in the project folder `nuclear-bond-gain/vacuum`, floating point; the rows with one label only are by hand from section 4.

Sections 1 to 7 were reviewed once by an independent reader. Sixteen points were corrected, one of them a wrong conclusion, and the corrected text was not read again. Sections 8 and 9 were added later. A first version of section 8 had a wrong conclusion, which a reader found by a counterexample. The rewritten sections were read by another reader, fourteen points were corrected, and the result was not read again.
