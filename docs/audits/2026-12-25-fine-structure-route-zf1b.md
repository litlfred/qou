# Hydrogen fine structure alpha^2/16: route and target form (bean qou-zf1b, O1)

Written 2026-12-25, before any Lean or comparison. The coordinator picked this item (not a Carl tap). Branch only.
Observable and bar were already preregistered on 2026-12-19 (`computations/benchmarks/PREREGISTRATION_blocked_zfm0.md`, row zf1b):
O1 = (E(2P3/2) - E(2P1/2)) / (R_inf h c) against alpha^2/16, within alpha^4 relative. They are not changed here.

## Literature (first)

- Sommerfeld (1916) and Dirac (1928): E_nj = m c^2 [1 + (alpha/(n - delta_j))^2]^{-1/2}; at order alpha^4 the shift is
  E_n^2/(2 m c^2) (3 - 4n/(j + 1/2)), which depends on j only.
- Bethe and Salpeter, Quantum Mechanics of One- and Two-Electron Atoms (1957), sections 16-17: the Pauli reduction into
  the relativistic kinetic, spin-orbit and Darwin terms, and the Kramers expectation values <r^-1>, <r^-2>, <r^-3>.
- Corpus (Dec 19 narrowing, `docs/audits/2026-12-19-zfm0-blocked-narrowing.md`): no level formula; nothing in
  prop:rydberg-scale-balance separates j. The 1/n^2 ladder (prop:rydberg-scale-balance, prop:rydberg-content-ladder) is used.

## Route (fixed now)

1. Leading ladder: E_n = -R/n^2 with R = m c^2 alpha^2 / 2 (corpus; R from Form C alpha, Conditional).
2. Order alpha^4: the three Pauli terms with the Kramers expectation values give, in units E_n^2/(2 m c^2):
   relativistic kinetic 3 - 4n/(l + 1/2); spin-orbit 2n/((l + 1/2)(l + 1)) for j = l + 1/2 and -2n/(l (l + 1/2)) for
   j = l - 1/2; Darwin 4n for l = 0 only.
3. **j-only dependence, exact (Lean).** For each case the sum is 3 - 4n/(j + 1/2):
   j = l + 1/2 (l >= 0), j = l - 1/2 (l >= 1), and l = 0 with the Darwin term. Cleared of denominators these are integer
   polynomial identities in n and l. They are the Dirac accidental degeneracy (2S1/2 = 2P1/2 at this order).
4. **The n = 2 splitting, exact (Lean).** E_n^2/(2 m c^2) = R alpha^2/(4 n^4). For n = 2 the bracket difference between
   j = 3/2 and j = 1/2: 3 - 4*2/2 = -1 and 3 - 4*2/1 = -5, difference 4. So the splitting is
   R alpha^2 * 4 / (4 * 16) = R alpha^2 / 16. Cleared: 64 * Delta = 4 R alpha^2.

## Target form (fixed now)

O1: Delta / R = alpha^2/16 exactly at order alpha^2 relative, with alpha the Form C value. Corrections of relative size alpha^2
(the alpha^6 Dirac term) and the Lamb shift of 2P (order alpha^3 ln alpha relative to this splitting) are outside the target;
the preregistered bar alpha^4 relative is kept as written on Dec 19 (note: the Lamb shift of 2P is larger than alpha^4
relative, so a miss at that level would be expected and must be reported, not hidden).

## Inputs (taken, not derived)

- The Pauli (Foldy-Wouthuysen) reduction of the Dirac equation into the three terms, with their coefficients.
- The Kramers expectation values of r^-1, r^-2, r^-3 in Coulomb states.
- Spin 1/2 of the electron (j = l +- 1/2).
"Derived" covers only steps 3 and 4: that the three terms add to a function of j alone, and the n = 2 value alpha^2/16.
No measured value enters.

## Corpus correction (found after the route was fixed)

`QOU/StandardModel/HydrogenFineStructureLambShiftAnd21cmHyperfineBridge.lean` on main already has `16 dE_FS = alpha^2 Ry`
and the 2S1/2 = 2P1/2 degeneracy, but both take the order-alpha^4 values as hypotheses (`hFS`, `hS`, `hP`). The Dec 19
narrowing missed this file. The new Lean here derives those hypotheses from the three Pauli terms; the route and target
above are unchanged.

## Inputs reduced (2026-12-25, later)

`QOU/Core/HydrogenRadialMoments.lean` derives the relativistic-kinetic bracket 3 - 4n/(l+1/2) and both spin-orbit brackets
from two analytic inputs: Kramers' relation (at s = 0 and s = -1) and Hellmann-Feynman in l. The inputs are now: the Pauli
reduction, Kramers' relation, Hellmann-Feynman, the s-wave identity 2 pi |psi(0)|^2 = <r^-2> (which gives the Darwin bracket), and spin 1/2.
