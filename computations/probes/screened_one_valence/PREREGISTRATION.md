# Preregistration: a screened zeroth order for one valence electron (Na I, Mg II, K I)

Written 2026-12-19, before any production run of the screened engine. The only
numbers computed before this file are the regression check of the shared engine
(`../third_order_1overz/li_third_order.py`, Li 1s^2 2s at N2 L1 reproduces
E2 = -0.3952155138845027174 and E3 = 0.0387895591059875061 to every printed
digit after the `mf` hook below was added).

## Why

The bare 1/Z route starts every electron in the field of the bare nucleus. For
the sodium sequence it reaches third order and still misses Na I 3s by -75 % and
3p by -150 % ([`../sodium_like_third_order/RESULT.md`](../sodium_like_third_order/RESULT.md)):
at Z = 11 the series terms have not begun to shrink. The diagnostic there asked
for "a start that already screens the valence electron". For the potassium
sequence the bare route has a second problem: the hydrogenic 3d valence orbital
is degenerate with the 3s and 3p core shells, so Rayleigh-Schrodinger
denominators vanish (3p 3p -> 3s 3d) and the theory must be degenerate.

## Literature first

- **Layzer** (Ann. Phys. 8, 271 (1959)) showed that in the 1/Z expansion with the
  bare hydrogenic H0 all configurations with the same set of principal quantum
  numbers and the same parity (a *complex*) are degenerate at zeroth order, so
  first order is the diagonalisation of the electron interaction in the
  complex. For K-like 1s^2 2s^2 2p^6 3s^2 3p^6 3d the complex contains 3s 3p^6 3d^2,
  3s^2 3p^4 3d^3, 3p^6 3d^3 and others; for the 4s and 4p levels the complex
  includes 3d^2-type core excitations of the n = 3 shell. That is the degenerate
  perturbation theory the bare K-like route needs.
- **Dalgarno** and coworkers (Dalgarno and Stewart; the screening-perturbation
  literature summarised in the NASA reports found in the search) replaced the
  bare H0 by a screened one-electron Hamiltonian so that the expansion parameter
  is the residual interaction, not the whole of 1/r_ij. A Hartree-Fock potential
  of the N-1 electron core is the parameter-free version of that screening.
- **Kelly** (Phys. Rev. 136, B896 (1964)) and **Johnson, Idrees and Sapirstein**
  (Phys. Rev. A 35, 3218 (1987)) set up many-body perturbation theory for alkali
  atoms on the V^{N-1} Hartree-Fock potential of the core. Then the zeroth plus
  first order removal energy is minus the Hartree-Fock valence eigenvalue
  (Koopmans), and the second-order term is core polarisation. Safronova, Johnson
  and Derevianko (arXiv:physics/9906044, Table I) give for K 4s, relativistic:
  zeroth order 32370 cm^-1, second order 35104, third order 34655, against
  35010 (so second order overshoots by 0.27 % and third order undershoots by 1.0 %).
  This route is standard; it is new to this corpus, not to physics.

## Model

H0 = sum_i (h_i + U(r_i)), h = -nabla^2/2 - Z/r, with U the nonrelativistic
Hartree-Fock (direct minus exchange) potential of the closed core alone
(1s^2 2s^2 2p^6 for Na I, Mg II; 1s^2 2s^2 2p^6 3s^2 3p^6 for K I), determined
self-consistently in the same exact-integral Slater-type basis as the bare route
(Roothaan form). Perturbation V' = sum 1/r_ij - sum U. Nothing is fitted: U is
fixed by the variational principle on the core, with no parameter.

The removal energy of valence orbital v is
IP = -eps_v - DeltaE2 - DeltaE3, with DeltaEk = Ek(core + v) - Ek(core), both
Rayleigh-Schrodinger on single determinants in the same basis, using the shared
engine with f_pq replaced by f_pq - U_pq (the `mf` hook: the mean field of the
valence electron only). Units: the engine works in Z-scaled units with every
electron-electron integral multiplied by 1/Z; physical energies are Z^2 times.
Nonrelativistic; NIST level energies enter the comparison column only. The
fine-structure J levels are averaged with weights 2J+1 before comparison.

## Gates

- **G0.** The engine with the hook unused reproduces its earlier bare results
  (checked above).
- **G1.** Hartree-Fock eigenvalues reach the literature nonrelativistic values to
  3e-4 hartree: Na 3s -0.18203, K 4s -0.14749 (the K value is the relativistic
  32370 cm^-1 of the table above, which differs from the nonrelativistic one by
  less than 1e-4). This tests the basis, not the physics.
- **G2.** DeltaE2 changes by less than 5 % between the two largest bases or
  partial-wave cut-offs run, after the L-tail extrapolation.
- **D1.** In the K I 3d second-order sum no denominator is smaller in magnitude
  than 0.1 hartree: the screened H0 lifts the degeneracy that forces degenerate
  perturbation theory on the bare route, and ordinary RS theory is legitimate.

## Predictions (relative error of the removal energy against NIST)

- **S1.** Na I 3s: zeroth plus first order (-eps_v) is between -4.5 % and -3 %;
  with second order the error is below 1 % in magnitude.
- **S2.** Na I 3p: with second order, below 1.5 %.
- **S3.** Mg II 3s and 3p: with second order, below 1 %.
- **S4.** K I 4s: with second order, below 1.5 %.
- **S5.** K I 3d: with second order, below 5 % (3d core polarisation is large;
  Hartree-Fock alone misses by about 10 %).
- **S6.** For Na I 3s, 3p and Mg II 3s, 3p the screened second-order error is
  smaller than the bare third-order error (-75 %, -150 %, -19 %, -31 %).

Third order on the screened start is run where the basis allows and is reported
without a prediction (for K the literature shows it moves away from experiment).

## Decision rule

If G1, G2 and D1 hold and S1 to S6 hold, the screened second-order route is
recorded as the zeroth order of record for neutral and near-neutral one-valence
atoms in this corpus, with the bare 1/Z route kept for Z >= 16. Each failure is
recorded with its size as a scope-(a) negative. If G1 fails, the basis is
enlarged and no number is reported until it holds. The bare K-like route still
needs Layzer-complex degenerate theory; that is not attempted here and stays
open.
