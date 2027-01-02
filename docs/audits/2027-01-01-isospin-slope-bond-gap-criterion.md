# The bond half of the isospin slope: what would count as a derivation of g (criterion, before any comparison)

Date 2027-01-01. Issue #21596 (claimant inactive since 2026-12-29; this note builds on PR #21597 and does not take over
the issue). Bean qou-cojh. Committed before any number is compared.

On main the isospin symmetry term has a derived law, T(T+1)/A, from the relabelling-averaged bond sum on a
bounded-degree contact graph (`SymmetrisedBondSum.lean`, audit `2026-12-29-q-isospin-row-and-the-symmetry-term.md`).
Its coefficient is g·k/4 with k = 12, where g is the energy difference between the two exchange channels of one
contact. g is not derived. That audit records that g would have to be of order h⁰ (about one unit of ln μ in the
log readout), while the ruled bond letter gives 2 ln q₀.

A derivation of g must satisfy all of:

- **G1 Source.** g follows from statements on main (axioms, definitions, proved results, named choices), with no new
  constant and no measured value.
- **G2 Object.** It is the difference between the isospin-0 and isospin-1 channels of one contact, in the same energy
  readout that the contact-graph law uses. It is not a Casimir eigenvalue of the whole nucleus, and not a different
  pair energy.
- **G3 Mechanism.** It names the operator whose two channel eigenvalues give g, and proves their difference.
- **G4 Order.** It states the order in h = 1 − q⁻¹ (or x = ln q) of g, proved or computed exactly, since the gap that
  has to be explained is of order h⁰.
- **G5 No selection by outcome.** The SEMF coefficient, the production virial Reading and every score are not used to
  choose between candidates. A comparison, if any, is preregistered and comes after.

If no operator on main gives an order-h⁰ channel difference, the answer names what is missing.

## Result (written after the criterion was committed, 9f0919a21d)

**g is not derived. On main its only operator gives a channel gap whose order is set by the clock momentum, which
is open, and the two readings main evaluates are both of order x² or smaller.**

Candidates checked against G1–G5:

| Candidate on main | G1 | G2 | G3 | G4 (order of the gap) | Verdict |
|---|---|---|---|---|---|
| Ruled bond letter (κ = 2α ln q₀) | yes | yes | yes | x | too small by one order; already recorded |
| Isospin projection of the bond letter (bean qou-jlyg) | yes | yes | yes | x³ | smaller still |
| Canonical two-nucleon Hamiltonian at clock rate one, L₂ − L₀ | yes | yes | yes | x² (`−n²x²`) | too small |
| Same, at unit clock momentum Π = 2L₂ | yes | yes | yes | x⁴ (`−n²(n+2)x⁴`) | too small |
| Same, at a general clock rate ω (`IsospinChannelGapRate`) | yes | yes | yes | A²ω² − u², with A ~ x³, u ~ x | order one only if ω ~ x⁻³ |
| Matter term of L₀ on one level | yes | yes | yes | w·x, with the weight w free | order one only if w ~ x⁻¹ |
| q-Casimir / Murphy product (PR #21597, `IsospinCasimirTwist`) | yes | **no**: a whole-nucleus readout, with a coefficient independent of A | — | — | gives the T-shape, not g |

Lean: `QOU/Nuclear/IsospinChannelGapRate.lean` (compiles on v4.35, over a commutative ring). At clock rate ω the
canonical value on one level is A²ω² − u² (`canonical_at_rate`). The two readings of the two-nucleon audit are ω = 1
(`rate_one`) and Aω = A − u (`unit_momentum`). Isospin zero is 0, so this is the channel gap.

Reading: the gap of one contact is of order one only at a clock rate of order x⁻³, or with a matter weight of order
x⁻¹. Neither is stated on main. The first is the clock momentum that the owner kept open on 2026-12-29 ("Keep it
open, record the premise"). The recorded candidate premise P fixes ω = 1, which gives order x², so P does not give
the order-one gap either. A further missing piece is the map from the canonical value to the log readout
B = −α ln μ that the contact-graph law uses: no statement on main converts one to the other.

**Missing, as statements:**
1. the clock momentum (or rate) of a bound pair, now needed at order x⁻³ for an order-one gap;
2. or the weight of the matter term on a level;
3. and the unit map from H_can to the log readout of the contact-graph law.

Nothing was compared with the SEMF coefficient or the virial Reading, and no value was chosen.
