# Preregistration: harmonic normal-mode ratios (bean qou-zf3d), written 2026-12-11 ~19:20Z

Context: Carl asked to check electrical-network spectral properties (MathlibExt/Electrical). Normal modes are the
spectrum of the mass-weighted spring Laplacian; reducing out translations/rotations is a Kron / Schur-complement step,
and within a symmetry block the product of squared frequencies is det(F) det(G) (Wilson GF). When a block is 1x1, or for
the product over a block, the force constants cancel between isotopologues (Teller-Redlich product rule).
Disclosure: before writing this file I did a rough mental estimate of route H2 at 104.5 deg. No script had been run.

Hypotheses used: Born-Oppenheimer (isotopologues share one force field) and harmonic modes. Masses: atomic masses
(comparison script only; QOU m_p/m_d differences are far below the tolerances). Measured values only in the script.

## Observables and routes (all reported, none chosen by miss)
- H1 CO2 13C/12C: nu3 (Sigma_u, 1x1) and nu2 (Pi_u, 1x1) ratios, both predicted sqrt((mu_O + 2 mu_C')/(mu_O + 2 mu_C)), force-free.
- H2 D2O/H2O nu3 (B2, 1x1): sqrt((mu_D + mu_O(1 - cos a))/(mu_H + mu_O(1 - cos a))), force-free given the angle a.
  Angle routes: H2a QOU master-table angle 104.7195 deg (Conditional, Kutzelnigg route); H2b tetrahedral theta_0 = arccos(-1/3) (derived base angle).
- H3 D2O/H2O A1 product (nu1 nu2)_D/(nu1 nu2)_H = sqrt(det G_D / det G_H), force-free given a; same two angle routes.
- H4 12CO2 nu3/nu1 with the bare spring-chain Laplacian (equal bond springs, no bond-bond coupling): sqrt(1 + 2 m_O/m_C). Selected route (assumes no interaction constant).
## Pass tests
Compared with measured fundamentals (HITRAN/NIST band centres). Tolerance 2 % (anharmonic H/D difference ~1-2 %), and 0.3 % for
H1 (heavy atoms, small anharmonic change). CO2 nu1 is Fermi-mixed; for H4 use the unperturbed nu1 ~ 1337 cm^-1 and report the miss only.
