# Which poles move, and how: exact effect of network moves on the spectrum; gluing law

Issue #11987 (follow-up to PR #11988). Lean files `MathlibExt/Electrical/{BraidMoveSpectrum,MovedPoles}.lean`
(sorry-free, `lean`-direct exit 0, axioms propext/choice/Quot.sound only; run against a lean-direct overlay
that adds the `SchurComplement` and `ColumnRowPartitioned` oleans missing from the restored cache, not `lake build`).
Exact probe `computations/probes/braid_move_spectrum_probe.py` (Fractions, 30 random instances per identity).
Everything is network mathematics. No measured value, no collider claim.

## 1. Statements (proved unless tagged)

Let L be a weighted Laplacian, χ(t) = det(L − t), response f(t) = bᵀ(L−t)⁻¹b with b = e_u − e_v.

| move | exact effect | status |
|---|---|---|
| raise edge uv by δ (rank one) | det(L+δbbᵀ − t) = det(L−t) + δ·bᵀadj(L−t)b ; trace +2δ | Lean `det_add_smul_vecMulVec`, `trace_add_smul_vecMulVec` |
| **which poles move** | exactly the λ with ⟨b,v⟩ ≠ 0; an eigenvector orthogonal to b stays an eigenvector with the same eigenvalue; in an eigenspace of multiplicity m only one direction moves (multiplicity drops by one) | Lean `fixedPole`; moved/fixed split on K4 below |
| **how they move** | roots of 1 + δ Σ_k w_k/(λ_k − t) = 0, w_k = ⟨b,v_k⟩²; interlacing N(t)−1 ≤ N'(t) ≤ N(t) (N = number of eigenvalues below t) | secular form from the det lemma; interlacing exact-probe checked (classical Cauchy/Weyl, not Lean) |
| K4, raise single edge 01 (weight a) by δ | pole 2(b+c) **fixed**; poles 2(a+c), 2(a+b) → 2a+b+c+δ ± √((b−c)²+δ²); χ = (−t)(2(b+c)−t)((2a+b+c+δ−t)² − (b−c)² − δ²) | Lean `k4Move_e1`, `k4Move_charDet`; probe C1 |
| K4, raise a whole opposite pair a → a+δ | poles 2(a+c), 2(a+b) shift by exactly 2δ, 2(b+c) fixed, eigenvectors unchanged | follows from WeightedK4Spectrum |
| series (R2) | tree weight × (c₁+c₂) | Lean `series_tree` |
| Y–Δ (R3) | response preserved; tree weight τ(Y) = (a+b+c)·τ(Δ) | Lean `yDelta_tree`; full spectrum **not** preserved |
| eliminate interior nodes (Kron) | det = det(L_II)·det(Schur) | Lean `det_fromBlocks_schur`; Schur interlacing λ_j(L) ≤ λ_j(S) ≤ λ_{j+n_I}(L) (grounded L): exact-probe checked (B5) |

Bound for a real-number reading: a δ > 0 edge raise moves each pole up by at most the gap to the next pole, and the poles' total shift is 2δ.

## 2. Gluing law (answers "eigenvalues are not additive")

Glue two cells along a boundary set B. The response matrices Λ_i(t) = L_i,BB − L_i,BI (L_i,II − t)⁻¹ L_i,IB **add**:

  det(L_glued − t) = det(L₁,II − t)·det(L₂,II − t)·det((Λ₁(t) − t·[B]) + Λ₂(t)) .

Lean `glue_det` / `glue_quadform` (Sum-indexed, unit hypotheses on the interior blocks; the −t on B is carried by A₁+A₂).
Probe C2 checks it for two K4 cells glued at a vertex and along an edge. So the poles of a glued chain are the zeros of
det(Λ₁+Λ₂), and every cell enters only through its own response. For a K4 cell with weights (a,b,c) and gluing vertex p:
[(L−t)⁻¹]_pp = ¼ Σ_χ 1/(λ_χ − t) over λ ∈ {0, 2(b+c), 2(a+c), 2(a+b)} (character argument; not separately checked).

## 3. Gaps and speculative items (not claimed)

- **Glued-chain closed form in x = q^k:** the law above reduces it to a determinant of size |B|; a closed form in q needs the cell responses for the weights (q^i,q^j,q^l); not derived.
- **Interlacing and Schur-interlacing are probe-checked, not Lean-proved** (classical Cauchy/Weyl; Mathlib lacks a ready lemma here).
- **Which constants/N-table entries this could compute, and a "frequency response from QOU axioms":** see
  `docs/speculative/2026-12-05-response-matrix-qou-axioms.md` (speculative, not corpus).
