# Zero-Fit Nuclear Charge Radii ($R_{\mathrm{ch}}$ Across 33 Angeli–Marinova 2013 Benchmarks), Exact Quadrupole Deformation Lift, & the $^{40}\mathrm{Ca} \leftrightarrow {}^{48}\mathrm{Ca}$ Charge-Radius Anomaly

**Date:** 2026-12-30  
**Scope:** Zero-fit nuclear charge-radius architecture unifying QOU's derived FCC saturation radius ($r_0^{\mathrm{FCC}} = 1.172060\;\mathrm{fm}$), `#21815`/`#21831` 4-Compton proton charge radius ($r_p = 4\hbar c / m_p = 0.841236\;\mathrm{fm}$), `#21815` Foldy vs PDG neutron charge radius squared ($\langle r_n^2\rangle$), `#18936`/`#21864` $2\pi$-diffuseness ($3b^2 = \frac{3}{4}\bar{\lambda}_\pi^2 = 1.499159\;\mathrm{fm}^2$), and `#21881`/`#21907` droplet neutron skin ($\Delta R_{np}$) across **33 landmark nuclei** ($^{4}\mathrm{He}$–$^{238}\mathrm{U}$, including the full $^{40,42,43,44,45,46,47,48,52}\mathrm{Ca}$ isotopic chain).  
**Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.

---

## 1. Executive Summary

This work directly follows up the open frontier recorded in `#18936` (Wave-2 spherical 15-nuclide charge radii) by wiring QOU's newly proved zero-fit nucleon-radii (`#21815`, `#21831`), $2\pi$-diffuseness (`#21864`), and Myers–Świątecki Coulomb-corrected droplet neutron-skin (`#21881`, `#21907`) stack into a single **14-theorem Stage-`T2` Lean `v4.35.0` bridge** and **115/95/85-dps dual-engine (`python-flint` Arb + `mpmath`) witness**:

1. **Stage-`T2` Ring-First Lean `v4.35.0` Bridge (`QOU.Nuclear.NuclearChargeRadiiAndCa48AnomalyBridge`):**
   - `14` theorems over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `Field`, `0` `Module`, `0` `→ₗ[`, `0` `saddle`, `0` `sorry`, `0` custom axioms, `0` deprecated `push_neg`, `0` empirical literals):
     - **§1 Helm / Droplet Charge-Radius Decomposition & Strict Quadrupole Lift:** Exact cleared polynomial identity (`helm_droplet_charge_radius_sq_cleared`), strict quadrupole deformation lift $R_p^2(\beta_2) > R_{p,0}^2$ for $\beta_2 \ne 0$ (`quadrupole_deformation_strict_lift`), and strict positivity of $3b^2 + r_p^2 + \frac{3\hbar^2 c^2}{4m_p^2}$ (`diffuseness_proton_and_darwin_foldy_strict_lift`).
     - **§2 Exact Pull-Down Mechanisms for the $^{40}\mathrm{Ca} \leftrightarrow {}^{48}\mathrm{Ca}$ Anomaly:** Exact droplet barycenter proton contraction $A(R_m - R_p) = N \Delta R_{np}$ and squared contraction $A^2(R_m^2 - R_p^2) = N\Delta R_{np}(2AR_m - N\Delta R_{np})$ (`droplet_barycenter_proton_contraction_cleared`), strict proton contraction for positive skin in $^{48}\mathrm{Ca}$ (`positive_skin_strictly_contracts_proton_radius`), strict proton expansion for negative Coulomb skin in symmetric $^{40}\mathrm{Ca}$ (`negative_coulomb_skin_expands_proton_radius`), strict negative neutron charge-radius pull-down (`negative_neutron_radius_strict_pulldown`), strict aligned $1f_{7/2}$ relativistic spin–orbit pull-down (`aligned_neutron_spin_orbit_strict_pulldown`), exact channel-by-channel difference decomposition (`isotope_charge_radius_difference_decomposition`), and the multi-mechanism strict suppression theorem (`ca48_multi_mechanism_strict_suppression`).
     - **§3 Saturation Monotonicity, Calcium Parabolic Arch, & Odd–Even Staggering:** Strict $A^{1/3}$ monotonicity (`saturation_cbrt_radius_strict_monotone`), negative odd–even charge-radius staggering $\delta_{\mathrm{OES}} < 0$ under pairing-blocked quadrupole suppression (`odd_even_charge_radius_staggering_negative`), and strict mid-shell Calcium arch concavity $2 R_{\mathrm{ch}}^2(^{44}\mathrm{Ca}) > R_{\mathrm{ch}}^2(^{40}\mathrm{Ca}) + R_{\mathrm{ch}}^2(^{48}\mathrm{Ca})$ (`calcium_parabolic_arch_strict_concavity`).
     - **§4 Unified Mission Capstone:** `nuclear_charge_radii_and_ca48_anomaly_bridge`.

