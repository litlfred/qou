# Preregistration: per-block cut depth from the partition's shape (qou-9f4h)

Frozen 2026-12-07, before any tower under these rules is computed. Lead from the literature pass
in `2026-12-07-klambda-pressure-depth-results.md` (on PR #12721): finite Rogers–Ramanujan
polynomials and the principal specialisation `s_λ(1, q, …, q^{N−1})` tie product length to the
partition.

## Rules (frozen now; no data used to choose them)

- **R-ℓ (primary).** `k_λ = ℓ(λ)`, the number of rows of `λ`.
- **R-λ₁.** `k_λ = λ₁`, the length of the first row.

## Object and setup

Identical to the pressure-depth test: `tower = Σ_λ y_λ Σ_a Φ^{[≤k_λ]}(μ_a^{(λ)})`, current
production word, convention D `y_λ`, proton pin, ball arithmetic at 256 bits, D, T, ³He.
Reference rows `k = 1` and `k = 2` uniform.

## Reported, and predicted outcome

Reported: the signed tower per rule and atom. Diagnostic only: whether `|tower|` is O(1). No AME
scoring (the dimensionless → MeV map is unspecified, `qou-f1wk`).

**Predicted: R-ℓ fails** (towers ≫ 1): under convention D only blocks with ≤ 2 rows carry
weight, so R-ℓ puts `k = 2` on every two-row block, and the uniform `k = 2` towers recorded in
the bean are 24–181. **R-λ₁ fails more strongly** (`λ₁ ≥ n/2`, deep cuts).
