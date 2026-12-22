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

## Addendum 1: does the light-sector cell count already stagger? (preregistered)

Script `light_k0.py`, witness `light_k0.json`. The test covers 57 non-bulk nuclides with both neutron neighbours in
the model and in AME. The values are three-point neutron gaps Δ⁽³⁾ in MeV, medians:

| Centres | K0 (light pairing off) | P (production) | AME (label) | n |
|---|---|---|---|---|
| odd N | **−0.196** | 1.484 | 1.279 | 28 |
| even N | 1.066 | 2.609 | 3.703 | 29 |

⁴He: P 29.103, K0 26.558, AME 28.296 MeV.

* **P1 failed.** At odd-N centres, the light-sector cell count without the added term has no pairing staggering:
  −0.20 against AME's +1.28.
* **P2 failed, so this is not a double count.** The light (3/2)w_tet/√A term supplies essentially all of the
  odd-centre staggering. With it, production's 1.48 is within 16 % of AME.
* Removing it puts ⁴He 1.74 MeV below AME, and the arm_4 Q_α median goes from 17.9 % to 68.0 % (from the producer's
  own printout).

**What it means.** The light pairing reading is doing real work, and the corpus cell count does not already carry it.
Production's light map is a smooth polynomial in Z for most light nuclides, so it does not show the exponent-0
staggering that qou-hkab finds in exact traces. Feeding those exact traces into the light map would be a separate
construction, and the owner's call. The pairing scale stays a reading. Both derivation routes tried here (on-shell
BCS, and a double count) fail. Nothing is wired.
