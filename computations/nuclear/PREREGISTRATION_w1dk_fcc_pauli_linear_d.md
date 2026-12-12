# Preregistration: does lattice Pauli filling produce a |D|-linear symmetry term? (bean qou-w1dk, route 2)

Written and committed BEFORE the probe is run. Owner: "derive, not fit". `selected = "none"`: nothing is scored against AME and nothing is wired into production.

## Literature first
Pauli kinetic symmetry energy of a filled shell model is classical (Bethe–Weizsäcker; Myers–Swiatecki 1966; Brack et al., RMP 44 (1972) 320: smooth part ∝ D²/A, shell part oscillates). Prior in this repo: `QOU/Nuclear/PauliKineticSymmetryShape.lean` (#13413) gives D² exactly for equal level spacing. Expected from the literature: no smooth |D|-linear term from kinetic filling; a Wigner |D| term comes from the interaction, not Pauli filling. This test checks that expectation for the production lattice degeneracies; it may well come out negative.

## Model (no free parameters)
- Per-species shell k = 0,1,2,... has degeneracy g_k = (k+1)(k+2) (spin included). This is the production layer-fold closure sequence A = 4, 16, 40, 80, 140 divided by two species-spin copies: cumulative 2, 8, 20, 40, 70 per species.
- Level energy ε_k = k + 3/2 in units of the shell spacing. Only the degeneracies come from the lattice; the spacing is NOT derived here (declared limitation).
- E(n) = energy of n particles filling lowest levels. S(N,Z) = E(N) + E(Z) − 2E(A/2), restricted to even A and even D = |N−Z|, so N = Z = A/2 is an integer.

## Observable
At fixed A, Q_A(D) = S/D². A pure D² law makes Q_A constant in D. A D(D+c) law gives Q = 1 + c/D up to scale. For each even A in 40..160 fit Q_A against 1/D over D = 2..⌊A/4⌋ (least squares, exact rational arithmetic then converted); the fitted ratio c_A = slope/intercept is the implied linear-to-quadratic ratio. Average c_A in windows of 20 in A; report mean and standard deviation across A within each window.

## Decision rule (fixed now)
- **Linear term present**: c > 0 with mean/std > 3 in at least 80 % of windows. Then compare the window-mean c with 4 (the D(D+4) reading) and 2; report which is within 25 %.
- **Absent**: otherwise. Report the window means as they are.
- Any outcome is a scope-(a) result about this model (equal spacing, lattice degeneracies); not a statement about the real nucleus.
- No plateau/convergence question arises (finite exact sums). Run time under 1 minute; no checkpoint or heavy.lock needed.

## Stop rule
If a further step needs data (AME, a fitted spacing), stop and ask the owner.

## Amendment A1 (before any output was read)
The first run crashed on a zero intercept (division by zero) at A = 40, a closed-shell case where S is gap-dominated and Q ∝ 1/D exactly. No numbers were printed. Per-A fits are therefore ill-conditioned. Replacement: for each window of 20 in A (even A, step 2), pool all points, average Q over A at each D, then fit mean Q against 1/D over D = 2..10 (even D common to the whole window). c = slope/intercept of that pooled fit; also report slope and intercept separately. The std for the decision rule is the std of c across 4 sub-windows of 5 consecutive even A. Decision rule otherwise unchanged.
