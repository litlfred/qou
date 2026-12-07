# Preregistration: per-block depths that separate the two-row blocks (qou-9f4h)

Frozen 2026-12-07, before any per-block table or tower under these rules is computed. This is
the one direction left open by the row-count test
([`2026-12-07-klambda-rowcount-results.md`](2026-12-07-klambda-rowcount-results.md), PR #12726):
every rule that depends on `ℓ(λ)` alone gives all two-row blocks one common depth.

## Object and setup

Unchanged from PRs #12721 and #12726: `tower = Σ_λ c_λ(k_λ)`, with the per-block term
`c_λ(k) = y_λ Σ_a Φ^{[≤k]}(μ_a^{(λ)})`, `Φ^{[≤k]}(μ) = Π_{j=1}^{k} (1 − q^{−j} μ)^{−1}`
(`Φ^{[≤0]} = 1`), the eigenvalues `μ_a^{(λ)}` of `ρ_λ(β_atom)` on the current production word,
convention D weights `y_λ`, proton pin, ball arithmetic at 256 bits. Atoms D, T, ³He
(`n = 6, 9, 9`). Under convention D the weighted blocks are `(n)` and the two-row shapes.

## Literature (checked before choosing the rules)

- Principal specialisation of a two-row Schur function at `N = 2`:
  `s_{(λ₁,λ₂)}(1, q) = q^{λ₂} [λ₁ − λ₂ + 1]_q` (Macdonald, *Symmetric Functions and Hall
  Polynomials*, I.3 Ex. 1). The shape enters only through `λ₂` (the shift) and `λ₁ − λ₂` (the
  `sl₂` highest weight, a product of length `λ₁ − λ₂ + 1` in `q`-numbers).
- Finite Rogers–Ramanujan / Andrews–Gordon polynomials (Andrews, *The Theory of Partitions*,
  ch. 7): polynomial truncations whose length is a row length or a row difference.

These give the only shape data that separate two-row blocks: `λ₂` and `λ₁ − λ₂`.

## Rules (frozen now; no data used to choose them)

- **R-λ₂.** `k_λ = λ₂` (so `k = 0` on `(n)`).
- **R-λ₂⁺.** `k_λ = max(1, λ₂)`.
- **R-2j.** `k_λ = λ₁ − λ₂`, twice the `sl₂` spin.
- **R-dim.** `k_λ = λ₁ − λ₂ + 1`, the length of `[λ₁ − λ₂ + 1]_q`.

## The no-go test (exhaustive, not rule by rule)

**E.** For each atom compute the table `c_λ(k)` for every weighted block and every `k ∈ ℕ`
(finitely many `k` exactly, the rest by a certified tail bound towards `c_λ(∞)`). Then decide,
over **all** functions `k : blocks → ℕ` — derived or not — which keep `|tower| ≤ 10`.

The window `10` is the order-of-magnitude diagnostic used since PR #12705 (the uniform `k = 1`
towers are 0.45, 3.69, 1.51); it is not an AME comparison (the dimensionless → MeV map is
unspecified, `qou-f1wk`). The verdict is also reported for windows `2` (the May closure
criterion) and `100`, so its dependence on the window is visible.

## Predicted outcome

- **R-λ₂, R-λ₂⁺, R-2j, R-dim all fail** (`|tower| > 10` on at least one atom): each puts
  `k ≥ 2` on some two-row block.
- **E (the no-go):** every admissible function is constant on the two-row blocks of each atom.
  Then no per-block depth that separates two-row blocks keeps the tower O(1), whatever its
  derivation, and the open direction of `qou-9f4h` closes as a no-go at `q₀` for these atoms.
- **Falsifier:** an admissible function that is not constant on the two-row blocks. It would be
  reported in full and **not** adopted: a depth chosen because it keeps the tower small is
  selection against the target (`calibration-and-fitting`).

Scope of a positive no-go: the pinned `q₀`, the current word, convention D, these three atoms.
It is a finite certified computation, so it is a statement about `q₀`, not about every `q`.
The `q`-generic algebra it uses (the tail bound) is proved in Lean with no measured value.

## Addendum (frozen 2026-12-07, after test E ran on D, T, ³He and before any ⁴He number)

Test E ran and **falsified the no-go prediction** (separating functions keep `|tower| ≤ 10`;
results doc to follow). Read off that run, after the fact, one shape pattern is admissible on
all three atoms at `W = 10`:

- **P (post-hoc).** `k_λ = 2` if `λ₁ − λ₂ ≤ 1` (spin 0 or ½), else `k_λ = 1`.

Because P was read off the admissible set it is a selection, not a prediction, on D, T and ³He.
The only honest test is out of sample: **⁴He** (`Z = N = 2`, `n = 12`), same object and
arithmetic, never computed under these rules. Frozen criterion: P passes on ⁴He iff
`|tower_P(⁴He)| ≤ 10`. Reported beside it: uniform `k = 1` and `k = 2`, and R-λ₂, R-λ₂⁺, R-2j,
R-dim. **Predicted: P fails** on ⁴He (at `n = 12` the near-balanced shapes `(7,5)`, `(6,6)` are
the largest blocks, `f^λ = 297, 132`, so a depth-2 cut there is unlikely to stay small). A pass
would still not make P derived: it would make P a candidate for an owner decision.
