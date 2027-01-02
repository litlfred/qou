# What 1/alpha consists of in this model, and what the full twisted Dirac operator gives

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text.
Owner, 2027-01-02, relayed by the swarm manager: *"what is FSC with full twisted dirac?"*

## 1. Rules, fixed before the pages are read for this

- **S1.** 1/alpha is written as a bare part, a part from matter and a dependence on length. Each piece is marked *derived*, *premise* or *missing*.
- **S2.** For the full operator D = q⁻¹N + (1 − q⁻¹)P I ask which constant stands in front of the product of two charges Q_A Q_B. Each factor must have a named source. A factor that comes from D may come from its vertical part (weight h = 1 − q⁻¹), its horizontal part (weight q⁻¹), or both.
- **S3, double counting.** The exponent c of a full turn and the vertex weight h may be multiplied only if they describe two different steps. Test: give the charge line the connection whose holonomy *is* the full turn. If D with this connection already contains c, then h·c is a product within one description, and a further factor c would count it twice.
- **S4.** A factor that depends only on how one normalises the field or the generator of the charge is a choice, and is listed as such.
- **S5.** No number is set against a measured value before the note is committed. Afterwards there is one comparison, with all premises named. If the constant is not fixed, there is no comparison.

Known beforehand: the manager wrote that a number exists for one guess and did not say which. Another session works on the exchange; I do not read its result before this note is committed.

## 2. Answer in short

**To "what is FSC with full twisted dirac?"** The full twisted Dirac operator gives *how* a charge couples, and not *how strongly*.

- It adds the charge times the potential to the energy, with the same weight h for both. So for a **given** potential h drops out. Together with the weight q⁻¹ it is the speed of light of the book, c = 1/(q − 1).
- With the full operator, **alpha = (q − 1) · v**. Here v is the potential of one unit of charge at one unit of distance. v is not fixed by D. This needs two readings that the book does not state: P is the energy, and N is the momentum, measured in the same unit of length as r.
- Whether h returns through the **source** of the potential depends on the missing photon term k. If k does not contain h, then v = h/k and alpha = q h²/k. If k is proportional to h², h drops out.
- The product of h with the strength c of a full turn is no double counting. Whether it is a coupling depends on how v is obtained from a turn, and the book has no rule for that.

**To the sum.** 1/alpha = bare part + part from matter. The bare part is free or needs two premises. The part from matter is a rule with premises. The length at which the bare part is to be read is missing. So no number is set against a measurement.

## 3. The full twisted Dirac operator

**What is proved in the book.** D = q⁻¹N + hP with h = 1 − q⁻¹. A twist by a one-form a changes P by ι(a), and so D by h·ι(a), if N is kept (`prop:module-connection-twist`, item 4).

**One charged body.** Let the body carry Q_A lines. One-forms add when lines are put together, so the twist is Q_A·a (by hand, from item 2 of the same page). Then

D = q⁻¹N + h (P + Q_A ι(a)).

- P is the energy term, the part along the clock. Q_A ι(a) is the potential energy. They have **one common weight h**. This is the usual coupling of a charge.
- A state without rest mass obeys P + Q_A ι(a) = −(q⁻¹/h) N = −N/(q − 1). So the weights of D enter only as the ratio 1/(q − 1). The book calls exactly this number the speed of light c_q.
- If the field also has a part along N, D changes by q⁻¹ n(a) + h ι(a). The two weights add up to 1. So a field with equal parts in both directions couples with weight 1 and not with h.

**Two charged bodies.** Let body B make the potential ι(a) = Q_B v/r. Then the strength without units is the potential divided by the speed:

alpha = v / c_q = (q − 1) v.

*Check with the energy operator hP.* Its potential is hv. Its unit is ħ_q c_q = q⁻¹. The ratio is hv/q⁻¹ = (q − 1)v, the same. So it does not matter which of the two one calls the energy.

**Which constant multiplies Q_A Q_B?** It depends on what one holds fixed, and v is open in each row.

| Convention | Constant | Status |
|---|---|---|
| The potential v is given, D is read as it stands | h v in D, and alpha = (q − 1) v | derived from D, up to v |
| The field is made by the same vertex, with the coefficient k of the photon's own term | h²/k in D, and alpha = (q − 1) h/k = q h²/k | k is missing in the book's action; h drops out only if k is proportional to h² |
| Equal parts along N and P | 1 in place of h | a choice of the field |

## 4. May c and h be multiplied? (rule S3)

