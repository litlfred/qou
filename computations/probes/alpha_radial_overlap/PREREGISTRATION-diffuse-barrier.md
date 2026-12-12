# Preregistration: does a diffuse (law H) Coulomb barrier remove the Z trend?

Written 2026-12-11, before any code for this test exists or runs.

## Why

With the point-charge Gamow barrier, the quasi-spin ratio 5 misses the measured
S(N=128)/S(N=126) by −0.209, −0.116, −0.031, +0.026 dex for Po, Rn, Ra, Th.
Literature first: Qi et al. (arXiv 1004.4523) and Kaneko–Hasegawa
(nucl-th/0304002) give no parameter-free Z dependence for this ratio.

Observation made before this test (flagged, not used to choose anything): the Q gap
between the two members of each pair shrinks with Z in the same order as the residual
(ΔQ ≈ 3.55, 2.82, 2.26, 1.78 MeV). So part of the trend may be a barrier-model
artefact rather than structure. The barrier shape near the touching point is the
first suspect, because the low-Q member samples it differently from the high-Q one.

## Test G (one variant, fixed now)

Replace the point-charge Coulomb potential by the double-folded potential of two
law-H densities (docs/audits/2026-12-05-one-radius-law-two-moments.md): each a sharp
FCC sphere of radius c_fcc·λ̄_π·A^{1/3} smeared by a Gaussian of width
σ = 0.5879 λ̄_π. The daughter and the α use the same law. The form factor is
F(k) = 3 j₁(kR)/(kR) · exp(−k²σ²/2), and the potential is
V(r) = Z_d Z_α α ħc · (2/(π r)) ∫₀^∞ F_d(k) F_α(k) sin(kr)/k dk.

Everything else is unchanged: the inner turning point is the touching radius, the
assault frequency is v/(2R_touch), α_q comes from Form B, and Q comes from AME2020.
σ is an anchored input (c(3) = q₀²), not derived; that is recorded as such.

## Checks

- **G0 (sanity):** with F ≡ 1 the code reproduces the closed-form point-charge
  half-life to 1e-8 relative.
- **G1:** the spread max − min of the four residuals falls from 0.235 dex to at most
  0.118 dex.
- **G2:** all four |dex| ≤ 0.21.

Nothing is tuned after the run. A failure is a scope-(a) negative.
