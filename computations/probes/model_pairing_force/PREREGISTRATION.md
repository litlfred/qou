# The model's own force between orbits of a finite nucleus: preregistration (2026-12-24)

Bean `qou-r6r0`; issue #18350. Diagnostic only, nothing wired, no parameter chosen, no measured energy used.

## Question

In uniform matter the isospin-1 bond gives almost no pairing (`2026-12-24-isospin-symmetric-symmetry-term-and-pairing.md`). Does it
give more between the valence orbits of a finite nucleus, where the Fermi surface is not sharp?

## Calculation

Force on a pair with spin 0 and isospin 1: `V(r) = −v Ω (12/(4πd²)) δ(r − d)`, `v = b_like/[2]`, `Ω = d³/√2`, `d = 3λ̄_π/2`.
The cost of sharing a site is left out. It is repulsive, so in first order this overstates the pairing.

Orbits: oscillator functions, `ħω = (5/4)(3/2)^(1/3) ħ²/(m r₀²) A^(−1/3)`, `r₀` the FCC radius. `M_jj'` is the matrix element between pairs
of angular momentum 0 in orbits `j` and `j'`. `λ` is the largest eigenvalue of `M` in one shell. For a degenerate shell the odd-even
gap is at most about `λ/2`. The orbits in each shell are the usual ones and are an input:

- protons 82 to 126: 0h9/2, 1f7/2, 1f5/2, 2p3/2, 2p1/2, 0i13/2;
- neutrons 126 to 184: 0i11/2, 1g9/2, 1g7/2, 2d5/2, 2d3/2, 3s1/2, 0j15/2.

At `A = 208`, compare `λ/2` with production's `3 w_tet/√A`.

## Predictions

- **P1** `λ/2` is below half of production's value in both shells.
- **P2** `λ/2` is more than 3 times the uniform-matter figure `G Ω_shell/2` with `G·A = 0.20 MeV`, `Ω_shell` the number of pairs in the shell.

Checks that must pass first: each pair function has norm 1 when integrated over all separations, to 1e-4.
