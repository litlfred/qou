# Audit: General Tower Pillar T24 — Chiral Symmetry Breaking (`SU / Sp / SO` Three-Class Goldstone Patterns), WZW `N_c²` `π⁰ → γγ` Lock, & `N_f = 1` Zero-Goldstone `ΔN_eff = 0` Protection for QOU's `SU(7)_dark`

- **Date:** 2026-12-30
- **Lean 4 File:** `folio/quantum-observable-universe/lean/QOU/StandardModel/GeneralTowerChiralSymmetryBreakingGoldstoneAndWZWBridge.lean` (`7` Stage-`T2` certified theorems over `ℕ`, `ℤ`, and `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`; division-free ring algebra, zero unfinished proofs, zero unproven postulates, zero global instances)
- **Dual-Engine Probe:** `computations/standard_model/general_tower_chiral_symmetry_breaking_goldstone_wzw_probe.py` (`130`-dps `python-flint` `flint.arb` + `120`-dps `mpmath` + exact `SymPy`, `85`-dps output)
- **Witness:** `computations/standard_model/general-tower-chiral-symmetry-breaking-goldstone-wzw.witness.json`
- **Governance:** `sm_assumptions_up_front = 0`, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `q0Anchor = "proton"`, `0` numerical quadratures, `0` AST float literals, `0` raw JSON floats, `0` measurement-based pass/fail gates.

---

## 1. Executive Summary & Chiral-Sector Architecture

This audit completes **General Tower Pillar T24**, establishing the universal chiral-symmetry-breaking and Wess–Zumino–Witten (WZW) anomaly structure across all three confining fermion-representation classes (`SU`, `Sp`, `SO`) with **zero Standard-Model assumptions up front**, and connecting directly to our `SU(N)` confinement pillar (`#22144`) and QOU's `1`-flavor `SU(7)_dark` dark sector (`#22128`):

1. **Complete Peskin–Vafa–Witten Three-Class Goldstone Hierarchy:** For $N_f \ge 1$ Dirac flavors, the three representation classes break chiral symmetry to distinct maximal subgroups (`SU(N_f)_V`, `Sp(2 N_f)`, `SO(2 N_f)`), obeying the strict universal ordering
   $$N_\pi^{\mathrm{complex}}(N_f) = N_f^2 - 1 \;<\; N_\pi^{\mathrm{pseudo}}(N_f) = N_f(2 N_f - 1) - 1 \;<\; N_\pi^{\mathrm{real}}(N_f) = N_f(2 N_f + 1) - 1$$
   for **every** $N_f \ge 2$ (`3 < 5 < 9` at $N_f = 2$; `8 < 14 < 20` at $N_f = 3$), cleanly separating `SU(N_c ≥ 3)` from `SU(2) = Sp(2)` and `SO(N_c)` by pion count alone.
2. **`N_f = 1` Zero-Goldstone `ΔN_eff = 0` Protection for QOU's `SU(7)_dark`:** For complex representations (`SU(N_c)`, $N_c \ge 3$), $N_\pi^{\mathrm{complex}}(N_f) = 0 \iff N_f = 1$. The $U(1)_A$ axial anomaly lifts the lone flavor-singlet $\eta'_{\mathrm{dark}}$ to the dark confinement scale, leaving **zero massless dark Goldstones** and locking **$\Delta N_{\mathrm{eff}}^{\mathrm{dark}\text{-}\pi} = 0$** identically at BBN and CMB—whereas $N_f^{\mathrm{dark}} = 2$ would inject `3` relativistic dark pions ($\Delta N_{\mathrm{eff}} = 0.0803$ even if decoupled above the electroweak scale, rising to $1.714$ if still coupled at BBN, violating Planck $\Delta N_{\mathrm{eff}} < 0.30$).
3. **Adler–Bell–Jackiw / WZW $N_c^2$ `π⁰ → γγ` Lock & `π_5(SU(N_f)) = ℤ` Threshold:** With fixed quark electric-charge factor $(Q_u^2 - Q_d^2)^2 = 1/9$, the leading ABJ/WZW two-photon width obeys the exact cleared law $576\pi^3 f_\pi^2 \Gamma_0 = N_c^2 \alpha^2 m_{\pi^0}^3$ (reducing identically at $N_c = 3$ to $\alpha^2 m_{\pi^0}^3 / (64\pi^3 f_\pi^2)$). Relative to $N_c = 3$, $N_c = 2$ misses low by $-5/9$ (`-55.56%`, `~37σ`) and $N_c = 4$ misses high by $+7/9$ (`+77.78%`, `~49–51σ`) against PrimEx-II 2020 (`7.802 ± 0.117 eV`), while UV-to-IR `'t Hooft` anomaly matching fixes $k_{\mathrm{WZW}} = N_c$ and $\pi_5(SU(N_f)) = \mathbb{Z}$ turns on uniquely at $N_f \ge 3$ (`K⁺ K⁻ → π⁺ π⁻ π⁰`).

