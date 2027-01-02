# Electron `g_e - 2` (`a_e`) Sub-ppt Form-C Lock, PR `#21804` Quantum Koszul `m_ρ = 775.311 MeV` Cross-Pollination, and Pure-QOU `g_{ργ}` Topological Flux Audit (`qou-d0g7`)

**Date:** 2026-12-30  
**Scope:** Pure Stage-`T2` (`[CommRing R]` / `[IsStrictOrderedRing S]`) Lean `v4.35.0` formalization + 115/85-dps dual-engine (`FLINT arb` + `mpmath` + `SymPy`, peak-adapted Gauss–Legendre-48/64 quadrature) zero-fit audit (`selected = "none"`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `fake_retirements = 0`, `0` raw `float64`).  
**Artifacts:**
- Lean `v4.35.0` Stage-`T2` module: [`ElectronGMinus2AndKoszulRhoHvpBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/ElectronGMinus2AndKoszulRhoHvpBridge.lean) (compiled locally with Lean `v4.35.0`: **0 errors, 0 warnings, 0 `sorry`**)
- Witness producer: [`electron_ge2_and_koszul_mrho_hvp_probe.py`](../../computations/standard_model/electron_ge2_and_koszul_mrho_hvp_probe.py)
- Witness JSON: [`electron-ge2-and-koszul-mrho-hvp.witness.json`](../../computations/standard_model/electron-ge2-and-koszul-mrho-hvp.witness.json) (`4/4` assertions passed, `GL-48 vs GL-64 = 5.94 × 10⁻⁹⁸`, `max |FLINT - mpmath| = 2.24 × 10⁻⁹⁶`)

---

## 1. Executive Summary

This audit couples QOU's proton-pinned **Form-C fine-structure constant** (`1/α_0 = 137.0359991737`, `-0.16σ` / `-0.024 ppb` vs CODATA 2022) with **PR `#21804`'s quantum self-dual Koszul `ρ`-meson mass** (`m_ρ² - m_π² = ([2]_q / [3]_q) m_p² ⇒ m_ρ = 775.311 MeV`, `+0.22σ` vs PDG `775.26(23) MeV`) and evaluates both **electron `g_e - 2` (`a_e`)** and **muon `g_μ - 2` (`a_μ^{HVP,LO}`)** with zero external `e⁺e⁻` dispersion data:

1. **Tier-1 Quantum Koszul Softening & `a_e` Monotonicity (Lean `v4.35.0`, `0` warnings):**
   - **Exact Koszul–Borromean Factorization (`quantum_koszul_borromean_factorization`, `quantum_koszul_strict_softening`):** For EVERY `q > 0, q ≠ 1`,
     $$q^2 \big(2 [3]_q - 3 [2]_q\big) = (q - 1)^2 (2 q^2 + q + 2) > 0 \implies \frac{[2]_q}{[3]_q} < \frac{2}{3} \quad\text{and}\quad \alpha_\rho^{(q)} := \frac{3 [2]_q}{[3]_q} < 2.$$
     Thus quantum `q`-deformation strictly softens `[2]_q / [3]_q` below classical `2/3` (`0.66067 < 0.66667`), while `+m_π²` raises `#21804`'s `m_ρ` above classical `m_V = √(2/3) m_p` (`766.10 → 775.311 MeV`, `+0.22σ`).
   - **Pure-QOU `g_{ργ}` Topological Flux Audit (`qou-d0g7`):** Alongside Sakurai's 2-strand Gauss–Bonnet flux `g_{ργ}² = 4π r_W = 8π` (`α_ρ = 2`, `Γ(ρ → e⁺e⁻) = 6.881 keV`, `-2.65σ`), the `q`-Koszul coupling `g_{ργ}² = 12π [2]_q / [3]_q` (`α_ρ^{(q)} = 1.98202`) reduces identically to `8π` at `q = 1` and strictly softens `g_{ργ}` (`5.0133 → 4.9907` toward PDG `4.963(21)`), raising `Γ(ρ → e⁺e⁻)` to `6.943 keV` (`-1.61σ` vs PDG `7.04(6) keV`). Because a dynamical derivation of the `ρ–γ` current matrix element from QOU's action remains open, `selected = "none"` and `qou-d0g7` remains honestly OPEN (`fake_retirements = 0`).
   - **5-Loop QED Monotonicity (`electron_ae_strict_antitone_in_alpha_inv`):** Proves `1/α_Cs < 1/α_FormC < 1/α_Rb ⇒ a_e(Rb-2020) < a_e(Form-C) < a_e(Cs-2018)`.

2. **Sub-ppt Direct Electron `g_e - 2` (`a_e`) Lock — Form-C Splits the `5.5σ` Rb–Cs Tension Right on Fan 2023:**
   - Using QOU Form-C `1/α_0 = 137.0359991737`, QOU `#21759`/`#21768` lepton mass ratios (`m_μ/m_e = 206.76828279`, `m_τ/m_e = 3477.4416`), QOU EW (`#21778` `ŝ_Z² = 0.231316`, `v_weak = 246.22 GeV`), and QOU's own zero-fit `a_e^{HVP,LO} = 1.8841 × 10⁻¹²` (`+1.60σ` vs WP/KNT `1.860(15) × 10⁻¹²`):
     - **AKN-2019 `C_5 = 6.737` (`AE1`):** **`a_e = 0.001 159 652 180 5388`** vs Fan et al. 2023 `0.001 159 652 180 59(13)` — **`-0.39σ`** (**`-44.1 parts per trillion`**!!). Inverted `1/α(Fan 2023) = 137.035 999 1676(154)` (`Form-C` at **`+0.39σ`**).
     - **Volkov-2024 `C_5 = 5.891` (`AE2`):** **`a_e = 0.001 159 652 180 4816`** — **`-0.83σ`** (`-93.5 ppt`). Inverted `1/α(Fan 2023) = 137.035 999 1609(154)` (`Form-C` at **`+0.83σ`**).
     - **With `q`-Koszul `K2` (`AE3`) / Borromean `K4` (`AE4`):** **`-0.29σ` (`-33.0 ppt`)** / **`-0.16σ` (`-17.8 ppt`)**!
     - **Contrast with atom interferometry:** At the same QED/HVP kernel, **Rb-2020** (`137.035 999 206(11)`) sits at **`-2.49σ`** (`-279.5 ppt`) below Fan 2023, while **Cs-2018** (`137.035 999 046(27)`) sits at **`+7.91σ`** (`+886.3 ppt`) above Fan 2023!

3. **`#21804` Koszul `m_ρ = 775.311 MeV` Cross-Pollination into Muon `a_μ^{HVP,LO}`:**
   - Upgrading classical `m_V = 766.10 MeV` (`K4`, `713.62 × 10⁻¹⁰`, `+0.07σ` WP2025) to `#21804`'s `+0.22σ` `m_ρ = 775.311 MeV` (`Γ_KSRF = 145.18 MeV`) shifts `a_μ^{HVP,LO}` cleanly into the **BMW20 / WP2025 Lattice window**:
     - **`K1` (`α_ρ = 2`, `RχT-GS`):** **`703.22 × 10⁻¹⁰`** (`-0.78σ` BMW20 `707.5(5.5)`, `-1.64σ` WP2025 `713.2(6.1)`, `+2.53σ` WP2020 `693.1(4.0)`), `a_e^{HVP,LO} = 1.8841 × 10⁻¹²`.
     - **`K2` (`q`-Koszul `α_ρ^{(q)} = 1.98202`, `RχT-GS`):** **`708.05 × 10⁻¹⁰`** (**`+0.10σ` BMW20**, **`-0.84σ` WP2025**!), `a_e^{HVP,LO} = 1.8970 × 10⁻¹²`.
     - **`K3` (`α_ρ = 2`, `RχT-BW`):** **`705.40 × 10⁻¹⁰`** (`-0.38σ` BMW20, `-1.28σ` WP2025).

---

## 2. Benchmark Tables (`selected = "none"`, `fitted_parameters = 0`)

### 2.1 Pillar 1 — `#21804` Quantum Koszul `m_ρ` HVP Arms (`m_ρ = 775.311 MeV`, `Γ_KSRF = 145.18 MeV`)

| Arm | `a_μ^{HVP,LO}` (`10⁻¹⁰`) | vs WP2020 (`693.1±4.0`) | vs BMW20 (`707.5±5.5`) | vs WP2025 (`713.2±6.1`) | `a_e^{HVP,LO}` (`10⁻¹²`) | `Δα_had^{(5)}` | Full `a_μ` (`10⁻¹¹`, WP25 HLbL) |
|---|---:|---:|---:|---:|---:|---:|---:|
| `K1`: `#21804 m_ρ`, `RχT-GS`, `α_ρ = 2` | `703.22` | `+2.53σ` | **`-0.78σ`** | `-1.64σ` | **`1.8841`** | `0.027423` | `116 591 934.2` |
| **`K2`: `#21804 m_ρ`, `RχT-GS`, `α_ρ^{(q)} = 3[2]_q/[3]_q`** | **`708.05`** | `+3.74σ` | **`+0.10σ`** | **`-0.84σ`** | `1.8970` | `0.027463` | `116 591 982.5` |
| `K3`: `#21804 m_ρ`, `RχT-BW`, `α_ρ = 2` | `705.40` | `+3.08σ` | **`-0.38σ`** | `-1.28σ` | `1.8913` | `0.027411` | `116 591 956.0` |
| `K4`: Classical `m_V = 766.10 MeV`, `RχT-GS`, `α_ρ = 2` | `713.62` | `+5.13σ` | `+1.11σ` | **`+0.07σ`** | `1.9147` | `0.027428` | `116 592 038.2` |

### 2.2 Pillar 2 — Electron `a_e = (g_e - 2)/2` vs Fan et al. 2023 (`0.001 159 652 180 59(13)`)

| Arm | `a_e` | `Δa_e` vs Fan 2023 | Relative (ppt) | Pull (`σ`) |
|---|---:|---:|---:|---:|
| **`AE1`: Form-C + AKN19 + QOU HVP `K1`** | **`0.001 159 652 180 5388`** | `-5.12 × 10⁻¹⁴` | **`-44.1 ppt`** | **`-0.39σ`** |
| `AE2`: Form-C + Volkov24 + QOU HVP `K1` | `0.001 159 652 180 4816` | `-1.08 × 10⁻¹³` | `-93.5 ppt` | **`-0.83σ`** |
| **`AE3`: Form-C + AKN19 + QOU HVP `K2` (`q`-Koszul)** | **`0.001 159 652 180 5517`** | `-3.83 × 10⁻¹⁴` | **`-33.0 ppt`** | **`-0.29σ`** |
| `AE4`: Form-C + AKN19 + QOU HVP `K4` (`m_V`) | `0.001 159 652 180 5694` | `-2.06 × 10⁻¹⁴` | `-17.8 ppt` | **`-0.16σ`** |
| `AE5`: Form-C + AKN19 + ext HVP (`1.860 × 10⁻¹²`) | `0.001 159 652 180 5147` | `-7.53 × 10⁻¹⁴` | `-64.9 ppt` | **`-0.58σ`** |
| `AE6`: Rb-2020 + AKN19 + QOU HVP `K1` | `0.001 159 652 180 2658` | `-3.24 × 10⁻¹³` | `-279.5 ppt` | `-2.49σ` |
| `AE7`: Cs-2018 + AKN19 + QOU HVP `K1` | `0.001 159 652 181 6178` | `+1.03 × 10⁻¹²` | `+886.3 ppt` | `+7.91σ` |

---

## 3. Explicit Tier-1 vs Tier-2 Separation (`fake_retirements = 0`)

- **Tier-1 Unconditional QOU Algebra (Lean `v4.35.0`, `0 sorry`):** `q^2(2 [3]_q - 3 [2]_q) = (q-1)^2(2 q^2 + q + 2) > 0`, `[2]_q^2 - [3]_q = 1`, `#21804` Koszul–pion mass shift decomposition, `α_ρ^{(q)} < 2` softening, leptonic-width antitonicity in `g^2`, and 5-loop QED strict antitonicity in `1/α`.
- **Tier-2 Conditional Continuum Bridges (`qou-d0g7` remains OPEN):** Dynamical derivation of `g_{ργ}` (`8π` vs `12π [2]_q/[3]_q`) and unitary `RχT-GS` from QOU's action; 4-loop (Laporta) and 5-loop (AKN-2019 / Volkov-2024) QED coefficients; 3-loop mass-dependent QED; 2-loop EW factor; and higher-order continuum hadronic NLO/NNLO/HLbL (`-0.1584 × 10⁻¹²` for `e`, `+29.6 × 10⁻¹¹` for `μ`).

---

## Literature

1. X. Fan, T. G. Myers, B. A. D. Sukra, and G. Gabrielse, *Measurement of the Electron Magnetic Moment*, Phys. Rev. Lett. **130**, 071801 (2023) (`a_e = 0.001 159 652 180 59(13)`).
2. L. Morel, Z. Yao, P. Cladé, and S. Guellati-Khélifa, *Determination of the fine-structure constant with an accuracy of 81 parts per trillion*, Nature **588**, 61–65 (2020) (`Rb-2020`: `137.035 999 206(11)`).
3. R. H. Parker, C. Yu, W. Zhong, B. Estey, and H. Müller, *Measurement of the fine-structure constant as a test of the Standard Model*, Science **360**, 191–195 (2018) (`Cs-2018`: `137.035 999 046(27)`).
4. E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor, *CODATA Recommended Values of the Fundamental Physical Constants: 2022*, Rev. Mod. Phys. **97**, 025002 (2025) (`137.035 999 177(21)`).
5. S. Laporta, *High-precision calculation of the 4-loop contribution to the electron `g-2` in QED*, Phys. Lett. B **772**, 232–238 (2017); S. Laporta and E. Remiddi, Phys. Lett. B **379**, 283 (1996).
6. T. Aoyama, T. Kinoshita, and M. Nio, *Theory of the Anomalous Magnetic Moment of the Electron*, Atoms **7**, 28 (2019) (`C_5 = +6.737(159)`).
7. S. Volkov, *Calculation of the total 10th order QED contribution to the lepton magnetic moments*, Phys. Rev. D **110**, 036001 (2024) (`C_5 = +5.891(126)`).
8. S. Navas et al. (Particle Data Group), Phys. Rev. D **110**, 030001 (2024); T. Aoyama et al. (`WP2020`, Phys. Rept. **887**, 1); Sz. Borsanyi et al. (`BMW2020`, Nature **593**, 51); R. Aliberti et al. (`WP2025`, Phys. Rept. **1143**, arXiv:2505.21476).
9. QOU internal precedents: PR `#21804` (`m_ρ² - m_π² = ([2]_q/[3]_q) m_p² ⇒ 775.311 MeV`), PR `#21759`/`#21768` (`m_μ/m_e`, `m_τ/m_e`), PR `#21767`, PR `#21778`, and PR `#21805`.
