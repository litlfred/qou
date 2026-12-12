# H2 bond length and force constant: route, units, and a classical baseline (2026-12-12, issue 13793)

Scope (a), Conditional readings only. Preregistration: `2026-12-12-bohr-ring-baseline-preregistration.md`. Probe: `fsh-guts/retired-probes/diatomic/computations/probes/h2_bohr_ring_baseline_probe.py (retired 2026-12-12, branch cat/cat-harness/fsh-guts)`.

## How the corpus fixed other scales (read first)
- Energy: E_h = m_e alpha^2 from the e-hartree derivation (predicted-spectra/e-hartree-categorical-derivation.md, scored in ACCURACY.md via the Rydberg row). Molecular binding unit E_mol = E_h/[2]_q^2 (computations/h2-molecular-binding.py).
- Mass and reduced mass: proton pin m_p/m_e (an input), mu = m_p/2.
- Springs: HookSumElasticity, Kron conductance stiffening, V(c) = (q^c - q^-c)^2 family (spring audit 2026-12-03). At real q the fusion and braid directions are anti-springs; positive stiffness appears only as on-site terms.
- Lengths: nuclear sector uses lambda_pi and the Cook spacing (one free datum d). No molecular length is derived.

## Units
Only two scales exist once m_e, hbar, c and the derived alpha are fixed: a0 = lambda_C/alpha and E_h = m_e c^2 alpha^2. Everything for a diatomic is r_e = rho a0, k = kappa E_h/a0^2, B_e = (m_e/mu) E_h/(2 rho^2), omega_e = sqrt(kappa m_e/mu) E_h/hbar. The axiom content is exactly two dimensionless numbers (rho, kappa), and mu comes from the proton pin. Targets from the NIST page: rho = 1.40112, kappa = 0.36919.

## Classical benchmark (no QOU input except alpha and hbar)
Bohr 1913 ring model, 80-digit-free (40 dps) solve. Preregistered; both predictions held.

| Quantity | Model | Measured | Error |
|---|---|---|---|
| r_e (a0) | 1.1007 | 1.4011 | -21.4 % |
| D_e (E_h) | 0.1005 | 0.1745 (recalled) | -42.4 % |
| k (E_h/a0^2) | 0.8747 | 0.3692 | +136.9 % |
| omega_e (cm^-1) | 6774.6 | 4401.2 | +53.9 % |
| B_e (cm^-1) | 98.66 | 60.85 | +62.1 % |

The ring geometry (both electrons midway between protons) is the geometry of the LP-dual ground-state ordering [p1,e2,e1,p2], which is the only link to the strand picture, and it is qualitative. The V(c) stiffness (kappa = 0.0435) misses on the low side, the ring model on the high side.

## Candidate axioms (Conditional readings, not derived)
- (U1) a0 = lambda_C/alpha and E_h = m_e c^2 alpha^2 are the only molecular scales (dimensional claim, checkable).
- (U2) rho and kappa are fixed by q0 and the strand ordering. No mechanism for this is in the corpus. A Lean class would need to carry an equation for rho and kappa, and none exists, so no class was written (a class holding the answer as a field would be a vacuous projection).

## Not done, and what is needed
- No QOU-specific substitution (q-deformed quantisation or coupling) was run: trying several against two targets is selection.
- HD, D2 and H2O were not scored. HD and D2 follow from the same (rho, kappa) by reduced mass only, so they test kinematics. Their NIST pages, and N2, CO, HCl, are needed for the next step (links in the thread message).
- D_e 38297 cm^-1 is recalled and unverified; the supplied NIST page lists no dissociation energy.

## Options for the owner
1. Attempt a derivation of rho from the sub-Planck circuit reading: nuclei as plates of a capacitor C(r) and the shared electron pair as the inductive loop L, with E(r) = Q^2/2C + LI^2/2 and Q, I fixed by the strand ordering. This needs a corpus-fixed C and L, which do not exist yet.
2. Score the ring baseline against HD and D2 once the data is uploaded (kinematic test only).
