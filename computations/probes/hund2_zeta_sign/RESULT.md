# Result: Hund's second rule and the spin-orbit sign (bean qou-zf2b)

Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md) (commit 82a9e32218, before the
script). Script: [`hund2_zeta_sign_probe.py`](hund2_zeta_sign_probe.py). Witness:
[`hund2-zeta-sign.witness.json`](hund2-zeta-sign.witness.json). Exact sympy rationals;
no measured value.

## Question 1, Hund's second rule: outcome (a), derived

Term energies of the largest-S terms of l^N are written in the radial Slater integrals
F^k. They are computed exactly from the Slater-Condon diagonal elements and Gaunt
coefficients.

| Shell | Largest-S terms | E(other) − E(Hund-2 term) |
|---|---|---|
| p^1..p^5 | one term each | nothing to choose |
| d^1, d^4, d^5, d^6, d^9 | one term each | nothing to choose |
| d^2, d^8 | 3F, 3P | (15/49) F^2 − (25/147) F^4 |
| d^3, d^7 | 4F, 4P | (15/49) F^2 − (25/147) F^4 |

The d^2 energies agree with the classical forms E(3F) = F0 − 8F2 − 9F4 and
E(3P) = F0 + 7F2 − 84F4, where F2 = F^2/49 and F4 = F^4/441.

Hund's second rule holds exactly when F^4 < (9/5) F^2. This follows from the Coulomb
kernel alone, for every radial function:

- The kernel is r_<^k / r_>^(k+1) = (1/r_>)(r_</r_>)^k.
- Since r_< ≤ r_>, this is pointwise non-increasing in k.
- The weight P(r1)² P(r2)² is non-negative.
- So 0 < F^4 ≤ F^2.

At the worst case, F^4 = F^2, the difference is still (20/147) F^2 > 0, so the
inequality has room to spare. As a check, hydrogenic 3d orbitals give
F^4/F^2 = 15/23 ≈ 0.652 and a difference of 143/16128 hartree.

So for every p and d shell, the largest-L term is the lowest of the largest-S terms.
The assumptions are only:
- one configuration, first order in the repulsion;
- the 1/r12 kernel, which is the corpus's Green function in d = 3.

No condition on the radial function is needed. Within Z ≤ 36, the only atoms where
H2 makes a choice are Ti, V, Co and Ni.

Literature: this matches the classical reading (Condon and Shortley 1935; Slater 1960;
Cowan 1981) that Hund 2 holds for d shells in the physical range of F^4/F^2. The
point here is that the "physical range" is every radial function, because the kernel
forces F^4 ≤ F^2 and the threshold is 9/5.

## Question 2, sign of zeta: outcome as preregistered, narrowed but not derived

By Gauss's law with the 1/r kernel, dV/dr = Q_enc(r)/r². For the nucleus plus any
spherical electron density with fewer than Z electrons inside every finite radius,
Q_enc > 0. So V increases with r. Exact check, He-like (Z = 2, hydrogenic 1s²):
Q_enc(r) = 2(8r² + 4r + 1)e^(−4r) > 0.

The remaining step, zeta_nl = (1/(2m²c²)) <(1/r) dV/dr> > 0, needs the Pauli
reduction coefficient, and that is not in QOU. H-zeta therefore narrows to "the
one-electron spin-orbit term is the Pauli term". It is not derived.

## What changes

- **H2** can move from Selected input to derived. Its conditions are: first order,
  one configuration, Coulomb kernel, for p and d shells.
- **H-zeta** narrows to "the one-electron spin-orbit term is the Pauli term".
- The zf2b scored counts do not change; the predictions are the same.
- Promoting H2 into the paper (rem:shell-filling-rule-aufbau-hund, plus a Lean lemma)
  is a math change and waits on the owner.
