# Preregistration R25: depth n as the q^k tower level where the vertex operator resonates
Carl 21:09Z (relayed): "vibrational depth -> where vertex operator activates on q^k tower is resonant frequency in
dispersion function. each q-step pushes things up tower. does that work?"
Table used (thread "Align vertex operators with dispersion shapes", table.md): the mode index m disperses at rate q^m
(Chebyshev, constant coefficients); the level index n at rate q^(2n) (little q-Jacobi).
Reading: the vibrational mode sits a number of q-steps below the electronic resonance. Born-Oppenheimer fixes the
frequency ratio electronic/vibrational as (mu/m_e)^(1/2). Each q-step multiplies frequency by the dispersion rate.
 (a) mode index, rate q0 per step: q0^n = (mu/m_e)^(1/2), n = ln(mu/m_e)/(2 ln q0).
 (b) level index, rate q0^2 per step: q0^(2n) = (mu/m_e)^(1/2), n = ln(mu/m_e)/(4 ln q0).
Ladder: twist ladder x = 1/(n+2) (Lean twistLadder_shape, PR 13600).
Tests (pass < 10 %): x for H2 (0.02757), D2 (0.01984), HD (0.02404) (same targets as R15).
Structural test (S): Morse/BO needs n + 2 proportional to mu^(1/2), so (n_D2 + 2)/(n_H2 + 2) = sqrt(mu_D2/mu_H2) = 1.4135.
Disclosure (heavy contamination): before writing this file I computed reading (a) in my head for H2 (n about 32.7,
close to the n = 32.5-33.9 already found in R15/R22) and for D2 (about 36, against the about 48.7 that BO needs). So I
expect (a) to pass for H2 and fail for D2 and the structural test. I did not pre-compute (b). The readings were fixed
from the table's two rates, not from these numbers.
