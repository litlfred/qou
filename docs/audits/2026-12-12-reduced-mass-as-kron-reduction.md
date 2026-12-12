# Reduced mass as a Kron reduction (series conductance)

## Literature first
- Landau–Lifshitz, *Mechanics* §13: classical reduction of the two-body problem to a
  one-body problem of mass μ = m₁m₂/(m₁+m₂) (cited from memory, not re-fetched this session).
- Force–current / mobility analogy (Firestone 1933): mass ↔ capacitance to ground, so
  1/μ = 1/m₁ + 1/m₂ is the series-capacitance law (cited from memory, not re-fetched).
- No quantum-group / Hecke relative-coordinate reduction was searched for beyond the corpus.

## Result (Lean, `QOU/Observations/ReducedMassFromNetwork.lean`, lean-direct exit 0, no sorry)
- `series_conductance`: eliminating the middle node of the path network `A–M–B` with edge
  weights m₁, m₂ (repo's `elim_star_center`, i.e. Kron/star–mesh) gives conductance m₁m₂/(m₁+m₂).
- `dirichlet_split`: m₁a²+m₂b² = μ(a+b)² + (m₁+m₂)(…)², the centre-of-mass/relative split.
- `inv_mu`: 1/μ = 1/m₁ + 1/m₂.
- `parallel_sum`: the series law holds in any division ring, so it needs no commutativity.
  Consequence at q ≠ 1: if the weights are q-dependent (even non-commuting), the law is
  unchanged; q changes only what m₁, m₂ are, not how they combine.
- `InertiaIsEdgeWeight` (Conditional class, no instance): the premise that a strand-pair's
  kinetic form is the Dirichlet energy with inertias as edge weights.

## What is still not derived
- That inertia IS an edge weight (the class above), and the values m_e, m_p, m_d.
- Nothing here derives the hydrogen kinetic form from a braid; it moves the premise from
  "two-body quadratic form" to "inertia is a conductance of the strand network".
- Negative / not done: no q-deformed (non-series) correction was found; not searched
  beyond the division-ring argument.

Classical-formula remark owed (owner rule 2026-12-03): reduced mass recovered as series
conductance should be highlighted in the relevant chapter intro; not yet added.
