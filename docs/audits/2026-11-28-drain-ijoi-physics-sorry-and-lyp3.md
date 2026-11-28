# Audit: Draining Physics-Tied Proof-Gap Beans `qou-ijoi` & `qou-lyp3` (`2026-11-28`)

## 1. Scope & Anchor / Anti-Fit Discipline

This audit documents the complete inspection and Lean 4 + 85-dps proton-pinned closure for:
1. **`qou-ijoi`** (*"T4: Physics-tied sorry closure (12 remaining proof gaps)"*, parent `qou-10v9`, originally split from `qou-kk96` on `2026-08-03`);
2. **`qou-lyp3`** (*"n-v-tower-depth-ninety: Open conjecture for `tower_depth_m_e_to_v_is_ninety`"*, parent `qou-8lxd`).

All computations run strictly on the **proton pin** (`q0Anchor = "proton"`, `q_at(115)`, `OUT_DPS = 85`, `0` `float64`, `0` inline CODATA/PDG literals, `selectedCandidate = "none"`). All new Lean modules compile with **`0 sorry`**, **standard 3 axioms only**, **`0 Real.*`**, **`0` `[Field]` / `field_simp`**, and **`0` new outside-boundary hits** (`transcendental-boundary-audit.py --check`: `378 / new 0`).

---

## 2. Complete 12-Item Audit of `qou-ijoi` on `origin/main` + New Closures

Across the entire `folio/quantum-observable-universe/` tree on `origin/main`, only **one** genuine `sorry` remains anywhere (`quantum-observable-universe-exists.lean:98`, tracked separately under `qou-6qbv` for full Drinfeld–Jimbo `Rep(SU_q(2))` construction). Auditing all 12 physics-tied carrier modules from the `2026-08-03` `kk96`/`qou-ijoi` cohort plus the 3 content-sibling files named in `MERGED_mapping.tsv:507`:

