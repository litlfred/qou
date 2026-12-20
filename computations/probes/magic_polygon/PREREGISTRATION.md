# Preregistration: the exact (C, D) region that gives the magic ladder 2, 8, 20, 28, 50, 82, 126

Written 2026-12-20, before any run of `magic_polygon_probe.py`. Work item: the conjecture
`conj:magic-numbers-from-q` (restated in Lean in PR #16141). Thread "Drain the stability
backlog chores", at the owner's request to work the magic numbers. Nothing is wired. No
measured value enters: the target is the integer ladder, and the only literature numbers
(MHO for 208Pb) are a comparison point.

## Literature (read first)

- Mayer 1949; Haxel, Jensen, Suess 1949: l.s is added to the oscillator by hand.
- Nilsson modified oscillator: e = N + 3/2 - k(mu (l(l+1) - N(N+3)/2) + 2 l.s), so C = -2k,
  D = -k mu with the shell centroid N(N+3)/2 subtracted. 208Pb values quoted by Raychev et
  al.: k = 0.07, k mu = 0.024 (C = -0.14, D = -0.024).
- Raychev, Roussev, Lo Iudice, Terziev, J. Phys. G 24 (1998) 1931: the u_q(3) > so_q(3)
  q-oscillator gives the l(l+1) term at order tau and no l.s.
- Corpus: `docs/audits/2026-12-04-spin-orbit-strength-from-twist.md`. Under a numeric
  largest-gap criterion it found that the ribbon reading R-J (C/D = 2) reaches at most 5 of 7
  closures at any strength, and that the MHO family needs mu in about 0.10 to 0.85.
- Manton, arXiv:1707.04073: FCC truncated tetrahedra give A = 4 Tet(N), the oscillator magic
  numbers 2 Tet(N+1) per species. These are the corpus's N44 closed layers. They do not give
  28, 50, 82, 126.

## The question, made exact

Levels (N, l, j), N <= 8, l = N, N-2, ..., j = l +- 1/2, with energy in units of hbar*omega

  plain:    e = N + D l(l+1) + C ls
  centroid: e = N + D (l(l+1) - N(N+3)/2) + C ls

where ls = l/2 for j = l + 1/2 and -(l+1)/2 for j = l - 1/2. Each level is linear in (C, D).
"The ladder holds" means the Mayer-Jensen groups G1, ..., G7 (closing at 2, 8, 20, 28, 50, 82,
126; G4 = 0f7/2, G5 = N=3 rest + 0g9/2, G6 = N=4 rest + 0h11/2, G7 = N=5 rest + 0i13/2) are
strictly ordered: every level of G_k lies below every level of G_{k+1}, and every level of G7
lies below every other level with N <= 8. That is a finite set of strict linear inequalities,
so the region R is an open convex polygon in the (C, D) plane. The probe computes it exactly
over Q (half-plane clipping with Fractions) for both conventions.

## Predictions (fixed now)

P1. R is non-empty in both conventions.
P2. In the centroid convention the MHO 208Pb point (C, D) = (-0.14, -0.024) lies in R.
P3. The ribbon line C = 2D (Reading R-J, plain convention) does not meet R. This would turn
    the audit's numeric "at most 5 of 7" into an exact statement.
P4. Over R (centroid), mu = 2D/C ranges over an interval strictly inside (0, 1).
P5. Every point of R has C < 0 (spin-orbit lowers the high-j level).

Whatever comes out is reported, and the predictions are not edited after the run.

## Addendum 1 (written 2026-12-20 after the first run, before the second part runs)

First-run outcome, unedited: P1, P2, P5 hold; P3 fails (the ribbon line C = 2D meets the
ordering region for D in (-1/35, 0) plain, (-1/28, 0) centroid; the binding pair is
1p1/2 (N=5) below 0i11/2 (N=6)); P4 fails as stated (mu = 2D/C ranges over [-1/11, 19/27] on
the closure, so negative mu is allowed). Strict ordering is therefore a weak criterion: it
holds arbitrarily close to (C, D) = (0, 0).

Second part, the gap criterion of the 2026-12-04 audit, made exact along the ribbon line.
Levels N <= 8, C = -2t, D = -t (t > 0, plain). Energies are linear in t, so the level order
and the consecutive gaps are piecewise linear with rational breakpoints. Criterion: the 7
largest gaps among filling positions with cumulative count <= 184 fall exactly at
2, 8, 20, 28, 50, 82, 126, with no ties at the 7th place. The probe finds all breakpoints
exactly and tests each open interval and each breakpoint.

P6. No t > 0 satisfies the gap criterion on the ribbon line (exact form of the audit's
    numeric "at most 5 of 7 at any strength").

## Addendum 2 (written 2026-12-20, before the ray scans run)

The corpus has one parameter-free candidate in the numeric window
(`docs/audits/2026-12-06-spin-orbit-ratio-window.md`): C = -(q0 - 1), D = -(q0 - 1)/4, centroid
convention, i.e. Nilsson mu = 1/2, the ray C = 4D. The numeric scan gave 6 of 7 there (126
missed, 164 a false positive). The same exact breakpoint scan is run along rays C = r D in
the centroid convention for r in {2, 4} and along the MHO literature ray r = 35/6
(C/D = 0.14/0.024, comparison only).

P7. On the ray C = 4D (centroid) the gap criterion holds on a non-empty set of t, and the
    corpus point t = (q0 - 1)/4 is NOT in it (agreeing with the numeric 6 of 7).
P8. The ray C = 2D (centroid) admits no t (as in the plain convention, P6).
P9. The MHO ray r = 35/6 admits t, and the MHO point t = 0.024 is in that set.
q0 enters only as the comparison t = (q0 - 1)/4, evaluated from the repo's exact q0 string.
