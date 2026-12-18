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
with `q` not a root of unity is standard in the literature. New here: the statement
over a commutative ring with only `q^{2d} − 1` units, matrix-free, by vector-level induction.

## Still to do

Central orbit sums (blocks = swap orbits), primitivity of `π_v`, and instantiating `JMTower` in
the Hecke window so that `block_cable_cut` no longer needs its units hypothesis.

## Update: primitivity, blocks, and the cut without units (same day)

Lean: `CableJMHecke.lean`, `CableJMPrimitive.lean`, `CableJMBlocks.lean`, `CableJMCut.lean`
(all stage 2, standard axioms).

- `JMTower` now carries a window bound (braid relation and `s_i L_j = L_j s_i` up to `bound`) and
  far commutation, so a finite Hecke algebra qualifies: `heckeTower` makes `H_n` a tower with
  `s_i = σ_i` in the window and `s_i = q` past it.
- `prim`: `π_v x π_v = r π_v` for every `x` in the first `m` strands. Proof by induction on `m`
  through the strand decomposition `A_{m+2} ⊆ A_{m+1} + A_{m+1} s_m A_{m+1}` (`A_le_D_all`). On
  the `a s b` part, `ℓ_c(L) s ℓ_c(L)` acts on each `π_{(u,c)}` by a scalar (`lsl`), because
  `Φ π_{(u,c)}` has last content `u_k ≠ c`.
- `swapArrow`, `SwapPath.arrow`: arrows between projectors from intertwiners along admissible
  swaps. `block_comm`: the projector of a swap-closed set of content vectors is central.
- `jm_block_cable_cut`: the cut `tr(a e₀₀ b) tr(e₀₀) = Σ_k tr(a e₀ₖ) tr(eₖ₀ b)` through the
  window `H_{p+1}`, for any swap-closed, swap-connected set of content vectors, with only the
  ring hypothesis that `q^{2d} − 1` is a unit for `d ≠ 0`. The matrix-unit hypothesis of
  `block_cable_cut` is gone.

## Update: the block of a shape

Lean: `CableContentShapes.lean` (pure combinatorics), `CableJMShapeCut.lean` (stage 2, standard
axioms).

- `IsCont.sw_adm`, `cnt_sw`: an admissible swap keeps a content vector and its contents.
- `IsCont.alt_up` / `alt_dn`: for `a ≥ 0` the entries `a, a + 1` of a content vector alternate
  starting with `a` (mirror for `a ≤ 0`), stated by counts. Only the "between" rule is used.
- `tail_free_up` / `tail_free_dn`: if `w` ends in `c` and `u` has the same contents, nothing at
  distance `≤ 1` from `c` follows the last `c` of `u`. Comparing the alternation counts of `u` and
  `w` gives a contradiction otherwise.
- `reach_of_cnt` (Okounkov–Vershik connectivity, their §6): content vectors with the same
  contents are joined by admissible swaps. Bubble the last `c` of `u` to the end, then induct.
- `shapeBlock m u₀` (standard tableaux of the shape of `u₀`), `shapeBlock_closed`,
  `shapeBlock_path`, `shape_paths`, and `jm_shape_cable_cut`: the cable cut through the block of
  every shape, with no units hypothesis and no data beyond an enumeration of the block.

Nothing is left open in this chain for `p + 2` strands of the Hecke window.
