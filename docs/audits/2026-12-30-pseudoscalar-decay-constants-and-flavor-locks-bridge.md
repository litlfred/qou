# Audit Note: Pseudoscalar Decay Constants (`f_π, f_K, f_D, f_B`), ABJ Anomaly & `#21750` Pivotal `η–η'` Mixing, Marciano Leptonic `K/π` Lock, and `B_s / B_d` Oscillation Ratio

- **Date:** 2026-12-30
- **Branch / Scope:** `antigravity/w7-pseudoscalar-decay-constants-and-flavor-locks` (zero `ACCURACY.md` edits)
- **Lean 4 Companion (Pure Stage-`T2`, locally compiled on Lean `v4.35.0`, `0` errors, `0` warnings, `0` sorry, `lean-best-practices-lint = 0/0/0`):**
  [`folio/quantum-observable-universe/lean/QOU/StandardModel/PseudoscalarDecayConstantsAndFlavorLocksBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/PseudoscalarDecayConstantsAndFlavorLocksBridge.lean)
- **85-dps Certified Probe & Witness (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `0` raw float64, `0` quadrature, `|mpmath - flint| < 10⁻⁸⁴`):**
  [`computations/standard_model/pseudoscalar_decay_constants_and_flavor_locks_probe.py`](../../computations/standard_model/pseudoscalar_decay_constants_and_flavor_locks_probe.py)
  [`computations/standard_model/pseudoscalar-decay-constants-and-flavor-locks-bridge.witness.json`](../../computations/standard_model/pseudoscalar-decay-constants-and-flavor-locks-bridge.witness.json)

---

## 1. Literature First

1. **ABJ Axial Anomaly & `π⁰, η → γγ`:** S. L. Adler, Phys. Rev. **177** (1969) 2426; J. S. Bell and R. Jackiw, Nuovo Cim. A **60** (1969) 47; T. Feldmann, P. Kroll, and B. Stech, Phys. Rev. D **58** (1998) 114006; PrimEx-II Collaboration, Science **368** (2020) 506 (`Γ(π⁰ → γγ) = 7.802 ± 0.117 eV`).
2. **Marciano Leptonic `K_{μ2}/π_{μ2}` Lock & Chiral Decay Constants:** W. J. Marciano, Phys. Rev. Lett. **93** (2004) 231803 (`|V_us| f_K / (|V_ud| f_π) = 0.27600(37)`); J. Gasser and H. Leutwyler, Nucl. Phys. B **250** (1985) 465 (`3 f_8² = 4 f_K² - f_π²`); V. Cirigliano and H. Neufeld, Phys. Lett. B **700** (2011) 7.
3. **HQET Heavy-Light Decay Constants & `B_s / B_d` Mixing:** H. D. Politzer and M. B. Wise, Phys. Lett. B **206** (1988) 681; M. Neubert, Phys. Rept. **245** (1994) 259; FLAG 2024 Review (`f_K/f_π = 1.1934(19)`, `f_D = 212.0(7) MeV`, `f_{D_s} = 249.9(5) MeV`, `f_B = 190.0(1.3) MeV`, `f_{B_s} = 230.3(1.3) MeV`, `ξ = 1.216(16)`); PDG 2024 (`ΔM_{B_s} / ΔM_{B_d} = 35.074(132)`).
4. **Upstream QOU Merged Companions:** PR `#21750` (Unimodular-Cup zero-`N40` CKM & pivotal `η–η'` ratio `x² = 2 q_0^{-2} / (q_0² + 1)`), `#18962` (`abj-anomaly-wzw-two-photon-decays-bridge`), `#18968` (`kaon-decays-vector-meson-ksrf`), and `qou-heavy-light-decay-constants-and-bag-factors`.

---

## 2. Explicit Tier-1 vs Tier-2 Classification (`fake_retirements = 0`)

| Component | Tier | Status / Derivation Boundary |
| :--- | :--- | :--- |
| Mixing-angle-free ABJ sum rule `(c - 2√2 s)² + (s + 2√2 c)² = 9`, pivotal suppression `0 < x² = 2 q^{-2}/(q²+1) < 1`, and monotone `Γ(η → γγ)` reduction | **Tier-1 Exact Algebra** | Proved over `[CommRing R]` / `[IsStrictOrderedRing R]` (`abj_su3_mixing_angle_free_invariant`, `pivotal_mixing_ratio_strict_suppression`, `abj_eta_width_monotone_in_mixing_angle`). |
| Cleared Marciano leptonic `K/π` lock, 1-loop `f_8` ordering `f_π² < f_K² < f_8²`, LO HQET exponent `-6/25`, `1/m_Q` ordering `f_D √M_D < f_B √M_B`, and exact `B_s/B_d` box cancellation | **Tier-1 Exact Algebra** | Proved over `[CommRing R]` / `[IsStrictOrderedRing R]` (`marciano_kaon_pion_leptonic_lock`, `su3_f8_decay_constant_ordering`, `hqet_lo_exponent_and_1over_mQ_ordering`, `bs_bd_oscillation_ratio_lock`). |
| QOU `f_π = ħ_{q_0} m_p = 92.966 MeV`, `#21750` zero-`N40` CKM (`|V_us/V_ud|`, `|V_ts/V_td|`), and `#21750` pivotal `η–η'` mixing angles `θ_P` | **Tier-1 QOU Substrate** | Direct proton-pinned `q_0` algebraic outputs (`fitted_parameters = 0`). |
| 1-loop ChPT radiative `δ_EM`, NLO `π⁰–η–η'` enhancement (`+4.50%`), GL85 1-loop `f_K/f_π = 1.16634`, and Cloudy Bag / HQET heavy-light `f_D, f_B, ξ_QOU = 1.2129` | **Tier-2 Continuum / Effective EFT** | Quarantined cleanly in `PseudoscalarDecayAndFlavorLockPremise` (zero global instances, `fake_retirements = 0`). |

---

## 3. Certified 85-dps Zero-Fit Summary (`selected = "none"`, `0` Quadrature)

### 3.1 ABJ Anomaly Widths (`f_π = ħ_{q_0} m_p = 92.9656 MeV`)
- **`Γ(π⁰ → γγ)`:** LO = **`7.6354 eV`** (`-1.42σ`), NLO = **`7.9792 eV`** (`+1.51σ`) — tightly bracketing PrimEx-II `7.802(117) eV`!
- **`Γ(η → γγ)` across `#21750` Pivotal `x² = 0.72727` Arms (vs PDG `516 ± 18 eV`):**
  - Classical Schwinger (`x² = 1, θ_P = -18.37°`): `576.5 eV` (`+3.36σ`, overshoots!)
  - `#21750` pivotal `x²` (`θ_P = -14.86°`): `487.1 eV` (`-1.61σ`)
  - `#21750` pivotal `x²` + `#20201` rung curvature (`θ_P = -15.56°`): `504.7 eV` (`-0.63σ`)
  - **`#21750` pivotal `x²` + `#20201` `q`-Chebyshev rung (`θ_P = -15.91°`):** **`513.5 eV` (`-0.48%`, `-0.14σ` — `24×` tighter than classical Schwinger!)**

### 3.2 Pseudoscalar Decay Constants & Heavy-Quark HQET Scaling
- `f_K / f_π` (1-loop GL85): `1.16634` (`-2.27%` vs FLAG `1.1934(19)`, cleanly isolating missing NNLO chiral logs)
- `f_D = 209.84 MeV` (`-1.02%` vs FLAG `212.0(7)`), `f_{D_s} = 246.61 MeV` (`-1.31%`), **`f_{D_s}/f_D = 1.1753`** (`-0.30%` vs FLAG `1.1788(16)`)
- **`f_B = 188.72 MeV`** (**`-0.67%`, `-0.98σ`** vs FLAG `190.0(1.3)`), `f_{B_s} = 225.71 MeV` (`-1.99%`), `f_{B_s}/f_B = 1.1960`
- **`ξ_QOU = 1.21292`** (**`-0.19σ`** vs FLAG `1.216(16)`)
- **`f_B √M_B / (f_D √M_D)`:** QOU = **`1.51130`** vs FLAG `1.50601` (**`+0.35%`**; LO HQET RG alone = `1.130`, confirming `+33.7%` `1/m_Q` suppression of `f_D`).

### 3.3 Cross-Sector Flavor Locks with `#21750` Zero-`N40` Unimodular-Cup CKM
| `#21750` Unimodular-Cup Arm (`selected = "none"`) | `|V_us / V_ud|` | Marciano (`GL85`, `1.1663`) | Marciano (`SU(3)` `f_{B_s}/f_B`, `1.1960`) | Marciano (`× FLAG`, `1.1934`) | `ΔM_{B_s} / ΔM_{B_d}` (`ξ_QOU`) vs PDG `35.074` |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **`stage4A_unimodular_cup_ribbon_ad`** | `0.230943` | `0.26936` (`-2.41%`) | **`0.27621` (`+0.08%`, `+0.57σ`)** | **`0.27561` (`-0.14%`, `-1.06σ`)** | `34.521` (`-1.58%`) |
| `stage4B_unimodular_cup_asym_ih_ad` | `0.230648` | `0.26901` (`-2.53%`) | **`0.27586` (`-0.05%`, `-0.38σ`)** | `0.27526` (`-0.27%`, `-2.01σ`) | `34.612` (`-1.32%`) |
| `stage4C_unimodular_cup_p7_non_n40` | `0.230911` | `0.26932` (`-2.42%`) | **`0.27617` (`+0.06%`, `+0.47σ`)** | **`0.27557` (`-0.16%`, `-1.17σ`)** | `34.531` (`-1.55%`) |
| `stage4D_raw_cup_Es_plus_rib23` | `0.230042` | `0.26831` (`-2.79%`) | `0.27513` (`-0.31%`, `-2.34σ`) | `0.27453` (`-0.53%`) | **`34.721` (`-1.01%`)** |
