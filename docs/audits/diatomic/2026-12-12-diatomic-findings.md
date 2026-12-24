# Diatomic vibration and rotation: findings (2026-12-12, issue 13793)

Scope (a), comparison only, Conditional on the stated readings. Preregistration: `2026-12-12-diatomic-preregistration.md` (written before the run). Probe: `computations/probes/diatomic_rotor_vibration_probe.py`; output: `2026-12-12-diatomic-probe-output.json`. All three predictions held.

## Result
No absolute B_e or omega_e for H2 is derived. Each needs one datum the corpus does not supply: r_e for B_e = hbar^2/(2 mu r_e^2), and a force constant k for omega_e. This is the same single free datum found for the nuclear spacing d (Cook audit, 2026-12-05). The LP-dual H2 binding (0.865 eV against 4.478 eV measured) is too far off to serve as a curve.

The two shape statements the corpus does carry both disagree with measurement.

| Quantity | q-rotor / q-ladder at q0 | Classical | Measured H2 | q reading vs measured |
|---|---|---|---|---|
| E_2/E_1 | 3.0437 | 3 | 2.9907 | +1.77 % |
| E_3/E_1 | 6.2204 | 6 | 5.9535 | +4.48 % |
| E_4/E_1 | 10.669 | 10 | 9.860 | +8.20 % |
| E_5/E_1 | 16.584 | 15 | 14.674 | +13.0 % |
| Vibrational spacings | increase with n (2.011, 2.044, 2.099, ...) | constant | decrease (4158, 3916, 3673 cm^-1) | wrong sign |

Reading: [j]_q[j+1]_q grows faster than j(j+1) at real q > 1, while a real molecule's ladder bends below it (centrifugal stretching). The q-number vibrational ladder has increasing spacings, the opposite of anharmonic softening. Both are the anti-spring behaviour recorded on 2026-12-03: restoring forces appear only at |q| = 1. The hydrogen partition function states z_vib = 1 + O(hbar_q^2), so no vibrational ladder is actually derived there; the ladder above is one stated reading, tested because it is the only q-oscillator available.

## Scope classification
Scope (a): these readings of the fibre rotor and oscillator do not reproduce molecular spectra as they stand. No proved invariant excludes a molecular rotor built differently (for example the Hecke braid between two nuclei), so this is not a structural exclusion.

## What is not done
- No ACCURACY.md row: a Conditional row needs a compiled Lean class for the reading, and the comparison is a disagreement. Offered as follow-up if wanted.
- No r_e or k derivation, and no coincidence search (preregistration P4).
- Verified 2026-12-12 against the owner-supplied NIST WebBook H2 page (Huber and Herzberg, X 1Sigma_g+): omega_e 4401.213, omega_e x_e 121.336, B_e 60.8530, alpha_e 3.0622, D_e 0.0471 cm^-1, r_e 0.74144 A. The probes use 4401.21 and 121.34 (rounded); all ratios and conclusions unchanged.

## Open directions (for the owner)
1. Derive r_e from the H4(q) interleaved braid (the equilibrium condition in h2-bond-length-interpretation.md), which would give B_e with no free datum.
2. A force constant from the V(c) = (q^c - q^-c)^2 family at |q| = 1 comparison, treated as a labelled reading.
