# E0 + chain mass, and q-momentum, as links to the diatomic force constant: preregistration (issue #13793, PR #13794)

Written and committed before any of the numbers below are computed. Coordinator ask relayed from the owner: "what objects/units from QOU can link?". Scope (a); Conditional only if ever; nothing wired. Vacuum-ring form used where it applies: u with u^2 = q, no division (PR 13827, PR 13813; owner ruling 2026-12-12: inertia equivalence recorded as a negative at U-1, no u-unit energy scale named as a second Reading, which this audit respects: no u-unit energy scale is proposed here).

## What is read directly
E0 = m_e c_q^2 = 42.248 MeV (audit 2026-12-04-e0-scale-derivation, T1d), c_q = 1/(q-1). Chain mass over shell inertia = u exactly (Lean chain_eq_u_mul_shell, PR 13827). q-momentum probe (PR 13813): m(n) = [n]_q / hbar_q.

## Route (a): E0 as the energy unit, chain mass sqrt(g) = u * shell as the inertia
(a1) Scale chain: E_h / E0 = alpha^2 / c_q^2 is an identity once alpha is the measured value; E0 is a nuclear-scale unit (42.2 MeV against E_h = 27.2 eV, ratio 6.4e-7). Prediction A1: therefore E0 supplies no molecular-scale information beyond alpha; any "link" through E0 only restates the unit conversion and cannot supply the dimensionless kappa-tilde or rho. Check: compute E_h/E0 and alpha^2 (q0-1)^2 to the digits CODATA gives and report the match (an identity at the comparison boundary, not a derivation; alpha enters as the measured value, not in any proof).
(a2) Chain-mass inertia: if the vibrating inertia were the chain mass u*mu, the force constant would be kappa_chain = u * mu * omega^2 = u kappa, u = sqrt(q0) = 1.0536. Test against the independent mass-free ab initio curvature of H2 (Kolos-Wolniewicz 1964 three-point E(R), kappa = 0.372 E_h/a0^2, tolerance +-3% for the three-point difference at R = 1.40 against the minimum 1.4011). Prediction A2: NIST-derived kappa(H2) = 0.369 (within 1% of 0.372) and u * 0.369 = 0.389 (+4.6% outside 3%), so the chain-mass inertia is disfavoured at H2. Isotope scaling cannot test this (u cancels among isotopologues), so H2 absolute versus the mass-free E(R) is the only handle. Caveat: Kolos E(R) is theory.

## Route (b): q-momentum
(b1) Replace bond order n by m(n)/m(1) = [n]_q/[1]_q in kappa = n kappa(H2): changes n=2 by 0.5%, n=3 by 1.5% (prior polylog finding). Prediction B1: indistinguishable from n; 6 of the 9 molecules that passed 15% under n pass identically; no molecule changes pass/fail status.
(b2) q-binding of two n-strand bundles: D(n,n) = ([2n]_q - 2[n]_q)/hbar_q, ratio D(n,n)/D(1,1) which tends to n^3 as q -> 1. Prediction B2: ratio about n^3 (N2, CO about 27), so kappa = kappa(H2) D(n,n)/D(1,1) overpredicts N2 and CO by about 6x and O2 (n=2, ratio about 8) by about 4x; fails.

## Pass rule and accounting
15% per molecule over the nine molecules with data (H2, HCl, N2, CO, O2, NO at n=2.5, F2, Cl2; Br2, I2 reported as the held-out pair). No free parameters beyond n (InChI ansatz, PR 13822). All tuning here is nil; results reported whatever they are.
