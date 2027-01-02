# How long does one meeting of two charges at a distance r take?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Owner, 2027-01-02, relayed by the swarm manager: *"keep pushing on FSC with full twisted dirac. resolve time"* and *"keep workign... where alha"*.
Follows `2027-01-02-two-dirac-operators-and-the-charge.md`, where alpha = 2 f c ln q and f = r/(c_q · duration) is missing.

## 1. Rules, fixed before the derivation

Two charges Q_A, Q_B at rest at a distance r. t is the duration asked for. The energy is the exponent of the meeting, 2c ln q · Q_A Q_B, divided by t (premises 1 and 2 of the note before this).

- **H1, exclusion.** A candidate is excluded if it contradicts one of the conditions H2, or if alpha cancels out of it. It is said exactly what is excluded and what is not.
- **H2, conditions.** (a) t is proportional to r, with no other length. (b) t is the same for both bodies. (c) Energies add when charges are put together. (d) The result agrees with T_(X⊗Y) = M (T_X ⊗ T_Y). (e) alpha goes to 0 for q → 1. (f) Like charges repel. For each condition it is said whether the book gives it or whether it is a premise.
- **H3, what is left.** All functions t that meet H2 are determined, in both directions: each condition is used, and each remaining t is shown to meet all of them.
- **H4, further principles.** Four are tried, in this order: a self-dual charge lattice, the thermal step, the cone condition, the Haar state. For each: what it gives, what it would need, where it fails. A principle counts only if it gives t with no further choice.
- **H5.** No value of f is preferred. Nothing is compared with a measured value.

## 2. Answer in short

**The duration is free, and this is why.**

- The conditions leave exactly **one positive number f for each q**, the same for all charges and all distances: t = r/(f c_q). Every such number meets all conditions.
- None of the four principles of the book fixes it. The cone gives a bound, and a value only with an added premise. The Haar state does not see it. One gives an energy without a distance (thermal step). One belongs to another case (self-dual lattice).
- The classical orbit of a bound pair is not the meeting. In it alpha cancels out.
- **A correction to the note before this one.** What is missing is the duration of one *meeting*, not of one whole *turn of the pair*. If the whole turn is given a duration proportional to r, the energies no longer add, and two opposite charges would not act on each other at all.
- So "how long does a meeting take" and "what is the coefficient of the photon's own term" are **the same open question**. Time does not give an extra handle on alpha.

## 3. The classical orbit is not the meeting

Take a circular orbit in the potential α/r, in units ħ = c = 1. The balance of forces is m v² r = α (with m γ in place of m it also holds for a fast light body around a heavy one). Then

(potential) × (period) = 2π · (angular momentum) = 2πn.

**Alpha is gone** (Lean, `orbit_action`). For an ellipse the same holds for the mean potential over one period, by the virial theorem, with n the principal number (by hand, slow bodies).

| Reading | Result |
|---|---|
| One orbit is one meeting | **Excluded.** The meeting has the fixed exponent 2c ln q, and the orbit has 2πn, which changes with n |
| One orbit is a fixed number of meetings | **Excluded** for the same reason |
| One orbit is πn/(c ln q · \|Q_A Q_B\|) meetings | Possible, and says nothing: it holds for every alpha |

Two more reasons against the orbit:
- Its period at a given radius grows like r^(3/2), not like r. So it fails condition (a).
- 2πn is a phase in real time. The exponent of the meeting is real.

**Not excluded:** anything about bodies at rest. Two like charges have no bound orbit, and they still meet.

## 4. The conditions

| Condition | From the book? | What it does |
|---|---|---|
| (a) t proportional to r | **Yes, if no mass enters.** With ħ and c fixed only one unit is left (`no-free-scale`, item 1), so t c/r is a pure number. That masses do not enter is a premise | t = r/(f c_q) |
| (b) Same for both bodies | Follows from (c) | nothing new |
| (c) Energies add | The **exponents** add, because one meets a product by meeting its parts in turn. That the **energies** add is a premise (superposition) | f is the same for all charges that are not zero, if q ≠ 1 and c ≠ 0 (Lean, `energy_bilinear`, `one_duration`, `same_duration`). It does not depend on other labels either: for two kinds of body A, A′ of the same charge, put A′ together with the antibody of A. This is neutral, its exponent and so its energy is 0, and the energies add |
| (d) T_(X⊗Y) = M (T_X ⊗ T_Y) | Yes | fixes *what* is timed, see below |
| (e) alpha → 0 for q → 1 | A property, not an axiom | f ln q → 0. Every bounded f has this |
| (f) Like charges repel | A choice: the direction of time is separate data (`def:categorical-time`) | one sign |

**Condition (d) in detail.** One turn of the pair is three things at once: each body turns once, and they meet once. The charge part of the exponents is c ln q times (Q_A + Q_B)² = Q_A² + Q_B² + 2 Q_A Q_B.
- Give the whole turn the duration t(r), and let the energy be the **whole** exponent divided by t(r). Then the own turns also cost an energy that depends on r. The energies do not add (Lean, `whole_turn_defect`). For opposite charges the sum Q_A + Q_B is 0, and there is no energy at all. So this reading is **excluded**. One could subtract what each body has alone over the same t(r), and then the energies add again. But a body alone knows no r, so there is nothing to subtract over t(r).
- So only the meeting M has the duration t(r). The own turns belong to the bodies alone, and their durations do not depend on r. Then the equation above is one between operators and not one between durations. It puts **no condition on f**. So the turn of a pair has no single duration: its three parts are timed differently.