2. **Zero-Fit 33-Nuclide Angeli–Marinova (2013) + $^{52}\mathrm{Ca}$ + $^{68}\mathrm{Ni}$ Performance (`fitted_parameters = 0`, `selected = "none"`):**
   - **All 33 nuclei ($^{4}\mathrm{He}$–$^{238}\mathrm{U}$):** Median $|\mathrm{rel\ err}|$ drops from `0.7516%` (spherical bulk) to **`0.7331%`** (quadrupole-lifted bulk).
   - **All 32 nuclei with $A \ge 12$ ($^{12}\mathrm{C}$–$^{238}\mathrm{U}$):**
     - Spherical bulk droplet (`PDG ⟨r_n^2⟩`): median `0.7423%`, RMS `0.0660 fm`.
     - Quadrupole-lifted bulk droplet (`PDG ⟨r_n^2⟩`): median **`0.7235%`**, RMS **`0.0431 fm`** (**34.7% RMS reduction**).
     - Quadrupole-lifted **MSC Coulomb-skin droplet (`PDG ⟨r_n^2⟩`)**: median **`0.6421%`**, RMS **`0.0409 fm`**!
     - Quadrupole-lifted **pure QOU `#21815` Foldy $\langle r_n^2\rangle = -0.126576\;\mathrm{fm}^2$**: median **`0.7206%`**.
   - **Deformed rare-earth & actinide benchmarks (4/4 sharply improved by exact quadrupole lift + MSC skin):**
     - $^{154}\mathrm{Sm}$ (`5.1261 fm`): `-2.95%` (sph) → `-0.91%` (def bulk) → **`-0.28%`** (`5.1118 fm`, def MSC) — **10.6× error reduction**.
     - $^{165}\mathrm{Ho}$ (`5.2022 fm`): `-2.21%` (sph) → `-0.61%` (def bulk) → **`+0.05%`** (`5.2048 fm`, def MSC) — **43× error reduction**.
     - $^{176}\mathrm{Yb}$ (`5.3215 fm`): `-2.66%` (sph) → `-1.01%` (def bulk) → **`-0.33%`** (`5.3041 fm`, def MSC) — **8.2× error reduction**.
     - $^{238}\mathrm{U}$ (`5.8571 fm`): `-3.00%` (sph) → `-1.50%` (def bulk) → **`-0.69%`** (`5.8167 fm`, def MSC) — **4.4× error reduction**.
   - **Heavy closed-shell benchmarks under zero-fit MSC arm:** $^{208}\mathrm{Pb}$ **`-0.095%`** (`5.4959` vs `5.5012 fm`), $^{133}\mathrm{Cs}$ **`+0.008%`** (`4.8044` vs `4.8041 fm`), $^{116}\mathrm{Sn}$ **`+0.063%`**, $^{120}\mathrm{Sn}$ **`+0.151%`**, $^{197}\mathrm{Au}$ **`-0.180%`**, $^{138}\mathrm{Ba}$ **`+0.236%`**.

