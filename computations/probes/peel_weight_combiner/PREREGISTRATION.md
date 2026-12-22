# Preregistration: candidate peel weight w(A) for the operator-valued combiner

- **Block:** `conj:operator-valued-combiner-convergence` (folio/quantum-observable-universe/mass-theory/operator-valued-combiner-convergence.md)
- **Work item:** qou-qkev. Issue #14939; owner card 14, 17:27:56Z 2026-12-15, option "Candidate formula, preregistered test".
- **Status:** preregistered 2026-12-15. On 2026-12-22 the run stopped at its first step, because no level-A partition is recorded (see RESULT.md); nothing was computed. This file is otherwise unchanged since it was committed before any evaluation.

## Quantity tested

`cv(A) = χ^{λ_A}(β_atom(A))`, the character of the level-A irreducible `V_{λ_A}`, `λ_A ⊢ 3A`, of `H_{3A}(q)` on the canonical A-nucleon braid. The run first fixes `λ_A` for A = 2, 3, 4 from the block's own data (the partition whose character the production pipeline records as the level-A character) and records it here before computing any `w`.

## Candidate (fixed before the run)

Peeling one nucleon restricts `H_{3A+3}(q) ⊇ H_{3A}(q) ⊗ H_3(q)`, with Littlewood–Richardson multiplicities `c^{λ_{A+1}}_{λ_A, μ}`, `μ ⊢ 3`. On the component `V_{λ_A} ⊗ V_μ ⊂ V_{λ_{A+1}}` the double braiding of the peeled nucleon around the rest (the Wenzl/Jucys–Murphy interface operator) acts by `q^{2(κ(λ_{A+1}) − κ(λ_A) − κ(μ))}`, where `κ(λ) = Σ_{(i,j)∈λ} (j − i)` is the content sum, in the convention `(T_i − q)(T_i + q⁻¹) = 0` with the one-row partition on the q-eigenspace. Keeping only the λ_A-component of the restriction is part of the hypothesis. The candidate is

    w(A) = Σ_{μ ⊢ 3} c^{λ_{A+1}}_{λ_A, μ} · χ^μ(β_N) · q^{2(κ(λ_{A+1}) − κ(λ_A) − κ(μ))},

with `β_N` the 3-strand nucleon word in `H_3(q)`. No other weight, fit or choice enters.

## Test and refutation

- Compute `cv(2)`, `cv(3)`, `cv(4)` and `w(2)`, `w(3)` in exact arithmetic over `ℚ(q)` (sympy rational functions; no floating point).
- **Confirmed** at A if `cv(A+1) − w(A)·cv(A) = 0` as a rational function of `q`.
- **Refuted** if the difference is non-zero for A = 2 or A = 3. A refutation is recorded in the block as a negative result; no alternative candidate is tried in the same run.
- If `cv(4)` (in `H_12`) is not computable exactly in the available tooling, the run reports A = 2 only and says so.

## Literature

Littlewood–Richardson restriction for Hecke algebras at generic q (Wenzl 1988, Invent. Math. 92); Jucys–Murphy elements of the Hecke algebra and the action of the full twist by contents (Mathas, Iwahori–Hecke algebras and Schur algebras of the symmetric group, ch. 3). No result in the corpus computes `w(A)` from LR data.