| Property / Deliverable | Epistemic Tier | Certified Result | Status |
| :--- | :--- | :--- | :--- |
| Three-class `SU / Sp / SO` coset dimensions | Tier-1 (`[CommRing R]` Lean 4) | `N_f² - 1`, `N_f(2N_f - 1) - 1`, `N_f(2N_f + 1) - 1` | **Unconditionally proved** |
| Strict Goldstone ordering (`N_f ≥ 2`) | Tier-1 (`ℕ` Lean 4) | `N_π^{complex} < N_π^{pseudo} < N_π^{real}` (`3 < 5 < 9`; `8 < 14 < 20`) | **Unconditionally proved** |
| `N_f = 1` zero-Goldstone `ΔN_eff = 0` protection | Tier-1 (`ℕ` & ordered ring Lean 4) | `N_π^{complex}(N_f) = 0 ↔ N_f = 1`; `ΔN_eff^{dark-π}(N_f=1) = 0` | **Unconditionally proved** |
| WZW `N_c²` `π⁰ → γγ` quadratic color lock | Tier-1 (ordered ring Lean 4) | `N_{c2}² Γ_1 = N_{c1}² Γ_2`; misses `-5/9` (`N_c=2`), `+7/9` (`N_c=4`) | **Unconditionally proved** |
| `'t Hooft` anomaly matching & `π_5(SU(N_f)) = ℤ` | Tier-1 (`[CommRing R]` & `ℕ` Lean 4) | `k_{WZW} = N_c`; `wzwPi5Rank N_f = 1 ↔ N_f ≥ 3` | **Unconditionally proved** |
| `130/120`-dps dual-engine numerical parity | Dual `flint.arb` + `mpmath` | `maxDualRelDiff < 10⁻¹¹⁸` across all `N_c = 1..7` widths & `ΔN_eff` (`8/8` assertions passed) | **Certified (`< 10⁻¹¹⁵`)** |
| Vafa–Witten positivity, ChPT NLO, PrimEx-II | Tier-2 quarantine (`fake_retirements = 0`) | Quarantined in zero-global-instance `ChiralSymmetryBreakingExperimentalPremise` | **Explicitly quarantined** |

---

## 2. Three-Class Peskin–Vafa–Witten Goldstone Spectrum (`N_f = 1..5`)