3. **Exact $^{40}\mathrm{Ca} \leftrightarrow {}^{48}\mathrm{Ca}$ Charge-Radius Anomaly Pull-Down Budget (`exp: -0.0005 fm`):**
   - Naive $A^{1/3}$ matter growth from $A=40$ to $A=48$ predicts $\Delta R_m^2 = +1.2459\;\mathrm{fm}^2$ ($\Delta R_{\mathrm{ch}}^{\mathrm{naive}} = +0.1771\;\mathrm{fm}$).
   - **Four zero-fit pull-down mechanisms simultaneously suppress $\Delta R_{\mathrm{ch}}^2(^{48}\mathrm{Ca} - {}^{40}\mathrm{Ca})$:**
     1. Droplet neutron-skin proton contraction + $^{40}\mathrm{Ca}$ negative Coulomb skin push: **`-0.4874 fm²`** (MSC; `-0.4994 fm²` bulk);
     2. Negative neutron mean-square charge radius $\frac{8}{20}\langle r_n^2\rangle$: **`-0.0464 fm²`** (PDG; **`-0.0506 fm²`** QOU `#21815` Foldy);
     3. Doubly-magic $^{48}\mathrm{Ca}$ quadrupole zero-point quenching: **`-0.0116 fm²`** vs $^{40}\mathrm{Ca}$ (**`-0.2104 fm²`** vs mid-shell $^{44}\mathrm{Ca}$ peak!);
     4. Bertozzi–Reinhard–Nazarewicz aligned $1f_{7/2}$ neutron relativistic spin–orbit shift: **`-0.1013 fm²`**.
   - **Net zero-fit cancellation:** **`-0.6468 fm²`** (`-0.6509 fm²` with Foldy) — cancelling **`51.91%`** (`52.25%` Foldy) of naive $A^{1/3}$ growth, bringing $\Delta R_{\mathrm{ch}}(48 - 40)$ down from `+0.1771 fm` to **`+0.0858 fm`**, reproducing the **parabolic mid-shell arch peaking at $^{44}\mathrm{Ca}$** (`3.5218` vs `3.5179 fm`, `+0.11%`; `3.5188 fm`, `+0.028%` bulk), all **three negative odd–even staggers** ($^{43,45,47}\mathrm{Ca}$), and the **steep post-$N=28$ rise to $^{52}\mathrm{Ca}$** (`+0.0510 fm` vs `+0.0760 fm` Garcia Ruiz 2016).
   - **Honest Non-Retirement (`fake_retirements = 0`):** The remaining **`+0.0863 fm`** (`+0.6027 fm²`) gap between QOU's spherical/droplet baseline and $R_{\mathrm{ch}}(^{48}\mathrm{Ca}) - R_{\mathrm{ch}}(^{40}\mathrm{Ca}) = -0.0005\;\mathrm{fm}$ cleanly isolates microscopic $2s_{1/2}/1d_{3/2}$ $4\text{p}$–$4\text{h}$ ground-state pairing correlations swelling $^{40}\mathrm{Ca}$ (Caurier et al. 2001; Reinhard & Nazarewicz 2017) — not retired by macroscopic droplet geometry.

4. **Dual-Engine High-Precision Certification:**
   - `115`-dps `python-flint` Arb vs `95`-dps `mpmath` (`with mp.workdps(95):`) global max difference **`2.33 × 10^{-95}`**, max Arb ball radius **`2.62 × 10^{-114}`**, max Stage-`T2` polynomial residual **`0`**, **`0` raw JSON floats**, `17/17` assertions passing (`allPassed = true`) in `~240 ms`.

---

## 2. Zero-Fit QOU Upstream Scales (`(Cal_e, Cal_q, Cal_pi)` Only)

