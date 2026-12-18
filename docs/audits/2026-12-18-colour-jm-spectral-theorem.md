# The Jucys–Murphy spectral theorem, ring-first (2026-12-18)

Thread: "Close colour k≥2 in the mass tower". Follows #15551 (any-shape cable cut), #15567
(intertwiner block units) and #15573 (branching step). Carl tapped "PR now, keep going".

Lean: `QOU/MassTheory/MTower/CableContentVectors.lean`, `QOU/MassTheory/MTower/CableJMSpectrum.lean`.

## What is proved (CommRing, no division, no matrices, no `classical`, stage 2, standard axioms)

Hypothesis: a `JMTower` (quadratic relation, braid relation, `L_0 = 1`, `L_{i+1} = s_i L_i s_i`,
commuting `L`s, `s_i L_j = L_j s_i` off `{i, i+1}`) over a ring where `q^{2d} − 1` is a unit
for every `d ≠ 0`.

Combinatorics (`CableContentVectors`):
- `between`: in a set of vectors obeying the local rules (no equal neighbours, no `(c, c±1, c)`,
  closed under swaps at distance `≥ 2`), between two equal entries `c` both `c ± 1` occur.
- `isCont_of_localRules`: if moreover every vector starts at `0`, every vector is a content
  vector (an entry with no earlier neighbour can be swapped to the front, where it would be `≠ 0`).
- `not_adjacent_nodes`: a content vector cannot be extended both by `c` and by `c + 1`.
- `IsCont.abs_le`: `|v_k| ≤ k`; `IsCont` is decidable.

Spectral theory (`CableJMSpectrum`):
- `adj_zero`, `rowcol_zero`, `swap_ne`: the joint eigenvectors obey the local rules.
- `spec_isCont`: the joint spectrum of `L_0, …, L_{m−1}` consists of content vectors.
- `CH_all`: for every `n`, `L_n` acts on each joint eigenspace of `L_0, …, L_{n−1}` through a
  polynomial with simple roots `q^{2d}`; `CHI`: the roots can be taken in `[−n, n]`.
- `sum_proj`, `proj_mul_proj`, `JE_proj`, `proj_eq_zero`: the projectors
  `π_v = ℓ_{v_{n−1}}(L_{n−1}) ⋯ ℓ_{v_0}(L_0)` sum to `1`, are orthogonal idempotents,
  satisfy `L_k π_v = q^{2v_k} π_v`, and vanish unless `v` is a content vector.

The induction step, in words: for `x` with contents `u_0, …, u_n`, the vector `Φ_n x` has the
first `n` contents, so by induction `L_n` is semisimple on it. Pull its nodal polynomial across
`Φ_n` (which swaps `L_n` and `L_{n+1}`), multiply by `Φ_n` again and use
`Φ_n² = −(L_n − q² L_{n+1})(L_n − q⁻² L_{n+1})`. Nodes that do not extend `u` to a content
vector carry zero components and are dropped; the remaining nodes are addable contents, so by
`not_adjacent_nodes` none of them is `u_n ± 1`. The new node set is simple.

## Literature

Okounkov–Vershik, Selecta Math. 2 (1996) 581–605, prove the same statements over ℂ for the
symmetric group (spectrum = content vectors, Gelfand–Tsetlin basis). The Hecke case over a field
with `q` not a root of unity is standard (Isaev–Ogievetsky and others). New here: the statement
over a commutative ring with only `q^{2d} − 1` units, matrix-free, by vector-level induction.

## Still to do

Central orbit sums (blocks = swap orbits), primitivity of `π_v`, and instantiating `JMTower` in
the Hecke window so that `block_cable_cut` no longer needs its units hypothesis.