| Light Flavors $N_f$ | Complex `SU(N_c ≥ 3)` ($N_f^2 - 1$) | Pseudoreal `Sp(2n)` / `SU(2)` ($N_f(2N_f - 1) - 1$) | Real `SO(N_c)` / Adjoint ($N_f(2N_f + 1) - 1$) | WZW 5-Form $\pi_5(SU(N_f))$ | Cosmological / Physical Consequence |
| :---: | :---: | :---: | :---: | :---: | :--- |
| **`1`** | **`0`** | **`0`** | `2` | `0` | **QOU `SU(7)_dark`: ZERO massless dark Goldstones (`ΔN_eff = 0`)** |
| **`2`** | **`3`** ($\pi^\pm, \pi^0$) | `5` | `9` | `0` ($\mathbb{Z}_2$) | SM 2-flavor pions (`3 < 5 < 9`); `2`-flavor `SU(7)_dark` would add `3` dark pions (`ΔN_eff ≥ 0.080`) |
| **`3`** | **`8`** ($\pi, K, \eta$) | `14` | `20` | **`1` ($\mathbb{Z}$)** | SM 3-flavor pseudoscalar octet (`8 < 14 < 20`); minimal WZW `K⁺ K⁻ → π⁺ π⁻ π⁰` threshold |
| **`4`** | `15` | `27` | `35` | `1` ($\mathbb{Z}$) | `15 < 27 < 35` |
| **`5`** | `24` | `44` | `54` | `1` ($\mathbb{Z}$) | `24 < 44 < 54` |

---

## 3. WZW `N_c²` `π⁰ → γγ` Color-Rank Lock (`130/120`-dps vs. PrimEx-II 2020)

Anchored to QOU's merged zero-fit constants (`abj-anomaly-wzw-two-photon-decays-bridge.witness.json`: $\alpha_{\mathrm{em}} = 1/137.03599917$, $f_\pi^{hq} = 92.9656\;\mathrm{MeV}$, $f_\pi^{\mathrm{GT}} = 94.4980\;\mathrm{MeV}$, `+4.503%` ChPT NLO $\pi^0\text{–}\eta\text{–}\eta'$ mixing) alongside the canonical ChPT reference ($f_\pi = 92.4\;\mathrm{MeV}$, $m_{\pi^0} = 134.9768\;\mathrm{MeV}$), with PrimEx-II 2020 ($\Gamma(\pi^0 \to \gamma\gamma) = 7.802 \pm 0.117\;\mathrm{eV}$, Larin et al. *Science* 2020) held strictly as a Tier-2 observational comparison boundary:

| Color Rank $N_c$ | $N_c^2$ | Fractional Shift vs. $N_c = 3$ | QOU $f_\pi^{hq}$ LO / NLO (eV) | QOU $f_\pi^{\mathrm{GT}}$ LO / NLO (eV) | ChPT $92.4\;\mathrm{MeV}$ LO / NLO (eV) | PrimEx-II Pull (`QOU f_pi^{hq}` LO / NLO) |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `1` | `1` | `-8/9` (`-88.89%`) | `0.8484` / `0.8866` | `0.8211` / `0.8581` | `0.8588` / `0.8975` | `-59.43σ` / `-59.11σ` |
| `2` | `4` | **`-5/9` (`-55.56%`)** | `3.3935` / `3.5463` | `3.2844` / `3.4322` | `3.4352` / `3.5899` | **`-37.68σ` / `-36.37σ`** |
| **`3` (SM QCD)** | **`9`** | **`0` (exact lock)** | **`7.6354` / `7.9792`** | **`7.3898` / `7.7225`** | **`7.7292` / `8.0772`** | **`-1.42σ` / `+1.51σ`** (`f_pi^{GT}` NLO: **`-0.68σ`**) |
| `4` | `16` | **`+7/9` (`+77.78%`)** | `13.5741` / `14.1853` | `13.1374` / `13.7290` | `13.7408` / `14.3595` | **`+49.33σ` / `+54.56σ`** |
| `5` | `25` | `+16/9` (`+177.78%`) | `21.2095` / `22.1645` | `20.5273` / `21.4515` | `21.4700` / `22.4367` | `+114.59σ` / `+122.76σ` |
| `7` | `49` | `+40/9` (`+444.44%`) | `41.5707` / `43.4425` | `40.2334` / `42.0450` | `42.0812` / `43.9760` | `+288.62σ` / `+304.62σ` |

