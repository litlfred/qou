<!-- claude-projects-attribution: {"github_login":"litlfred"} -->
# Hydrogen dipole matrix elements and static polarizability: preregistration (bean qou-zf5a, blocker shared with qou-zf1b)

Scope (a): mathematics of the Coulomb problem. Nothing wired, no measured value in any proof. Written and committed before the probe runs.

## Literature first
Gordon 1929 (closed form of the hydrogen radial dipole integrals); Dalgarno and Lewis 1955 (the exact first-order perturbed state, alpha_H = 9/2 a0^3); Barut and Kleinert 1967 (the position vector as an so(4,2) generator combination, so the dipole elements are algebraic); Maclay 2023 and Alber 2026 (so(4,2) radiative shifts, already in the corpus on the hydrogen thread's PR 14119, which states the Hamiltonian algebra but no dipole matrix-element table and no polarizability).

## Construction (no fitted input)
Work in atomic units with a0 = 1 as the length unit (the corpus unit, hbar c/E_h). Use the Coulomb Sturmian basis at fixed l and fixed exponent k: radial functions S_{n,l}(r) = r^l e^{-k r} L^{2l+1}_{n-l-1}(2 k r). In this basis r is a tridiagonal matrix (the so(2,1) ladder at fixed l), so every matrix element is a rational number times a square root with no integral done by hand.

## Predictions, fixed before running
- D1. For all n, n' up to 4 and l' = l +- 1, the algebraic radial element <n' l'|r|n l> from the ladder equals the exact radial integral (sympy rational integration) to exact equality. Fail: any mismatch.
- D2. Known anchors to be reproduced exactly: <2p|r|1s> = 128 sqrt(6)/243 (radial, in a0), <3p|r|1s> = 27 sqrt(2)... (value to be read off the exact integral, no preset number beyond equality with the integral).
- D3. The Dalgarno-Lewis first-order equation in the Sturmian basis (k = 1, l = 1) closes on exactly two basis functions (n = 2 and 3), so the linear system has two unknowns.
- D4. That system gives alpha = 9/2 exactly (rational equality).
- D5. The discrete bound-state sum over n up to 50 (with the exact elements from D1 pattern) stays at least 10 percent below 9/2, which is the continuum contribution the algebraic route accounts for.
Fail criteria: D1 fails if any element differs; D3 fails if more than two functions are needed; D4 fails unless the value is exactly 9/2; D5 fails if the bound sum comes within 10 percent. Failures are reported as scope-(a) negatives.

## Lean (scope: what can be proved without measured values)
A compiled statement over the rationals: the two-unknown linear system has the unique solution and the polarizability equals 9/2, plus the tridiagonal elements used. No class carries the conclusion.

## Owner questions
None yet. Default if unanswered: results are recorded and zf5a continues to the C6 step (London formula) only once alpha_A and I_A for a second atom are supplied by the corpus, which they are not today.
