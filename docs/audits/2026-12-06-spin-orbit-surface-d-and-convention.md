# Spin-orbit: the convention read from the corpus definition, and whether a derived surface term supplies D (scope a)

Follow-up of PR 12343 / issue 12342. Preregistration: `computations/probes/spin_orbit_surface_d/PREREGISTRATION.md` (committed before the run). Nothing wired, nothing Derived, no measured value in any proof.

## Literature first
Mayer 1949, Haxel-Jensen-Suess 1949, Nilsson modified oscillator, the flat-bottomed well against the oscillator (Bohr-Mottelson vol. 1 ch. 2). Corpus: PR 12343 audit; PR 12323 audit (the cell complex gives the Neumann sign of the Weyl surface term; the Weyl level law has no angular-momentum labels); PR 12345 audit (heavy asymmetry A-shape sits in the cell terms; a Dirichlet Weyl term closes 26 to 28 % at A >= 91, not l-resolved).

## 1. The convention, read from the definition
`QOU/MassTheory/FramingSpinOrbitDiracScale.lean` defines `nilssonCentroidLevel C D N l aligned = N + 3/2 + D (l(l+1) - N(N+3)/2) + C (l.s)` with l.s = l/2 (aligned) and -(l+1)/2 (anti-aligned), and the docstring of `RadialSpinOrbitReductionHypothesis` says C = -2 kappa_Nilsson, D = -kappa mu, with the hypotheses C = -(q-1) and D = -(q-1)/4 (mu = 1/2).
- So C is the coefficient of l.s (not of l.sigma), and production `nuclear_shell_term.py` uses the same C = -(q0-1) with the same l.s eigenvalues.
- Therefore (q0-1)/2 = 0.055 is kappa_Nilsson, which is C/2 in the corpus definition. The "factor 1/2" of the N43 audit, C = (q0-1)/2 with 5He, is half of the corpus C, not a reading of the same C in other units. What I wrote in PR 12343 ("the premise may be Nilsson k") was a guess; the definition settles it the other way for the code: the corpus C is already the full q0-1 and the 1/2 is the factor between C and kappa.
- The corpus pair (C, D) = (-(q-1), -(q-1)/4) is exactly the grid point PR 12343 found in the closure window (6 of 7, 126 missed). The Lean theorem `magic_seven_gaps_strictly_dominate_competitors` claims 7/7 dominance for q in (43/39, 19/17), which contains q0; its criterion (ten named gaps compared pairwise) differs from the 7-largest-gaps count, so both are true statements about different criteria.
- Both C and D are hypotheses of the class, with no instance. They are not derived.

## 2. Does a derived surface term supply D? No (scope a)
- The Weyl level law (PR 12323) is l-blind, so it cannot give a coefficient of l(l+1). The derived Neumann sign is a statement about the level count only.
- The one l-resolved surface problem I could run without a new root-find is the hard-wall (Dirichlet) ball, levels x_{n,l}^2 / (2 (5/4)(3/2)^(1/3) A^(1/3)) in hbar omega (x = zeros of j_l, mpmath), plus C (l.s). Results at A = 40, 100, 208 with C = 0, -(q0-1), -(q0-1)/2:

| A, C | hits | closures |
|---|---|---|
| 40, 100, 208 with C = 0 | 3 | 2, 8, 20, 34, 58, 92, 138 |
| same A with C = -(q0-1)/2 | 3 | same set |
| 40, 100 with C = -(q0-1) | 3 | same set |
| 208 with C = -(q0-1) | 3 | 2, 8, 50, 58, 92, 138, 164 |

P1 held (C = 0 gives 3), P2 held (never above 3), P3 failed (the closure sets barely depend on A or C: the spin-orbit of order 0.1 hbar omega is small against the box level spacing). So a hard-wall surface does not produce the window, and the Dirichlet sign is not the derived one. The Neumann ball, the derived sign, needs zeros of j_l' (no closed form), so it was not run. That is the gap: an l-resolved Neumann (or finite-depth) surface problem, not another A-shape term.
- The heavy-asymmetry cell terms (PR 12345) are A-shape, not l-resolved, so they give no D either.

## Verdict
D has no derived source in the corpus: only the class hypothesis D = -(q-1)/4 (mu = 1/2), which lies in the closure window, and the Weyl and cell results are l-blind. The convention is settled by the Lean definition: C is the l.s coefficient, kappa = C/2. Next, if wanted: an l-resolved Neumann ball (exact in terms of the zeros of j_l', needing a vetted exclusion or a closed-form cut for the root step) to see whether the derived sign gives D/C in 2.2 to 22.

## Checks
mpf only, no float64. `scripts/nonexact-compute-audit.py --check` output is quoted in the PR.
