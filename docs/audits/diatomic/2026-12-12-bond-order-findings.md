# Findings: bond-order rule kappa = n kappa_1 (issue #13793)

Preregistration committed first: `2026-12-12-bond-order-rule-preregistration.md`. Probe `computations/probes/diatomic_bond_order_probe.py`, output `2026-12-12-bond-order-output.json`. n from the InChI thread's table (PR 13822, an ansatz). Scope (a); Conditional ansatz; nothing wired; no ACCURACY row (no Lean class, and the result is partial).

| molecule | n | kappa / kappa(H2) measured | predicted | prediction relative to measured |
|---|---|---|---|---|
| HD | 1 | 1.0006 | 1 | -0.06 % |
| D2 | 1 | 1.0014 | 1 | -0.14 % |
| HCl | 1 | 0.898 | 1 | +11.4 % |
| CO | 3 | 3.307 | 3 | -9.3 % |
| N2 | 3 | 3.990 | 3 | -24.8 % (measured is 33 % above 3) |

B1 held as predicted: HCl and CO within 15 percent, N2 not. B2 held: the exponent p in ratio = n^p is 1.26 for N2 and 1.09 for CO, not constant (diagnostic only, not adopted). B3 held (the V(c) unit misses by 7.6 to 34 times). B4 held: rho(HCl) = 2.41 against rho(H2) = 1.40 at the same n = 1, so no integer-crossing rule gives the bond length.

Meaning: the integer n orders the force constants correctly (triple bonds 3.3 to 4.0 times the single-bond unit, single bonds 0.9 to 1.0) with 10 to 25 percent residuals, which is the textbook bond-order trend; it is not a derivation. The unit kappa_1 is still taken from H2 and the corpus supplies none (V(c) misses by 8.5 times). N2 and CO have the same n but kappa differs by 21 percent, so n is not sufficient even for ratios. Next honest step needs either a corpus mechanism for kappa_1 or held-out molecules with n = 2.
