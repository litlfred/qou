# Two draft texts on alpha, side by side

Date: 2027-01-02. Status: **draft text only**. No page is changed. Work item `qou-vwl3`. Asked for by the swarm manager, for a decision of the owner. No number is used. Second version, after an independent reading.

## First: is the photon's own term in the book?

**Yes, in two pieces, and its strength is an input.** (The first version said that the named choice N64 contains it. That was not correct.)

- The term of the **hypercharge** field, −¼ B², is row 1 of the Standard-Model table (`intro-sm-26-parameters`). Its status is *conditional*. Its strength sits in g′, rows 16 to 20.
- The term of the **weak** field is row 2. The details of N64 cover "rows 2, 3 and 33", so not row 1.
- The photon is a mixture of the two.
- The two places that state N64 do not say quite the same about row 1:

| Place | Wording |
|---|---|
| Short row (`intro-named-choices`) | "the gauge, fermion, and Hodge actions, with their interactions, emerge at quadratic order" |
| Details (`rem:effective-action-details`) | "the four-dimensional gauge, fermion and Hodge actions of the Standard-Model rows 2, 3 and 33 are the long-wavelength effective actions of the lattice" |

  The first can be read as covering row 1, the second does not name it. Which one is meant is a question for the owner. It is not decided here.
- N76, with further assumptions of its page, sets the value q[9][10].

None of this comes from the canonical action, which has no term quadratic in the curvature. So text B is no new term beside the table, but it is **assumed, not derived**.

## Text A: a remark, nothing is added

Place: `rem:alpha-em-derivation-open-problems`. It is true only once the clause on L (#22870) is in the book.

> **What the axioms say about the strength of the electric force.** The axioms do not give the size of α. With the assumptions named here they give how the force depends on the charges and on the distance, and exactly one number is left.
>
> Let q > 1 be real and let the line cross itself by a positive number. Suppose that V and W are bound to the line L. In the exponent of a full turn of two bodies the part that belongs to their electric charges Q_A and Q_B is then 2c ln q · Q_A Q_B, with c = 3/4. This uses one reading: at long distance only the part along the electric charge is kept.
>
> This exponent is not yet a force. It contains no distance. Suppose further that the exponent divided by a duration is an energy, that energies add, and that no mass enters. Then the energy is α Q_A Q_B / r with α = 2 f c ln q. The number f is the same for all charges. It says how often two charges meet in the time that light needs for their distance. Every positive value of f is compatible with these assumptions. The formula with 9 and 10 above is a choice of this number.

*One sentence on what was tried*, to be added at the end. Each part only when its source has been checked and is in:

> Three attempts to fix f do not fix it: the duration of a meeting stays free under these assumptions; [for the action built from the second and fourth powers of the twisted operator, invariance under the 2–3 move removes the term of light; refining a lattice in four dimensions classically selects no strength]. Other principles are not excluded.

The part in brackets rests on #22869, which is open. If a weight contains edge lengths, the argument about the 2–3 move does not cover it; the swarm manager proposes to add "without lengths" to the bracket, and the checker is asked. The checker finds the result of #22869 right, but its note still needs changes; the wording in brackets follows the checker. I have not read it myself. If it does not pass, "three attempts" has to be changed.

| Statement in text A | Status |
|---|---|
| Exponent 2c ln q · Q_A Q_B | algebra in Lean; c = 3/4 needs the clause on L and the reading named in the text |
| One f for all charges | Lean (`one_duration`, `same_duration`; needs q ≠ 1 and c ≠ 0), from the assumptions named in the text |
| Every invertible f allowed | Lean (`every_duration_allowed`) |
| Exponent per duration is an energy | assumption; the pages do not say it, and `prop:phase-or-force` says that a line exerts no force |

*For:* true under what it names, short, adds nothing. *Against:* this page still has no law of force of its own.

## Text B: the photon's own term, written out

Place: beside **row 1** of the Standard-Model table (`intro-sm-26-parameters`), where the hypercharge term stands.

> **The term of the electromagnetic field.** After the vacuum has chosen its direction, the field of light is a potential with field strength F, normalised so that a body of electric charge Q couples to it with the strength Q. At long wavelength its action is (K/4) F_ij F_ij, with a positive real number K. This is the action of Maxwell. It is assumed and not derived, and K is an input. The field has no mass. At tree level two charges at rest have the energy Q_A Q_B / (4πK r), so α = 1/(4πK). The term gives the law of Coulomb. It does not give α.
>
> Before the vacuum chooses a direction there are two such terms, one for V and one for the hypercharge line, and K is the sum of their two parts.

| Statement in text B | Status |
|---|---|
| The term itself | assumption: rows 1 and 2 of the table, conditional |
| No mass | a mass term would break the free choice of the phase; holds for weak coupling |
| 1/(4πr) at long distance | Lean for one lattice action (`star_plaquette_coulomb`), under the premises listed in `2026-12-26-form-of-the-coulomb-term.md` |
| K | **free**, one number. In terms of text A: K = 1/(8π f c ln q) |

*For:* gives the law of force with known mathematics, and shows where the free number sits. *Against:* **it predicts nothing about α.**

**What must be kept in mind when it goes on a lattice.**
1. *The form on the faces is a further choice.* A usual form is (K′/2) · Σ over faces of (2 − H − H⁻¹), with H the phase of a unit charge around the face. It agrees with the term above only at quadratic order, and N64 speaks of quadratic order only.
2. *K′ is not K.* On the square lattice they are equal. On the star lattice of N64, with ten faces per site, K = √5 K′ for the photon alone. Then α = 1/(4π√5 K′). If the fifth component, which is not part of the photon, is kept without a mass, α is larger by the factor 5/4. (By hand: the steps have squared length 4/5, the volume per site is 1/√5, and the squares of the ten faces add up to half of F_ij F_ij. Found in the independent reading and recomputed here.)
3. *Quarks.* Their charges are thirds. So the phase on an edge must belong to the charge 1/3, and a body of charge Q sees its power 3Q. H in point 1 is then the third power of this phase. Using the phase itself would change K′ by the factor 9.
4. *Strong coupling.* For small K′ such a lattice theory has another phase, in which charges are confined and there is no massless photon (Guth 1980; Fröhlich and Spencer 1982). These are cited from memory. They have to be opened before anything of this goes on a page.
5. *Virtual photons.* The ruling of 2026-11-16 stands. The energy above is the stationary value of a classical action for two fixed charges. No exchanged particle is used.

The form on faces also appears in the fourth power of the Dirac operator of a cell complex (#22803, not merged). That operator is not the one in the book's action, so it gives no derivation of K.

## Recommendation

**Text A first.** It states what is known and adds nothing. Text B can follow beside row 1. The two wordings of N64 should be brought into agreement once the owner has said which one is meant. Neither text changes the formula q[9][10], which stays a selected value with its assumptions.
