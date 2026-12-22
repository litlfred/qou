import QOU.Transcendental.MathlibExt.PimsnerPopa.Inequality

/-!
# The Pimsner–Popa inequality for finite-dimensional inclusions with a trace

Let `N = ⊕_k M_{n_k} ⊂ M = ⊕_l M_{d_l}` with embedding matrix `a`, a trace on `M` with weights
`t_l > 0`, its restriction with weights `s_k > 0`, and `E : M → N` the trace-preserving conditional
expectation (`MathlibExt.PimsnerPopa.condExp`). Pimsner and Popa (Theorem 6.1) show that
`E(Z) ⪰ λ Z` for every `Z ⪰ 0`, with `λ⁻¹ = max_l Σ_k min(a_kl, n_k) s_k / t_l`. That inequality
is **`condExp_ge_smul`**. (That no larger `λ` works is not proved here.)

## Why it holds

It is enough to take `Z = ξ ξᵀ` with `ξ` in one block `l`, and to test against a vector `y`. Split
`ξ` and `y` into their parts in the blocks `k`; each part is a matrix, `X_k` and `Y_k`, with
`a_kl` rows (the copies) and `n_k` columns. Then `⟨ξ, y⟩ = Σ_k tr(X_k Y_kᵀ)`, and
`⟨y, E(Z) y⟩ ≥ Σ_k (t_l/s_k) ‖X_k Y_kᵀ‖²`, because `E` averages the copies and the other blocks
only add squares.

1. `tr(X_k Y_kᵀ)² ≤ min(a_kl, n_k) ‖X_k Y_kᵀ‖²` (`sq_trace_pairing_le`): the trace only sees the
   column space of `X_k`, whose dimension is at most `min(a_kl, n_k)`. This is where the minimum
   in the formula comes from.
2. Cauchy–Schwarz over `k` with the weights `min(a_kl, n_k) s_k` gives
   `⟨ξ, y⟩² ≤ (Σ_k min(a_kl, n_k) s_k / t_l) ⟨y, E(Z) y⟩` (`column_le`).
3. A positive semidefinite `Z` is a sum of such squares (`kernel_factor`, `quadForm_le`).

-- Ref: [pimsner-popa-1986] Theorem 6.1
-/
