# N64 preregistration 4: is the isotropy premise (P-iso) forced?

Written 2026-12-13, before any test below was run. Issue #14178, PR #14183.

## Question

N64's continuum action needs the `k²` term to be isotropic: an invariant quadratic form
`g(k, k)` on the four momentum directions must be a multiple of the Euclidean one. Which
point groups force this?

## Literature

Schur's lemma: an invariant symmetric bilinear form on an absolutely irreducible real
representation is unique up to scale. The standard lattice-gauge fact (e.g. Montvay–Münster,
Rothe): the hypercubic group acts irreducibly on vectors, so rotation symmetry is restored at
order `k²` and first broken at `k⁴` by `Σ k_μ⁴`. The corpus fixes no 4D lattice point group
(checked: `observations/lattice-layout.md` names point groups only generically).

## Tests (predictions in brackets), Lean over a field of characteristic zero

- **T12 permutations alone do not force it.** Permutation-invariant forms on `n` directions are
  exactly `a·I + b·(J − I)` (`J` all ones); `J` is invariant and not a multiple of `I`. The
  natural `S₄` acting on four coordinates (strand relabelling) leaves `b(Σk)²` free.
  [Prediction: holds.]
- **T13 signed permutations force it.** Adding the sign flips `k_i ↦ −k_i` (one reflection per
  axis, the hypercubic group) forces `g = a·I`. [Prediction: holds.]
- **T14 `S₅` on the `A₄` hyperplane forces it.** On the sum-zero subspace of five directions,
  every `S₅`-invariant form restricts to a multiple of the dot product. [Prediction: holds.]

## Outcome

If T12–T14 hold: P-iso is not forced by the braid group's permutation action alone. It holds
once the lattice point group is irreducible on vectors: hypercubic (per-axis reflections) or
`A₄` (`S₅`). P-iso therefore reduces to the choice of point group. No measured value enters.
