# Findings: polylog / pexp readings of the bond-order multiplier (issue #13793)

Preregistration (with contamination disclosure) committed first. Probe `computations/probes/diatomic_polylog_bond_order_probe.py`, output `2026-12-12-polylog-bond-order-output.json`. Scope (a); nothing wired; five free choices counted.

Measured R(3) = kappa/kappa(H2): N2 3.990, CO 3.307; HCl (n=1) 0.898 for every form (R(1) = 1, miss 11 percent).
| form | R(3) | N2 | CO |
|---|---|---|---|
| F1 [n]_q | 3.044 | -23.7 % | -8.0 % pass |
| F2 [n]_q! | 6.121 | +53.4 % | +85.1 % |
| F3 [2n]_q/[2]_q | 3.177 | -20.4 % | -3.9 % pass |
| F4 n[n]_q | 9.131 | +128.8 % | +176.1 % |
| F5 q^(n-1)[n]_q | 3.750 | -6.0 % pass | +13.4 % pass |

G1 held (F1 passes CO, fails N2). G3 held (F5 passes both, contaminated by disclosure). G4 held (N2 and CO differ by 21 percent at the same n; F5 splits the difference at -6 and +13). G2 PARTLY WRONG: F2 and F4 fail as predicted, but I expected F3 near 5; it is 3.18 (I mis-estimated [6]/[2]), so F3 passes CO and lands next to F1.

Meaning: the plain integer n (3, -25 and -9 percent) and the q-deformed forms F1, F3 are indistinguishable at this accuracy, because q0 is close to 1 and [3]_q is 3.04. Only F5 improves on the integer, and it was chosen with the targets in view, so it is not evidence. The dilog-coefficient direction (F4) and the factorial (F2) are far too large. So no polylog or pexp reading is distinguished from the bare integer n by six molecules; q-deformation of n is below the resolution of this data, whose N2/CO scatter (21 percent) exceeds the q-effect (1.5 percent in [3]_q versus 3). Open: n = 2 (O2, F2, NO) would not help either unless the scatter shrinks.
