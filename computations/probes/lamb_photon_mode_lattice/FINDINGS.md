# Bethe mode density on the aether lattice Z^3: findings

Preregistration `PREREGISTRATION.md`. **Deviation:** it was written at 20:58:00Z, before the probe
code (first written 20:58Z, last edited 20:59:10Z), but its first commit failed on a gitignored
bean path, so it was committed (4cd6ddacdf5) after the run. The predictions were not edited.
Probe `mode_density_probe.py` (exact sympy rationals), output `.out.txt`, witness
`mode-density.witness.json`. Lean `QOU/StandardModel/PhotonModeLatticeTrace.lean`.

## Result

G(omega) / G_0(omega) = 1 + omega^2/8 + 11 omega^4/640 + 281 omega^6/107520 + O(omega^8),
with G_0(omega) = (2 alpha/(3 pi)) omega and omega in units of 1/a, for **both** projectors.

- **P1 held.** The leading term is exactly (2 alpha/(3 pi)) omega:
  4 pi alpha x 4 pi/(2 pi)^3 x 1/2 x 2/3, with the 1/(2 pi)^3 the volume of the dual torus of Z^3.
- **P2 held.** The first lattice correction is omega^2/8, from the isotropic Jacobian.
- **P3 half failed.** The omega^4 integrand is cubic-anisotropic (it carries sum n_i^4), but the
  two projectors give the same series at every order. The reason is exact and now proved in Lean
  (`three_avg_zz`): on a cubic shell, 3 avg(J P_zz) = 2 avg(J) for any polarisation sum of trace 2
  (`trace_transverse`). So the 2/3 is a trace at every frequency, and the lattice enters only
  through the scalar mode density avg(J).
- **P4 (Reading).** The relative correction coefficient is 1/16, so (m_e a)^2/16 < 1e-6 needs
  1/a > 250 m_e, about 128 MeV. The corpus has no value of a in MeV (open datum M1 = U-1, PR 13891).

## Reading

Under the conjecture of bean `qou-joo1`, the Bethe prefactor
2 alpha/(3 pi) = 4 pi alpha x 4 pi/(2 pi)^3 x 1/2 x 2/3 splits into four claims:
1. the modes are the characters of Z^3, so the measure is the dual-torus volume 1/(2 pi)^3 (the
   1/pi);
2. the dispersion is the lattice Laplacian (N65 has the one-axis symbol in Lean);
3. each mode is normalised as an oscillator, 1/(2 omega) (the 1/2; without it the product is
   4 alpha/(3 pi), as a sibling thread's gap analysis points out);
   proved ring-first in `QOU/StandardModel/PhotonModeNorm.lean` (`two_omega_vacuum_variance`;
   `bethe_prefactor_of_cubic_shell` assembles the prefactor with `three_avg_zz`), block
   `prop:photon-mode-norm`, PR 14691;
4. two transverse polarisations: the 2/3 is the transverse trace, exact at every frequency
   (Lean `three_avg_zz`, `trace_transverse`).
Claims 1 to 3 remain to be derived from the photon step. A further premise is that the spacing a is
far below the electron Compton length (P4: 1/a > 250 m_e for a 1e-6 effect). The falsifier is
the scalar density correction omega^2/8 + 11 omega^4/640 + ..., testable once a is fixed in MeV.
Scope (a): one lattice (Z^3). Nothing wired; no paper block changes.
