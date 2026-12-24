# Preregistration: can the nearest-neighbour length d (and the bond energy map) be derived? (bean qou-mbfv)

Committed before any code. Scope (a) unless a check below says otherwise. Nothing is wired. AME2020 never enters; no measured value enters any computed quantity. Literature values (r0 A^(1/3), Nolen-Schiffer, HO size) are comparison text only.

## Premises (all corpus, none fitted)
- lambda = hbar c / m_pi (CAL-3 proxy), q0 (proton pin), a = lambda/k bond range (CrossingStrandBondRangeHypothesis, owner-ruled, k = 2 production).
- FCC packing of spacing d; Yukawa-folded uniform FCC ball charge (surface_width_probe, FRDM shape); ruled Coulomb cell c(3) = q0^2 (CellFibreSteps, Conditional).

## Routes to a value of d (lengths in units of lambda)
- R0: asserted d = 3/2.
- R1 (contact plus bond range): d_k = 1 + 1/k, a premise "two nucleons touch at one Compton length and the bond range is added". k = 2 gives 3/2.
- R2 (cell consistency): d* solves c_eff(A=3; d, a = 1/2) = q0^2, i.e. the strand-pair fold reproduces the ruled cell. Data free.
- R3 (q-power): d = q0^n for integer n (q0^4 = 1.518 is a near coincidence; selection hazard, reported not endorsed).

## Predictions
- P1: d* from R2 lies within 3 % of 3/2 (from the 0.83 % c_eff miss and c_eff roughly proportional to d).
- P2: d* differs from q0^4 and from 3/2 by more than 0.5 % each, so no two routes coincide exactly; hence no derivation is established (scope (a)).
- P3: In the family R1 with a = 1/k consistent, only k = 2 is within 5 % of reproducing q0^2 at A = 3 (k = 1, 3 are not).
- P4: The energy-to-length map E = hbar c / L gives bond energies 2 m_pi c^2 (L = a) and (2/3) m_pi c^2 (L = d = 3/2 lambda). An oscillator hbar omega needs a mass; the only data-free statement is its ratio to m_pi c^2 in terms of m_N/m_pi, so a data-free numerical hbar omega is NOT derivable (expected negative).
- P5: Sensitivity: the heavy mirror median error of the site sum (PR 11819) as a function of d, over d in [1.3, 1.7], has its minimum within 10 % of 3/2 for the preregistered smearing arm. (Diagnostic only; choosing d by this minimum is a fit and is not proposed.)

## Disposition
If P1 holds and P2 holds: report that 3/2 is consistent with, but not derived from, the cell and strand-pair premises; name the missing step. No wiring.
