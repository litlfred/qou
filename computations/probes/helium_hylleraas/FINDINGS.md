# Helium Hylleraas probe: findings

2026-12-15, run once after PREREGISTRATION.md (commits 316149b3e, f7e27c619). Witness:
`helium-hylleraas.witness.json`. Exact rational matrices, eigenvalues at 50 digits (mpmath).

| ω | terms | best ζ | E_ω (Hartree) | E_ω − E_ref |
|---|---|---|---|---|
| 0 | 1 | 27/16 | −2.84765625 (= −729/256) | 5.6e-2 |
| 1 | 3 | 29/16 | −2.891232302 | 1.2e-2 |
| 2 | 7 | 29/16 | −2.903425790 | 3.0e-4 |
| 3 | 13 | 15/8 | −2.903639368 | 8.5e-5 |
| 4 | 22 | 33/16 | −2.903713747 | 1.1e-5 |
| 5 | 34 | 17/8 | −2.903720958 | 3.4e-6 |
| 6 | 50 | 9/4 | −2.903723697 | 6.8e-7 |
| 7 | 70 | 37/16 | −2.903724105 | 2.7e-7 |
| 8 | 95 | 39/16 | −2.903724305 | 7.2e-8 |

E_ref = −2.903724377034 (computed, Schwartz 2006), used only for scoring.

## Predictions

1. **Pass.** ω = 0 gives −729/256 exactly at ζ = 27/16, the Lean value of
   `QOU.Observations.HeliumScaleBalance.helium_balance_of_moments`.
2. **Pass.** E_ω decreases at every step, and every E_ω lies above E_ref.
3. **Pass.** E_3 = −2.90364 < −2.9030, and |E_8 − E_ref| = 7.2 × 10⁻⁸ < 5 × 10⁻⁶
   (seven significant digits).

No best ζ landed on a grid edge, so the edge rule was not used.

## Exact certificate

`certify.py` rebuilds each (H, S) exactly and applies Sylvester's law of inertia to H − E S by
an exact LDLᵀ over the rationals. For every ω, H − lo·S has no negative pivot and H − hi·S has
one, with hi − lo = 10⁻¹²; so each E_ω lies in an exact rational interval of width 10⁻¹²
(recorded in the witness under `exact_certificates`). The 50-digit eigenvalue only proposes
the interval and selects ζ.

## Reading

Given the two-electron Hamiltonian (named input in the preregistration), the variational
bound converges to the nonrelativistic helium energy, from above, with exact rational matrices.
No CAL constant and no α enter; the result is a pure number in Hartree units. The gap to the
measured ionisation energy (finite nuclear mass, relativistic and radiative terms) is not
addressed here.