## 5. What is left

**Exactly one number.**
- *Not more:* by (a) and (c), t = r/(f c_q) with one f for all charges.
- *Not less:* for every invertible duration there are energies that add and fit (Lean, `every_duration_allowed`). Every bounded positive f(q) meets (e), and a choice of direction meets (f).

So alpha = 2 f c ln q can be **any positive number** at a given q. The conditions say nothing about its size.

**It is the photon's own term again.** Let the photon's own term have the coefficient K at long wavelength, that is (K/4) F_ij F_ij, with the usual static field. (A coefficient in front of the faces of a lattice is in general another number.) Then the energy is Q_A Q_B/(4πK r), so alpha = 1/(4πK) and

K = 1/(8π f c ln q).

One number for the other (by hand). The earlier note on the form of the Coulomb term found the same: the shape follows, and one constant stays free (`2026-12-26-form-of-the-coulomb-term.md`).

## 6. Four principles

**1. A self-dual charge lattice. Fails.**
- At real q > 1 and a line that is not trivial, no charge meets every other charge trivially except the zero charge. So nothing in the group of charges selects a strength. Conditions of this kind act at roots of unity (`2027-01-02-two-charged-bodies-and-gears-that-line-up.md`, rule J).
- The classical form, with magnetic charges of the same strength as the electric ones, fixes alpha itself and not a duration. It needs magnetic charges and a symmetry between the two kinds. The pages on meeting and turn have neither.

**2. The thermal step σ_q = φ_(q^(−2)). Gives an energy, but no distance.**
- It closes the circle of imaginary time after the period 2 ln q, in the unit of the Reeb weight. Let one meeting take one such period. Then ln q cancels, and the energy is **c Q_A Q_B**, a pure number (Lean, `thermal_period`).
- There is no r in it. So it fails (a). In the book the period does not depend on a distance. Space enters next to this circle only in a conjecture (`conj:os-reflection-positivity-from-reeb`), and there the period is a constant too.
- It would need a page that says: *the period at a distance r is proportional to r*. Physics has such a law near a horizon, where the period is 2πr/c. Two charges at rest are not a horizon, and the book does not say that they are.
- **It would fail even then** if the period at the distance r were 2 ln q · r/c_q. Then f = 1/(2 ln q) and alpha = c for every q. This does not go to 0 for q → 1, so condition (e) fails.

**3. The cone condition τ_q² P = q. Fixes the speed, not the duration.**
- The cone is homogeneous: if (ω, u) lies on it, so does every multiple (Lean, `cone_scale`). It fixes the ratio, that is c_q, which is already used.
- If a meeting needs a signal, the cone gives a **bound**: t ≥ r/c_q for one way, so f ≤ 1, or f ≤ 1/2 for there and back. So the cone does not fail here, it stops one premise short. With the added premise "a meeting takes the light time of r" it gives f = 1. This premise is not in the book. That a meeting needs a signal is one as well, and the ruling that the model has no virtual photons speaks against it.

**4. The Haar state. Fixes a volume, not a duration.**
- h(1) = 1 fixes the unit of volume. Its only motion in time is the thermal step, so this is principle 2 again.
- It could fix the field of a charge on a sphere, once the coefficient of the photon's own term is known. That coefficient is what is missing.

## 7. Two warnings from the pages

- `prop:phase-or-force`, items 3, 4 and 6: an object meets another by a phase exactly when its **force is zero**, and a line has no carrier. So the charge line L exerts no force in the sense of that page. Reading its meeting as an energy is therefore an addition to the book and not a consequence. (Pointed out in the clock note of #22803.)
- `strand-forces-scope`: "The definitions give no size of a coupling." The result here agrees.

## 8. Verdict

| Statement | Status |
|---|---|
| The orbit is the meeting | **refuted** |
| The whole turn of a pair takes a time proportional to r | **refuted**, if energies add |
| t = r/(f c_q) with one f for all charges | **derived** from two premises: no mass enters, energies add |
| The value of f | **free**: every positive number is allowed |
| Self-dual lattice, thermal step, cone, Haar state | none fixes f |
| alpha from the meeting time | **not derived**. One number is missing, the same as the photon's own term |

**What would settle it.** One of two statements:
- one that gives the duration of a meeting at the distance r as a number times r/c_q, or
- one that gives the coefficient K of the photon's own term.

Either fixes the other. Among the statements tested here none does. They are either without a distance (turn, meeting, thermal step, Haar state) or without a number for the duration (cone, units). The book has a place for K: the terms of the hypercharge field and of the weak field are rows 1 and 2 of its Standard-Model table, as conditional entries, and the photon is a mixture of the two. Their strengths are inputs there. K does not follow from the clock and these four principles.

By rule H5 there is no comparison with a measured value.

## 9. Checks

- Lean: `QOU/Electromagnetism/DurationOfMeeting.lean`, eight exact steps, no `sorry`. The premises are not in Lean.
- By hand: the ellipse, K in terms of f, the list of principles.
- "None fixes f" is shown for these four principles. It is not a proof that no page of the book can fix it.
- The rules were committed at b11222d1a5, before sections 2 to 9. After that I read the two notes of #22803 on the clock and on the exchange.
