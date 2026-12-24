# Helium ground state by Hylleraas Rayleigh–Ritz: preregistration

2026-12-15. Written before the probe first runs. Amended the same day, still before any run,
after an independent review (input named, t-range, grid edge, digit criterion). Thread "Derive the Lamb 11/24 and helium".

## Question

Given the two-electron Hamiltonian H = Σᵢ(−½∇ᵢ² − Z/rᵢ) + 1/r₁₂ in Hartree units (kinetic
term the quantum pressure of the wavefunction on the six-dimensional configuration space,
attraction and repulsion the Green function of the three-dimensional Laplacian, spin singlet),
how close does an exact-arithmetic variational calculation
come to the nonrelativistic helium ground state, and does it converge?

**Input, named.** This Hamiltonian is an input. It is more than the one-scale functional of
`QOU.Observations.HeliumScaleBalance`, which is its restriction to a `1s²` product state:
correlated trial states need the full configuration-space kinetic term, and the
density-level pressure reading of `PressureGreenCoulomb` is not claimed to cover them.

## Method (fixed in advance)

- Coordinates s = r₁ + r₂, t = r₁ − r₂, u = r₁₂; volume element π² u (s² − t²) ds dt du on
  0 ≤ t ≤ u ≤ s (Hylleraas 1929). The full range is −u ≤ t ≤ u; the basis is even in t, so
  restricting to t ≥ 0 halves both S and H and leaves every E unchanged.
- Basis φ_{abc} = s^a t^{2b} u^c e^{−ζ s} with a + 2b + c ≤ ω, for ω = 0, 1, 2, …, 8;
  ζ fixed rational per ω, chosen from the grid {k/16 : 24 ≤ k ≤ 64} by the lowest bound at
  that ω (the grid search is part of the method, not a fit to any measured value). If the best
  ζ lands on a grid edge, the grid is extended by 8 steps on that side and this is recorded.
- Overlap, kinetic (pressure) and potential matrices are integrals of polynomials times
  e^{−ζ s}, all equal to rationals via ∫ s^n e^{−as} ds = n!/a^{n+1}. They are computed in
  exact rational arithmetic (Python `fractions`).
- The bound E_ω is the smallest root of det(H − E S) = 0, isolated by Sturm sequences or
  bisection to 30 significant digits (mpmath, if available; otherwise exact bisection on the
  rational polynomial).
- Z = 2, energies in Hartree units E_h = κ²/(2τ); no CAL constant and no α enters.

## Predictions

1. ω = 0 reproduces the Lean value −729/256 = −2.84765625 exactly, at ζ = 27/16.
2. E_ω decreases monotonically in ω (Rayleigh–Ritz), and every E_ω lies above the
   reference value below.
3. E_3 is below −2.9030 and E_8 agrees with the reference to at least 6 significant digits, i.e.
   |E_8 − E_ref| < 5 × 10⁻⁶ E_h. Only this prediction tests anything beyond the maths;
   1 and 2 are consistency checks.

Reference (computed, not measured): −2.903724377034… E_h (Pekeris 1959; Schwartz 2006,
arXiv:math-ph/0605018). It is used only to score predictions 2–3, never as an input.

## Pass / fail

- Prediction 1 fails: the matrix elements are wrong; stop and fix before anything else.
- Prediction 2 fails: a matrix element or the eigen-solver is wrong.
- Prediction 3 fails with 1–2 passing: report the convergence as found; the basis is too
  small, not the model wrong.

## Not in scope

Comparison with the measured ionisation energy (needs finite nuclear mass, mass polarisation,
relativistic and radiative corrections, and the CAL-1 unit). That goes in a comparison block,
never in a proof.
