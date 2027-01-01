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