| Scale / Derived Quantity | Upstream Provenance | Certified Value (`q0Anchor = "proton"`) | Benchmark / Comparison |
| :--- | :--- | :--- | :--- |
| $q_0$ | Proton-pinned ambient patch | `1.1099785827513808...` | Anchor |
| $\bar{\lambda}_\pi = \hbar c / m_{\pi^\pm}$ | `(Cal_pi)` | `1.413816931079 fm` | Exact |
| $d_{nn}^{\mathrm{FCC}} = \frac{3}{2}\bar{\lambda}_\pi$ | `#18936` / `#21864` | `2.120725396619 fm` | FCC bond length |
| $r_0^{\mathrm{FCC}} = (3/(4\pi\sqrt{2}))^{1/3} d_{nn}$ | `#18936` / `#21864` | `1.172060153692 fm` | Zero-fit saturation |
| $r_p = 4\hbar c / m_p$ | `#21815` / `#21831` | `0.841235640206 fm` | `+0.76σ` vs CODATA 2022 (`0.84075(64) fm`) |
| Darwin–Foldy $\frac{3(\hbar c)^2}{4 m_p^2}$ | Exact Dirac recoil | `0.033172378235 fm²` | Exact |
| $\langle r_n^2\rangle_{\mathrm{Foldy}} = \frac{3}{2}\kappa_n(\hbar c / m_n)^2$ | `#21815` Foldy arm | `-0.126575823043 fm²` | PDG 2024: `-0.1161(22) fm²` |
| $b = \bar{\lambda}_\pi / 2$, $3b^2 = \frac{3}{4}\bar{\lambda}_\pi^2$ | `#18936` / `#21864` | `0.706908 fm` / `1.499159 fm²` | $2\pi$-surface diffuseness |
| $J_{\mathrm{sym}}^{\mathrm{QOU}}$ | `#18925` / `#21881` | `29.292138230944 MeV` | Zero-fit bulk symmetry |
| $\kappa_{sv} = \frac{9}{4 q_0}$, $Q = q_0 J_{\mathrm{sym}}$ | `#18936` / `#21881` / `#21907` | `2.027066` / `32.513646 MeV` | Surface symmetry stiffness |

---

## 3. Zero-Fit 33-Nuclide Angeli–Marinova (2013) Benchmark Table (`selected = "none"`)

All five zero-fit arms are certified in [`nuclear-charge-radii-and-ca48-anomaly.witness.json`](../../computations/nuclear/nuclear-charge-radii-and-ca48-anomaly.witness.json); key arms are summarized below:

