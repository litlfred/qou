# Preregistration: the fourth-order 1/Z term for one valence electron over 1s^2

Written before any fourth-order number exists, in this branch or anywhere in the
repository. No measured value enters the model; NIST ionisation energies enter
only at the comparison, through the same witness the second- and third-order
scorers use (`../one_valence_second_order/one-valence-second-order.witness.json`,
library `nist-asd-2026-12`).

## Literature read first (2026-12-19)

- He-like ground state coefficients: Baker, Freund, Hill and Morgan, Phys. Rev.
  A 41, 1247 (1990), Table III, as re-tabulated and corrected in the 12th digit
  by Turbiner and Lopez Vieyra, arXiv:1309.2707, Table I (read this session):
  e3 = +0.00869903152790, **e4 = -0.00088870728423**, e5 = -0.00103637184805.
  C. Schwartz's direct F-function recomputation (cited there) confirms e3..e20
  to 11 decimals.
- Li-like 1s^2 2s total second-order coefficient: Yan, Tambasco and Drake,
  Phys. Rev. A 57, 1652 (1998), quoted in arXiv:1707.07547 (read this session):
  B2 = -0.40816616526115. That gives a check on E2 (core + valence).
- Li-like third and higher coefficients: Onello, Ford and Dalgarno, Phys. Rev.
  A 10, 9 (1974) (1/Z study of 1s^2 2s and 1s^2 2p), and Yung, Sanders and
  Knight, Phys. Rev. A 15, 444 (1977). Both paywalled from here; no number from
  either is used or compared. No directly computed Li-like fourth-order
  coefficient was found in an open source.
- Method references: the fourth-order energy of a one-valence system needs the
  second-order wave function with singles, doubles and triples (Blundell, Guo,
  Johnson and Sapirstein, At. Data Nucl. Data Tables 37, 103 (1987); Johnson,
  Blundell and Sapirstein, Phys. Rev. A 37, 2764 (1988)). Formulas are not
  copied from them: see Method.

## What is computed

E = -B0 Z^2 + B1 Z + B2 + B3/Z + B4/Z^2 + ...; B4 is the Rayleigh-Schrodinger
fourth-order energy for Z = 1 hydrogenic H0 and V = sum 1/r_ij:

    psi1 = R0 V psi0,   chi = Q (V - E1) psi1,   E4 = <chi|R0|chi> - E2 <psi1|psi1>,

R0 = Q/(E0 - H0). The engine works directly in the antisymmetric 3-electron
(2-electron for He) space of the finite orbital basis: the state is an
antisymmetric coefficient tensor over spin orbitals, each slot either one of the
reference occupied orbitals or a virtual (l, m, spin) channel with its radial
index free. V is applied as the first-quantised sum over electron pairs, so
singles, doubles and triples of chi, and the Pauli exclusions among them, come
out with no diagram algebra. Radial integrals are exact rationals; everything
after is python-flint arb ball arithmetic. No float64.

The valence term is DeltaE4(nl) = E4(1s^2 nl) - E4(1s^2) in the same basis.
The ionisation energy picks up -DeltaE4/Z^2.

## Gates (before any lithium fourth-order number is reported)

- **F1.** On the same basis, the new engine's E1, E2, E3 equal li_third_order.py
  to 1e-20 for he, 2s and 2p (small bases).
- **F2.** He-like ground state: E4, converged in basis and partial waves, within
  5e-6 of -0.00088870728 (Baker et al. 1990). If the basis that is affordable
  here cannot reach that, the gate is stated against the engine's own
  convergence and that is said.

## Predictions (lithium sequence)

The third-order result (`../third_order_1overz/RESULT.md`) left Z^2 x residual
about +0.06 (2s) and +0.115 (2p) for Z = 3 to 6. That residual also carries
fifth and higher orders, so:

- **Q1.** DeltaE4(2s) lies in [-0.09, -0.03] hartree.
- **Q2.** DeltaE4(2p) lies in [-0.17, -0.07] hartree.
- **Q3.** Adding -DeltaE4/Z^2 lowers |relative error| for 2s and 2p at every
  Z = 3 to 8; for Z = 4 to 6 by at least a factor 3.
- **Q4.** Li I 2s goes from -3.84 % to within 1.5 %; Li I 2p from -10.5 % to
  within 5 %.
- **Q5.** From Z = 8 on, the 2s remainder after fourth order is dominated by
  the relativistic term (Z^2 x residual still growing with Z), so 2s does not
  fall below 0.05 % at O VI to Ne VIII.

## Mg II (sodium-like)

Mg II is one valence electron over the 10-electron neon core. Its fourth-order
term needs triples over 11 electrons, which this engine (full antisymmetric
space, one tensor block per slot pattern) cannot hold. **No Mg II fourth-order
number will be computed here, and no Mg II prediction is tested.** What the
lithium result can and cannot say about Mg II is written in the result, as a
statement about scope, not a number.

## Decision rule

Q1 to Q4 all hold: lithium-like 2s and 2p are recorded as fourth-order exact,
with remainder at fifth order plus relativity. Any failure is recorded as a
scope-(a) negative for that level and order, with the numbers. F1 failing stops
the step. F2 failing is reported with the size of the miss and the lithium
numbers are flagged as unvalidated.
