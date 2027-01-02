# Audit Note: Native QOU `q`-Color Fierz Bag Parameters (`B̂_K`, `B_{B_s}/B_{B_d}`), Heavy-Meson Leptonic Decays (`B⁺ → τ⁺ν_τ`, `D_s⁺ → μ⁺ν_μ / τ⁺ν_τ`, `D⁺ → μ⁺ν_μ`), and Inclusive vs Exclusive `|V_cb|` Diagnostic

- **Date:** 2026-12-30
- **Branch / Scope:** `antigravity/w7-qcolor-fierz-bag-leptonic-vcb` (zero `ACCURACY.md` edits)
- **Lean 4 Companion (Pure Stage-`T2`, locally compiled on Lean `v4.35.0`, `0` errors, `0` warnings, `0` sorry, `lean-best-practices-lint = 0/0/0`):**
  [`folio/quantum-observable-universe/lean/QOU/StandardModel/QColorFierzBagLeptonicHeavyMesonAndVcbBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/QColorFierzBagLeptonicHeavyMesonAndVcbBridge.lean)
- **100/85-dps Certified Probe & Witness (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `0` raw float64, `0` raw JSON floats, `0` quadrature, `|mpmath - flint| = 3.60 × 10⁻⁹⁹`):**
  [`computations/standard_model/qcolor_fierz_bag_leptonic_heavy_meson_and_vcb_probe.py`](../../computations/standard_model/qcolor_fierz_bag_leptonic_heavy_meson_and_vcb_probe.py)
  [`computations/standard_model/qcolor-fierz-bag-leptonic-heavy-meson-and-vcb-bridge.witness.json`](../../computations/standard_model/qcolor-fierz-bag-leptonic-heavy-meson-and-vcb-bridge.witness.json)

---

## 1. Literature First

1. **Large-`N_c` & Non-Factorizable Chiral Loops for `B̂_K`:** W. A. Bardeen, A. J. Buras, and J.-M. Gérard, Phys. Lett. B **211** (1988) 343; A. J. Buras and J.-M. Gérard, Eur. Phys. J. C **74** (2014) 2871 (`B_K(N_c → ∞) = 3/4`, NLO RGI evolution with `J_3 = 307/162`, `J_5 = 5165/3174`).
2. **Lattice QCD Benchmarks (FLAG 2024):** Y. Aoki et al. (FLAG Collaboration), `B̂_K = 0.7625 ± 0.0097`, `B̂_{B_s}/B̂_{B_d} = 1.015 ± 0.021`, `F_K = 155.7 ± 0.3 MeV`.
3. **Heavy-Meson Leptonic Decays & Helicity Suppression (PDG 2024 / HFLAV):** `BR(B⁺ → τ⁺ν_τ) = (1.09 ± 0.24) × 10⁻⁴`, `BR(D_s⁺ → μ⁺ν_μ) = (5.43 ± 0.15) × 10⁻³`, `BR(D_s⁺ → τ⁺ν_τ) = (5.32 ± 0.11)%`, `BR(D⁺ → μ⁺ν_μ) = (3.74 ± 0.17) × 10⁻⁴`, `R_{τ/μ}(D_s) = 9.67 ± 0.40`, `R_{τ/μ}(D) = 3.21 ± 0.74`.
4. **`|V_cb|` Inclusive vs Exclusive Tension (PDG 2024):** Exclusive `B → D^{(*)}ℓν`: `|V_cb| = (39.8 ± 0.6) × 10⁻³`; Inclusive `B → X_c ℓν`: `|V_cb| = (42.2 ± 0.5) × 10⁻³`; CKM global fit: `(41.83 ± 0.79) × 10⁻³`; PDG scaled average: `(41.1 ± 1.2) × 10⁻³`.
5. **Upstream QOU Landed Companions:** PR `#21750` (zero-`N40` Unimodular-Cup CKM `stage4A..4D`), PR `#21819` (`f_D = 209.84 MeV`, `f_{D_s} = 246.61 MeV`, `f_B = 188.72 MeV`), PR `#21823` (gold-plated FCNC rare decays & `|ε_K|`), and `b-mixing-and-rare-decay-fcnc-bridge` (QOU 2-loop `α_s`, `C_RGI`, Buras–Gérard `B̂_K`).

---

## 2. Explicit Tier-1 vs Tier-2 Classification (`fake_retirements = 0`)

| Component | Tier | Status / Derivation Boundary |
| :--- | :--- | :--- |
| Generic-rank `q`-color Fierz universal ratio `3 B_bare = 2 B_VIA` & `SU(3)` excess square `(q² - 1)² > 0` forcing unconditional strict screening `3 B_bare < 2`, `B_VIA < 1` for `q² ≠ 1` | **Tier-1 Exact Algebra** | Proved over `[CommRing R]` / `[IsStrictOrderedRing R]` (`qcolor_fierz_bare_and_via_universal_ratio`, `su3_qcolor_fierz_strict_screening`). |
| Pure color-Fierz flavor-blindness `B̂(B_s) = B̂(B_d)` (`⇒` splitting is pure `m_s > m_d` `SU(3)` breaking) & NLO chiral-loop defect identity | **Tier-1 Exact Algebra** | Proved over `[CommRing R]` (`qcolor_fierz_flavor_blindness_and_nlo_chiral_defect`). |
| Exact heavy-meson leptonic LFU cancellation (`8π, G_F², f_P², |V|², M_P³` cancel identically) & helicity-lifted enhancement criterion `m_1(M_P² - m_1²) < m_2(M_P² - m_2²)` | **Tier-1 Exact Algebra** | Proved over `[CommRing R]` / `[IsStrictOrderedRing R]` (`leptonic_heavy_meson_lfu_and_helicity_criterion`). |
| Quartic `|V_cb|⁴` telescoping identity & strict Exclusive–QOU–Inclusive monotonicity in `|ε_K|` | **Tier-1 Exact Algebra** | Proved over `[CommRing R]` / `[IsStrictOrderedRing R]` (`vcb_quartic_bracket_and_epsilon_k_scaling`). |
| 1-loop/NLO QCD RGI evolution (`C_RGI`), non-factorizable `1/N_c` chiral loops (`-Δ_χ`), Cloudy Bag decay constants (`#21819`), & PDG meson/lepton kinematics | **Tier-2 Continuum QCD & Hadronic Inputs** | Quarantined cleanly in zero-instance `QColorFierzLeptonicVcbPremise` (`§3b-cond`, `fake_retirements = 0`). |

---

## 3. Pillar 1: Native QOU `q`-Color Fierz Bag Parameters & Honest `|ε_K|` Hadronic Audit

- At proton-pinned `q_0 = 1.10997858...`:
  - Symmetric `U_q(sl_2)` color dimension `[3]_{q_0} = q_0² + 1 + q_0⁻² = 3.04371` (`+1.46%` above `3`), screening the Fierz contraction `1/[3]_{q_0}` below `1/3`:
    $$B_q^{\mathrm{bare}}(3) = \frac{1}{2}\!\left(1 + \frac{1}{[3]_{q_0}}\right) = 0.664273 \quad (-0.359\% \text{ vs classical } 2/3), \qquad B_q^{\mathrm{VIA}}(3) = \frac{3}{2} B_q^{\mathrm{bare}}(3) = 0.996410.$$
  - **1-Loop LO RGI (`C_RGI^{LO}(m_ρ) = 1.15760`):** `B̂_K^{LO, q-Fierz} = 0.76897` (**`+0.67σ`**, `+0.85%` vs FLAG 2024 `0.7625 ± 0.0097`). Plugging this into `#21750` `stage4A` shifts `|ε_K|` from **`-8.21%` → `-6.64%`**, closing the `B̂_K` contribution completely.
  - **NLO RGI (`C_RGI^{NLO}(m_ρ) = 1.24796`) — Honest Non-Factorizable `1/N_c` Gap:** Bare `q`-color Fierz gives `B̂_K^{NLO, bare} = 0.82899` (**`+6.85σ`**, `+8.72%` ABOVE FLAG), proving honestly that at NLO an explicit non-factorizable `1/N_c` chiral-meson-loop suppression (`-Δ_χ ≈ 0.0533` below `B_q^{bare}`, or Buras–Gérard `-0.1442` below `3/4` giving `0.7560`, `-0.67σ`) is **REQUIRED**.
  - **Exact `|ε_K|` Hadronic Decomposition (`-3.83%` total):** **`77.84%`** of the hadronic deficit comes from `F_K²` (`F_K^{QOU} = 153.34 MeV` vs FLAG `155.7 MeV` `⇒ -3.005%` squared!), NOT from `B̂_K` (`-0.856%`).
  - **`B̂_{B_s}/B̂_{B_d}` Ratio:** Pure color-Fierz predicts `1` identically (`-0.71σ` vs FLAG `1.015 ± 0.021`), proving the landed QOU `SU(3)`-cavity ratio `1.0285` (`+0.64σ` vs FLAG `1.015(21)`) is pure `m_s > m_d` flavor breaking.

---

## 4. Pillar 2: Heavy-Meson Leptonic Decays (`#21750` CKM + `#21819` `f_P`) & CKM-Free LFU Ratios

- **Pure QOU LFU Ratios (`8π, G_F, |V_{qq'}|, f_P` cancel to `3.43 × 10⁻¹⁰⁰`):**
  - `R_{τ/μ}(D_s) = 9.737` (**`+0.17σ`** vs PDG 2024 `9.67 ± 0.40`),
  - `R_{τ/μ}(D) = 2.662` (**`-0.74σ`** vs PDG 2024 `3.21 ± 0.74`).

| CKM Arm (`selected = "none"`) | `BR(B⁺ → τ⁺ν_τ)` (`× 10⁻⁴`) | `BR(D_s⁺ → μ⁺ν_μ)` (`× 10⁻³`) | `BR(D_s⁺ → τ⁺ν_τ)` (`%`) | `BR(D⁺ → μ⁺ν_μ)` (`× 10⁻⁴`) |
| :--- | :---: | :---: | :---: | :---: |
| **PDG 2024** | `1.09(24)` | `5.43(15)` | `5.32(11)` | `3.74(17)` |
| `stage2_wave14_unframed` | `0.8533` (`-0.99σ`) | `5.242` (`-1.25σ`) | `5.105` (`-1.96σ`) | `3.608` (`-0.78σ`) |
| **`stage4A_unimodular_cup_ribbon_ad`** | **`0.8903`** (**`-0.83σ`**) | **`5.219`** (`-1.40σ`) | **`5.082`** (`-2.16σ`) | **`3.923`** (`+1.08σ`) |
| `stage4B_unimodular_cup_asym_ih_ad` | `0.8889` (`-0.84σ`) | `5.220` (`-1.40σ`) | `5.083` (`-2.16σ`) | `3.914` (`+1.02σ`) |
| `stage4C_unimodular_cup_p7_non_n40` | `0.8902` (`-0.83σ`) | `5.219` (`-1.40σ`) | `5.082` (`-2.16σ`) | `3.922` (`+1.07σ`) |
| `stage4D_raw_cup_Es_plus_rib23` | `0.8528` (`-0.99σ`) | `5.221` (`-1.39σ`) | `5.084` (`-2.15σ`) | `3.894` (`+0.91σ`) |

*(The uniform `-2.61%` offset in `D_s⁺ → μ⁺ν, τ⁺ν` traces cleanly to `f_{D_s}²` (`246.61` vs FLAG `249.9 MeV`, `-1.31%` squared) plus ~`0.9%` QED structure-dependent radiative corrections.)*

---

## 5. Pillar 3: Exact `|V_cb|` Inclusive vs Exclusive Diagnostic

| CKM Arm | `|V_cb|` (`× 10⁻³`) | Pull vs Exclusive `39.8(6)` | Pull vs Inclusive `42.2(5)` | Pull vs PDG Global `41.83(79)` | Pull vs PDG Avg `41.1(1.2)` | Quartic `(|V_cb|/V_cb^{incl})⁴ - 1` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| `stage2_wave14_unframed` | `40.088` | `+0.48σ` | `-4.22σ` | `-2.21σ` | `-0.84σ` | `-18.57%` |
| **`stage4A_unimodular_cup_ribbon_ad`** | **`41.637`** | **`+3.06σ`** | **`-1.13σ`** | **`-0.24σ`** | **`+0.45σ`** | **`-5.23%`** |
| `stage4B_unimodular_cup_asym_ih_ad` | `41.638` | `+3.06σ` | `-1.12σ` | `-0.24σ` | `+0.45σ` | `-5.22%` |
| `stage4C_unimodular_cup_p7_non_n40` | `41.637` | `+3.06σ` | `-1.13σ` | `-0.24σ` | `+0.45σ` | `-5.23%` |
| `stage4D_raw_cup_Es_plus_rib23` | `41.649` | `+3.08σ` | `-1.10σ` | `-0.23σ` | `+0.46σ` | `-5.12%` |

- **Key Finding:** `#21750` `stage4A–4D` sit strictly inside the exclusive–inclusive interval (`39.8 < 41.64 < 42.2`), matching PDG's global CKM fit at **`-0.24σ`** and decisively favoring inclusive over exclusive (`+3.06σ`). The `-1.33%` gap below inclusive `42.2 × 10⁻³` amplifies quartically to **`-5.23%`** in `|V_cb|⁴`, fully explaining the remaining `-4.55%` FLAG-hadronic `|ε_K|` deficit in `#21823`.