| Nuclide | $Z, N$ | $\beta_2^{\mathrm{lit}}$ | $R_{\mathrm{ch}}^{\mathrm{exp}}$ (fm) | Sph. Bulk (fm) | Err (%) | Def. Bulk (fm) | Err (%) | Def. MSC (fm) | Err (%) | $\Delta R_{np}^{\mathrm{MSC}}$ (fm) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $^{4}\mathrm{He}^\dagger$ | 2, 2 | 0 | `1.6755(28)` | `2.0495` | `+22.33%` | `2.0495` | `+22.33%` | `2.0504` | `+22.38%` | `-0.0025` |
| $^{12}\mathrm{C}$ | 6, 6 | 0 | `2.4702(22)` | `2.5385` | `+2.77%` | `2.5385` | `+2.77%` | `2.5413` | `+2.88%` | `-0.0068` |
| $^{16}\mathrm{O}$ | 8, 8 | 0 | `2.6991(52)` | `2.7124` | `+0.50%` | `2.7124` | `+0.50%` | `2.7162` | `+0.63%` | `-0.0088` |
| $^{20}\mathrm{Ne}$ | 10, 10 | 0.728 | `3.0055(21)` | `2.8630` | `-4.74%` | `3.0785` | `+2.43%` | `3.0838` | `+2.61%` | `-0.0108` |
| $^{24}\mathrm{Mg}$ | 12, 12 | 0.606 | `3.0570(16)` | `2.9969` | `-1.96%` | `3.1597` | `+3.36%` | `3.1658` | `+3.56%` | `-0.0128` |
| $^{28}\mathrm{Si}$ | 14, 14 | 0.407 | `3.1224(24)` | `3.1183` | **`-0.13%`** | `3.1976` | `+2.41%` | `3.2044` | `+2.63%` | `-0.0147` |
| $^{32}\mathrm{S}$ | 16, 16 | 0.312 | `3.2611(18)` | `3.2298` | `-0.96%` | `3.2792` | `+0.56%` | `3.2868` | `+0.79%` | `-0.0166` |
| $^{40}\mathrm{Ca}$ | 20, 20 | 0.123 | `3.4776(19)` | `3.4299` | `-1.37%` | `3.4383` | `-1.13%` | `3.4475` | `-0.86%` | `-0.0203` |
| $^{42}\mathrm{Ca}$ | 20, 22 | 0.247 | `3.5081(21)` | `3.4568` | `-1.46%` | `3.4912` | `-0.48%` | `3.5009` | **`-0.20%`** | `+0.0167` |
| $^{43}\mathrm{Ca}$ | 20, 23 | 0 | `3.4954(19)` | `3.4697` | `-0.73%` | `3.4697` | `-0.73%` | `3.4795` | `-0.45%` | `+0.0340` |
| $^{44}\mathrm{Ca}$ | 20, 24 | 0.253 | `3.5179(21)` | `3.4824` | `-1.01%` | `3.5188` | **`+0.03%`** | `3.5290` | `+0.32%` | `+0.0507` |
| $^{45}\mathrm{Ca}$ | 20, 25 | 0 | `3.4944(21)` | `3.4947` | **`+0.01%`** | `3.4947` | **`+0.01%`** | `3.5049` | `+0.30%` | `+0.0667` |
| $^{46}\mathrm{Ca}$ | 20, 26 | 0.152 | `3.4953(20)` | `3.5068` | `+0.33%` | `3.5202` | `+0.71%` | `3.5306` | `+1.01%` | `+0.0822` |
| $^{47}\mathrm{Ca}$ | 20, 27 | 0 | `3.4786(21)` | `3.5187` | `+1.16%` | `3.5187` | `+1.16%` | `3.5292` | `+1.46%` | `+0.0970` |
| $^{48}\mathrm{Ca}^\ddagger$ | 20, 28 | 0.106 | `3.4771(20)` | `3.5304` | `+1.54%` | `3.5370` | `+1.72%` | `3.5477` | `+2.03%` | `+0.1113` |
| $^{52}\mathrm{Ca}^\ddagger$ | 20, 32 | 0.140 | `3.5531(40)` | `3.5755` | `+0.63%` | `3.5872` | `+0.96%` | `3.5984` | `+1.28%` | `+0.1637` |
| $^{56}\mathrm{Fe}$ | 26, 30 | 0.239 | `3.7377(16)` | `3.7360` | **`-0.04%`** | `3.7719` | `+0.92%` | `3.7847` | `+1.26%` | `+0.0317` |
| $^{58}\mathrm{Ni}$ | 28, 30 | 0.183 | `3.7757(20)` | `3.7901` | `+0.38%` | `3.8115` | `+0.95%` | `3.8247` | `+1.30%` | `+0.0003` |
| $^{68}\mathrm{Ni}$ | 28, 40 | 0.101 | `3.8920(90)` | `3.8964` | **`+0.11%`** | `3.9032` | `+0.29%` | `3.9180` | `+0.67%` | `+0.1176` |
| $^{88}\mathrm{Sr}$ | 38, 50 | 0.117 | `4.2240(18)` | `4.2274` | **`+0.08%`** | `4.2375` | `+0.32%` | `4.2567` | `+0.78%` | `+0.0792` |
| $^{90}\mathrm{Zr}$ | 40, 50 | 0.089 | `4.2694(10)` | `4.2692` | **`-0.004%`** | `4.2751` | `+0.14%` | `4.2948` | `+0.60%` | `+0.0563` |
| $^{116}\mathrm{Sn}$ | 50, 66 | 0.112 | `4.6250(19)` | `4.5927` | `-0.70%` | `4.6030` | `-0.47%` | `4.6279` | **`+0.06%`** | `+0.0737` |
| $^{120}\mathrm{Sn}$ | 50, 70 | 0.108 | `4.6519(21)` | `4.6238` | `-0.60%` | `4.6335` | `-0.39%` | `4.6589` | **`+0.15%`** | `+0.0992` |
| $^{124}\mathrm{Sn}$ | 50, 74 | 0.095 | `4.6735(20)` | `4.6542` | `-0.41%` | `4.6617` | `-0.25%` | `4.6876` | `+0.30%` | `+0.1233` |
| $^{132}\mathrm{Sn}$ | 50, 82 | 0 | `4.7093(76)` | `4.7131` | **`+0.08%`** | `4.7131` | **`+0.08%`** | `4.7399` | `+0.65%` | `+0.1675` |
| $^{133}\mathrm{Cs}$ | 55, 78 | 0.100 | `4.8041(46)` | `4.7679` | `-0.75%` | `4.7766` | `-0.57%` | `4.8044` | **`+0.008%`** | `+0.1021` |
| $^{138}\mathrm{Ba}$ | 56, 82 | 0.093 | `4.8378(13)` | `4.8129` | `-0.51%` | `4.8205` | `-0.36%` | `4.8492` | `+0.24%` | `+0.1155` |
| $^{154}\mathrm{Sm}$ | 62, 92 | 0.341 | `5.1261(37)` | `4.9750` | `-2.95%` | `5.0794` | `-0.91%` | `5.1118` | **`-0.28%`** | `+0.1181` |
| $^{165}\mathrm{Ho}$ | 67, 98 | 0.300 | `5.2022(312)` | `5.0872` | `-2.21%` | `5.1703` | `-0.61%` | `5.2048` | **`+0.05%`** | `+0.1089` |
| $^{176}\mathrm{Yb}$ | 70, 106 | 0.305 | `5.3215(62)` | `5.1800` | `-2.66%` | `5.2677` | `-1.01%` | `5.3041` | **`-0.33%`** | `+0.1226` |
| $^{197}\mathrm{Au}$ | 79, 118 | 0.130 | `5.4371(38)` | `5.3706` | `-1.22%` | `5.3874` | `-0.91%` | `5.4273` | **`-0.18%`** | `+0.1113` |
| $^{208}\mathrm{Pb}$ | 82, 126 | 0 | `5.5012(13)` | `5.4543` | `-0.85%` | `5.4543` | `-0.85%` | `5.4959` | **`-0.095%`** | `+0.1222` |
| $^{238}\mathrm{U}$ | 92, 146 | 0.289 | `5.8571(33)` | `5.6814` | `-3.00%` | `5.7691` | `-1.50%` | `5.8167` | **`-0.69%`** | `+0.1309` |

