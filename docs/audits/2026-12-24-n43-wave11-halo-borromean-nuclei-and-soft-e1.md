# Audit Report — N43 Wave-11: Zero-Fit Borromean & Halo Drip-Line Nuclei ($^{11}\mathrm{Be}, ^{19}\mathrm{C}, ^{6}\mathrm{He}, ^{11}\mathrm{Li}, ^{14}\mathrm{Be}$), Exact $s$-Wave Quantum-Tunneling Scaling & Soft-$E1$ Cluster Sum Rule

- **Date:** 2026-12-24
- **Branch:** `antigravity/n43-wave11-halo-borromean-nuclei-and-soft-e1`
- **Lean 4.24.0 Module:** [`QOU.Nuclear.HaloBorromeanNucleiAndSoftE1Bridge`](file:///home/antigravity/wt/w10/folio/quantum-observable-universe/lean/QOU/Nuclear/HaloBorromeanNucleiAndSoftE1Bridge.lean) (**19** pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing R]` theorems, `0 sorry`, `0` custom axioms, `0/0/0` lint, `0` forbidden tokens)
- **Certified Probe:** [`halo_borromean_nuclei_and_soft_e1_probe.py`](file:///home/antigravity/wt/w10/computations/nuclear/halo_borromean_nuclei_and_soft_e1_probe.py) (`105-dps` `flint.arb` + `95-dps` `mpmath` cross-check `2.80e-84`, `85-dps` output, `0` float64 literals, `q0Anchor = "proton"`)
- **Certified Witness:** [`halo-borromean-nuclei-and-soft-e1.witness.json`](file:///home/antigravity/wt/w10/computations/nuclear/halo-borromean-nuclei-and-soft-e1.witness.json) (`fitted_parameters = 0`, `selected = "none"`, `10/10` assertions PASS)

---

## 1. Zero-Fit Protocol & Upstream QOU Inputs

All nuclear scale parameters are consumed directly from previously certified QOU witnesses (`#18975`, `#18985`) with **zero fitted parameters** (`fitted_parameters = 0`, `selected = "none"`):
- QOU FCC saturation radius $r_0^{\text{FCC}} = 1.17206\,\text{fm}$ and surface diffuseness $a_{\text{ws}} = r_0^{\text{FCC}}/2 = 0.58603\,\text{fm}$ (`#18975`).
- QOU nucleon mass $M_N = 938.9101\,\text{MeV}$ (`#18975`) and exact SI $\hbar c = 197.3269804\,\text{MeV}\cdot\text{fm}$.
- Wave-6 (`#18985`) zero-fit heavy-nucleus dipole polarizability benchmark: $\alpha_D^{\text{QOU}}(^{208}\text{Pb}) = 19.3569\,\text{fm}^3 \implies \alpha_D/A = 0.09306\,\text{fm}^3/\text{nucleon}$.

---

## 2. Pillar 1 — 1n-Halo ($^{11}\mathrm{Be}, ^{19}\mathrm{C}$) & 2n-Borromean Halo ($^{6}\mathrm{He}, ^{11}\mathrm{Li}, ^{14}\mathrm{Be}$) Radii & Charge-Radius Recoil

Three transparent quantum-tunneling arms (`selected = "none"`):
1. **Zero-Range $s$-Wave Tail (105 dps):** $\langle r^2 \rangle_{\text{ZR}} = \frac{1}{2\kappa^2} = \frac{(\hbar c)^2}{4 \mu S}$.
2. **Exact Analytical 3D Finite Spherical Square Well (FSW, 105 dps):** $R_{\text{well}} = r_0^{\text{FCC}} A_c^{1/3}$ matching $k\cot(k R) = -\kappa$ with closed-form interior + exterior integration (`0` grid error).
3. **Diffuse QOU Woods–Saxon (WS):** $R_{\text{well}} = r_0^{\text{FCC}} A_c^{1/3}$, $a = r_0^{\text{FCC}}/2 = 0.58603\,\text{fm}$ + exact analytical exponential tail.

For 2n-Borromean halos ($S_n(A-1) < 0 < S_{2n}(A)$ — directly echoing QOU's Borromean proton-core topology!), exact 3-body Jacobi composition $A R_m^2 = A_c R_c^2 + \frac{2 A_c}{A}\langle R_{c,2n}^2\rangle + \frac{1}{2}\langle r_{nn}^2\rangle$ is reported in both point-dineutron ($r_{nn} = 0$) and Borromean equilateral ($\cos\theta_{nn} = 1/2 \implies r_{nn}^2 = \frac{4}{3} R_{c,2n}^2$) geometries:

| Halo Nucleus | Type / Borromean | $S$ [MeV] | $R_m$ (FSW / WS) [fm] | Exp $R_m$ [fm] | Pull (FSW / WS) | Core Recoil $R_{\text{ch}}$ [fm] | Exp $R_{\text{ch}}$ [fm] |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **$^{11}\mathrm{Be}$** | 1n-halo ($2s_{1/2}$) | `0.5016` | `2.760` / **`2.959`** | `2.90 ± 0.05` | `-2.79σ` / **`+1.18σ`** | **`2.439`** (WS) | `2.463 ± 0.016` |
| **$^{19}\mathrm{C}$** | 1n-halo ($2s_{1/2}$) | `0.580` | `3.024` / **`3.127`** | `3.13 ± 0.07` | `-1.52σ` / **`-0.04σ`** | `2.842` (WS) | — |
| **$^{6}\mathrm{He}$** | 2n-Borromean ($^5\text{He}: -0.735$) | `0.975` | **`2.379`** / **`2.580`** | `2.48 ± 0.03` | Bracketed `±0.10 fm`! | **`2.055`** (FSW) | `2.068 ± 0.011` (`-1.2σ`) |
| **$^{11}\mathrm{Li}$** | 2n-Borromean ($^{10}\text{Li}: -0.025$) | `0.3693` | **`3.166`** / `3.559` | `3.27 ± 0.24` | **`-0.43σ`** / `+1.21σ` | **`2.409`** (FSW) | `2.467 ± 0.037` (`-1.57σ`) |
| **$^{14}\mathrm{Be}$** | 2n-Borromean ($^{13}\text{Be}: -0.510$) | `1.270` | `2.785` / **`3.006`** | `3.16 ± 0.18` | `-2.08σ` / **`-0.85σ`** | `2.636` (FSW) | — |

---

## 3. Pillar 2 — Soft-$E1$ Cluster Sum Rules, Peak Energy $E_{\text{peak}} = \frac{8}{5} S$ & Polarizability Explosion Over $^{208}\mathrm{Pb}$

Exact non-energy-weighted cluster $E1$ sum rule $B(E1;\,\text{soft}) = \frac{3}{4\pi} e^2 \left(\frac{Z_c A_h}{A}\right)^2 \langle R_{ch}^2\rangle$, cluster-to-TRK ratio $S_1^{\text{cluster}}/S_1^{\text{TRK}} = \frac{Z_c A_h}{N A_c}$, exact soft-$E1$ peak $E_{\text{peak}} = \frac{8}{5} S$, and halo dipole polarizability $\alpha_D^{\text{halo}} = \frac{\pi}{3} \frac{\alpha_{\text{em}} \hbar c}{S} [B(E1)/e^2]$:

| Halo Nucleus | $B(E1;\,\text{soft})$ (ZR / FSW) [$e^2\,\text{fm}^2$] | Exp $B(E1)$ [$e^2\,\text{fm}^2$] | $E_{\text{peak}} = \frac{8}{5} S$ vs Exp [MeV] | Cluster TRK Fraction | $\alpha_D^{\text{halo}}$ (FSW / WS) [fm³] | $(\alpha_D/A) / (\alpha_D/A)_{^{208}\text{Pb}}^{\text{QOU}}$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **$^{11}\mathrm{Be}$** | `0.718` / **`1.074`** | `1.05 ± 0.06` (**`+0.40σ`**) | **`0.803`** vs `0.80` | `5.71%` (`4/70`) | `3.23` / `4.53` | `3.15×` / **`4.43×`** |
| **$^{19}\mathrm{C}$** | `0.449` / **`0.769`** | `0.71 ± 0.07` (**`+0.84σ`**) | **`0.928`** vs `0.90` | `2.56%` (`6/234`) | `2.00` / `2.79` | `1.13×` / `1.58×` |
| **$^{6}\mathrm{He}$** | `0.846` / **`1.349`** | `1.20 ± 0.20` (**`+0.75σ`**) | **`1.560`** vs `1.60` | `25.0%` (`1/4`) | `2.09` / `2.58` | `3.74×` / **`4.62×`** |
| **$^{11}\mathrm{Li}$** | **`1.219`** / **`1.907`** | `1.42 ± 0.18` (bracketed!) | **`0.591`** vs `0.60` | `8.33%` (`1/12`) | `7.79` / **`11.45`** | `7.61×` / **`11.18×`** (`> 10×`!) |
| **$^{14}\mathrm{Be}$** | `0.371` / `0.919` | `0.51 ± 0.08` (bracketed!) | **`2.032`** vs `2.00` | `6.67%` (`1/15`) | `1.09` / `1.79` | `0.84×` / `1.37×` |

---

## 4. Stage-T2 Lean 4.24.0 Formalization (`QOU.Nuclear.HaloBorromeanNucleiAndSoftE1Bridge`)

**19 theorems**, `0 sorry`, `0` custom axioms (`[propext, Classical.choice, Quot.sound]` only), `critical=0, major=0, minor=0`:
- **§1 (3 theorems):** `IsBorromeanThreeBody` stabilization gap, last-neutron separation inversion (`S_{2n} < S_n(A)`), and V-shaped binding trough `B(A_c+1) < B(A_c) < B(A_c+2)`.
- **§2 (5 theorems):** Exact zero-range $s$-wave identity `4 μ S_n ⟨r²⟩ = ħ²` positivity, strict antitonicity `S_1 < S_2 -> ⟨r²⟩_2 < ⟨r²⟩_1`, unbounded divergence above any target `M` as `S_n ↓ 0`, finite-range exterior-tail enhancement, and exact soft-$E1$ peak window `S_n < E_peak < 2 S_n`.
- **§3 (6 theorems):** Core+halo RMS composition identity & equivalence `R_m(A) > R_m(A_c) <-> ⟨r_h²⟩ > R_m²(A_c)`, exact 1n-halo CM recoil weight `A_c + A_c² = A_c A`, exact 2n-Borromean Jacobi weight `4 A_c + 2 A_c² = 2 A_c A`, internal $n\text{--}n$ separation enhancement, and pure neutral-halo charge-radius recoil jump `R_ch(A) > R_ch(A_c)`.
- **§4 (5 theorems):** Quadruple dineutron recoil enhancement `(2 Z_c)² = 4 Z_c²`, exact Cluster-to-TRK ratio `S_cl (N A_c) = S_trk (Z_c A_h)`, strict sub-unity exhaustion `Z_c A_h < N A_c`, exact inverse-square polarizability explosion `S_1 < S_2 -> α_{D,2} < α_{D,1}`, and per-nucleon amplification over heavy nuclei (`^{208}Pb`).

---

## 5. Literature References

1. **I. Tanihata et al.**, *Measurements of interaction cross sections and nuclear radii in the light $p$-shell region*, Phys. Rev. Lett. **55** (1985) 2676–2679; Prog. Part. Nucl. Phys. **35** (1995) 505; **68** (2013) 215.
2. **P. G. Hansen and B. Jonson**, *The neutron halo of extremely neutron-rich nuclei*, Europhys. Lett. **4** (1987) 409–414.
3. **K. Riisager, A. S. Jensen, and P. Møller**, *Two-body halos*, Nucl. Phys. A **548** (1992) 393–413.
4. **M. V. Zhukov et al.**, *Bound state properties of Borromean halo nuclei: $^{6}\mathrm{He}$ and $^{11}\mathrm{Li}$*, Phys. Rep. **231** (1993) 151–199.
5. **T. Aumann et al.**, *Continuum excitations in $^{6}\mathrm{He}$*, Phys. Rev. C **59** (1999) 1252–1262.
6. **T. Nakamura et al.**, *Coulomb dissociation of $^{19}\mathrm{C}$ and its halo structure*, Phys. Rev. Lett. **83** (1999) 1112–1115.
7. **N. Fukuda et al.**, *Coulomb and nuclear breakup of a halo nucleus $^{11}\mathrm{Be}$*, Phys. Rev. C **70** (2004) 054606.
8. **A. S. Jensen, K. Riisager, D. V. Fedorov, and E. Garrido**, *Structure and reactions of quantum halos*, Rev. Mod. Phys. **76** (2004) 215–261.
9. **L.-B. Wang et al.**, *Laser spectroscopic determination of the $^{6}\mathrm{He}$ nuclear charge radius*, Phys. Rev. Lett. **93** (2004) 142501.
10. **T. Nakamura et al.**, *Observation of strong low-lying $E1$ strength in the two-neutron halo nucleus $^{11}\mathrm{Li}$*, Phys. Rev. Lett. **96** (2006) 252502.
11. **R. Sánchez et al.**, *Nuclear charge radii of $^{9,11}\mathrm{Li}$: the influence of halo neutrons*, Phys. Rev. Lett. **96** (2006) 033002.
12. **W. Nörtershäuser et al.**, *Nuclear charge radii of $^{7,9,10}\mathrm{Be}$ and the one-neutron halo nucleus $^{11}\mathrm{Be}$*, Phys. Rev. Lett. **102** (2009) 062503.
