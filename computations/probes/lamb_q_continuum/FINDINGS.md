# q-Gamma continuum weight for the Bethe log: findings (negative, stronger than predicted)

Preregistration `PREREGISTRATION.md` (pushed before the probe). Probe `q_continuum_probe.py`.
Deviation: the probe ran at q = q0, 1.05, 1.02 instead of 1.01, 1.001 (the q-product converges
too slowly at those q); this does not matter, see below.

## Result
The construction is not defined at any q > 1. The weight ratio |Gamma_p(1 + i eta)|^2 /
|Gamma(1 + i eta)|^2 at q0 (eta = 1/k): 1.05 (k = 1), 1.23 (0.5), 3.6 (0.2), 176 (0.1),
9.6e8 (0.05), 8.6e55 (0.02). The classical weight decays like 2 pi eta e^{-pi eta}; the q-weight is
periodic in eta (period 2 pi / ln q0 = 59.4) and returns to order one. Multiplied into the
continuum density, the threshold region k -> 0 grows like e^{pi/k}, so the moments diverge
(the probe's output, ln k0 = 0 and TRK of order 1e45000000, is that divergence, not a value).
- P1 (limit q -> 1): not testable, since every q > 1 diverges; the limit is pointwise, not uniform.
- P2, P3 (more than 1 % shift, TRK off): "held" only vacuously.

## Reading
The e^{-pi eta} decay of the so(2,1) Gamma weight is what a real-q q-Gamma cannot reproduce:
at real q the q-Gamma is periodic along the imaginary direction. Decay in that direction is the
property of the double sine at |q| = 1 (the modular double), which the previous probe showed q0
does not reach. So neither q-object, at real q0 or at |q| = 1, carries the hydrogen continuum.
Consistent with kappa = 1: the q-structure is invisible in the atomic Lamb loop, and k0 stays
the classical Coulomb value 2.98412855576549761. Nothing wired.
