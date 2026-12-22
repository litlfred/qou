# The photon mode norm 1/(2 omega): findings

Preregistration `PREREGISTRATION.md` (commit before any code). Probe `photon_mode_norm_probe.py`
(exact sympy), output `photon_mode_norm_probe.out.txt`. No deviation from the preregistration.

## Result: all five predictions hold
- **P1.** 4 omega^2 phi(Q^2) = 2 omega for every ring-level vacuum, with no hypothesis on omega;
  2 omega phi(Q^2) = 1 when 2 omega is a non-zero-divisor. Truncated Fock matrices (n = 3, 4, 6)
  give <Q^2> = 1/(2 omega) exactly.
- **P2.** 4 phi(P^2) = 2 omega and 4 phi(P^2 + omega^2 Q^2) = 4 omega (zero-point energy omega/2).
- **P3.** a a* - a* a = 2 omega for a = omega Q + i P, a* = omega Q - i P.
- **P4.** e^2 = 4 pi alpha, 3T = 2, 2 omega N = 1 and 2 pi^2 rho = omega^2 give
  3 pi G0 = 2 alpha omega. With N = 1 instead, G0 = (4 alpha/(3 pi)) omega^2: wrong power and twice
  the coefficient.
- **P5.** int_0^inf (omega^2/(2 pi^2)) e^{-t omega^2} d omega = (4 pi t)^{-3/2}, the d = 3 value of
  the lattice local CLT limit of PR 14465.

## Lean (sorry-free; axioms propext, Classical.choice, Quot.sound)
- `QOU/StandardModel/PhotonModeNorm.lean` (ring-first: any R-algebra, no order, no root, no q):
  `ladder_comm`, `four_omega_sq_vacuum_variance`, `two_omega_vacuum_variance`,
  `four_vacuum_momentum_variance`, `four_vacuum_energy`, `bethe_prefactor_assembly(_cleared)`,
  `bethe_prefactor_of_cubic_shell` (the 2/3 from `three_avg_zz`, PR 14420, now on main).
- `QOU/Transcendental/StandardModel/PhotonModeDensityHeat.lean`: `heat_transform_mode_density` (P5).
- `QOU/Transcendental/StandardModel/PhotonModeDensityLatticeCLT.lean`:
  `lattice_return_matches_mode_density`, t^{3/2} (K_{Z^3}(t;0,0) - heat transform of rho) -> 0, from
  `tendsto_lattice_local_clt` (PR 14465, now on main).
- `QOU/Transcendental/StandardModel/PhotonBethePrefactorBridge.lean`: `bethe_prefactor_of_bridge`,
  over C: vacuum + [Q, P] = i + 3T = 2 + 2 pi^2 rho = omega^2 give 3 pi (4 pi alpha) T rho <Q^2> = 2 alpha omega.

## What 2 alpha/(3 pi) now rests on
Of the four claims in the PR 14420 FINDINGS: claim 3 (the 1/(2 omega)) is proved here, claim 4 (the
2/3) is `three_avg_zz` on PR 14420. Claims 1 and 2 (the modes are the characters of Z^3 with the
Laplacian dispersion, so the density at small omega is omega^2/(2 pi^2)) enter only as the named
premise `hρ`. Its heat transform is the leading term of the Z^3 return kernel (proved); the converse is the Karamata
Tauberian step, and the identification of the modes is the conjecture of bean `qou-joo1`. Neither
is proved. Nothing wired; no paper block changes; no measured value.

Proposition block `prop:photon-mode-norm` (brings-surface, photon section), owner card 2026-12-15.
