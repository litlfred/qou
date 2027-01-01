# Fine-Structure Constant `1/α`: Photon-Vertex `σ₀σ₁⁻¹` Cubic Bar-Odd `-h²` Extraction, `qou-afb0` Non-Perturbative Bridge, and 85-dps Compute Accuracy Audit (2026-12-30)

**Scope:** Electromagnetic fine-structure constant `1/α` (`ACCURACY.md` Table 3.3a; `conj:alpha-em-two-loop-bloch-schwinger`; `prop:em-coupling-projection` / `F36`; epic `qou-afb0`, PRs `#21611`, `#21618`, `#21622`, `#21638`, `#21661`, and open PRs `#21513`, `#21486`, `#21440`).
**Lean module:** [`PhotonVertexCubicAndNonPerturbativeBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/PhotonVertexCubicAndNonPerturbativeBridge.lean) (pure Stage-`T2` ring-first over `[CommRing R]`, `[Ring A] [Algebra R A]`, and `[LinearOrder R] [IsStrictOrderedRing R]`; `0 sorry`, `0` custom axioms, `0 [Field]`, `0 ℝ/ℂ`, `0 Matrix`, `0` measured values).
**Certified 85-dps witness:** [`alpha_em_photon_vertex_and_nonpert_bridge_probe.py`](../../computations/alpha/alpha_em_photon_vertex_and_nonpert_bridge_probe.py) → [`alpha_em_photon_vertex_and_nonpert_bridge_probe.witness.json`](../../computations/alpha/alpha_em_photon_vertex_and_nonpert_bridge_probe.witness.json) (`0` `nonexact-compute-audit` hits, `0` fitted parameters, both `q_proton` and `q_muon`).

No paper text, definition, named choice, calibration `q₀`, or scored production table changes here.

---

## 1. Closing the Algebraic Obstruction on the True Photon Vertex `V = σ₀ σ₁⁻¹` (`ACCURACY.md` Table 3.3a Note [3])

`ACCURACY.md` Table 3.3a note [3] records two facts about the Form-B loop factor `(1 - h² α)` (`h = q - q⁻¹`):
1. The four-topology single-crossing vertex-pair sum (`EmPhotonJoinRules.barOdd_eq`, `EmFermionLoopFourTopology`) produces `-h²`, and taking that scalar as the `α²` coefficient is the bar-odd loop-sign postulate.
2. *"For a vertex satisfying the Hecke quadratic `-h²` is minus the Reeb pressure at `q²` (`ReebPressureBraided`; identity only, not a derivation of the loop factor, **and the photon vertex `σ₀ σ₁⁻¹` does not satisfy that quadratic**)."*

The algebraic obstruction in (2) is closed here over **every** commutative ring `R` and **every** associative `H₃(q)`-algebra `A` (`HeckeH3Rel h a b` from `QOU.Mass.BorromeanPhotonFactorisation`):

- **Universal cubic and annihilated 3-cycle defect (`vertex_sq_sub_inv`, `vertex_three_cycle_annihilated`):**
  With `V = σ₀ σ₁⁻¹` and `V⁻¹ = σ₁ σ₀⁻¹`:
  $$V^2 - V^{-1} = -h^2 (V - 1), \qquad (V - 1)\bigl(1 + V + V^{-1} + h^2\bigr) = 0.$$
- **Bar-involution and `B₃`-conjugacy invariance (`vertexBar_three_cycle_annihilated`, `conj_three_cycle_annihilated`):**
  Both the bar-image `V̄ = σ₀⁻¹ σ₁` and every `B₃`-conjugate `g V g⁻¹` satisfy the identical annihilated 3-cycle law, so the scalar `-h²` is a genuine invariant of the photon's `B₃`-conjugacy class (owner ruling 2026-12-15).
- **Universal 4-topology cross-pair sum in all of `H₃(q)` (`photon_cross_four_topology_eq_neg_h_sq`):**
  Without even projecting to the 2D doublet, pairing the true photon vertex `σ₀ σ₁⁻¹` and its bar-image `σ₀⁻¹ σ₁` against the same-chirality pairs `σ₀ σ₁` and `σ₀⁻¹ σ₁⁻¹` cancels identically to `-h²` across **every** representation of `H₃(q)`:
  $$(\sigma_0 \sigma_1^{-1}) + (\sigma_0^{-1} \sigma_1) - (\sigma_0 \sigma_1) - (\sigma_0^{-1} \sigma_1^{-1}) = -h^2 \cdot 1.$$
- **Exact extraction of both Form-B `-h²` and `θ`-graph `-[3]_q` on the 2D photon doublet `V_{(2,1)}` (`photon_doublet_three_cycle_eq_neg_h_sq`, `photon_doublet_theta_casimir_and_gap`, `doublet_photon_vertex_exact_scalars`):**
  On `V_{(2,1)}` (realized matrix-free via `Module.End R (Fin 2 → R)` for any unit `q : Rˣ`, where `V - 1` has adjugate relation `(V - 1) · adj(V - 1) = (3 + h²) · 1 = [3]_q · 1`):
  - **Form-B bar-odd scalar directly from `V = σ₀ σ₁⁻¹`:** `1 + V + V⁻¹ = -h² · 1` (the `q`-deformation of the classical `S₃` 3-cycle relation `1 + V + V⁻¹ = 0`), giving `1 + α (1 + V + V⁻¹) = (1 - h² α) · 1`.
  - **`θ`-graph scalar directly from the same vertex:** `-(V - 1)(V⁻¹ - 1) = V + V⁻¹ - 2 = -(3 + h²) · 1 = -[3]_q · 1`.
  - **Exact Form-B vs `θ`-graph offset:** `(1 + V + V⁻¹) - (-(V - 1)(V⁻¹ - 1)) = 3 · 1` (the classical `q = 1` 3-cycle Casimir).

**What stays open (honest boundary):** This closes the algebraic obstruction that `σ₀ σ₁⁻¹` fails the single-crossing Hecke quadratic. That this `H₃(q)` scalar enters the dynamical inverse-coupling equation as the `O(α²)` coefficient remains the physical bar-odd loop-sign premise (`ACCURACY.md` note [3]; `2026-12-26-what-can-shift-alpha.md`).

---

## 2. Bridging the Dec 29 `qou-afb0` Non-Perturbative Bounds (`#21611`, `#21618`, `#21622`, `#21638`, `#21661`) to Form B and Form C

The Dec 29 `qou-afb0` campaign proved rigorous non-perturbative bounds for a charged lattice strand coupled to a Gaussian photon (`t = 4π α_bare`, `1/α_far = 1/α_bare + 4π P / (1 - t P)`):
- `#21611` (`ChargedLoopShift`, `ChargedLoopBound`): spinless `0 ≤ P ≤ X`, shift `0 ≤ P/(1 - tP) ≤ X/(1 - tX)`, and `formula_exceeds_ceiling` (`[2]_q/(8π) > (2/(3π))²`).
- `#21618` (`UniformLoopBound`): volume-uniform dressed bound `|P - D_t| ≤ 3 s g / (1 - s)` (`s = t g < 1`).
- `#21622` (`ChargedLoopTwoSided`): two-sided dressed bound `X_ν - R_ν √X_ν ≤ P ≤ X_ν ≤ X`.
- `#21638` (`PositiveTransferResponse`) & `#21661` (`WilsonDeterminantBound`): spin-1/2 Wilson fermion for bare mass `m > -1` satisfies `|det M(A)| ≤ det M(0)` and `0 ≤ P ≤ 1/t` (so `0 ≤ t_obs ≤ t`).

Section 3 of `PhotonVertexCubicAndNonPerturbativeBridge.lean` bridges these non-perturbative results directly to Form B and Form C in pure ordered `[CommRing R]` (zero `Field`, zero `ℝ/ℂ`):

| Result | Lean declaration | Role in the `1/α` bridge |
|---|---|---|
| Exact cleared shift difference & monotonicity | `nonpert_shift_diff_cleared`, `nonpert_shift_monotone_cleared` | `P₂ r₂ - P₁ r₁ = (P₂ - P₁) r₁ r₂` (`rᵢ(1 - t Pᵢ) = 1`); lifts response inequalities directly to `1/α_far - 1/α_bare`. |
| Dressed-loop envelope on `1/α_far` | `nonpert_dressed_shift_envelope_cleared` | Lifts `#21618` (`|P - D_t| ≤ ε`) and `#21622` (`X_ν - δ ≤ P ≤ X_ν`) to `|P r_P - D r_D| ≤ ε r_hi r_D`. |
| Spin-1/2 screening floor | `spin_half_screening_floor_cleared` | Lifts `#21638`/`#21661` (`0 ≤ P`, `t P ≤ 1`) to `0 ≤ t(1 - t P) ≤ t` (`1/α_far ≥ 1/α_bare`). |
| Pure ordered-ring spinless ceiling exclusion | `spinless_ceiling_excludes_form_bc_pair_ring` | Removes `Real.pi` from `#21611` `formula_exceeds_ceiling`: for any `q > 0` (`q u = 1`) and `16 < 9 π`, `32 π < 9 π² (q + u)` (`H_q/(2/(3π))² = 1.77677 > 1` at `q₀`). |
| Form-C net `O(α²)` screening-sign dichotomy | `formC_net_two_loop_curvature_neg_screening_sign` | Since `0 < Δ_{B₃}(q₀) < 8 π h²`, Form C's net `O(α²)` coefficient `c₂ - h² H_q = -0.00261916 < 0` has the **screening sign** (`A_B < A_C < A_A`), matching `P(t) ≤ X_ν ≤ X`, unlike the positive geometric series `(4π X)³ α²`. |
| Two-sided Form B → Form C secant bracket | `formC_minus_formB_secant_cleared`, `formC_minus_formB_secant_bracket_cleared` | Proves `(A_C - A_B) · S = c₂` with `T₀² - H ≤ S ≤ 3 U² - 2 T₀² - H`, certifying the `+0.34111 ppb` jump (`15.147×` error reduction from `-2.383σ` to `-0.157σ`). |

---

## 3. 85-dps Certified Compute Accuracy Verification (`0` `nonexact-compute-audit` Hits)

Evaluated at 85 digits via `set_compute_dps(85)` and certified `exact_algebraic.schwinger_branch` interval root isolation (zero `float64`, zero `mp.dps =`, zero float literals, residuals `< 10⁻⁷⁸`):

| Observable / Diagnostic | Proton pin `q_p` | Muon pin `q_μ` |
|---|---|---|
| Form B `1/α` (`c₂ = 0`) | `137.03599912695091242017` (`-0.3652 ppb`, `-2.383σ`) | `137.03601000259553745778` (`+78.998 ppb`, `+515.5σ`) |
| Form C `1/α` (`c₂ = H Δ_{B₃}/(8π)`) | `137.03599917369576068487` (`-0.0241 ppb`, `-0.157σ`) | `137.03601004934038268496` (`+79.339 ppb`, `+517.7σ`) |
| 3-Loop `Δ_{B₄}` `1/α` | `137.03599917370660045852` (`+0.000079 ppb` vs Form C) | `137.03601004935122245710` (`+0.000079 ppb` vs Form C) |
| Form B → Form C collapse | `15.147×` (`+0.34111 ppb`) | `0.996×` (`+0.34111 ppb`) |
| Spinless ceiling ratio `H / (2/(3π))²` | `1.7767740441` (`> 1`) | `1.7767740462` (`> 1`) |
| Form C net `O(α²)` curvature `c₂ - h² H` | `-0.0026191604421` (`< 0`, screening sign) | `-0.0026191611454` (`< 0`, screening sign) |
| Symbolic `H₃(q)` / `V_{(2,1)}` / `V^{⊗3}` checks | `12 / 12` passed | `12 / 12` passed |
| `nonexact-compute-audit` hits | `0` | `0` |

---

## 4. Remaining Open `1/α` Gaps & Coordination Inventory (Dec 30 `main`)

1. **Open `1/α` PRs `#21513`, `#21486`, `#21440`:** All three carry recorded owner approvals in `docs/coordination/owner-rulings.md` and are currently `CONFLICTING` **solely** on the shared append-only files `docs/coordination/owner-rulings.md` and `folio/quantum-observable-universe/lean/QOU.lean` (plus a 3-line pointer in `docs/audits/2026-12-26-what-can-shift-alpha.md` for `#21486`). Their mathematical Lean modules (`CarrierSurfaceZeroMode.lean`, `PhotonLinkPhase.lean`, `StrandVacuumResponse.lean`, `PhotonInField.lean`) are pure `[CommRing R]` / ordered `[CommRing R]` and disjoint from each other and from this PR.
2. **`F36` (`α = q⁻¹ / ([9]_q [10]_q)`):** The genus-4 torus-knot classification (`T(2,9)`, `T(3,5)`) and the Haar rewriting `[9][10] h(δ⁸ α̂⁸) h(α̂⁹ δ⁹) = q⁻¹` (`HaarConsecutiveDegrees.lean`, `2026-12-26-haar-form-of-alpha.md`) are proved; the three open clauses remain: (i) why force carriers saturate Bring's genus `g = 4`, (ii) why each carrier contributes the `q`-integer of its crossing number rather than its strand count, and (iii) why the two factors multiply to give the Coulomb strength between charges.
3. **Existing `nonexact-compute-baseline.json` `alpha` debt (tracked separately to avoid colliding with PR `#21663`):** `computations/alpha/alpha_em_two_loop_bloch_schwinger_probe.py` (`precision: 2`), `alpha_em_pslq_uniqueness.py` (`precision: 1`), `alpha_em_q_difference_fourier.py` (`precision: 1`), and `computations/probes/fine_structure_bound/two_sided.py` (`precision: 2`) still carry direct `mp.dps =` assignments, and `a4star.py` uses a 12-digit float literal for `q₀`. Those should be drained in a dedicated baseline-shrink PR once `#21663` merges.

---

## 5. Literature

- N. Iwahori, *On the structure of a Hecke ring of a Chevalley group over a finite field*, J. Fac. Sci. Univ. Tokyo 10 (1964), 215–236 (`iwahori1964`): defining presentation of the Iwahori–Hecke algebra `H_n(q)`.
- C. Kassel and V. Turaev, *Braid Groups*, Springer GTM 247 (2008) (`kassel2008`): Burau / 2D doublet representation of `B_3` and `H_3(q)`.
- J. Schwinger, *On Quantum-Electrodynamics and the Magnetic Moment of the Electron*, Phys. Rev. 73 (1948), 416 (`schwinger1948`); *On Gauge Invariance and Vacuum Polarization*, Phys. Rev. 82 (1951), 664–679.
- M. Lüscher, *Construction of a selfadjoint, strictly positive transfer matrix for Euclidean lattice gauge theories*, Commun. Math. Phys. 54 (1977), 283–292 (`luscher1977`): positive transfer matrix underlying `#21638` and `#21661`.
- D. Brydges, J. Fröhlich, and E. Seiler, *On the construction of quantized gauge fields I*, Ann. Phys. 121 (1979), 227–284: lattice diamagnetic and vacuum-polarization bounds underlying `#21611`–`#21622`.
- J. Ginibre, *General formulation of Griffiths' inequalities*, Commun. Math. Phys. 16 (1970), 310–328; J. Mecke, *Stationäre zufällige Maße auf lokalkompakten Abelschen Gruppen*, Z. Wahrsch. 9 (1967), 36–58: dressed-loop inequalities in `#21622`.
