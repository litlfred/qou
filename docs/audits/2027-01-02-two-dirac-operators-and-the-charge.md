# The two Dirac operators of the book: which one carries the charge?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Owner, 2027-01-02, relayed by the swarm manager: *"keep pushing on FSC with full twisted dirac. resolve time"*.
Follows `2027-01-02-what-one-over-alpha-consists-of.md`.

**Correction, added later.** Where this note speaks of the duration of one *turn of the pair*, it must be the duration of one *meeting*. The whole turn also contains the own turns of both bodies. If it had a duration proportional to r, the energies would not add. See `2027-01-02-how-long-a-meeting-takes.md`, section 4.

## 1. Rules, fixed before the derivation

The book has the categorical operator D = q⁻¹N + (1 − q⁻¹)P, and the Dirac clock generator 𝒟 with T = q^((𝒟² − 1)/2).

- **D1.** A charge Q is put into each operator in the way its page allows: by a one-form into D, and by a label or a line into 𝒟.
- **D2.** For a pair I compute the term with the product Q_A Q_B in T of the pair, exactly, from the axiom T_(X⊗Y) = M (T_X ⊗ T_Y). Terms with Q_A² or Q_B² alone are the bodies' own and do not count.
- **D3.** The two operators describe the same coupling only if one constant, the same for all charges, turns one answer into the other. It is tested to first order in q − 1, and then exactly.
- **D4.** Time: each answer states which of the three times of the book it uses.
- **D5.** Nothing is compared with a measured value.

## 2. Answer in short

- **The clock generator 𝒟 carries the product of two charges.** It stands in the meeting time of the pair, exactly, with the coefficient 2c. No photon and no potential is needed.
- **The categorical operator D carries one charge at a time.** It turns a potential into an energy. It does not say where the potential comes from.
- **They can be put together, with one missing number f:** how often two bodies at a distance r meet, counted in units of the time light needs for the distance r. Under the six premises of section 5,

alpha = 2 f c ln q.

- So "resolve time" has a precise meaning here. The book gives one rate: the pair meets exactly once in each turn of the pair. It does not say **how long one turn of a pair at distance r takes**. A strength needs this.

## 3. The clock generator: the product of the charges

**For particles with a label** the book has it: the meeting time has the exponent K_(X+Y) − K_X − K_Y, which is 𝒜_X 𝒜_Y + 𝒜_Y 𝒜_X (`prop:super-time-meeting`).

**For a charge line** two things differ.
- A line has no raising and lowering operators. With e = f = 0 the relation [e, f] = h forces h = 0. So in the sense of `def:super-time` a line is only the trivial particle, with K = 0, and its charge does not appear in 𝒟.
- It can be added with a second symbol. It has to enter as 𝒟_m = 𝒟Γ + mG, where Γ and G commute with 𝒟, have the square 1 and anticommute with each other. (If mG commuted with the first part, there would be a cross term.) Then 𝒟_m² − 1 = K + m², and T = q^((𝒟_m² − 1)/2) gives the line the factor q^(m²/2). This is the twist u^(m²) of the axioms with u = q^(1/2); another strength of the line needs a scale on m. The same extension is `ChargedDiracClock` in #22803. It is not on the pages.

