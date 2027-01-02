# Two draft texts on alpha, side by side

Date: 2027-01-02. Status: **draft text only**. No page is changed. Work item `qou-vwl3`. Asked for by the swarm manager, for a decision of the owner. No number is used.

## First, a finding that changes the choice

**The photon's own term is already assumed in the book.** Named choice N64 says that the gauge actions "emerge at quadratic order" on the lattice, and that "dimensionless couplings lie in the vacuum ring". So N64 contains the term and leaves its coefficient open. N76, with further assumptions of the same page, then sets the value q[9][10].

So text B is not a new axiom beside N64. It makes one part of N64 explicit. The first version of this question ("add the term, or keep alpha as an input") was put too sharply: the book does both already.

## Text A: a remark, nothing is added

Place: the open-problems page for alpha (`rem:alpha-em-derivation-open-problems`).

> **What the axioms say about the strength of the electric force.** The axioms do not give the size of α. With the assumptions named here they give how the force depends on the charges and on the distance, and exactly one number is left.
>
> Suppose that V and W are bound to the line L. In the exponent of a full turn of two bodies the part that belongs to their electric charges Q_A and Q_B is then 2c ln q · Q_A Q_B, with c = 3/4. This uses one reading: at long distance only the part along the electric charge is kept.
>
> This exponent is not yet a force. It contains no distance. Suppose further that the exponent divided by a duration is an energy, that energies add, and that no mass enters. Then the energy is α Q_A Q_B / r with α = 2 f c ln q. One number f is left, the same for all charges. It says how often two charges meet in the time that light needs for their distance. Every positive value of f is compatible with these assumptions. The formula with 9 and 10 above is a choice of this number.

| Statement in text A | Status |
|---|---|
| Exponent 2c ln q · Q_A Q_B | algebra in Lean; c = 3/4 needs the clause on L (#22870, not merged) and the reading named in the text |
| One f for all charges | Lean (`one_duration`, `same_duration`; needs q ≠ 1 and c ≠ 0), from the assumptions named in the text |
| Every invertible f allowed | Lean (`every_duration_allowed`) |
| Exponent per duration is an energy | assumption; the pages do not say it, and `prop:phase-or-force` says that a line exerts no force |

*For:* true as it stands, short, adds nothing. *Against:* the book still has no law of force of its own on this page.

## Text B: the photon's own term, written out

Place: the details of N64 (`rem:effective-action-details`), as a named part of it.

> **The term of the electromagnetic field.** After the vacuum has chosen its direction, let every edge of the lattice carry a phase, and let H be the product of the phases around a face. A strand of electric charge Q sees the phase to the power Q. The action contains
>
> (K/2) · Σ over faces of (2 − H − H⁻¹), with K > 0.
>
> This is the action of Wilson. It is assumed and not derived. The coefficient K lies in the vacuum ring and is an input. At long wavelength and for weak coupling it is the action of Maxwell. The field has no mass, and two charges at rest have the energy Q_A Q_B / (4πK r). So α = 1/(4πK). The term gives the law of Coulomb. It does not give α.

| Statement in text B | Status |
|---|---|
| The term itself | assumption, already part of N64 |
| No mass | a mass term would break the free choice of the phase; holds for weak coupling |
| 1/(4πr) at long distance | Lean for the star lattice with these faces (`star_plaquette_coulomb`), under the premises listed in `2026-12-26-form-of-the-coulomb-term.md` |
| K | **free**, one number. In terms of text A: K = 1/(8π f c ln q) |

*For:* gives the law of force with known mathematics, and shows where the free number sits. *Against:* **it predicts nothing about α.**

**Four points that text B needs.**
1. *The line L alone is not enough.* A phase on L is the field of hypercharge. The photon is a mixture of it with one direction of V. So before the vacuum chooses a direction, V needs such a term too. That makes two numbers, and K is the sum of their two parts. The clause on L fixes their ratio only if coefficients are read from crossings. The text avoids this by starting after the choice of direction.
2. *Strong coupling.* For small K this lattice theory has another phase, in which charges are confined and there is no massless photon (Guth 1980; Fröhlich and Spencer 1982; cited from memory, not opened again). So "no mass" holds only for K above a bound that depends on the lattice.
3. *The fifth link direction.* On the star lattice one component is not part of the photon and also has no mass. It changes the coefficient of 1/r by the factor 4/5 if it is removed (same note of 2026-12-26). So α = 1/(4πK) needs K to be defined at long wavelength.
4. *Virtual photons.* The ruling of 2026-11-16 stands. The energy above is the value of a classical field of two charges at rest. No exchanged particle is used.

The Wilson form on faces also appears in the fourth power of the Dirac operator of a cell complex (note on the gap, #22803, not merged). That operator is not the one in the book's action, so it gives no derivation of K.

## Recommendation

(After this was written, the swarm manager checked N64 and withdrew the plan to change the definition of the action. Both texts are to go on one draft request: A on the open-problems page, B as a named part of the details of N64. Text A is true only once the clause on L, #22870, is in.)

**Text A now.** It states what is known and adds nothing. Text B can follow when the details of N64 are next edited, because its content is already assumed there. Neither text changes the formula q[9][10], which stays a selected value with its assumptions.
