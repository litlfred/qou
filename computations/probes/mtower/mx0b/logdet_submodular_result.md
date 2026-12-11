# F15c(b) result: log det is submodular under positive glue (Lean, no numerics)

Pre-registration: `logdet_submodular_preregistration.md` (commit c7ddea7d2, before any proof).
Lean: `QOU/MassTheory/MTower/LogDetSubmodular.lean`. No `sorry`; standard axioms only. All six
pre-registered statements pass as stated.

| # | Statement | Lean |
|---|---|---|
| 1 | `Y` positive definite: `2 g·x − x·Yx ≤ g·Y⁻¹g` (complete the square) | `variational_bound` |
| 2 | `Y` positive definite, `H` positive semidefinite: `g·(Y + H)⁻¹g ≤ g·Y⁻¹g` | `inv_quad_antitone` |
| 3 | `det(Z + ggᵀ) = det Z · (1 + g·Z⁻¹g)` | `det_add_vecMulVec_self` |
| 4 | `ln det(Y + H + ggᵀ) − ln det(Y + H) ≤ ln det(Y + ggᵀ) − ln det Y` | `gain_antitone` |
| 5 | For `D(S) = ln det(X + Σ_{e∈S} g_e g_eᵀ)` and disjoint `P`, `Q`: `D(P ∪ Q) − D(Q) ≤ D(P) − D(∅)` | `group_diminishing` |
| 6 | For pairwise disjoint edge groups `G_p`: `D(⋃G_p) − D(∅) ≤ Σ_p (D(G_p) − D(∅))` | `sub_pairwise` |

## Consequence

Every electrical coupler is a sum of edge terms `c (e_u − e_v)(e_u − e_v)ᵀ = g gᵀ`, with
`g = √c (e_u − e_v)`. At a slot level `ε`, the glued operator is `X + Σ_e g_e g_eᵀ`, with
`X = 1 + ε(⊕ M)` positive definite and `g_e = √(εc_e)(e_u − e_v)`.

Item 6 then gives, at every level, `B(K_A) ≤ Σ_pairs B(pair)`. This holds:
- for ANY positive glue,
- wherever it attaches (same-site or cross-site),
- whatever the conductances, even if they differ from pair to pair,
- for any positive definite nucleon network `M`.

Summing over the slot levels keeps the inequality. A pair's gain `D(G_p) − D(∅)` is its
two-body binding: the other nucleons stay unglued, so their blocks factor out of the
determinant (`det_level_blockDiag`).

So F15c's cross-site negative is now a THEOREM, and the probe grid is no longer needed for it.
Under #10604, nothing is fitted or selected, and the attachment points stay a choice that is
not adopted.

## What this closes

"One slot per mode" with the production (log-det, polylog) slot function on any positively
glued electrical network cannot be super-pairwise. Measured: `³H/²H = 3.813 > 3`,
`⁴He/²H = 12.72 > 6`. Escaping would need a non-positive glue or a non-log-det slot function.
The lead has ruled both out as new choices under #10604.
