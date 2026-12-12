# Preregistration: polylog / pexp readings of the bond-order multiplier (issue #13793)

Committed before `computations/probes/diatomic_polylog_bond_order_probe.py` runs. Scope (a), Conditional readings, nothing wired, no Lean class. Owner idea (2026-12-12): bond order is a multiple polylog / plethystic exponential object.

Literature first: `2026-12-01-mtower-f12j-pexp-formal-groups.md` (tower as plethystic exponential; quantum dilogarithm coefficient 1/(k[k]) is the Adams image psi^k of the Verma character divided by k); owner rulings of 2026-11-30 (polylog chart working assumption). No corpus statement connects bond order to either; each form below is therefore a free choice.

## Test
R(n) = kappa(n)/kappa(1). Measured with kappa(H2) as the unit: N2 (n=3) 3.990, CO (n=3) 3.307, HCl (n=1) 0.898 (bond-order findings). Every form below has R(1) = 1, so HCl is the same for all and misses by 11 percent. The test is R(3). Pass line 15 percent for each of N2 and CO. q = q0 (proton pin).

## Contamination disclosure
The measured R(3) values were known when these forms were chosen. F5 in particular was added because it lands near them. A pass is descriptive only; the clean test is n = 2 molecules (O2, F2, NO), not supplied.

## Forms (each one free choice)
- F1: [n]_q.
- F2: [n]_q! = [1][2]...[n].
- F3: [2n]_q / [2]_q.
- F4: n [n]_q (inverse of the dilogarithm coefficient 1/(k[k]) at k = n).
- F5: q^(n-1) [n]_q.

## Predictions (stated before scoring)
- G1: F1 about 3.04 (N2 -24 percent, CO -8 percent): passes CO, fails N2.
- G2: F2 about 6.1, F3 about 5, F4 about 9.1: all fail both.
- G3: F5 about 3.75: passes both (N2 -6 percent, CO +13 percent), with the contamination caveat above.
- G4: no form reconciles N2 and CO to each other: they differ by 21 percent at the same n, so any function of n alone misses one by at least 10 percent.
Open ask: O2, F2, NO, Cl2 pages.