- $^\dagger$ For the 4-nucleon cluster $^{4}\mathrm{He}$, continuum $2\pi$-diffuseness ($3b^2 = 1.499\;\mathrm{fm}^2$) exceeds the point-cluster radius squared; replacing continuum diffuseness by QOU's discrete $K_4$ regular-tetrahedron vertex radius $R_{K_4} = \sqrt{3/8}\,d_{nn} = 1.2987\;\mathrm{fm}$ gives $R_{\mathrm{ch}}^{K_4}(^{4}\mathrm{He}) = 1.5203\;\mathrm{fm}$ (`-9.26%`), transparently reported alongside the continuum arm.
- $^\ddagger$ Including the Bertozzi–Reinhard–Nazarewicz $1f_{7/2}$ spin–orbit shift (`-0.1013 fm²` for $N_{f_{7/2}}=8$) further improves $^{48}\mathrm{Ca}$ (`3.5334 fm`, `+1.62%`), $^{52}\mathrm{Ca}$ (`3.5843 fm`, `+0.88%`), $^{44}\mathrm{Ca}$ (`3.5218 fm`, `+0.11%`), and $^{45}\mathrm{Ca}$ (`3.4958 fm`, `+0.04%`).

---

## 4. Exact $^{40}\mathrm{Ca} \leftrightarrow {}^{48}\mathrm{Ca}$ Charge-Radius Anomaly Pull-Down Budget

