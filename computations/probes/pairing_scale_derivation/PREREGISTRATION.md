# Preregistration: the on-shell BCS pairing gap with the model's like-nucleon contact (owner card 2026-12-22 10:34Z, "On-shell BCS, model contact")

Literature: `LITERATURE.md`. Pushed before the script runs. Nothing is wired, and no measured value enters a model number.
Comparisons are labelled as such.

## Route (Ruiz Arriola, Szpigel and Timóteo 2015, arXiv 1507.02475, abstract and eq. 12)
In the on-shell limit, the ¹S₀ gap is Δ(A) = Δε_F · δ(k_F)/π, where Δε_F is the level spacing at the Fermi surface
and δ is the ¹S₀ phase shift, tan δ = −K(k, k)/k. Every input is replaced by the model's own object:

| Paper input | Model object (corpus) |
|---|---|
| ¹S₀ interaction | The like-nucleon bond, read as an S-wave contact V(r) = C·δ³(r) with C = −b_like·v₀. Here v₀ = d³/√2 is the FCC volume per site, and d = (3/2)ƛ_π is the N47 spacing that the gap-3 radii select. |
| δ(k_F) | Born, δ_B = k_F·a with a = M·|C|/(4πħ²), M = m_n_avg; and the exact K-matrix value for that a, δ_K = arctan(k_F·a). |
| k_F | (9π/8)^(1/3)·m_π/ħ, the momentum of production's ε_F,K2 = ħ²k_F²/(2M). |
| Δε_F | Production's light-sector oscillator quantum, ħω = ε_F,K2·(2/(3A))^(1/3). The paper uses 41·A^(−1/3), which is empirical. |

The result is a closed form, Δ_model(A) = ħω(A)·δ/π ∝ A^(−1/3), with no free parameter.

## Predictions
I did a back-of-envelope estimate before writing this, and I declare it here: a ≈ 0.02 fm, k_F ≈ 1.08 fm⁻¹,
δ ≈ 0.025, ħω(100) ≈ 4.5 MeV.
* P1: Δ_model(100) lies in [0.02, 0.06] MeV.
* P2 (the route test): Δ_model is within a factor of 2 of production's bulk gap pu = 3w_tet/√A at A = 100 and at
  A = 200. **I expect P2 to fail by a factor of about 30.** The contact's Born scattering length is two orders of
  magnitude below the ¹S₀ scale, because the ¹S₀ channel is near-resonant and a first-order contact cannot produce
  that.
* Comparison label only: the paper's 4·A^(−1/3) MeV.

## Addendum 1: does the light-sector cell count already stagger? (owner, 2026-12-22 11:05Z, "Keep closing gaps"; pushed before it runs)

This was prompted by bean qou-hkab's result (RESULTS, "Related result"): exact traces on odd-A graphs stagger by about
±2.72 with exponent 0. The light-sector producer adds its own even-even pairing (3/2)w_tet/√A on top of a discrete
cell count, and ⁴He's +(3/4)w_tet is part of that. If the cell count already staggers, the added term counts pairing
twice, as the Coulomb did (bulk_coefficients_derived §16).

**Test.** `light_k0.py` runs the production producer twice, with nothing else changed:
* as is, called P;
* with the light pairing removed, called K0. The two light-only uses of `kramers_scale` (dp_l and ⁴He's
  +kramers/2) are set to 0. The bulk pu = 3w_tet/√A is untouched.

For every non-bulk nuclide whose neutron neighbours N ± 1 exist in the model map and in AME, it computes the
three-point neutron gap Δ⁽³⁾(Z, N) = −((−1)^N / 2)·[B(N+1) − 2B(N) + B(N−1)]. It reports medians at odd-N centres
(the cleaner pairing measure, following Satuła, Dobaczewski and Nazarewicz 1998) and at even-N centres, for K0, for P,
and for AME as a comparison label.

**Predictions** (I have not seen any light Δ⁽³⁾ from the model):
* P1: K0's median at odd-N centres is > 0. The cell count staggers by itself.
* P2, the double-count test: K0's median at odd-N centres is ≥ 50 % of AME's. If it holds, the light 1/√A term is at
  least partly a double count. If it fails, the added term is needed.
* Either way, nothing is wired. A change to the light law would be the owner's ruling.
