# Preregistration: d and the energy unit from a structure outside the strand expansion (bean qou-mbfv)
Committed before code. Scope (a), probe only. Nothing wired, nothing Derived. AME2020 enters no prediction; m_N/m_pi = 6.72 is a named premise (comparison value, see audit 2026-12-05-mass-ratio-premise-in-bond).

## Literature first
Reid soft core / Argonne v18 / Nijmegen: a fitted S-wave repulsive core 0.4-0.5 fm (none derives it from strands). Brueckner G-matrix and the Fermi gas: Pauli blocking gives saturation, kinetic energy ~ rho^(2/3) is the standard repulsive partner and is a power law, i.e. outside the exponential strand-pair family. Bohr-Mottelson: nuclear matter k_F ~ 1.36 fm^-1 (comparison). Lindemann-Weierstrass: e^x is transcendental for algebraic x != 0. Prior corpus: PRs 12063, 12069, 12091, 12152, 12247, 11819; audits 2026-12-05-{bond-length-d-not-derived, repulsive-partner-for-the-bond, bond-energy-unit, mass-ratio-premise-in-bond, bond-cluster-expansion-minimum}.

## Question
Does a repulsive scale from OUTSIDE the strand expansion, the Pauli (Fermi) kinetic energy of the FCC site lattice, fix d, and which energy unit eps does it need?

## Model (units lambda-bar_pi = 1, energies in m_pi c^2)
Per nucleon on FCC at nearest-neighbour spacing d: E(d) = -(eps/2) S(d) + T_F(d), S = sum over all FCC neighbours j of exp(-2 d sqrt(s_j)) (strand-pair bond a = 1/2, shells s = 1,2,3,.. with FCC multiplicities, cutoff d sqrt(s) < 14); T_F = (3/5) k_F^2 / (2 r), g = 4 (spin-isospin), rho = sqrt(2)/d^3, r = m_N/m_pi = 6.72 (premise).
Candidate units eps: m_pi c^2 (1), hbar c/d (1/d, self-consistent), 2 m_pi c^2, E0 = m_e/(q0(q0-1)) in m_pi units.

## Predictions (fixed now)
- K1: for each unit with a minimum with E < 0, d*(eps) is computed with no free parameter; the spread of d* across the four units exceeds 0.5 (so the unit, not the geometry, sets d: eps is a premise).
- K2: at most one of the four units lands d* within 5 % of 3/2; any hit is a selection hazard (4 trials), not evidence.
- K3: the eps needed for d* = 3/2 exactly (solved, not chosen) is not any candidate to within 10 %.
- K4 (exact, algebra): in the Morse family V = -eps e^{-2r} + eta e^{-k' r} a rational equilibrium r_e = p/q needs c = eta/eps = (2/k') exp((k'-2) p/q), transcendental by Lindemann-Weierstrass for every rational p/q != 0; so d = 3/2 exactly cannot come from algebraic counts c. (No-go on the exponential-balance route, not on d = 1 + 1/2 as contact + range.)
- K5: E(d*)/A magnitude is reported against nothing; the E/A scale is not used to choose eps.

## Disposition
If K1-K3 hold: the kinetic partner is a real repulsive scale outside the strand expansion, but d then depends on eps and r (both premises), so d is not derived; the corpus statement is "d = 1 + 1/2 is contact plus range, a structural reading; d = 3/2 as an equilibrium needs eps and m_N/m_pi".
