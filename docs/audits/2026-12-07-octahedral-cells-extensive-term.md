# Octahedral cells as the extensive strong binding term (2026-12-07)

**Issue:** qou#12738 · **Probe:** `computations/probes/octahedral_cells/` (preregistration committed before the run, on main) · **Scope (a).** Nothing wired, nothing Derived; AME2020 is the comparison boundary only.

## Literature first
FCC space is tiled by regular tetrahedra and octahedra, 2 tetrahedra and 1 octahedron per site (Coxeter, *Regular Polytopes* §4.7). Turaev–Viro on polyhedral decompositions (Kirillov–Balsam, arXiv:1004.1533) weights every 3-cell; by the linked-cluster theorem (Goldstone 1957) an omitted connected cell is an omitted extensive term. The production complex has no octahedra. Corpus: residual volume coefficient +1.71 MeV per nucleon under the TF edge rule (PR 12667); +1.59 on the one-density Coulomb base (PR 12716).

## What was tested
Blind weight from the corpus cell pattern (one factor ρ_q1 per extra vertex: face b·ρ, tetrahedron b·ρ²): an octahedron gets **b·ρ⁴** = 5.05 MeV, capped by the sixth root of its vertex caps (3 ports). OV: balanced octahedra (3 protons of 6) only; OV-any: every complete octahedron; O4: 4·b·ρ² (volume rule), balanced. Edges on TF. Complete octahedra: 0 at A = 4, 1 at 8, 16 at 40, 111 at 208.

## Results

| base | rule | mean % | weighted % | mean signed MeV | A ≥ 60 | residual vol / surf MeV |
|---|---|---:|---:|---:|---:|---|
| production | TF | 3.60 | 2.12 | −9.9 | 2.11 | +1.71 / −1.97 |
| production | OV | 3.53 | 2.20 | −2.9 | 2.09 | +1.78 / −2.21 |
| production | OV-any | 7.92 | 8.51 | +89.0 | 7.77 | +0.72 / −0.21 |
| production | O4 | 3.72 | 2.66 | +8.9 | 2.40 | +1.90 / −2.63 |
| one density | TF | 13.01 | 13.13 | −139.3 | 12.82 | +1.59 / −2.36 |
| one density | OV | 12.42 | 12.48 | −132.2 | 12.21 | +1.66 / −2.60 |
| one density | **OV-any** | 4.98 | **4.01** | −40.3 | 3.93 | +0.60 / −0.61 |
| one density | O4 | 11.47 | 11.39 | −120.4 | 11.17 | +1.77 / −3.02 |

## Verdict
- **Production base: negative (scope a) for all three.** OV and O4 add too little and do not lower the volume coefficient (balanced selection adds binding where the asymmetry term already over-binds; asymmetry coefficient −10.8 and −12.6). OV-any lowers the volume coefficient to +0.72 (bar ≤ 0.5 missed) and over-binds by 89 MeV mean (weighted 8.5 %).
- **One-density base (diagnostic, no bar):** OV-any takes the binding from 13.1 to **4.0 % weighted**, signed mean −139 → −40 MeV, residual volume +0.60 and surface −0.61, with no fitted number. If the one-density Coulomb of PR 12687 is adopted, a blind octahedral term of the size the cell pattern predicts accounts for about 70 % of the strong shortfall that the stronger Coulomb exposes. That is a Reading and a coincidence check, not a derivation: the ρ⁴ step is a pattern, and the base was not the preregistered one.
- Predictions: OV-any closest (held); volume near +0.4 (missed, +0.72); OV too small (held); O4 between (failed: O4 is above OV but adds a large negative asymmetry); light nuclei unchanged (held).

## Caveats from sibling threads
- PR 12725: the evaluator labels the first Z sites of `p_pref` as protons, so proton-rich nuclides get different cell counts from their mirrors. Every probe in this audit inherits that; balanced-cell selection (OV, O4) is the part most exposed to it.
- PR 12731: TF paired with the Pauli ladder costs 10 to 12 points on light drip-line nuclides; a TF + ladder row should not carry the A ≥ 4 domain unchanged.

## Next
On the one-density base, OV-any needs (i) an isospin-blind reason for counting every octahedron (tetrahedra are counted only when balanced), (ii) a Lean class (octahedral cell term, no instance) before any Conditional row, and (iii) the Coulomb base decision.

## Round 3 (owner cards 2026-12-07 06:44Z "Do all three" and 06:46:55Z "Both, as Conditional rows")

