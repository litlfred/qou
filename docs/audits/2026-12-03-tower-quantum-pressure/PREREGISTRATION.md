# Preregistration: quantum pressure on every level of the Hecke tower

Written 2026-12-03, before any tower computation or Lean proof. Committed first.

## Question (owner, 2026-12-03)

"The quantum pressure affects the whole Tower, not just the observable layer."
Define the discrete quantum pressure Q_A = -(Δa)_A / a_A (prop:discrete-quantum-pressure)
at every level of the tower, say how it moves under restriction and induction, and test
whether the level-wise quantum force (the gradient Q_B - Q_A) is conserved or flows
across levels.

## Graphs

- Induction (up) graph: the Bratteli diagram of H_0 ⊂ H_1 ⊂ ... ⊂ H_n, edges λ → λ + □.
- Restriction (down) graph: the same edges reversed.
- Truncations: diagrams with at most N rows (the U_q(sl_N) quotient); N = 2 is the
  Temperley–Lieb / sl2 tower.

## Amplitudes

- Quantum dimension dim_q(λ) at sl_N (hook–content formula); Pieri gives
  Σ_{μ=λ+□} dim_q(μ) = [N]_q dim_q(λ).
- Markov weight ω_λ, consistent under restriction of the trace: Σ_{μ=λ+□} ω_μ = ω_λ.
- Standard dimension f^λ, branching rule: Σ_{ν=λ-□} f^ν = f^λ.

## Expectations (stated before computing)

E1. For any amplitude that is an eigenvector of the up operator with eigenvalue c_n at
    level n, Q^↑_λ = deg_up(λ) - c_n (the fusion-graph theorem qp_fusion applied level by level).
E2. Rescaling level n by a factor g_n (a level-wise normalisation) shifts Q^↑ at level n
    by a level constant. So the level offset (e.g. the bulk value -(q^½-q^-½)² of the sl2
    fusion graph) is a normalisation choice in the tower, and only the intra-level force
    Q_μ - Q_λ (same level) is invariant. That force is deg_up(μ) - deg_up(λ): purely
    combinatorial, independent of q and of the Markov parameter.
E3. Restriction and induction carry the same force: Q^↑[ω]_λ - Q^↓[f]_λ is a constant
    (expected 1, since a diagram has one more addable than removable corner).
E4. Conserved vs flow. With at most N rows, deg_up takes at most N+1 values at every
    level, so the intra-level force has a bounded, level-independent range: conserved.
    For N = 2 it is a single wall step equal to the sl2 fusion-graph step at every n.
    In the untruncated tower (generic Markov parameter) the corner count is unbounded,
    so the range of the force grows with n: it flows.
E5. Plancherel mass Σ_{λ⊢n} f^λ ω_λ is the same at every level (double counting of
    edges); the Plancherel mean of Q^↑ is the mean removable-corner count, which grows
    with n in the untruncated tower.

## What would falsify these

- A level where Q^↑ computed from dim_q differs from deg_up - [N]_q (E1).
- A level where Q^↑[ω] - Q^↓[f] is not the same constant for all λ (E3).
- At N = 2, an intra-level force other than the single wall step (E4).

## Discipline

Volume-free and categorical: graphs and weights only, no geometry, no measured values.
No fitting. Exact rational arithmetic in the probe. Lean: generic field K, no ℝ.
Nothing is wired to any observable.
