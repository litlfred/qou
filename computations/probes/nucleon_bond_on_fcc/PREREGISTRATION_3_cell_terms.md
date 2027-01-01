# Triangle and tetrahedron terms that vanish on neutrons

Written 2026-12-27, 17:00 UTC, before any run. Exploratory. No measured value in any run; the measured helium/deuteron ratio (12.7, quoted in audit 2026-12-27-spin-isospin-pair-ratio) was already known to me, so it cannot be a blind test. No strength is adjusted to it.

**Base:** the ruled bond, V per touching pair with isospin 0 and spin 1.
**Added (choices):** W3 for each triangle of touching nucleons with isospin 1/2; W4 for each tetrahedron with isospin 0.
- **C1:** W3 = rho V, W4 = rho^2 V with rho = sqrt([2][3]/[4]) = 1.2204, the ratios of today's code to its pair strength. Copying them onto this bond is a choice. Hinge terms left out.
- **C2:** W3 = rho V, W4 = 0.

## By hand
- H6. A term on three nucleons that uses isospin only, keeps isospin symmetry, treats the three alike and is real and even under time reversal is a constant plus a multiple of the projector on isospin 1/2. That projector equals (e01 + e12 + e02)/3. So a triangle term is the pair bond counted again, only where all three touch. The constant is fixed to 0 by neutrons (isospin 3/2).
- H7. Neutrons alone feel none of these terms, at any number.
- H8. At A = 4, isospin 0, every triangle has isospin 1/2, so the terms simply count triangles and tetrahedra: a closed tetrahedron gets 3V + 4W3 + W4 (9.37 V for C1, 7.88 V for C2).

## Expectations
- G1. C1 and C2: four nucleons are bound at V/K = 7, where a deuteron is not.
- G2. C1: at V/K = 9 to 12, E4/E2 (E2 on the infinite lattice) is above 10.
- G3. C1: a fifth nucleon is not bound at V/K = 8 (64 sites).
- G4. C1: three nucleons are bound at V/K = 8.
