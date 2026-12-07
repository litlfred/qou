# F15c(b) pre-registration: log-det submodularity under PSD glue (Lean only, no numerics)

The lead chose option (b), under the owner rule *"formalize first.... only reduce fittings from
here on out.. do not add"* (#10604). Written before any proof attempt. No numerics; no new
choice; signed couplers and glue-as-Dirichlet are NOT pursued (new choices).

## Statements to prove (over ℝ, Mathlib `PosDef` / `PosSemidef`)

1. **Variational bound.** `Y` positive definite, any `g`, `x`: `2 g·x − x·Yx ≤ g·Y⁻¹g`.
2. **Inverse antitone on a direction.** `Y` positive definite, `H` positive semidefinite:
   `g·(Y + H)⁻¹g ≤ g·Y⁻¹g`.
3. **Rank-one determinant.** `det(Z + g gᵀ) = det Z · (1 + g·Z⁻¹g)` for invertible `Z`.
4. **Diminishing returns (rank one).** `Y` positive definite, `H` positive semidefinite:
   `ln det(Y + H + g gᵀ) − ln det(Y + H) ≤ ln det(Y + g gᵀ) − ln det Y`.
5. **Set-function submodularity.** For `D(S) = ln det(X + Σ_{e∈S} g_e g_eᵀ)` (`X` positive
   definite; one vector per glue edge, any electrical coupler being a sum of such edges):
   for disjoint edge sets `P`, `Q`, `D(P ∪ Q) − D(Q) ≤ D(P) − D(∅)`.
6. **Sub-pairwise for any PSD glue.** For pairwise disjoint edge groups `G_p` (one per nucleon
   pair), `D(⋃_p G_p) − D(∅) ≤ Σ_p (D(G_p) − D(∅))`. At every slot level
   (`X = 1 + ε(⊕ M)`, `g_e = √(ε c_e)(e_u − e_v)`) this is `B(K_A) ≤ Σ_pairs B(pair)`.

Pass = all six in Lean, no `sorry`, standard axioms only. Fail = report which step fails.