**Coulomb base.** Owner ruling: production stays on the q₀² Coulomb; the one-density Coulomb and the octahedral term are Conditional rows beside it.

**Lean.** `QOU/Nuclear/OctahedralCellTerm.lean`: class `OctahedralCellTerm` (strong = base + w·Σ caps over complete octahedra), **no instance**; proved under it: `base_le` (octahedra only add binding for w, caps ≥ 0), `le_base_add_card` (at most w per octahedron, so at most extensive), `eq_base_of_empty`. `QOU/Nuclear/ClosedLinkMirrorShare.lean`: a framed share t^a·u^b·w (u = t⁻¹, w = 1/[2]) is mirror-invariant iff a = b (`framed_share_bar_invariant_iff`, t > 0, t ≠ 1; stated over an ordered commutative ring, no field), so under the class `ClosedLinkShareIsFramedAndMirrorInvariant` (no instance) the closed-link share is exactly 1/[2]_t (`closed_share_eq_inv_qdim`), the geometric mean of z_D and its mirror (`open_mul_mirror`); the arithmetic bar average is mirror-invariant but z_D + z̄_D ≠ 2·(1/[2]_t) for t ≠ 1 (`arith_mean_ne_inv_qdim`, division-free), so the framed-share class singles out TF-G. Both files lean-direct exit 0, axioms propext / Classical.choice / Quot.sound, no `sorryAx`.

**Conditional row** `binding_one_density_octahedral` (ACCURACY §3.2c), preregistered in `PREREGISTRATION-row.md`: the existing one-density row (production strong part, site-sum Coulomb, shell at c_fcc) plus OV-any, which is isospin-blind and so free of the PR 12725 proton-labelling artefact. Producer `computations/probes/octahedral_cells/one_density_octahedral_row.py` reproduces the one-density row (16.16 % mean) and gives **7.90 % mean / 7.72 % median / 7.46 % weighted**; signed by band +3.4 % (A ≤ 16), −4.8 % (17–56), −7.3 % (57–150), −7.6 % (A > 150). Prediction (4 to 8 %) held. With production edges the row is weaker than the TF-edge diagnostic above (4.0 % weighted), because the production share binds less in heavy nuclei; TF on that row needs its own owner go.

## Round 4: the same row with TF edges (owner card 2026-12-07 07:13:23Z, "Add TF as a second row")

Preregistered in `computations/probes/octahedral_cells/PREREGISTRATION-row-tf.md` (own commit, before the run). It is the production-edge row with each edge share replaced by the TF rule, s = (q²/[2]_q)^(1−φ)·(1/2)^φ. φ is the fraction of the 2π dihedral angle around the edge that the present tetrahedra and octahedra fill. The rule is added as strong(TF) − strong(S0) on the mass-table strong part; S0 reproduces that part to 10⁻⁶ MeV on ¹⁶O, ⁵⁶Fe and ²⁰⁸Pb. Witness: `one-density-octahedral-row.witness.json`, variant `V5_TF_edges_plus_octahedra`.

| Row (2542 nuclides) | mean | median | weighted | signed A 2–16 | 17–56 | 57–150 | ≥ 151 |
|---|---|---|---|---|---|---|---|
| one density (V5) | 16.16 % | 16.55 % | 16.70 % | −4.3 | −11.7 | −15.4 | −17.5 |
| + octahedra, production edges | 7.90 % | 7.72 % | 7.46 % | +3.4 | −4.8 | −7.3 | −7.6 |
| + octahedra, TF edges | **4.77 %** | 4.19 % | 4.08 % | +10.3 | 0.0 | −3.5 | −4.2 |

The prediction held: the mean is in the 3–6 % window, it is below 7.90 %, and the light band got worse. (The prediction text says "from A ≥ 21", but the bands are 2–16, 17–56, 57–150 and ≥ 151. The claim holds for every band from 17 up.) The row is wired as a second Conditional row in ACCURACY.md §3.2c, `binding_one_density_octahedral_tf`. It is conditional on EdgeShareLogAffineInClosure and OctahedralCellTerm (neither has an instance) and on the one-density classes. Production is unchanged.

Caveats:
- The light band now overbinds by 10 %, and heavy nuclei still underbind by about 4 %. The two terms do not close the extensive term between them.
- The TF interpolation is a Reading. A sibling thread ("Derive the TF edge-share rule") reports a no-go for the angle-fraction form: arccos(1/3)/π is irrational, so the power is not a Hecke trace value. It is also pursuing a cell-count form from gluing.
