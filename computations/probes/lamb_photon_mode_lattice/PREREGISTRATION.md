# The Bethe mode density on the aether lattice Z^3 (preregistration)

2026-12-14. Written and pushed before any code for this probe exists. Owner card, thread "Write
the Lamb shift paper remark": *"Aether as photon mode lattice"* on "Which route should the Lamb
search take for the 1/pi loop measure?". Tracking bean `qou-joo1` (the conjecture).

## Literature (first)
- The Bethe prefactor: delta E = (2 alpha / 3 pi) sum_n |p_0n|^2 (E_n - E_0) ln(K / |E_n - E_0|)
  (Bethe 1947; Bethe and Salpeter section 19). Its 2 alpha/(3 pi) is
  (4 pi alpha) x (4 pi / (2 pi)^3) x (1/2) x (2/3): Gaussian charge, the 3D Fourier measure on the
  photon sphere, the 1/(2 omega) of a mode, and the transverse polarisation sum averaged over
  directions.
- Lattice photons: non-compact lattice QED on Z^3 has omega^2(k) = sum_i 4 sin^2(k_i/2) and
  transverse projector delta_ij - K_i K_j / K^2 with K_i = 2 sin(k_i/2) (Rothe, Lattice Gauge
  Theories, ch. 2 to 5, recalled). Lattice corrections to the Lamb shift are not standard
  literature; none found.
- Corpus: N64 (long-wavelength effective action of the fixed-q0 lattice, no a -> 0 limit), N65
  (xi/a = 1/ln q0, the Laplacian symbol 2 - z - z^{-1}, Lean
  `QOU.Units.NaiveLatticeContinuum.laplacianSymbol_at_q`), PR 14311 (exact Dirichlet-chain vacuum
  sum). The physical spacing a in MeV is the open units datum M1 = U-1 (PR 13891).

## Conjecture under test (bean qou-joo1)
One-photon modes = characters of Z^3 (dual torus T^3, measure d^3k/(2 pi)^3), omega^2 the lattice
Laplacian symbol, two polarisations transverse to K. Main choice: projector built from K. Secondary
(reported, not selected): projector built from the continuum direction k/|k|.

## Quantity
G(omega) = (4 pi alpha) int_{T^3} d^3k/(2 pi)^3 delta(omega - omega(k)) (1/(2 omega(k))) P_zz(k),
the coupling-weighted density of photon modes seen by a z-dipole, in lattice units (a = 1).
Continuum: G_0(omega) = (2 alpha / 3 pi) omega. Computed exactly as a series in omega^2 by
changing variables to K (Jacobian prod_i (1 - K_i^2/4)^{-1/2}) and using the exact sphere moments
<n_x^{2a} n_y^{2b} n_z^{2c}> = (2a-1)!!(2b-1)!!(2c-1)!!/(2(a+b+c)+1)!!; valid for omega < 2.

## Predictions
P1 (leading term). G(omega) = (2 alpha/(3 pi)) omega (1 + O(omega^2)) exactly: the 1/pi and the
  2/3 come out of the dual-torus measure and the transverse trace, with no further input.
P2 (first correction, main). G(omega)/G_0(omega) = 1 + omega^2/8 + O(omega^4): at order omega^2
  the Jacobian is isotropic (sum_i n_i^2 = 1) and the K-projector has no correction.
P3 (anisotropy). The omega^4 coefficient is a rational that is not isotropic-only: it depends on
  the cubic moment sum_i n_i^4, so it differs between the main and secondary projectors.
P4 (consequence, labelled Reading). With a cutoff omega_max = m_e (electron mass, the Bethe
  matching scale) the relative correction to the high-energy part of the Bethe integral is
  (m_e a)^2/16 + O((m_e a)^4); it stays below 1e-6 only if 1/a > 250 m_e (about 128 MeV). No
  value of a is assumed; the bound is reported against the open datum M1.

Exact arithmetic (sympy rationals); no quadrature, no float. Scope (a): one lattice (Z^3), two
projectors. Nothing wired; no paper block changes.