- The full turn of A around B is q^(2c Q_A Q_B). As a holonomy this is the sum of the connection along the loop: 2c ln q · Q_A Q_B. It is a property of the connection a alone.
- D contains this connection with the weight h. So h and c do not describe the same step: c belongs to a, and h is the weight with which D reads a. The product h·c then occurs **once** inside D. That is no double counting.
- **But it is not yet a coupling.** In the response to a given potential the energy P has the same weight h, and h drops out of the ratio. A second h can come from the source, and that depends on k (section 3).
- **A second gap.** A full turn is a loop around B. It gives a phase. A potential at rest is the part along the clock. The turn fixes the first kind and says nothing about v, unless there is a rule that connects the two.

## 5. The bare part

With a rule of the form alpha = c ln q / ν one would have 1/alpha = ν/(c ln q). What it needs:

| Piece | Status |
|---|---|
| c as a function of the strength κ of the line, c = 2κ/(2 + κ) | derived (#22857, `strength_adds`, by hand from it) |
| κ | free; c = 3/4 in the Standard Model under the premise that all charged strands cross with one scale ("bound to the charge line") |
| A full turn is the exchange of a photon | premise |
| ln q, q − 1 or q − q⁻¹ for one turn | open; they agree only to first order |
| ν | missing |

ν depends on how one counts a turn: 1, 2, π, 2π and 4π all occur in known theories for different definitions. At the book's q, c ln q is 0.078. So 1/alpha = 12.8 ν, and the values of ν just named spread it from 13 to 161. **A number obtained in this way says nothing until ν is derived.** This replaces the manager's rough estimate of 40, which is the case ν = π.

**The behaviour for q → 1.** Every strength that comes from a turn goes to 0 there, because the crossing becomes a plain exchange and a full turn becomes trivial. So 1/alpha from a turn grows without bound. In the book's formula 1/alpha tends to 90. So the book's formula does not come from a turn, for any fixed ν and any fixed c > 0. (If ν or c were free as a function of q, it could be chosen to match, and that would be a fit.) The part from matter fails in the same way (`2027-01-02-a-coupling-induced-by-matter.md`).

## 6. The part from matter, and the length

- **Form.** On the lattice of N64 the response of a light charged strand grows with the logarithm of the length, with the usual factor (2/(3π)) times the sum of Q² over Dirac fermions. This is textbook, and `2026-12-29-charged-strand-response.md` compares it with the lattice. So 1/alpha(l) = bare + b ln(l/l₀) holds *as a premise of N64*, between the lattice spacing and the Compton length of each charged particle. Above its Compton length a particle adds nothing more.
- **The q-sums of the earlier notes do not run.** In s(q) the turns are cut off at about 1/ln q, which is 10 at the book's q. So this sum contains at most the logarithm of 10, and no free length.
- **Which length belongs to the bare part?** *Missing.*
  - A turn is an operator of the category. It has no length. The page on lengths (`spacetime-length-distance-layers`) says that the number of steps in a circuit is "a pure number, not a duration".
  - Lengths enter only through the calibration with the electron mass, and through the separate Newton–Planck chart.
  - The lattice spacing a of N64 is the natural l₀, because the bare part is a statement about the lattice action. Its value is not fixed in the book ("the cutoff in MeV is the energy-scale datum of the units survey").

## 7. Summary

| Piece of 1/alpha | Status |
|---|---|
| How a charge couples (energy plus charge times potential) | **derived** from the full twisted Dirac operator |
| alpha = (q − 1) v | **derived** from D under two readings: P is the energy, N is the momentum in the unit of length of r; the potential of one charge is written as v/r |
| v, or the coefficient of the photon's own term | **missing** |
| Shape 1/r | not from D; it needs a field equation in three dimensions |
| c = 2κ/(2 + κ) | **derived** |
| κ | **premise** (one scale) |
| From a turn to a strength, with ν | **missing** |
| Part from matter | **premises** C1 to C9, or N64 |
| Growth with the logarithm of the length | **premise** N64 |
| Length of the bare part | **missing** |
| q[9][10] | **selected**; neither a turn nor matter alone gives it |

By rule S5 there is no comparison with a measured value: two of the constants, v (or ν) and l₀, are not fixed. Two missing constants can reach any value.

**The one thing to look for** is a rule for v: the potential that one unit of charge makes in the book. That is the same gap as the missing photon term in the action, seen from the other side.

## 8. Checks

- Sections 3 to 5 are short algebra, by hand, from the cited pages. c_q = 1/(q − 1) and ħ_q = 1 − q⁻¹ are the book's own constants.
- In section 3 two readings are mine. P is the energy; the pages call it the Reeb term, along the clock. N is the momentum in the unit of length of r; the book does not fix the unit of N.
- Lean for the remark on matter: `QOU/Electromagnetism/MatterTermNotIntegerFormula.lean`. No new Lean for the rest.
- Written without reading the parallel derivation of the exchange in another session.
