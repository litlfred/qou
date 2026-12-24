# Preregistration: can the corpus derive the octahedral weight b·ρ⁴? (written before any run)

Thread "Derive the octahedral binding term". Follows PR 12776 (`OctahedralCellTerm`, no instance;
Conditional row `binding_one_density_octahedral`, 7.90 % mean). Scope (a): nothing wired, production
unchanged. AME2020 enters only at the comparison boundary of part B; part A uses no measured value.

## Literature first
- Kenyon, *The Laplacian and Dirac operators on critical planar graphs*, Invent. Math. 150 (2002):
  isoradial conductance `tan θ`. The corpus face factor is the Kenyon ratio
  `ρ = cot α₂ / cot α₁` of the Jones–Wenzl q-tetrahedron angles, `cot² α_k = [k]/[k+2]`
  (`computations/probes/mtower/f3c_qtet_angles.lean`, `tan_sq_eq_pivot_product`).
- Turaev–Viro (1992); Kirillov–Balsam (arXiv:1004.1533): every 3-cell of a polyhedral decomposition
  carries a weight. The direct TV weight of the octahedron was computed in
  `docs/audits/2026-12-05-octahedral-turaev-viro-weight.md` (1.7–3.0 tetrahedron weights, label-dependent,
  scope (a) negative).
- Cable cut law (`QOU/MassTheory/MTower/CableSymmetriserTrace.lean`, `tr_symL`):
  `tr(Sym_k) = Π_{m<k} (1 + z q [m+1]_{q²})`; at the SU(2) point the normalised cable traces are
  `δ_k = [k+1]/[2]^k`.
- Corpus status of the production weights (`docs/audits/2026-12-06-binding-term-origins.md` rows 5–6,
  `tetrahedral-simplicial-network-saturation.md` item 3): face `w₂ = ρ·b` and tetrahedron `w₃ = ρ²·b`
  are stated as an ansatz; only `ρ` itself has a derivation (the Kenyon ratio).

## Part A — exact statements (Lean + exact check, no measured value)
Notation `[n] = (qⁿ − q⁻ⁿ)/(q − q⁻¹)`, real `q > 1`, division-free in Lean (numerators `n_k = qᵏ − q⁻ᵏ`).
- **A1** `ρ² = [2][3]/[4] = 1 + 1/(q² + q⁻²) > 1` (already in the corpus; restated as the input).
- **A2 (underdetermination).** A monomial rule `w(cell) = b·ρ^{f}` with `f` affine in (vertex count V,
  dimension d) that reproduces face (V=3, d=2, f=1) and tetrahedron (V=4, d=3, f=2) is the
  one-parameter family `f = αV + (1−α)d − 1 − α`, which gives the octahedron (V=6, d=3) `f = 2 + 2α`.
  Per-vertex (α = 1) gives `ρ⁴`; per-dimension (α = 0) gives `ρ²`. Prediction: holds; so the
  face/tet pattern alone does **not** fix `ρ⁴`.
- **A3 (Kenyon ladder continuation).** Continuing the one derived ratio by telescoping,
  `w(V)/b = cot α_{V−1}/cot α₁`, gives face `ρ` (agrees), tetrahedron `[3]/√[5]` and octahedron
  `√([3][5]/[7])`. Prediction: the ladder tetrahedron is strictly below production `ρ²`, via the exact
  identity `[2]²[5] − [4]² = [5] − [1] > 0`; so the production tetrahedron is not the ladder
  continuation, and the ladder octahedron is not `ρ⁴`.
- **A4 (cable cut ratios).** The successive cable ratios `c_k = δ_k/δ_{k+1} = [2][k+1]/[k+2]` are
  strictly increasing (`[k+1]² − [k][k+2] = 1`), with `c₂ = ρ²`. Prediction: the cable law supplies
  no constant per-vertex factor, so it does not give `ρ⁴` either.
- **A5** Under a class `PerVertexKenyonFactor` (cell weight `b·ρ^{V−2}`, no instance) the octahedron
  weight is `b·ρ⁴`, which instantiates the weight of `OctahedralCellTerm`; under
  `PerDimensionKenyonFactor` (`b·ρ^{d−1}`) it is `b·ρ²`; both agree on face and tetrahedron and
  differ on the octahedron because `ρ² ≠ 1`.

Expected verdict for the ask "derive b and ρ⁴": **no-go at the level of the corpus as it stands** —
`ρ⁴` is one of several rules consistent with the derived and ansatz weights, not a consequence of them.
The Conditional is sharpened to the per-vertex class, not discharged.

## Part B — diagnostic rows (scope a; nothing is selected by closeness to AME)
Same producer and base as `one_density_octahedral_row.py`, octahedral weight replaced by
(i) `b·ρ⁴` (must reproduce 7.90 % mean), (ii) `b·ρ²` (per-dimension), (iii) `b·√([3][5]/[7])` (ladder).
Prediction (written now): (ii) and (iii) both add about two thirds of (i) and land between 9 % and
13 % mean, worse than (i). A worse score does not refute (ii) or (iii), and a better score would not
derive (i): the choice between rules is a derivation question, reported as such.
