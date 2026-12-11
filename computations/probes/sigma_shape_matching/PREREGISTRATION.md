# Preregistration: can σ be derived by matching law H's shape to the wired q-Hankel shapes?

Written 2026-12-11, before any code for this test exists or runs. Beans qou-usft, qou-fcct.

## Why

Law H (audit 2026-12-05) uses a Helm density, a sharp FCC sphere folded with a Gaussian
σ. Its σ = 0.5879 λ̄_π comes from the Conditional anchor c(3) = q₀². The corpus
already has derived charge shapes: the q-Hankel 0s density (f = 0.520011, A ≤ 4) and the
p-shell f(Z) for Z = 3..8, wired in `computations/coulomb_energy.py`. Here
f = E_C·r_rms/Q² is the dimensionless shape factor. If a Helm density with the same
f exists, then f fixes σ/R₀ with no size anchor, and c(3) becomes a prediction.

## Known end points (no computation)

- Uniform ball: f = (3/5)^{3/2} = 0.46476.
- Pure Gaussian (R₀ → 0): f = √3/(2√π) = 0.48860.

Both are below the q-Hankel values (0.520 at A ≤ 4, about 0.509 at Z = 8, per D10).

## Checks (exploratory scan; Helm energy by Fourier integral)

- **M1:** the Helm shape factor f(σ/R₀) stays at or below 0.4886 for every σ/R₀ ≥ 0
  on a scan from 0 to 20. If M1 holds, no Helm σ reproduces any wired q-Hankel shape:
  shape-matching cannot derive σ, and law H's Gaussian surface is the wrong family for
  the derived densities.
- **M2 (only if M1 fails):** solve f_Helm(σ/R₀) = 0.520011 at A = 3 and
  = f_p(8) at A = 16. Report both σ, and the predicted c(3) next to q₀². σ counts as
  derived if the two agree within 15 %.

The Helm energy scan uses mpmath quadrature. It is an exploratory diagnostic, kept out
of the tree under the non-exact ratchet; only the result and the end-point algebra are
recorded in the repo.
