# Preregistration 2: exact contact pair element in the corpus oscillator orbit (qou-r6r0, issue 12121)

Committed before the probe runs. Nothing wired. Follows PREREGISTRATION.md (T1-T5: shape right, size short x29.7).

## Question
Replace the assumed 1/V contact overlap by the exact delta-contact pair element in the corpus oscillator shell.
Does it supply the missing factor (~30) without a choice?

## Construction (fixed now)
* Orbits: Cartesian oscillator states |nx,ny,nz>, nx+ny+nz=k, of the Fermi shell k (the shell holding the (A/2)-th
  nucleon; capacity (k+1)(k+2) per species, Omega_F = (k+1)(k+2)/2 spatial orbits).
* I_ab = integral |phi_a|^2 |phi_b|^2 d^3r = product over axes of J(m,n), J(m,n)=int psi_m^2 psi_n^2 dx
  (exact, rational times 1/(sqrt(2 pi) b) per axis; evaluated with sympy exactly).
* b from the corpus radius law as in PR 11262/11846: hbar*omega = m_pi^2 S/(m_N (3/5) A^{5/3}),
  S = sum over filled nucleons of (N_i+3/2), b^2 = (hbar c)^2/(m_N hbar omega); in units lambda_pi = 1.
* Contact strength v0 = eps * V_c with V_c = (4 pi/3) lambda_pi^3 (one nucleon volume of the radius law);
  eps = 0.449 MeV (PR 12115 R-a budgeted) AND, reported alongside, eps_L = 1.7955 MeV (unbudgeted full like edge).
* Delta = (Omega_F/2) * v0 * mean over all ordered pairs (a,b) in the shell of I_ab.
## Trials (exactly 4)
 D1: Delta as above.   D2: y11 * D1.   D3: tanh(2 ln q) * D1.   D4: D1 with diagonal pairs a=b only.
Target and pass rule as in PREREGISTRATION.md (ratio in [0.5,2] all three bands and slope in [-0.40,-0.15]).
## Predictions
* P1: the exact orbit overlap is larger than 1/V: D1/T1 in [2, 8].
* P2: D1 still short of the target by more than a factor 3 in every band (so no trial passes).
* P3: D4 > D1 (diagonal pairs overlap more).
* Each result is reported against eps and against eps_L (the ratio needed/eps_L is the budget-independent statement).
