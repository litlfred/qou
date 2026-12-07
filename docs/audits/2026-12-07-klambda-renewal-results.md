# Results: slot renewal and the fitted `k_λ` selector (qou-9f4h)

Preregistration: [`2026-12-07-klambda-renewal-prereg.md`](2026-12-07-klambda-renewal-prereg.md)
(committed before this file). Lean:
[`QOU/MassTheory/MTower/TruncationRenewal.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/TruncationRenewal.lean),
checked with `lean` against the restored cache; every theorem depends only on
`propext`, `Classical.choice`, `Quot.sound`. No measured value, no `q₀`, no `ε` in any proof.

## Outcome against the preregistered predictions

| | Statement | Lean | Predicted | Result |
|---|---|---|---|---|
| H1 | `Φ^{[≤N+k]}(z) = Φ^{[≤N]}(z) · Φ^{[≤k]}(qiᴺ z)` over any field | `phiTrunc_renewal`, `phiTrunc_succ_left` | holds | **holds** |
| H2 | where the cuts converge, `Φ(z) = Φ^{[≤N]}(z) · Φ(qiᴺ z)` for every `N` | `phi_renewal` (hypotheses inhabited: `phiTrunc_tendsto_at_zero`) | holds | **holds** |
| H3 | every finite cut is `Φ(z) / Φ(qiᵏ z)`; it equals `Φ(z)` iff `Φ(qiᵏ z) = 1` | `phiTrunc_eq_div`, `phiTrunc_eq_phi_iff` | renewal gives no finite `k` | **negative, as predicted** |

H1 is proved in its multiplicative form. The log form (the cut as `LocalityRenewal.slot` with
`F = −log(1 − ·)`, `qi = q^{−1/2}`, argument `q^{−1/2} z`) is the image of H1 under `log`, which
needs an analytic branch; it is not formalised here.

## What this means for the selector

1. **The `k_λ` cut is exactly a renewal depth.** The depth past `N` is the same factor at
   `q^{−N} z`. So the bean's precondition ("check that `k_λ` is this slot depth") holds.
2. **Renewal gives the infinite-depth value exactly, and needs no selector to do it.**
   `Φ(z) = Φ^{[≤N]}(z) · Φ(q^{−N} z)` for every `N` at once.
3. **It does not give a finite `k`.** A cut at depth `k` is the infinite value divided by
   the infinite value at `q^{−k} z`. Choosing `k_λ` is choosing which shifted copy of `Φ` to
   divide out; renewal singles out none, and the only cut-free value is `k = ∞`.
4. So "remove the fitted selector using renewal" can only mean **replace `k_λ` by `k = ∞`**,
   the untruncated tower. The bean records that tower (relayed, not recomputed here) as
   `~1e8–1e9` per atom against AME bindings of 2–8 MeV (bean Finding 1). That is a derived
   value with a large honest miss, in place of a fitted value. It changes content, so it is
   the owner's decision, not this test's.

This is the exact form of the bean's Finding 1: since `Φ(q^{−k} z) → 1` geometrically, a
small `k` is precisely a large divisor, and only a large divisor makes the tower O(1).

## Status

Bean `qou-9f4h` stays open (rule 13a): this proves why renewal cannot supply a finite
selector, and gives the exact infinite-depth value; it neither derives a finite selector nor
proves that no structural one exists.
