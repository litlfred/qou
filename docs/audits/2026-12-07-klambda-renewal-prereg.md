# Preregistration: does slot renewal remove the fitted `k_λ` selector? (qou-9f4h)

Frozen 2026-12-07, before any proof or computation in this test. Bean `qou-9f4h`,
brief: bean note "2026-12-07 — new machinery that may unlock this (bean scan)".

## Object under test

The brane-tower factor truncated at depth `k`, as the bean and the May probe define it:

    Φ_q^{[≤k]}(z) = ∏_{j=1}^{k} (1 − q^{−j} z)^{−1},     Φ_q(z) = lim_{k→∞} Φ_q^{[≤k]}(z).

The fitted selector `λ ↦ k_λ` chooses `k` per Wedderburn block (bean §"The gap").
The machinery is `QOU.MassTheory.MTower.LocalityRenewal.slot_renewal` (PR #12649).

## Literature first

`Φ_q` is the reciprocal `q`-Pochhammer symbol `1/(z q^{−1}; q^{−1})_∞`. Its
`q`-difference equation `Φ_q(z) = (1 − q^{−1} z)^{−1} Φ_q(q^{−1} z)` and the splitting
`(a; p)_{N+k} = (a; p)_N (a p^N; p)_k` are standard (Gasper–Rahman, *Basic
Hypergeometric Series*, 2nd ed., §1.2, the `q`-shifted factorial identities). Renewal is that splitting.

## Hypotheses, with the outcome predicted in advance

- **H1 (identification).** The `k`-cut is a depth cut of a renewal slot: exactly,
  `Φ^{[≤N+k]}(z) = Φ^{[≤N]}(z) · Φ^{[≤k]}(q^{−N} z)`, and `log Φ^{[≤M]}` is
  `slot` with `F = −log(1 − ·)`, `qi = q^{−1/2}`, argument `q^{−1/2} z`.
  *Predicted: holds, over any field, no analytic input.*
- **H2 (infinite depth, exactly).** Wherever the truncations converge,
  `Φ(z) = Φ^{[≤N]}(z) · Φ(q^{−N} z)` for every `N`; so the infinite-depth value is
  determined exactly, with no selector. *Predicted: holds.*
- **H3 (does this remove the selector without changing the output?).** Every finite
  cut equals `Φ(z) / Φ(q^{−k} z)`: choosing `k_λ` is choosing which shifted copy of the
  infinite value to divide out. Renewal fixes `k = ∞` as the only cut-free value; it
  does not supply a finite `k`. *Predicted: H3 is negative.* Replacing the fitted rule
  by renewal means replacing it with `k = ∞`, the untruncated tower, which the bean
  already records (relayed, not recomputed) as `~1e8–1e9` per atom (Finding 1).

## Rules

- Exact only: H1–H3 are proved in Lean over an abstract field / topological field;
  no `ε`, no measured value, no `q₀`, no AME number enters any proof.
- AME figures appear only as a diagnostic in prose, never in a hypothesis's test.
- A negative H3 is a deliverable, not a failure. Nothing here is scored against AME.