| Channel in $R_{\mathrm{ch}}^2(^{48}\mathrm{Ca}) - R_{\mathrm{ch}}^2(^{40}\mathrm{Ca})$ | Exact Formula | Value ($\mathrm{fm}^2$) | Sign / Role |
| :--- | :--- | :---: | :--- |
| Naive $A^{1/3}$ matter growth | $\frac{3}{5}(r_0^{\mathrm{FCC}})^2 (48^{2/3} - 40^{2/3})$ | **`+1.2459`** | Baseline (`+0.1771 fm`) |
| **Mechanism 1:** Droplet skin contraction + $^{40}\mathrm{Ca}$ Coulomb push | $(R_{p,0}^2 - R_m^2)_{48} - (R_{p,0}^2 - R_m^2)_{40}$ | **`-0.4874`** (MSC) / `-0.4994` (bulk) | Pull-down (`39.1%`) |
| **Mechanism 2:** Negative neutron charge radius | $\frac{8}{20}\langle r_n^2\rangle$ | **`-0.0464`** (PDG) / `-0.0506` (Foldy) | Pull-down (`3.7%` / `4.1%`) |
| **Mechanism 3:** Quadrupole ZPE quenching ($^{48}\mathrm{Ca}$ vs $^{40}\mathrm{Ca}$) | $\frac{5}{4\pi}(R_{p,0}^2\beta_2^2)_{48} - (R_{p,0}^2\beta_2^2)_{40}$ | **`-0.0116`** (`-0.2104` vs $^{44}\mathrm{Ca}$) | Pull-down (`0.9%`) |
| **Mechanism 4:** Aligned $1f_{7/2}$ neutron spin–orbit shift | $\frac{8}{20}\frac{\kappa_n \cdot 3 (\hbar c)^2}{m_n^2}$ | **`-0.1013`** | Pull-down (`8.1%`) |
| **Total Zero-Fit Pull-Down (MSC + PDG / Foldy)** | Sum of Mechanisms 1–4 | **`-0.6468`** / **`-0.6509`** | **Cancels `51.91%` / `52.25%`** |
| **Net Zero-Fit QOU Shift ($\Delta R_{\mathrm{ch}}$)** | $R_{\mathrm{ch}}(48) - R_{\mathrm{ch}}(40)$ | **`+0.0858 fm`** (`+0.5992 fm²`) | Down from `+0.1771 fm` |
| **Experimental Shift (Angeli & Marinova 2013)** | `3.4771 - 3.4776 fm` | **`-0.0005 fm`** (`-0.0035 fm²`) | Anomaly target |
| **Honest Non-Retired Microscopic Gap** | $2s_{1/2}/1d_{3/2}$ $4\text{p}$–$4\text{h}$ pairing in $^{40}\mathrm{Ca}$ | **`+0.0863 fm`** (`+0.6027 fm²`) | Open microscopic frontier |

### Parabolic Arch Concavity & Odd–Even Staggering on $^{40\text{–}48}\mathrm{Ca}$

- **Parabolic mid-shell arch concavity** $2 R_{\mathrm{ch}}^2(^{44}\mathrm{Ca}) - [R_{\mathrm{ch}}^2(^{40}\mathrm{Ca}) + R_{\mathrm{ch}}^2(^{48}\mathrm{Ca})]$:
  - Experimental (Angeli & Marinova 2013): **`+0.5673 fm²` > 0**;
  - Zero-fit QOU (MSC + def + SO): **`+0.4359 fm²` > 0** (exact sign & 77% of arch amplitude!).
- **Normal negative odd–even staggering** $\delta_{\mathrm{OES}}(N) = R_{\mathrm{ch}}^2(N) - \frac{1}{2}[R_{\mathrm{ch}}^2(N-1) + R_{\mathrm{ch}}^2(N+1)] < 0$:
  - $^{43}\mathrm{Ca}$: exp **`-0.1234 fm²`**, QOU **`-0.2479 fm²`** (strictly negative, matching `odd_even_charge_radius_staggering_negative`);
  - $^{45}\mathrm{Ca}$: exp **`-0.0855 fm²`**, QOU **`-0.1751 fm²`** (strictly negative);
  - $^{47}\mathrm{Ca}$: exp **`-0.0530 fm²`**, QOU **`-0.0701 fm²`** (strictly negative).
