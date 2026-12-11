# Preregistration: is the nearest-neighbour length d fixed by cell consistency at every A?

Date 2026-12-05, pushed before code. Bean `qou-mbfv`. Follows `2026-12-05-bond-length-d-not-derived.md` (R2: fold with a = lambda/2 reproducing the ruled cell c(3) = q0^2 gives d* = 1.4746 lambda, A = 3 only)
and `2026-12-05-coulomb-site-sum-heavy-drift.md` (needed d 1.29-1.45 lambda against AME; a comparison, not an input).
Nothing wired. mpmath, proton pin. No nuclear datum is read by this probe at all (AME2020 not used): both sides are corpus objects.

## Literature first
Bethe-Weizsacker / Davies-Nix (folded sphere with finite-range charge falls below the sharp sphere by a term in (a/R)^2); surface-to-volume corrections to packed-cluster
mean pair distances (Bohr-Mottelson vol. 1 ch. 2; lattice sums for finite FCC clusters). The prediction tested: a discrete site sum and a uniform ball with the same
mean pair energy differ by a surface term, so d* defined by equality is not constant in A.

## Definition (fixed now)
Corpus ball: per-proton-pair energy `e_ball(A) = f(A) * alpha*hbar*c / r_rms(A)`, `r_rms = sqrt(3/5) * q0^2 * lambda * A^(1/3)` (`coulomb_energy_mev`, production cell, derived shape f).
Site sum: mean pair energy `e_site(A,d) = S(A,d)/C(A,2)` on the site-centred FCC ball (same sequence as the site-sum probe), charges point (arm P) or Yukawa a = lambda/2 (arm Y).
`d*(A)` solves `e_site = e_ball`. Solved for A = 3..60 (58 values) in both arms.

## Trials
Primary hypotheses (2 arms x 3 tests = 6):
* T1: `d*(A)` constant within 5 % over A = 11..59 (cell consistency would then FIX d for all A, extending R2).
* T2: `d*(A)` is linear in `A^(-1/3)` (surface correction) with R^2 > 0.99 over A = 11..59, and the A -> infinity intercept is reported (not selected against any datum).
* T3: `d*(3)` reproduces R2's 1.4746 lambda in arm Y (check of the probe).
No parameter is tuned, no arm is adopted.

## Pre-stated expectations
E1: T1 fails (the ball has no surface; the discrete sum has one), d* rises or falls monotonically with A. E2: if T2 holds the infinite-A intercept is the bulk spacing at which a continuum charge of the ball radius has the same pair energy; it is then a derived-from-cell number, but conditional on the cell ruling and shape f. E3: T3 holds.

## Scope
Scope (a). A constant d* would be a consistency of two Conditional rulings, never a derivation of d. Not a proof that d cannot be derived.
