# Ab initio checks for H2 and the Ruedenberg route (issue #13793)

Sources supplied by the owner (not stored in the repo; cited by locator): Kolos and Wolniewicz, J. Chem. Phys. 41, 3663 (1964); Ruedenberg, J. Chem. Phys. (2022), doi:10.1063/5.0124417.

## Kolos and Wolniewicz 1964 (ab initio H2, adiabatic)
- Final theoretical binding energy, relativistic and radiative corrections included: 38 297.1 cm-1, against the experimental 38 292.9 +- 0.5 cm-1 (abstract). The D_e = 38297 cm-1 used in the Bohr-ring baseline was recalled; it is the THEORETICAL value, not the experimental one (difference 4 cm-1, 0.01 percent). Baseline conclusion unchanged.
- Table of E(R) (R in a0): E(1.39) = -1.1744517, E(1.40) = -1.1744744, E(1.41) = -1.1744599 E_h; minimum near R = 1.4011 (E = -1.1744746).
- Central second difference at 0.01 spacing: kappa = (E(1.41) + E(1.39) - 2E(1.40))/0.01^2 = 0.372 E_h/a0^2, with a resolution of about 0.01 from the 7-digit tabulation. The NIST-derived value is 0.3694. So the experimentally derived force constant and the ab initio curvature agree to 1 percent, and r_e = 1.4011 a0 reproduces the NIST 0.74144 A. kappa(H2) = 0.37 is therefore a property of the electronic ground state, not an artefact of the measured data.

## Ruedenberg 2022
A perspective paper: no H2 energy table, no tabulated QUAO terms (the H2 case is cited to a 1962 paper and a 2014 analysis). Its main statement is that the covalent bond comes from the kinetic part of the interference energy, while the potential part is antibonding. Result needed for a quantitative route: E_kin-interference(R) for H2 from the cited 1962 and 2014 papers, not from this one. Route stays closed until those are supplied; no number to score today.