**The product term, exactly.** For two lines the twist of the pair over the two twists is u^(2mn) (Lean, `line_meeting`). The same exponent comes from the two symbols (`charge_symbol_meeting`). After the vacuum has chosen its direction the part along the electric charge is q^(2c Q_A Q_B), with c = 2κ/(2 + κ) (#22857). n meetings give q^(2nc Q_A Q_B).

*Time used:* the Reeb clock for one turn, and a whole number of meetings. No length and no duration occurs.

## 4. The categorical operator: one charge in a potential

- The twist adds h Q_A ι(a). On a state without rest mass the two weights enter only as q − 1 = 1/c_q (Lean, `massless_twisted`).
- **The product Q_A Q_B appears only if ι(a) is already proportional to Q_B.** That is put in and does not come out.
- **May one put this D into the clock, T = q^((D² − 1)/2)?** No page does. If one tried, the square would be D² + Q_A h (DV + VD) + Q_A² h² V² with V = ι(a) (`twisted_square`).
  - The term with the product depends on D itself, so on the state, and not on the charges alone. In 𝒟 it is a constant.
  - The last term has Q_A² Q_B², which is not a product of two charges to first order. 𝒟 has no such term.
  - So this substitution fails test D3.

*Time used:* P is the derivative along the Reeb clock, so a rate and not a count.

## 5. How the two fit together

Let the bodies meet f · c_q/r times per unit of the Reeb clock, with f a pure number. c_q/r is the number of times light covers the distance r.

1. Each meeting contributes the exponent 2c ln q · Q_A Q_B. Energy is exponent per time. So the energy is f · c_q/r · 2c ln q · Q_A Q_B.
2. This is a potential of the form Q_A Q_B v/r with v = f c_q · 2c ln q.
3. In D this gives alpha = (q − 1) v = 2 f c ln q (Lean, `strength_from_rate`).

**This is no independent check.** D has no product Q_A Q_B of its own (section 4). Here the energy of the meetings is put into D as its potential. So the two operators agree by construction, and D only supplies the speed c_q. Test D3 is not decided by it.

**What this gives.**
- **The shape 1/r**, if f does not depend on r.
- **The same constant for all charges**, because it was put in this way.
- **The speed c_q drops out.**
- **The sign.** Equal charges give a positive exponent. It is a repulsion if time runs in the direction in which T⁻¹ acts. The book keeps the direction of time as separate data (`def:categorical-time`), so this is a choice.
- **The constant ν of the note before this** is ν = 1/(2f). So ν is no longer a loose convention. It is the rate of meetings.

| Picture for a meeting | f | ν |
|---|---|---|
| light goes there and back once | 1/2 | 1 |
| light goes once around the circle of radius r | 1/(2π) | π |
| a rate spread over the sphere, f = 1/(8π) | 1/(8π) | 4π |

These rows are examples. The book chooses none of them. I make no choice, and none may be made by looking at the result.

**Premises of this section:**
1. Energy is exponent per Reeb time.
2. The clock of the meetings is read as **imaginary** time. The factor q^(2c Q_A Q_B) is a positive real number and not a phase, while P in D is a rate along the Reeb clock itself. No page turns a meeting time into an energy (found also in #22803, clock note, T4).
3. N is the momentum in the unit of length of r, so that c_q is the speed.
4. Two bodies at rest meet at all.
5. They meet at a rate f c_q/r.
6. Each meeting is a full turn.

**What the book says about the rate.** The axiom T_(X⊗Y) = M (T_X ⊗ T_Y) says that a pair meets exactly once in each turn of the pair. There is no r in it. So f = r / (c_q · duration of one turn of the pair), and the missing piece is this duration.

## 6. Behaviour for q → 1

| Quantity | Order in q − 1 |
|---|---|
| Exponent of a meeting, 2c ln q | first |
| alpha = 2 f c ln q, with fixed f and c | first |
| Shift of D in a given potential, h v | first |
| The same if the field is made by the same vertex, h²/k with fixed k | second |
| α in the book's formula | tends to 1/90 |

- If the potential comes from meetings, the two agree for q → 1 by construction; that is no independent check. They do not agree if the potential comes from a photon term with a fixed coefficient k. To agree there, k would have to vanish like (q − 1)/(2fc).
- Neither gives q[9][10]. For that f would have to grow like 1/(q − 1).

## 7. Verdict

| Statement | Status |
|---|---|
| Product of two charges in the meeting time, coefficient 2c | **derived** |
| c = 3/4 in the Standard Model | **premise** (one scale) |
| D turns a potential into an energy, with the speed 1/(q − 1) | **derived** |
| The charge of a line as a second symbol of 𝒟 | **extension**, not on the pages; agrees with the axioms |
| Both operators describe the same coupling (test D3) | **not decided**: D alone has no product of charges |
| One meeting in each turn of the pair | **derived** (axiom of the twist) |
| alpha = 2 f c ln q | **derived from the six premises of section 5** |
| f, that is the duration of one turn of a pair at distance r | **missing** |

By rule D5 and because f is missing there is no comparison with a measured value.

**The question that is left is one question, and it is about time:** *how long does one turn of a pair at a distance r take, in units of r/c_q?*

## 8. Checks

- Lean: `QOU/Electromagnetism/TwoDiracOperators.lean`, exact steps only. The premises of section 5 are not in Lean.
- By hand: that a line is only the trivial particle of `def:super-time`, the square of 𝒟_m, and the orders in section 6.
- I did not read the work item from 18:00Z on, nor the parallel derivation of the exchange. I knew the example ν = π from an earlier message of the manager; it is one row of the table and is not preferred.
