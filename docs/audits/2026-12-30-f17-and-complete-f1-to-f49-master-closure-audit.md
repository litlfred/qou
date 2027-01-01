# Audit & Preregistration: `F17` (Unassigned Register Slot & Historical M-Tower Binding No-Go), Volume-II `F6`/`F19`, `F38` Port-Cap Variance Minimality, & Complete `49 / 49` `F1–F49` Master Closure Certificate

- **Date:** 2026-12-30
- **Branch:** `antigravity/w4-m26-f17-f1-f49-master-2026-12-30`
- **Mission:** Inspect & close **`F17`** (plus Volume-II **`F6`**, **`F19`**, and **`F38`**) and machine-certify the complete **`49 / 49` `F1–F49` Master Closure Ledger** over `ℕ` and `[CommRing R]` (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`).
- **Exact Resolution of `F17`:**
  1. In the F-table register (`intro-named-choices.md`, `FNTableMasterCrossRowDependencyBridge.lean:973`, `FNTablePostWave7CrossRowMasterBridge.lean:232`), **`F17` is the unique unassigned label** in `F1..F49` (`46` rows in `intro-named-choices.md` + `2` Volume II BSM rows `F6, F19` in `sm-beyond-table.md` + `1` unassigned slot `F17` = `49`).
  2. Historically (`docs/audits/2026-12-01-mtower-f17-relaxable-principles.md`, `#10588`), `F17` tagged the **M-tower relaxable-principles binding no-go audit** (Layer-1 intensive cap vs Layer-2 pair-count coupler deficit `⁴He / ²H ≤ 6` vs observed `12.719`, a `2.120×` exact obstruction). Both facts are formalized cleanly with zero fake retirements.

## Literature

Prior work in the repository and published external physics/mathematics literature checked before derivation:

1. **Frozen upstream ledger & historical audits landed on `origin/main`:**
   - `folio/meqou-foundations/introduction/intro-named-choices.md`: authoritative 46-row F-table register (`F1..F49` excluding `F6`, `F17`, `F19`).
   - `folio/meqou-standard-model/sm-forces-and-charges/sm-beyond-table.md`: Volume II Beyond-the-Standard-Model register containing `F6` (`SU(2)_R` doublet vs triplet breaking) and `F19` (Pati–Salam `SU(4)_C` geometric-mean conflict `M_{4C}² = M_Z M_R`).
   - `docs/audits/2026-12-01-mtower-f17-relaxable-principles.md` & `folio/quantum-observable-universe/lean/QOU/StandardModel/FNTableMasterCrossRowDependencyBridge.lean`: documentation of unassigned F-table label `F17` and historical M-tower L1/L2 binding no-go (`#10588`).
   - `computations/standard_model/quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json` (`#21857`): proton-pinned `q_0`.

2. **External published physics & mathematics literature (Comparison Boundary & Theoretical Foundations):**
   - **Pati–Salam, Left–Right Symmetry & Seesaw (`F6`, `F19`):**
     - J. C. Pati and A. Salam, *Lepton number as the fourth "color"*, Phys. Rev. D **10**, 275 (1974).
     - R. N. Mohapatra and J. C. Pati, Phys. Rev. D **11**, 566 (1975); G. Senjanović and R. N. Mohapatra, Phys. Rev. D **12**, 1502 (1975) (`SU(2)_R` doublet vs triplet breaking).
     - S. Weinberg, Phys. Rev. Lett. **43**, 1566 (1979) (`d = 5` Majorana neutrino mass operator).
   - **Nuclear Binding Energies (`F17` Historical M-Tower Obstruction & `F38` Port Cap):**
     - M. Wang, W. J. Huang, F. G. Kondev, G. Audi, and S. Naimi (AME2020), Chin. Phys. C **45**, 030003 (2021): `B(²H) = 2.224566 MeV`, `B(⁴He) = 28.29566 MeV` (`B(⁴He)/B(²H) = 12.7196 > 6`).
     - A.-L. Cauchy, *Cours d'Analyse* (1821); H. A. Schwarz (1885) (Cauchy–Schwarz variance minimality for even bond split `3/d`).

## Complete `49 / 49` `F1–F49` Master Closure Ledger (`8 + 1 + 19 + 21 = 49`, `fake_retirements = 0`)

| Bucket | Count | Exact F-Row IDs | Epistemic Status |
|---|---:|---|---|
| **1. Retired / Derived / Moved** | **8** | `F5, F11, F12, F13, F14, F18, F21, F34` | Formally retired/derived or moved to counted row `N74` (`F34`) in `intro-named-choices.md` |
| **2. Unassigned Register Slot** | **1** | `F17` | Unused F-table ID in register; historical M-tower L1/L2 binding no-go proved here |
| **3. Algebraically Closed w/ Isolated Physical/Continuum Premise** | **19** | `F1, F3, F4, F6, F7, F8, F9, F10, F15, F16, F19, F20, F28, F29, F31, F32, F33, F37, F38` | Exact Stage-`T2` `[CommRing R]` algebraic structure & obstructions proved; remaining continuum/binary/scale premises quarantined honestly |
| **4. Open / Fit / External Input / Split External Formula** | **21** | Fits (`2`): `F2, F35`; Open foundational (`5`): `F36, F39, F40, F45, F48`; External inputs (`7`): `F22, F23, F24, F25, F26, F27, F30`; Split `F29` continuum formulas (`7`): `F41, F42, F43, F44, F46, F47, F49` | Explicitly tracked as open derivations, calibration fits, or external inputs/continuum laws (`fake_retirements = 0`) |
| **Total (`F1–F49`)** | **49** | All 49 integers `1..49` bijectively partitioned | Machine-verified via `Fin 49` in Lean `v4.35.0` |

## Exact Stage-`T2` Lean Companion & Preregistered Claims

Companion Lean 4 module: [`F17AndCompleteF1ToF49MasterClosureCertificateBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/F17AndCompleteF1ToF49MasterClosureCertificateBridge.lean).

1. **§1 `F17` Historical M-Tower L1/L2 Binding No-Go (`[CommRing R]` / `[IsStrictOrderedRing R]`):**
   - `f17_mtower_intensive_cap_and_coupler_deficit`: proves L1 intensive cap `w (f_prod - f_W) ≤ w f_max` and L2 pair-count obstruction (`B_He4 ≤ 6 B_H2` contradicts `6 B_H2 < B_He4`).
2. **§2 Volume-II `F6` (`SU(2)_R` Doublet Minimality) & `F19` (Pati–Salam Conflict Obstruction):**
   - `f6_su2r_doublet_vs_triplet_minimality`: proves strict minimality of the `SU(2)_R` doublet (`dim = 2 < 3`, `4 C_2 = 3 < 8`, `q_{B-L} = 1 < 2`) and `Δ(B-L) = 2` operator doubling.
   - `f19_pati_salam_geometric_mean_conflict`: proves `M_{4C}² = M_Z M_R ∧ 0 < M_Z < M_R → M_Z < M_{4C} < M_R`, directly contradicting gauged `SU(4)_C ⊃ U(1)_{B-L}` (`M_R ≤ M_{4C}`).
3. **§3 `F38` Three-Strand Port-Cap Even-Split Saturation & Cauchy–Schwarz Variance Minimality:**
   - `f38_three_strand_port_cap_even_split_saturation`: proves `d > 3 ∧ d w = 3 → 0 < w < 1`, strict dilution `d_1 < d_2 → w_2 < w_1`, and exact `d = 4` Cauchy–Schwarz variance minimality `4 (w_1² + w_2² + w_3² + w_4²) ≥ (w_1 + w_2 + w_3 + w_4)²` with equality iff `w_1 = w_2 = w_3 = w_4`!
4. **§4 Complete `49 / 49` `F1–F49` Machine-Checked Partition Certificate over `Fin 49`:**
   - `f1_to_f49_complete_49_row_master_partition`: proves via `decide` on `Fin 49` that the exact bucket counts are `8 + 1 + 19 + 21 = 49` (and fine breakdown `8 + 1 + 19 + 2 + 5 + 7 + 7 = 49`) with `46` `intro-named-choices.md` rows + `2` Volume II rows (`F6, F19`) + `1` unassigned slot (`F17`) `= 49`!
5. **§5 Zero-Global-Instance Quarantine Premises (`fake_retirements = 0`).**

## Preregistered Falsification Assertions (120-dps Output, Dual FLINT 160 dps + mpmath 150 dps, Zero Quadrature)

1. `sympy_all_four_stage_t2_ring_defects_zero`: All four exact polynomial Stage-`T2` defects equal `0`.
2. `flint_160dps_vs_mpmath_150dps_cross_engine_agreement_below_1e_minus_135`: Max relative discrepancy across all `14` certified quantities is `6.566e-150` (`< 1e-135`, `0` quadrature calls).
3. `master_49_row_f1_to_f49_bijective_partition_verified_against_live_md`: Directly parses `folio/meqou-foundations/introduction/intro-named-choices.md` and `sm-beyond-table.md` to confirm `46 + 2 + 1 = 49`, exact bucket sum `8 + 1 + 19 + 21 = 49`, zero duplicates, zero missing labels.
4. `f17_l2_coupler_deficit_f6_f19_and_f38_variance_minimality_certified`: Certify `F17` AME2020 `B(⁴He)/(6 B(²H)) = 2.1199×` obstruction, `F19` `M_{4C} = √(M_Z M_R) = 2.517 × 10⁶ GeV < M_R = 6.946 × 10¹⁰ GeV` (`27,599×` below `M_R`!), `F6` doublet/triplet Casimir ratio `3/8`, and `F38` port-cap dilution `3/4 > 1/2 > 1/4` (`d = 4, 6, 12`).
5. `anti_fit_and_honest_non_retirement`: `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.
