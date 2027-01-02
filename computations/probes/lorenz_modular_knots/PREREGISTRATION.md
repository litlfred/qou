# Preregistration: Lorenz (modular) knots, Markov-trace Jones polynomial and hyperbolic volume

**Written 2026-12-27, before any code in this directory ran.** Thread "Link Bring knot
complements to the volume conjecture"; owner chose "Also probe modular knots" on the
decision card. Nothing here enters a proof; nothing is wired.

## Why

The corpus places hyperbolic volume only in closures of powers of the photon vertex
σ₀σ₁⁻¹ (4₁, Borromean, 8₁₈). The six torus knots that embed in Bring's surface have
volume 0, and every 3-manifold the corpus builds from Bring is Seifert fibred
(`docs/audits/2026-12-05-non-hyperbolic-knots-su2-bring.md`). Ghys (ICM 2006,
`ghys2007`) gives the model case of "geodesics on a tiled hyperbolic surface give knots":
the unit tangent bundle of the modular orbifold is S³ minus the trefoil, and the
periodic orbits of its geodesic flow are exactly the Lorenz knots. These live in S³, so
the Jones polynomial, the Markov trace and the Kashaev–Murakami–Murakami volume
conjecture apply to them directly. This probe is the S³ test bed for the Bring
analogue (route 1: canonical lifts of geodesics of the {5,4} map; not run here).

## Literature used (read first)

- Ghys, *Knots and dynamics* (ICM 2006): modular knots = Lorenz knots; the
  hyperbolic conjugacy class of a word in L = [[1,1],[0,1]], R = [[1,0],[1,1]] gives a
  periodic geodesic of length 2·arccosh(|tr|/2).
- Birman–Williams (1983), Birman–Kofman (2009): the Lorenz braid of a word is the positive
  permutation braid of the shift permutation of its cyclic rotations in lexicographic
  order; Lorenz knots are positive braids, hence fibred; every torus knot is Lorenz.
- Thurston: hyperbolic Dehn filling lowers volume, so Vol(S³∖K) ≤ Vol(S³∖(K ∪ trefoil)),
  where the right side is the complement of the canonical lift in the modular unit
  tangent bundle.
- Bergeron–Pinsky–Silberman (upper bound) and Rodríguez-Migueles (arXiv 1711.10757,
  lower bound): volume of the complement of a canonical lift is bounded in terms of the
  geodesic's combinatorics (length / self-intersection).
- Dunfield (unpublished, 2000) observed that log|V_K(−1)| tracks volume for
  alternating knots; Lorenz knots are mostly not alternating, so this is not expected to
  transfer cleanly.

## What is computed

For every primitive cyclic word w in {L, R} containing both letters, length n = 2 … 9
(one word per necklace class):

1. the Lorenz permutation and its positive permutation braid in B_n;
2. the closure (always a knot, since the permutation of a primitive word is one n-cycle);
3. the Jones polynomial by **two independent routes**:
   (a) the Markov (Ocneanu) trace on the Temperley–Lieb quotient of H_n(q), computed in
   the TL diagram basis with exact Laurent-polynomial coefficients (this is the Hecke
   Markov trace at the Jones point);
   (b) SnapPy / spherogram `jones_polynomial()` on the closed braid;
4. SnapPy's verdict: hyperbolic with volume V (solution type "all tetrahedra positively
   oriented"), else recorded as non-hyperbolic (volume reported but not trusted);
5. trace of the PSL₂(ℤ) matrix of w, geodesic length ℓ = 2·arccosh(tr/2), crossing
   number of the braid c = number of inversions.

All Laurent arithmetic is exact (integer coefficients). Volumes are SnapPy floats and are
reported as such ("to SnapPy precision"); no float enters any claim of identity.

## Predictions (fixed now)

- **P1 (cross-check, must pass):** routes 3a and 3b agree exactly for every knot. A
  mismatch is a bug in the probe, not a finding.
- **P2:** every word of length ≤ 3 gives the unknot or a torus knot (volume 0).
- **P3:** at least one hyperbolic Lorenz knot appears by length 9; the smallest-volume
  one found is reported. (Expectation, not derivation: the (−2,3,7) pretzel 12n242,
  Vol ≈ 2.8281, is Lorenz.)
- **P4 (bound shape):** among hyperbolic ones, report max Vol/ℓ and max Vol/n per
  length. No numerical bound is predicted. Prediction: Vol grows no faster than linearly
  in n over this range, checked by max Vol/n at n = 9 not exceeding max Vol/n at n = 8.
- **P5 (exploratory, may fail):** Spearman ρ between log|V_K(−1)| and Vol over the
  hyperbolic knots is positive. Null: ρ ≤ 0. Reported either way; a negative is a
  scope-(a) result (this statistic, this family, this range).

## Out of scope (beaned, not done here)

- Kashaev invariants / coloured Jones growth for these knots (needs coloured Jones; the
  family is not term-wise positive in general, cf. 8₁₈ in
  `docs/audits/2026-11-27-knot-volume-conjecture.md`).
- The link K ∪ trefoil (the actual canonical-lift complement) and the Bring analogue.

## Addendum 1 (2026-12-27, after the n ≤ 9 run, before any n ≥ 10 run)

**Deviation, route (b).** spherogram's `jones_polynomial()` needs Sage and cannot run
here. Route (b) is replaced by (b1) a separate Kauffman state sum over the closed-braid
diagram, for braids of at most 18 crossings, and (b2) matching against Jones's closed
form for torus knots T(p,q).

**What the n ≤ 9 run showed.** Of the 125 Lorenz knots, exactly one knot type is
hyperbolic, at n = 9. It is 12n242 (SnapPy volume 2.82812208833), reached by two words.
That makes P4 and P5 untestable: they need at least three hyperbolic knots, and at least
two lengths that each contain one.

**Extension.** The same code and the same predictions P1 to P5, unchanged, are run for
n = 10 and 11. Nothing else changes. Results for n ≤ 9 are reported as they stand,
whatever the extension shows.