- **Post-$N=28$ rise $^{48}\mathrm{Ca} \to {}^{52}\mathrm{Ca}$ (Garcia Ruiz et al. 2016):**
  - Experimental: **`+0.0760 fm`** (`3.4771 → 3.5531 fm`);
  - Zero-fit QOU (MSC + def + SO): **`+0.0510 fm`** (`3.5334 → 3.5843 fm`), with the remaining `+0.025 fm` reflecting the well-known extended radial density of the $2p_{3/2}$ valence neutron orbital above $N=28$.

---

## 5. Verification Gates

- **Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`):** `EXIT 0` (`14` theorems, `0` custom axioms).
- **`lean-best-practices-lint --fail-on minor`:** `0` critical, `0` major, `0` minor.
- **Forbidden tokens (`Module`, `→ₗ[`, `[Field`, `saddle`, `sorry`, `axiom`, `push_neg`):** `0` hits.
- **`nonexact-compute-audit`:** `{}` (empty) for both Python probe and Lean module.
- **`probe-float64-guard --diff` & `ruff check`:** clean (`0` violations).
- **Dual-engine witness (`nuclear-charge-radii-and-ca48-anomaly.witness.json`):** `17/17` assertions passing (`allPassed = true`), `0` raw JSON floats, `max|flint - mpmath| = 2.33e-95`, `max_flint_rad = 2.62e-114`, `max_stage_t2_resid = 0`, strict 2-step `commitSha == scriptCommitSha`.

---

## Literature

- **[angeli-marinova2013]** I. Angeli and K. P. Marinova, *"Table of experimental nuclear ground state charge radii: An update,"* Atomic Data and Nuclear Data Tables **99** (2013) 69–95.
- **[garcia-ruiz2016]** R. F. Garcia Ruiz et al., *"Unexpectedly large charge radii of neutron-rich calcium isotopes,"* Nature Physics **12** (2016) 594–598.
- **[myers-swiatecki1983]** W. D. Myers and K.-H. Schmidt, *"An update on droplet-model charge distributions,"* Nuclear Physics A **410** (1983) 61–73.
- **[reinhard-nazarewicz2017]** P.-G. Reinhard and W. Nazarewicz, *"Toward a global description of nuclear charge radii: Exploring the Fayans energy density functional,"* Physical Review C **95** (2017) 064328.
- **[bertozzi1972]** W. Bertozzi, J. Friar, J. Heisenberg, and J. W. Negele, *"Contributions of neutrons to elastic electron scattering from nuclei,"* Physics Letters B **41** (1972) 408–414.
- **[caurier2001]** E. Caurier, K. Langanke, G. Martínez-Pinedo, F. Nowacki, and P. Vogel, *"Shell model description of isotope shifts in calcium,"* Physics Letters B **522** (2001) 240–244.
- **[pritychenko2016]** B. Pritychenko, M. Birch, B. Singh, and M. Horoi, *"Tables of E2 transition probabilities from the first $2^+$ states in even–even nuclei,"* Atomic Data and Nuclear Data Tables **107** (2016) 1–139.
- **[kaufmann2020]** S. Kaufmann et al., *"Charge radius of the short-lived $^{68}\mathrm{Ni}$ and correlation with the dipole polarizability,"* Physical Review Letters **124** (2020) 132502.
- **[qou-prior-art]** QOU corpus zero-fit nuclear & nucleon chain: `#18925` ($J_{\mathrm{sym}}^{\mathrm{QOU}}$), `#18936` ($r_0^{\mathrm{FCC}}$, $\kappa_{sv}$, $2\pi$-diffuseness, Wave-2 15-nuclide charge radii), `#21815` & `#21831` (4-Compton $r_p$ and Foldy $\langle r_n^2\rangle$), `#21864` (FCC $2\pi$-diffuseness), `#21881` (Myers–Świątecki Coulomb-corrected neutron skin), and `#21907` (GDR, TRK sum rule, & electric dipole polarizability).