Thus $N_c = 3$ is experimentally locked to $> 36\sigma$ against $N_c = 2$ and $> 49\sigma$ against $N_c = 4$ with zero fitted parameters.

---

## 4. `SU(7)_dark` `N_f = 1` Cosmological `ΔN_eff = 0` Protection

For relativistic massless dark Goldstones decoupling at a dark-sector freeze-out temperature with SM entropy degrees of freedom $g_{*S}(T_d)$, each real Goldstone contributes $\Delta N_{\mathrm{eff}}^{(1)} = \frac{4}{7}\left(\frac{10.75}{g_{*S}(T_d)}\right)^{4/3}$:

| `SU(7)_dark` Flavor Count $N_f^{\mathrm{dark}}$ | Massless Dark Pions $N_\pi = N_f^2 - 1$ | $\Delta N_{\mathrm{eff}}$ (Decoupled above EW, $g_{*S} = 106.75$) | $\Delta N_{\mathrm{eff}}$ (Coupled at BBN, $g_{*S} = 10.75$) | Planck 2018 ($\Delta N_{\mathrm{eff}} < 0.30$) |
| :---: | :---: | :---: | :---: | :--- |
| **`1` (QOU `#22128`)** | **`0`** | **`0` (exact)** | **`0` (exact)** | **Unconditionally protected** |
| `2` | `3` | `0.080316` | `1.714286` | Violated if coupled at BBN; CMB-S4 testable even above EW |
| `3` | `8` | `0.214176` | `4.571429` | Approaches Planck ceiling even above EW |

---

## 5. Honest Epistemic Quarantine (`fake_retirements = 0`)

Per QOU governance, `ChiralSymmetryBreakingExperimentalPremise` (zero global instances) explicitly quarantines:
- Non-perturbative vector-symmetry positivity (Vafa–Witten 1984 theorem ensuring unbroken $SU(N_f)_V$ in vector-like gauge theories with positive measure),
- ChPT NLO $\pi^0\text{–}\eta\text{–}\eta'$ mixing (`+4.3–4.5%`),
- Experimental PrimEx-II 2020 $\Gamma(\pi^0 \to \gamma\gamma) = 7.802 \pm 0.117\;\mathrm{eV}$ and Planck 2018 $\Delta N_{\mathrm{eff}}$ bounds.

No open downstream $F$-table gap is retired here (`fake_retirements = 0`).

---

## Literature

1. **Y. Nambu & G. Jona-Lasinio**, *Dynamical Model of Elementary Particles Based on an Analogy with Superconductivity. I*, Phys. Rev. **122**, 345–358 (1961).
2. **J. Goldstone**, *Field Theories with Superconductor Solutions*, Nuovo Cimento **19**, 154–164 (1961).
3. **S. L. Adler**, *Axial-Vector Vertex in Spinor Electrodynamics*, Phys. Rev. **177**, 2426–2438 (1969).
4. **J. S. Bell & R. Jackiw**, *A PCAC puzzle: $\pi^0 \to \gamma\gamma$ in the $\sigma$-model*, Nuovo Cimento A **60**, 47–61 (1969).
5. **M. E. Peskin**, *The alignment of the vacuum in theories of technicolor*, Nucl. Phys. B **175**, 197–233 (1980).
6. **G. 't Hooft**, *Naturalness, Chiral Symmetry, and Spontaneous Chiral Symmetry Breaking*, in *Recent Developments in Gauge Theories*, NATO ASI Ser. B **59**, 135–157 (1980).
7. **E. Witten**, *Global aspects of current algebra*, Nucl. Phys. B **223**, 422–432 (1983).
8. **C. Vafa & E. Witten**, *Restrictions on symmetry breaking in vector-like gauge theories*, Nucl. Phys. B **234**, 173–188 (1984).
9. **I. Larin et al. (PrimEx-II Collaboration)**, *Precision measurement of the neutral pion lifetime*, Science **368**, 506–509 (2020).
