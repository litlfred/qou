# Can the corpus derive the octahedral weight b·ρ⁴? (2026-12-07)

Thread "Derive the octahedral binding term". Follows PR 12776 (`OctahedralCellTerm`, no instance; Conditional row
`binding_one_density_octahedral`, 7.90 % mean). Preregistration
`computations/probes/octahedral_weight_derivation/PREREGISTRATION.md`, committed and pushed before any run.
Scope (a): nothing wired, production unchanged. Part A uses no measured value.

## Literature first
Kenyon (Invent. Math. 150, 2002): isoradial conductance `tan θ`; the corpus face factor is the Kenyon ratio
`ρ = cot α₂ / cot α₁`, `cot² α_k = [k]/[k+2]` (`computations/probes/mtower/f3c_qtet_angles.lean`). Turaev–Viro (1992),
Kirillov–Balsam (arXiv:1004.1533): every 3-cell carries a weight; the direct TV octahedron was already scope (a)
negative (`2026-12-05-octahedral-turaev-viro-weight.md`). Cable cut law `tr(Sym_k) = Π_{m<k}(1 + z q [m+1]_{q²})`
(`CableSymmetriserTrace.tr_symL`). Corpus status: face `b·ρ` and tetrahedron `b·ρ²` are an ansatz
(`2026-12-06-binding-term-origins.md` rows 5–6); only `ρ` has a derivation.

## Result: no-go for "derive ρ⁴ from the corpus as it stands"
Lean `QOU/Nuclear/OctahedralWeightRules.lean` (lean-direct exit 0, sorry-free, axioms propext / Classical.choice /
Quot.sound; division-free, numerators `n_k = qᵏ − pᵏ`, `qp = 1`). Exact check `exact_check.py`: 17/17 PASS.

| | statement | octahedron weight / b |
|---|---|---|
| A2 | an exponent affine in (V, d) through face (3,2)↦1 and tetrahedron (4,3)↦2 is `c = 1 − a`, `e = −1 − a`, octahedron `2 + 2a` (`affine_exponent_oct`) | `ρ^{2+2a}`, a free |
| A5 | per vertex, `b·ρ^{V−2}` (class `PerVertexKenyonFactor`, no instance) | ρ⁴ = 2.218 |
| A5 | per dimension, `b·ρ^{d−1}` (class `PerDimensionKenyonFactor`, no instance) | ρ² = 1.489 |
| A3 | Kenyon ladder `cot α_{V−1}/cot α₁` (continuing the one derived ratio) | √([3][5]/[7]) = 1.444 |
| A4 | cable cut ratios `c_k = [2][k+1]/[k+2]`, `c₂ = ρ²`, strictly increasing (`cable_det`: `[k+1]² − [k][k+2] = 1`) | no constant factor |

Both A5 rules reproduce face and tetrahedron and differ on the octahedron (`oct_weights_differ`, since
`ρ² = 1 + [2]/[4] > 1`, `rho_sq_gt_one_cleared`). The ladder reproduces the face but its tetrahedron `[3]/√[5]` is
strictly below production `ρ²` (`ladder_tet_lt_production`, from `[2]²[5] − [4]² = [5] − [1]`), so the production
tetrahedron is itself not the ladder continuation. `octahedralCellTerm_of_perVertex`: the per-vertex class supplies
the weight `b·ρ⁴` of `OctahedralCellTerm`. So the Conditional is **sharpened**, from "octahedra weigh b·ρ⁴" to
"cell weights carry one Kenyon factor per vertex beyond the edge", and **not discharged**. The same class would also
have to account for the tetrahedron, whose `ρ²` has no derivation either.

## Diagnostic rows (Part B, no selection)
`rule_rows.py`, witness `octahedral-weight-rule-rows.witness.json`, same base and producer as PR 12776:

| rule | mean % | median % | weighted % | signed % A≤16 / 17–56 / 57–150 / >150 |
|---|---:|---:|---:|---|
| per vertex ρ⁴ (PR 12776, reproduced) | 7.90 | 7.72 | 7.46 | +3.4 / −4.8 / −7.3 / −7.6 |
| per dimension ρ² | 10.59 | 10.57 | 10.49 | +0.9 / −7.1 / −10.0 / −10.9 |
| Kenyon ladder | 10.76 | 10.76 | 10.68 | +0.7 / −7.2 / −10.1 / −11.1 |

Prediction (9–13 % for the two rivals, worse than ρ⁴) held. A score does not choose between rules. Every rule still
under-binds above A = 16, so `ρ⁴` is not tuned to AME.

## What would derive it
A statement that a cell weight multiplies by `ρ` for each vertex added, in the corpus, would be an instance of
`PerVertexKenyonFactor`. Candidates named, not done: a vertex-by-vertex (shelling) Schur complement of the Kenyon
Laplacian whose conductance ratio stays `cot α₂ / cot α₁` at every step; or a cable statement whose successive ratios
are constant (A4 excludes the colour-k symmetriser trace).

## Round 2: the shelling route (owner card 07:49Z "PR, then try shelling route")
Preregistration `PREREGISTRATION-shelling.md` (pushed 76d7d2102 before the proof; one combinatorial enumeration was
run first and is disclosed there). Lean `QOU/Nuclear/OctahedralShelling.lean` (lean-direct exit 0, sorry-free; axioms
propext / Classical.choice / Quot.sound, `decide` lemmas propext only). Exact check `shelling_check.py`: 7/7 PASS.

**Hypothesis** `ShellingProductWeight` (no instance): a cell weight is `C · Π_i f(d_i)` over a vertex order, `d_i` the
number of earlier neighbours of vertex `i`, and the result does not depend on the order.

- Simplices give back-degrees `0, 1, …, n−1` for every order, so edge, face and tetrahedron impose no consistency.
- The octahedron has five back-degree multisets over its 720 orders (`octBackDeg_1…5`, by `decide`). Order
  independence forces `f` geometric on 0…4 (`oct_forces_geometric`), so the weight is `C·f₀^V·r^E`.
- With edge `b`, face `b·ρ`, tetrahedron `b·ρ²`: `r = 1`, `f ≡ ρ`, and the octahedron is **b·ρ⁴**
  (`shelling_oct_weight`); the per-dimension `b·ρ²` is excluded (`shelling_excludes_perDimension`).

**Verdict: conditional derivation.** Under the shelling hypothesis the octahedral weight `b·ρ⁴` is forced, and it is
the only rule of the earlier table that survives; no new number, the Conditional row stays at 7.90 %. Still open,
so still no instance of `OctahedralCellTerm`: (i) the shelling hypothesis itself (a vertex-local Schur pivot; Kirchhoff
elimination pivots are not vertex-local in general), (ii) the tetrahedron's `ρ²`, which the shelling rule takes as input.
Caveat: the production hinge term `b·ρ²·η_TV` is a gluing correction, not a cell weight, and is not tested here.
