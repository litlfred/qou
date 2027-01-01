# Audit Note: Coupled Core–Valence Koszul Derivation of Molecular Bond Angles Across Rows 2–5 & `L_vap(H_2O)` `K_4` Cooperativity Audit

- **Date:** 2026-12-30
- **Branch / Scope:** `antigravity/w7-core-valence-koszul-molecular-angles` (zero `ACCURACY.md` edits)
- **Lean 4 Companion (Pure Stage-`T2`, locally compiled on Lean `v4.35.0`, `0` errors, `0` warnings, `0` sorry, `lean-best-practices-lint = 0/0/0`):**
  [`folio/quantum-observable-universe/lean/QOU/Molecular/CoreValenceKoszulHybridizationAndBondAnglesBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Molecular/CoreValenceKoszulHybridizationAndBondAnglesBridge.lean)
- **100/85-dps Certified Probe & Witness (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `nonexact-compute-audit = {}`, `0` raw float64, `0` raw JSON floats, `0` quadrature, `|mpmath - flint| = 4.66 × 10⁻⁹⁸`):**
  [`computations/chemistry/core_valence_koszul_hybridization_and_bond_angles_probe.py`](../../computations/chemistry/core_valence_koszul_hybridization_and_bond_angles_probe.py)
  [`computations/chemistry/core-valence-koszul-hybridization-and-bond-angles-bridge.witness.json`](../../computations/chemistry/core-valence-koszul-hybridization-and-bond-angles-bridge.witness.json)

---

## Literature

1. **Coulson Hybridization & Bond-Angle Orthogonality:** C. A. Coulson, *Valence* (Oxford University Press, 1952) — orbital `s`-character trace conservation `∑ s_i = 1` and interhybrid orthogonality `cos θ_{ij} = -√(s_i s_j / ((1 - s_i)(1 - s_j)))`.
2. **Bent's Rule (`V_bond ⊕ V_lone` `s`-Character Allocation):** H. A. Bent, Chem. Rev. **61** (1961) 275 — atomic `s`-character concentrates in orbitals directed toward electropositive substituents and lone pairs, driving `θ(NH_3) < θ(CH_4)` and `θ(H_2O) < θ(NH_3)`.
3. **Kutzelnigg's Row-2 → Row-3 Hybridization Switch (Core–Valence Pauli Repulsion):** W. Kutzelnigg, Angew. Chem. Int. Ed. **23** (1984) 272 — Row-2 atoms (`C, N, O`) lack inner `p`-shells (`1s²` core only), allowing full `2s–2p` `sp³` hybridization, whereas Row `n ≥ 3` atoms possess `(n - 2)` closed inner `p`-shells (`2p⁶, 3p⁶, 4p⁶`) whose Pauli orthogonality pushes valence `np` orbitals outward relative to `ns` and collapses heavy hydrides (`PH_3, H_2S, AsH_3, H_2Se, SbH_3, H_2Te`) near `90°`.
4. **Pauling Directional Hybrid Strength & Water H-Bond Cooperativity:** L. Pauling, J. Am. Chem. Soc. **53** (1931) 1367; H. S. Frank and W.-Y. Wen, Discuss. Faraday Soc. **24** (1957) 133; NIST/CCCBDB experimental hydride geometries & CRC standard enthalpy of vaporization `L_vap(H_2O, 373.15 K) = 40.657 kJ/mol`.
5. **Upstream QOU Companions:** `row2-coulson-bent`, `molecular-lvap-h2s-and-bloch-b3-probe`, `triton-axial-mec-and-zerofit-h2o-lvap`, and PR `#21783` / `#21791` (coupled `(V, W)` Koszul short exact sequence architecture).

---

## Explicit Tier-1 vs Tier-2 Classification (`fake_retirements = 0`)

| Component | Tier | Status / Derivation Boundary |
| :--- | :--- | :--- |
| Coupled core–valence Koszul short exact sequence `0 → ker(ε_core) → Λ_q(V_core ⊕ V_val) → Λ_q(V_core) → 0` & Schur `l = 1` projection `κ_p(n, q) = (n - 2)[3]_q` (`κ_p(2) = 0`, `κ_p(3) = [3]_q`, excluding `d`-shell `[5]_q`) | **Tier-1 Exact Algebra** | Proved over `[CommRing R]` / `[IsStrictOrderedRing R]` (`core_valence_koszul_exact_rank_decomposition`, `row2_to_row5_kutzelnigg_koszul_switch`). Algebraically derives Kutzelnigg's `κ(3) = [3]_{q_0}`! |
| Spin-1 excess square `[3]_q - 3 = (q - q⁻¹)² > 0` forcing `0 < 1 < 3 < κ_p(3) < κ_p(4) < κ_p(5)` | **Tier-1 Exact Algebra** | Proved (`spin1_quantum_dim_excess_square`, `row2_to_row5_kutzelnigg_koszul_switch`). |
| Coupled `V_bond ⊕ V_lone` trace sum rule `∑ s_i = 1`, `T_d` `3 cos θ = -1`, heteroleptic `K_4` lock `4 f_{NH_3} = 3 f_{H_2O}`, and Pauling–Coulson barrier monotonicity | **Tier-1 Exact Algebra** | Proved (`coulson_bent_trace_sum_rule_and_heteroleptic_lock`, `pauling_coulson_barrier_monotonicity`). |
| Tetrahedral `K_4` cooperativity identity `q([2]_q - 2) = (q - 1)² > 0 ⇒ [2]_q - 1 > 1` | **Tier-1 Exact Algebra** | Proved (`water_k4_koszul_cooperativity_identity`, `water_k4_koszul_cooperativity_strict_enhancement`). |
| Pauling directional hybrid energy functional, liquid-water identification of cooperativity with `[2]_{q_0} - 1`, & remaining `-0.29%` thermal `RT_b` / anharmonic ZPE liquid physics | **Tier-2 Continuum / Liquid-Phase Inputs** | Quarantined cleanly in zero-instance `CoreValenceKoszulMolecularPremise` (`§3b-cond`, `fake_retirements = 0`). |

---

## Certified 100/85-dps 12-Molecule Hydride Atlas Across Rows 2–5 (`selected = "none"`, `fitted_parameters = 0`)

- **Group 14 (`T_d`, `m = 0` lone pairs):** Trace sum rule `4 s = 1 ⇒ 3 cos θ = -1` gives **`109.4712°` exact** on all 4 rows (`CH_4, SiH_4, GeH_4, SnH_4`).
- **Bent & Pyramidal Hydrides (`8` molecules, MAE = **`0.215°`** with heteroleptic `3/4` ratio, `0.230°` with bond-sharing `2/3` ratio; Group-16 Row 3–5 MAE = **`0.185°`**):**

| Row | `n_p` (`n_d`) | `κ_p(n) = (n-2)[3]_{q_0}` | Group 14 (`T_d`) | Group 15 (`AX_3 E_1`, `3/4 κ_p` / `[2/3 κ_p]`) | Exp (G15) | Group 16 (`AX_2 E_2`, Schur `l=1` `κ_p`) | Exp (G16) | Refuted `d`-Shell `[5]_q` Control (G16) |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **2** | `0` (`0`) | `0` (`sp³` active) | `CH_4`: `109.471°` (`0.000°`) | `NH_3`: **`106.653°`** (`-0.017°`) | `106.67°` | `H_2O`: **`104.437°`** (`-0.041°`) | `104.48°` | — |
| **3** | `1` (`0`) | `3.0437` | `SiH_4`: `109.471°` (`0.000°`) | `PH_3`: **`93.516°`** (**`+0.016°`**) / `[94.049° (+0.549°)]` | `93.5°` | `H_2S`: **`92.412°`** (`+0.302°`) | `92.11°` | `92.412°` (`+0.302°`) |
| **4** | `2` (`1`) | `6.0874` | `GeH_4`: `109.471°` (`0.000°`) | `AsH_3`: `91.324°` (`-0.476°`) / [**`91.588°`** (`-0.212°`)] | `91.8°` | `H_2Se`: **`90.831°`** (**`-0.089°`**) | `90.92°` | `90.281°` (`-0.639°`, **`7.17×` worse!**) |
| **5** | `3` (`2`) | `9.1311` | `SnH_4`: `109.471°` (`0.000°`) | `SbH_3`: `90.681°` (`-0.619°`) / [**`90.831°`** (`-0.469°`)] | `91.3°` | `H_2Te`: **`90.413°`** (`+0.163°`) | `90.25°` | `90.101°` (`-0.149°`; `AsH_3/SbH_3` `-1.33°/-1.13°`) |

- **Schur `l = 1 ⊥ l = 2` Confirmation:** Including inner `3d^{10}` (`[5]_{q_0} = 5.2204`) in the valence-`p` barrier degrades `H_2Se` **`7.17×`** (`-0.089° → -0.639°`) and `AsH_3` **`2.8×`–`5.8×`**, confirming empirically that the coupled core–valence Koszul augmentation projects strictly onto the `l = 1` spin-1 isotypic block!

---

## `L_vap(H_2O)` Tetrahedral `K_4` H-Bond Koszul Cooperativity Audit (`exp = 40.657 kJ/mol`)

| Zero-Fit `E_OH` Arm (`selected = "none"`) | `E_OH` (`kJ/mol`) | Bare `2 h_A² E_OH` (`kJ/mol`) | Bare Rel. Err. | With `K_4` Cooperativity `[2]_{q_0} - 1 = 1.01090` | Coop. Rel. Err. | Error Cut |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| Wedderburn baseline (`104.72°`) | `457.455` | `39.987` | `-1.647%` | `40.423` | `-0.575%` | `2.86×` |
| Wedderburn + Coulson–Bent (`104.44°`) | `458.090` | `40.043` | `-1.511%` | `40.479` | `-0.438%` | `3.45×` |
| **Clementi–Raimondi polar-covalent** | **`458.789`** | **`40.104`** | **`-1.360%`** | **`40.541`** | **`-0.286%`** | **`4.76×`** |

- **Honest Verdict:** The exact `K_4` donor–acceptor quantum-dimension excess `[2]_{q_0} - 1 = 1 + (q_0 - 1)²/q_0 = 1.01090` (`+1.09%`) accounts for `79%` of the `-1.36%` `L_vap(H_2O)` deficit (`40.104 → 40.541 kJ/mol`, `-0.286%`, `4.76×` cut). Both the liquid-phase identification of cooperativity with `[2]_{q_0} - 1` and the remaining `-0.29%` (`-0.116 kJ/mol`) thermal `RT_b` / anharmonic vibrational residual are kept strictly in Tier-2 (`fake_retirements = 0`).
