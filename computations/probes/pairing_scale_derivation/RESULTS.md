# Results: the on-shell BCS pairing gap with the model's like-nucleon contact

Preregistration: `PREREGISTRATION.md`. Script: `onshell_gap.py`. Witness: `onshell_gap.json` (mpmath, no AME, no fit).

**Inputs.** The spacing is d = 2.1207 fm, so the volume per site is v₀ = 6.744 fm³ and the contact strength is
C = b_like·v₀ = 12.109 MeV·fm³. The model scattering length is **a = 0.02324 fm**. With k_F = 1.0774 fm⁻¹ and
ε_F = 24.07 MeV, the phase shift is δ_B = 0.025035, and the K-matrix value δ_K = 0.025029 agrees with it to about 2·10⁻⁴.

| A | ħω (MeV) | Δ_model (MeV) | Production pu = 3w_tet/√A | pu / Δ_model | Comparison label: 4·A^(−1/3) |
|---|---|---|---|---|---|
| 4 | 13.25 | 0.1055 | 5.090 | 48.2 | 2.520 |
| 40 | 6.15 | 0.0490 | 1.609 | 32.9 | 1.170 |
| 100 | 4.53 | 0.0361 | 1.018 | 28.2 | 0.862 |
| 200 | 3.60 | 0.0286 | 0.720 | 25.1 | 0.684 |
| 250 | 3.34 | 0.0266 | 0.644 | 24.2 | 0.635 |

* **P1 held**: Δ_model(100) = 0.036 MeV, in [0.02, 0.06].
* **P2 failed, as expected**: the route falls short of production's gap by a factor of 25 to 48.

**What it means.**
* The route does give the A^(−1/3) law with no free parameter, but at about 1/25 of the size.
* The shortfall is all in the phase shift. A first-order contact built from the like bond has a scattering length of
  0.023 fm. The ¹S₀ channel is near-resonant, with its large scattering length, which a single contact at first
  order cannot reproduce.
* What an on-shell gap needs is a ¹S₀ phase shift of about 0.3 near k_F, and the corpus has no object that gives one.
  The like bond is a binding energy on a lattice, not a scattering amplitude.
* A comparison only, not used: production's 3w_tet/√A and the literature's 4·A^(−1/3) agree within 18 % for A = 100–250
  (1.02 against 0.86, 0.72 against 0.68, 0.64 against 0.63). In that range the reading sits where the microscopic law
  does. Below A ≈ 50 the two laws part, and at A = 4 the gap is 5.09 against 2.52. That is where ⁴He's pairing sits.
* **Verdict: the on-shell route with the model contact fails.** The pairing scale stays a reading. Nothing is wired.

## Related result from another thread (noted 2026-12-22 11:00Z; not part of this preregistration)

Bean qou-hkab, in the "Prove the 3D binding network conjectures" thread, computed exact Markov traces on odd-A bond
graphs for A = 3–8. Their second differences give an odd-even staggering of about ±2.72, nearly constant from A = 4 to
A = 7 (2.713, 2.719, 2.728, 2.730), in the units of that trace. It has no A^(−1/2) fall-off. Its preregistered ±3
failed, while the A-independence check held. (Source: the project file drain-d3-2026-12-22/hkab/RESULTS.md, which is
not in this repo.)
That bears on the "odd-even from the cell count" route. It suggests the discrete light-sector count already carries
its own staggering with exponent 0, separate from the 1/√A reading. That is a double-count question for the light
sector, like the Coulomb one in bulk_coefficients_derived §16. It is not scored here.
