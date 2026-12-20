# Length from epsilon, pressure, vertex operators and q-roots: preregistration (2026-12-12)

Scope (a), Conditional readings only, nothing wired, no ACCURACY row, no measured value in any Lean statement. Written and committed before the probe `computations/probes/length_dimensional_probe.py` is run. Owner question: "Can we get length from unit epsilon, eV, quantum pressure and vertex operators on relevant particle braids", then "And q-root for modules?".

## Literature first
- Buckingham pi theorem (Buckingham 1914; Sedov, Similarity and Dimensional Methods): a quantity of dimension L built from a set of quantities is fixed up to a dimensionless function of the dimensionless groups. Cited by locator, not held in the repo.
- Corpus: PR 13851 (Reeb pressure, pure number P = q + q^-1 - 2 = q hbar_q^2), `docs/audits/diatomic/2026-12-12-bound-knot-gas-law.md` and `BoundKnotGasLaw.lean` (equilibrium V W' = -N W), `2026-12-12-causal-distance-findings.md` (L1 = hbar_q^2, L4 = |Q| = P in units of lambda_C: H2 -4.0 %, +6.6 %, N2 -35 %/-28 %; already a negative beyond H2), PR 13841 (S_cell = |Q|/q^2; pressure does not feed it), E0 handoff (U-1 is a Reading: epsilon = E0 = m_e/(q(q-1))), PR 12419 (one-sided weak vertex (1+o)^-2), PR 13854 (QSpiralLengthRule open class).
- Not duplicated: q-Bessel dispersion for bond lengths belongs to the thread "Derive diatomic vibration and rotation constants".

## Part 1. Dimensional analysis (a statement, to be checked by hand and in code)
Available: hbar, c, m_e (CAL-1), epsilon = g(q) m_e c^2 with g = 1/(q(q-1)) (U-1 Reading), alpha (derived, conditional), and dimensionless numbers (P, h = q - q^-1, hbar_q = 1 - q^-1, o = tanh(ln q), module numbers, vertex factors).
- D1. The dimension lattice (M, L, T) of {hbar, c, m_e} has rank 3, so the exponents of a length hbar^a c^b m_e^d are unique: a = 1, b = -1, d = -1 (the Compton length). Adding epsilon (an energy m_e c^2 times a pure number) adds no new dimension. So every length is lambda_C times a pure number f(q, alpha): epsilon gives hbar c/epsilon = lambda_C q(q-1), a rescaling of lambda_C, not an independent length.
- D2. A pressure P_phys is energy per volume. A pure-number pressure is P_phys / (epsilon / ell^3) for some cell length ell; it gives a length only if an external physical pressure is supplied (ell^3 = epsilon / p_ext), which is an empirical input. At zero external pressure the equilibrium V W' = -N W fixes V / V_cell, a number, and V_cell needs the unit.
- D3. Vertex operators are dimensionless amplitudes (Hecke eigenvalues q, -q^-1; the photon form 1 + phi0 s0 + phi1 s1 + phi01 s0 s1^-1; the weak factor (1+o)^-2). They multiply a length, they do not set one.
- D4. Consequence: the units are exactly one free length per calibrated sector (lambda_C from CAL-1, lambda-bar_pi from CAL-3, a0 = lambda_C / alpha at the comparison boundary). The only open question is the pure number f. Part 2 tests whether any f built from the atoms below lands a target above chance.

## Part 2. Combinations (frozen before running)
Atoms (each used as x^+1 or x^-1 or absent, at most two atoms per formula):
- pressure/plain: q, q - 1, P, h, hbar_q, o, 1 + o, 1 - o;
- vertex: q, q^-1, (1+o)^-2, (1+o)^-1, (1-o)^2, 1/(1+2o), h q, h/q (the photon/V^3 factors gamma(0,0,q h));
- module numbers, reading A (q-weights and q-dimensions of sl2 modules V_m, m = 1..4, weight lambda = m alpha/2, (lambda,lambda) = m^2/2): [m+1]_q, q^(m^2/4) (the q-norm), q-Casimir (q^(m+1) + q^-(m+1) - q - q^-1)/h^2;
- q-root, reading B (q-th root, fractional power): q^(1/2), q^(1/3), q^(1/4);
- q-root, reading C (root of a q-polynomial, positive real root): roots of x^2 - [2]_q x + 1 (these are q^(+-1), already present) and of x^2 - [3]_q x + 1 (= q^(+-1) shifted: reported as the same family, not new).
Rational prefactor r in {1/6, 1/4, 1/3, 1/2, 2/3, 3/4, 1, 3/2, 2, 3, 4, 6} (6 = 3A strands at A = 2; 3 = strands of one nucleon).
Formula: x = r * a1^(+-1) * a2^(+-1), a1 and a2 from the atoms or absent. Count N_trials is reported exactly.

Units and targets (units are part of the trial count):
- T1: H2 r_e = 0.74144 A. Units: lambda_C, a0 = lambda_C/alpha, hbar c / epsilon.
- T2: nuclear bond distance d = 3/2 lambda-bar_pi = 2.1208 fm (corpus value, a free datum). Units: lambda-bar_pi, hbar c / epsilon, lambda_C (the last needs m_pi, flagged).
- Controls (must come out at chance): C1 classical electron radius over lambda_C = alpha (alpha is derived, so a hit only shows the family can express it); C2 r_e(N2)/a0 = 2.0745 as a held-out target for the H2 hits (N2 has bond order 3, so a bond-order-free formula is expected to fail).
Alpha is used only as a unit conversion, never inside the formula (except control C1, where the family excludes alpha).

Tolerances: 1 % (screen) and 0.1 % (claim).
Null: 2000 random targets log-uniform within +-1.5 decades of each real target, same family, same tolerances. Observed hit count per target and unit is compared with the null mean and the Poisson 3 sigma bound.

## Predictions (written before running)
- P1. Dimensional part: the unit-free exponents are unique (D1), checked by exact integer solve.
- P2. At 1 % the family hits each target many times, at a rate within 3 sigma of the null (a family this size covers a 3-decade window densely). So no combination is evidence.
- P3. At 0.1 % the hit count is at chance for T1, T2 and C1.
- P4. The H2 near-hits P (+6.6 %) and hbar_q^2 (-4.0 %) of the causal-distance probe are not within 1 % under any listed formula without prefactor tuning.
- P5. Every formula that hits T1 within 1 % fails C2 (N2) by more than 15 %.
- P6. epsilon as a unit adds nothing beyond the prefactor q(q-1) (D1).

## Rules
A hit is a Conditional reading and a selection hazard, never a derivation. If the observed count exceeds the null mean + 3 sigma at 0.1 %, report the formulas by complexity, and require the second target and the held-out control before any further step. No Lean class is written for a numerical hit. The class written is the dimensional one (no instance).

## Addendum (before the final run; found by a first run that was read for errors only)
The causal-distance probe's "lambda_C" unit is not lambda_C: its ratio r_e/"lambda_C" = 0.0102 equals rho * alpha, so its unit is lambda_C / alpha^2 = hbar c / E_h (E_h = m_e c^2 alpha^2), i.e. one more conversion than a0 = lambda_C / alpha. With the true lambda_C, r_e/lambda_C = 192. The unit set for T1 is therefore lambda_C, a0, hbar c / E_h (3 units) plus hbar c / epsilon; the P4 check is redone in the hbar c / E_h unit, where the two near-hits P (+6.6 %) and hbar_q^2 (-4.0 %) live. The first run's tables (units lambda_C, a0, hbar c / epsilon) showed at 1 %: T1/a0 51 hits against null 47.7, T2/lambda-bar_pi 79 against 47.4; they are kept in the git history, not used for selection. Dimensional consequence: units are lambda_C alpha^-k for k = 0, 1, 2; k = 2 is the energy-unit length hbar c / E_h, the same slot an energy epsilon would fill.