| # | Module / Block | Status on `origin/main` Prior to This PR | Remaining Gap Closed / Upgraded in This PR |
| :-: | :--- | :--- | :--- |
| 1 | `QOU/LiftingDescent/neutron_proton_splitting.lean` | `0 sorry` (4-d.p. decimal pins `-0.6149`, `-0.8964`; docstring noted exact traced-volume closed forms unported) | **PORTED & PROVED (`[CommRing R]`):** `PhysicsProofGapsClosure.conventionD_quark_traced_volumes_closed_form` derives $\hat{V}_D(\mathrm{udd}) = \frac{q^2+1}{4q^3}$ and $\hat{V}_D(\mathrm{uud}) = \frac{(q^4+q^2+2)(q^4+1)}{4q(q^2+1)^2}$ from `2 × 2` transfer matrices, proves isospin factorization $(q^2-1)(q^8+2q^6+4q^4+2q^2+1)$, and certifies width-`2 × 10⁻¹⁵` proton-pinned `LawvereCut`s |
| 2 | `QOU/Confinement/atomic_lp_stability.lean` | `0 sorry` (arithmetic inequality only; docstring lines 68–74 noted `H₂(q)` `(q⁻¹, -q)` vs `(q⁻⁵, -q⁵)` Markov-trace kernel gap open) | **PROVED (`[CommRing R]` + ordered ring, `0` `[Field]`):** `h2_bare_annihilator_and_vandermonde` & `h2_no_normalized_simultaneous_annihilator` prove Vandermonde determinant $-(q^4 - q^{-4}) \neq 0$, construct the unique cleared bare annihilator $(q^2, 1)$, and prove no normalized state ($u_s + u_a = 1$) annihilates both channels for $q > 1$ |
| 3 | `QOU/Confinement/parity_regime_selection.lean` | `0 sorry` (`parity_regime_selection` & `spectator_asymmetry_num_pos` proved, but over-constrained to `[Field R]`) | **UPGRADED IN PLACE (`[Field R]` → `[CommRing R]`):** zero `[Field]` markers; wired into `QOU.lean` via `PhysicsProofGapsClosure` |
| 4 | `QOU/Confinement/atomic_nf_witness.lean` | `0 sorry` (`Prop`-valued spec + `fPauli_nonneg` + `groundState_value_unique` + refutation witness) | Verified `0 sorry` & `.olean`-clean (open content is full `H_{A+Z}(q)` Gröbner–Shirshov construction) |
| 5 | `QOU/Confinement/four_term_pair_nucleon.lean` | `0 sorry` (`confinement_universality` via `trace_conj_of_mul_eq_one` + 6-channel NF sums) | Verified `0 sorry` & `.olean`-clean |
| 6 | `QOU/Confinement/confinement_frobenius_reciprocity.lean` | `0 sorry` (active-set Gram-inverse reciprocity derived from linearity + QP stationarity) | Verified `0 sorry` & `.olean`-clean |
| 7 | `QOU/Confinement/operator_selection_lp.lean` | `0 sorry` (weak/strong certificate duality, `H₃` Gram radical `det G = 0` & `y₀ = 0` obstruction proved over `[CommRing R]`) | Verified `0 sorry` & `.olean`-clean |
| 8 | `QOU/Confinement/mass_categorical_descent.lean` | `0 sorry` (`MassDescentChannels.descent_decomposition` proved via `Finset.sum_filter_add_sum_filter_not`) | Verified `0 sorry` & `.olean`-clean |
| 9 | `QOU/Confinement/lp_dual_stability.lean` | `0 sorry` (claims 1 & 4 derived unconditionally from `lp_strong_duality_uncond` / Farkas) | Verified `0 sorry` & `.olean`-clean |
| 10 | `QOU/Observations/shell_filling_rule.lean` | `0 sorry` (`shell_filling_pauli_bound`, `shell_filling_inner_shells`, `shell_filling_hund_rule`, & `shell_filling_lp_strong_duality` proved) | Verified `0 sorry` & `.olean`-clean |
| 11 | `QOU/MassTheory/confinement_categorical.lean` | `0 sorry` (centre projector `centreProj`, trace factorisation, & Wedderburn residue theorems proved from `heckeWedderburnF`) | Verified `0 sorry` & `.olean`-clean |
| 12 | `QOU/MassTheory/cat_eigenspace_decomposition.lean` (+ `cat_descended_is_base_mass.lean`) | `0 sorry` (`transient_antiInvariant` + `cat_descended_is_base_mass` proved) | Verified `0 sorry` & `.olean`-clean |
| S1 | `mass-theory/lepton-mass-tower-canonical.lean` | `0 sorry`, but wrapped purely algebraic `(σ₁(σ₂ - h))²` reduction in `FigureEightReductionConjecture` | **DISCHARGED UNCONDITIONALLY (`[Ring A]`):** `PhysicsProofGapsClosure.hecke_h3_figure_eight_reduction_noncomm` + non-abelian `M₂(ℤ)` witness `noncommHeckeH3MatrixWitness` |
| S2 | `observations/higgs-t28.lean` & `nuclear-interactions/periodic-table-demand-conjecture.lean` | `0 sorry` (`sorry` instances removed `2026-11-27` in `6a66cbd30d7`; uncompiled §3b-cond siblings) | **COMBINATORIAL CORES PROVED IN `QOU.lean`:** `higgs_t28_bring_handle_uniqueness` (`T(2,8)` unique genus-3 link leaving 1 free handle on Bring's genus-4 surface) & `shell_capacity_sum_and_noble_gas_closures` (`2, 10, 18, 36, 54, 86, 118`) |

### 85-dps Proton-Pinned Convention-D Quark Traced Volumes (`physics_proof_gaps_and_nv_ninety_probe.py`)
At $q_0^{(p)} = 1.109978582751380807591669\dots$ and $z_D = \frac{q_0^3}{q_0^2 + 1} = 0.61268803714646525160\dots$:
- $\hat{V}_D(\mathrm{uud}) = \frac{(q_0^4 + q_0^2 + 2)(q_0^4 + 1)}{4 q_0 (q_0^2 + 1)^2} = 0.5407025405754089838625832\dots$, $\Phi_D(\mathrm{uud}) = \ln \hat{V}_D(\mathrm{uud}) = -0.61488598392682014707\dots$ (reproducing the `-0.6149` 4-d.p. pin);
- $\hat{V}_D(\mathrm{udd}) = \frac{q_0^2 + 1}{4 q_0^3} = 0.4080379978762937915505439\dots$, $\Phi_D(\mathrm{udd}) = \ln \hat{V}_D(\mathrm{udd}) = -0.89639497686475576743\dots$ (reproducing the `-0.8964` 4-d.p. pin);
- $|\Delta\Phi_D| = 0.28150899293793562036\dots$, giving $(8 G m_e) |\Delta\Phi_D| = 1.05409906796688761382\dots\text{ MeV}$ (`-18.50%` vs CODATA $\Delta m_{np} = 1.2933325\text{ MeV}$, matching the Convention-D shift recorded in `2026-07-11-quark-volume-provenance.md`).

---

## 3. Resolution & Upgrade of `qou-lyp3` (`QOU/Observations/NVTowerDepthNinetyBridge.lean`)

1. **De-orphaning `qou:QOU.Observations.tower_depth_m_e_to_v_is_ninety`:**
   `NVTowerDepthNinetyBridge.lean` is wired directly into `QOU.lean` in `namespace QOU.Observations`. It replaces the empty `GBCategory` shell and 1-field projection with `GradedBraneTower C R` (`[Preorder C]`, `[CommRing R]`) and `FiveCycleBringTowerHypothesis`, deriving `tower_depth level_m_e level_v = 90`, `scale level_v = scale level_m_e * q ^ 90`, and `3 * (40 * scale level_v) = 120 * scale level_m_e * q ^ 90` across the 5 Bring pentagon cycles, backed by `def canonicalFiveCycleTowerWitness`.
2. **Three-way structural coincidence (`ninety_structural_coincidence`):**
   Proves from `BringMapChain` that `90 = |V(Σ₄)| + |E(Σ₄)| = 30 + 60 = |S₅| - |V(Σ₄)| = 120 - 30 = orderOf(A*S) · (2 · 3²) = 5 · 18 = (-χ(Σ₄)) · 15 = [9]₁ [10]₁`.
3. **Proton-pinned integer-depth uniqueness & modern EW cubic reconciliation (`ninety_unique_integer_depth_proton_q0`):**
   - At $q_0^{(p)}$, QOU's modern `ElectroweakConditionalDischarge` cubic fixed point gives $N_{v,mp} = v_{\mathrm{model}}/m_p = 262.41816881927\dots$, i.e. $R_{ve}^{\mathrm{model}} = v_{\mathrm{model}}/m_e = 481,839.82224\dots$ (`-29.37 ppb`, `-0.11σ` vs CODATA $v_{\mathrm{exp}}/m_e = 481,839.83639\dots$).
   - Against $R_{ve}^{\mathrm{model}}$, the legacy monomial ansatz $40 \cdot (q_0^{(p)})^L$ gives:
     * $L = 89$: `431,578.011` (`-10.431%`),
     * **$L = 90$**: `479,042.349` (**`-0.5806%`**, the unique integer depth within $\pm 5\%$!),
     * $L = 91$: `531,726.747` (`+10.353%`).
   - Thus `conj:n-v-tower-depth-ninety` ($N_v^{(0)} = 120 q_0^{90}$) is an order-0 monomial approximation (`-5805.8 ppm`), superseded at L2 precision (`-29.37 ppb`) by the `[2]_q [4]_q [6]_q [8]_q` + Bring zero-mode cubic fixed point while remaining an open categorical derivation problem (`FiveCycleBringTowerHypothesis`) for the monomial exponent `90`.
