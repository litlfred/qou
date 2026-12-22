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
