# q-deformed vortex ring energy (preregistration, 2026-12-06)

Issue #12564. Owner request 2026-12-06: *"Adding the missing Q-Ring energy"*. Committed before any test is computed.

## Literature first
- Classical ring: Lamb, *Hydrodynamics* §163; Saffman 1992, *Vortex Dynamics* ch. 10 (bibliography key `saffman1992`). E = ½ρΓ²R(ln(8R/a) − κ), κ = 7/4 for a uniform-vorticity core, κ = 2 for a hollow core. Not held in `library/`: ring formula quoted from memory of the standard result; to be checked against the text before it enters any block.
- Superfluid ring: Roberts & Grant 1971 (Gross–Pitaevskii core, constant reported near −1.615). Not held; unverified.
- Corpus: rem:vortex-intensity-modes (q-Kelvin frequency, ln_q(L/a_q)); rem:geodesic-vortices (𝓔_q[γ₀] ∝ m); rem:vortex-reconnection (pair threshold 2𝓔_q[ϱ_min]). No q-ring energy found by grep of fluid-dynamics/.

## What is to be defined
A q-ring energy 𝓔_q^{ring}(R) built only from the corpus's q-constants (c_q = 1/(q−1), ħ_q = 1 − q⁻¹, Γ_q), with no fitted core constant.

## Tests (each stated before it is run)
- **R1 (classical limit).** As q → 1 the q-ring energy reduces to ½ρΓ²R(ln(8R/a) − κ) for some κ. Prediction: the limit exists only if the q-cutoff a_q is tied to a; the constant κ is then fixed by the core model, not by q.
- **R2 (pole).** Prediction: any q-ring energy in which ln(8R/a) is replaced by a q-log has a pole of order 1 at q = 1 in the cutoff term, matching the pole order T4 found for E₀. If it does not, the ring is not the source of E₀'s pole.
- **R3 (dimension).** Prediction: 𝓔^{ring} has the dimension of energy only with Γ having dimension L²/T. Checked by the same Buckingham argument as E0PlanckReading.
- **R4 (mass identity).** Prediction: no relation 𝓔^{ring} = m_e c_q² follows without an extra choice; if one does, it is reported as a choice.

## Labels
R1–R3 are exact algebra (Derived once computed). Any link from the ring energy to E₀ or to m_e is a Reading. No MeV value is scored. Nothing here changes a number in the paper.
