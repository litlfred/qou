# The figure-eight coloured-Jones rank-3 companion does not give the r = 1 profile

Date: 2026-12-19. Bean `qou-kbr1`. Thread "Finish flavour mass PRs".

## Question

The scope remark of `thm:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes` says the
palindromic valuation profile `(0, -1, -1, 0)` is expected at `r = 1` from a "z-graded companion
of the coloured-Jones A-polynomial recurrence", citing Garoufalidis and Lê 2005. No companion was
written down and no valuation was computed. This note writes the companion down and computes its
profile.

## Literature first

- **The recurrence is in the cited paper, with a checkable locator.** S. Garoufalidis and
  T. T. Q. Lê, *The colored Jones function is q-holonomic*, Geom. Topol. 9 (2005) 1253–1293,
  §6.2 "Recursion relations for the colored Jones function of the figure 8 knot". The section
  gives the sum formula (eq. figure8), a second-order inhomogeneous recurrence (Out[6]) and the
  third-order homogeneous one (Out[7], `MakeHomRec`). The paper is held as
  `library/0309214v3`, section `sec-020-62-...`. Read from the arXiv source today.
- **A citation slip, fixed here.** The Lean file
  `KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.lean` cited this paper as
  "Invent. Math. 161 (2005), 579–615" under the key `garoufalidis-le2005`. The registry entry
  `folio/references/garoufalidis-le-2005.json` has the correct venue (Geom. Topol. 9). The Lean
  `-- Ref:` line now matches the registry. The dated audit
  `docs/audits/2026-12-17-sm-wall6-klein-rational-j-rank3-qdiff.md` carries the same slip; it is
  left as a record.
- The corpus already checks the coloured Jones of `4_1` and its AJ operator
  (`computations/figure_eight_aj_operator.py`). That probe does not write out the operator, and
  no earlier work computes its `q`-order profile.

## Preregistration

The probe header in
[`computations/eightfold/fig8_coloured_jones_companion_valuations_probe.py`](../../computations/eightfold/fig8_coloured_jones_companion_valuations_probe.py)
states three questions:

1. Does Out[7] annihilate `J_n`?
2. What is the lowest-`q`-order profile of the monic companion, with `z = q^n` independent?
3. Is the profile `(0, -1, -1, 0)`? If not, can a gauge `J_n -> q^{a n^2 + b n} J_n` make it
   palindromic?

A scratch run of the same code came first in this session. The committed file adds only the
check that the Lean polynomials equal the cleared coefficients. No value is matched to a target.

## Results (exact, sympy over Q(q, z))

1. **The recurrence holds.** Out[7] annihilates `J_n` exactly for `n = 4, ..., 12`, and
   `J_2` equals the Jones polynomial of `4_1`. This checks the transcription. The recurrence
   itself is GL's (computed by qZeil, which comes with a certificate). It is cited, not proved here.
2. **The profile is `(1, -3, -2, 0)`.** Write the monic companion as
   `A_0 + A_1 σ + A_2 σ^2 + σ^3`. Its coefficients have lowest `q`-orders `(1, -3, -2, 0)`, so the
   slopes are `(-4, 1, 2)`. Clearing the denominator `D = q^3 z^2 (q^2 + z)(z^2 - q^5)(z - 1)`
   gives polynomial coefficients of orders `(4, 0, 1, 3)`. If you substitute `z = q^n` instead,
   the profile is `(-1, 3 - 2n, 2 - 2n, 0)` for `n >= 4`, which depends on `n`.
3. **It is not palindromic, and no such gauge makes it so.** The gauge `q^{a n^2 + b n}` shifts
   the profile by `(-9a + 3b, -4a + 2b, -a + b, 0)`. The quantity `I = v_0 - 3(v_1 - v_2)` does
   not change under it. `I = 4` here, while every palindromic profile `(0, -r, -r, 0)` has
   `I = 0`.

## Lean

[`QOU/EightfoldWay/Fig8ColouredJonesCompanionValuations.lean`](../../folio/quantum-observable-universe/lean/QOU/EightfoldWay/Fig8ColouredJonesCompanionValuations.lean)
holds over any domain `R`, for any `z` with `z ≠ 0` and `z ≠ 1`:

- `fig8ColouredJones_cleared_orders`: the cleared coefficients have `HasLowestQOrder` equal to
  `4, 0, 1, 3`.
- `fig8ColouredJonesMonicValuations_eq`: the monic profile is `(1, -3, -2, 0)`.
- `fig8ColouredJones_no_palindromic_gauge`: for all integers `a, b, r`, the gauged profile is not
  `(0, -r, -r, 0)`.

Checked lean-direct: exit 0, sorry-free. Axioms: propext, Classical.choice, Quot.sound.

## Verdict

**Scope (a) negative.** The GL monic companion of the figure-eight coloured-Jones recurrence, with
`z` graded independently, has profile `(1, -3, -2, 0)`. No gauge of the form `q^{a n^2 + b n}`
makes it `(0, -1, -1, 0)`, or palindromic at all. So this companion does not realise the `r = 1`
profile.

What this does not exclude:

- other gauges, for example ones with `(q; q)_n` factors;
- a different normalisation of `J_n`, other than the unnormalised `[n] J_n`. That one is covered: at generic `z` the ratio `[n]/[n-j]` has `q`-order `j`, which is the `b = 1` gauge;
- a different reading of "z-graded";
- other knots.

The scope remark should stay as it is, or narrow to say this companion was tested and fails. That
wording is a content change, so it waits for the author.
