# R-C against the kinetic-inertia offset u (PR 13827): preregistration

Written before scoring. Scope (a), Conditional.
PR 13827 shows the strand-chain mass is u times the shell inertia (u^2 = q) at U-1, a negative for identifying the two. R-C uses the q-frame Compton factor hbar_q/(m c_q) = |Q|/m (times 1/alpha^2 for the Hartree unit) with m the shell inertia, no u. If instead the lattice unit step used the chain mass, the unit would be |Q|/(u m): a factor 1/u (-5.1%) ; if m were u times smaller, a factor u (+5.4%).
Test: rescore the C profile (one-sided, 13 molecules, 15% cut) with the unit scaled by 1, u, 1/u.
Predictions: scale 1 passes 13/13 (known). Scale u fails at least N2 and CO (current +14.0, +10.9 -> about +20, +17). Scale 1/u fails at least F2 and Cl2 (-11.4, -11.3 -> about -16). So R-C without u is the only variant consistent with the molecular data, hence compatible with 13827's negative (no u absorbed). A pass of a u-variant would mean the data cannot tell the inertia forms apart.


## Units erratum (2026-12-12, PR 13879)
The unit written "lambda_C" here, with r_e/lambda_C = rho alpha = 0.0102, is l_E = hbar c/E_h = lambda_C/alpha^2 (r_e/lambda_C = rho/alpha = 192). Numbers and rankings are unchanged; see `UNITS.md`.
