# Preregistration: dn2m stage 6‴, unbound levels from the phase shift (`qou-dn2m`)

- **Date (UTC):** 2026-12-11, committed before the run.
- **Why:** Carl, 20:47Z: "need to derive, not adhoc rules". This replaces stage 6″'s bound test, which used an ad hoc box threshold, and also replaces stage 6′'s "top level < 0" test.
- **Base:** stage 6′ wells, unchanged: one radius r0_fcc, species-resolved E_F, depth E_F,τ + B_pre/A, and for protons the corpus Coulomb ball (Z−1, radius q₀²λ̄_πA^{1/3}). Same test nuclides.

## Level energies (derived; no threshold)

- **E < 0:** the bound eigenvalue (finite differences, as before). Bound states converge exponentially with the box.
- **E > 0:** the level is a resonance of the well. Its energy is where the phase shift δ_l(E) rises fastest, a maximum of dδ_l/dE. This is the Beth–Uhlenbeck relation `g(E) − g_free(E) = (1/π)Σ(2l+1)dδ_l/dE`, the same continuum subtraction (Kruppa 1998) that the corpus shell term uses.
- **How δ_l is computed:** integrate the radial equation outward (Numerov, h = 1/12 fm). Match to the regular and irregular Coulomb functions `F_l(η, kr)` and `G_l(η, kr)` (η = 0 for neutrons) at `r_m = max(R + 12λ̄_π, R_C) + 2 fm`. The width `Γ = 2/max(dδ/dE)` is reported as information.
- **Which level is which:** in each l, the resonances are numbered in energy after the n_b bound states, so the k-th resonance has `n_r = n_b + k − 1`. This is the node count (Levinson).
- **Missing levels:** if a Fermi-shell level has no maximum of dδ_l/dE below 30 MeV, it does not exist in this well. That is reported, and D_F is then undefined for that shell.
- **Numerics, checked rather than chosen:** the energy step is 5 keV, refined to 0.1 keV at each maximum. δ is recomputed at `r_m + 4λ̄_π`; the maximum change in resonance energy is reported.

## Checks

- **W1‴:** every level of each Fermi shell exists (bound, or a resonance).
- **W2:** D_F (weighted l(l+1) slope, ħω units) lies in the chamber (0.020137, 0.025560). Unchanged from stage 6.

Stage 6's outcome rule applies. No AME value is read.
