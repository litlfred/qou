# Nuclear Wave-9 Audit: Isobaric Analog States (IAS), Isobaric Multiplet Mass Equation (IMME), and Zero-Fit QOU Resolution of the Nolen–Schiffer Anomaly

- **Date:** 2026-12-25
- **Lean Module:** `QOU.Nuclear.IsobaricAnalogIMMEBridge` (`folio/quantum-observable-universe/lean/QOU/Nuclear/IsobaricAnalogIMMEBridge.lean`, registered in `QOU.lean`)
- **Probe & Witness:**
  - `computations/nuclear/isobaric_analog_imme_nolen_schiffer_probe.py`
  - `computations/nuclear/isobaric-analog-imme-nolen-schiffer.witness.json`
- **Protocol:** Strict zero-free-parameter three-calibration discipline (`Cal_e = m_e`, `Cal_q = m_p / m_e -> q_0`, `Cal_pi = m_{pi^+-}`), `fitted_parameters = 0`, `selected = "none"`, `105`-dps `flint.arb` working / `85`-dps serialized output, independently cross-checked at `95`-dps in `mpmath` (`max_arb_rad = 1.715e-100`, `mpmath` vs `flint.arb` agreement `< 3e-85`).

---

## 1. Zero-Fit QOU Upstream Scales & Class-III $\rho^0\text{--}\omega$ Mixing Bridge

Every scale entering this study is read verbatim from previously certified 85-dps QOU witnesses (zero external hadron masses, radii, or magnetic moments fitted):

| QOU Derived Quantity | Upstream Witness | Zero-Fit QOU Value | Comparison Boundary |
|---|---|---|---|
| $\alpha_{\mathrm{em}}^{-1}$ (Form C) | `electroweak-f6-f7-running-bridge` | `137.035999174` | CODATA-22 (`-0.157σ`) |
| $r_{0,\mathrm{FCC}}$, $a_{\mathrm{diff}} = r_\pi / 2$ | `superheavy-magic-and-charge-radii` | `1.172060 fm`, `0.706908 fm` | `0.628%` radii med |
| $r_E^p$ (mid), $\langle r_E^2 \rangle_n$ (mid) | `nucleon-cloudy-bag-radii` | `0.841433 fm`, `-0.122577 fm²` | Encloses CODATA/PDG |
| $\mu_p$, $\mu_n$ (Borromean GT) | `nucleon-two-body-pion-cloud-moments` | `+2.811494 μ_N`, `-1.927988 μ_N` | `+0.113%` on $\mu_p/\mu_n$ |
| $\Delta m_{np}$, $\Delta m_{np}^{\mathrm{strong}}$ | `np-two-sector-pathway-a` | `1.293368 MeV`, `2.720655 MeV` | `+35.37 eV`, `+0.68σ` BMW |
| $m_\rho^{\mathrm{KSRF}}(\hbar_{q_0})$ | `kaon-decays-vector-meson-ksrf` | `826.0706 MeV` | Zero external mass |
| $M^*/M_N$, $C_v^2$, $C_{\rho,\mathrm{eff}}^2$ | `boguta-bodmer-unified-rmf` | `0.534101`, `351.261`, `60.860` | `7/7` magic + TOV/GW170817 |
| **$\theta_{\rho\omega}^{\mathrm{QOU}} = -2 m_\rho^{\mathrm{KSRF}}\Delta m_{np}^{\mathrm{strong}}$** | **Derived (Wave-9)** | **`-4494.91 MeV²`** | **`-4520 ± 600 MeV²` (`+0.042σ`, `+0.56%`)** |
| **$G_{\mathrm{CSB}}^{\rho\omega,\mathrm{QOU}}$** | **Derived (Wave-9)** | **`4.1972 MeV·fm³`** | Zero fitted parameters |

Combining the Coon–Barrett (1987) QCD relation $\theta_{\rho\omega} = -2 m_\rho \Delta m_{np}^{\mathrm{strong}}$ with QOU's KSRF $m_\rho^{\mathrm{KSRF}} = 826.07\;\mathrm{MeV}$ and Pathway-A1 Type-B strong $n\text{--}p$ splitting $\Delta m_{np}^{\mathrm{strong}} = 2.7207\;\mathrm{MeV}$ yields $\theta_{\rho\omega}^{\mathrm{QOU}} = -4494.91\;\mathrm{MeV}^2$, matching the $e^+e^- \to \pi^+\pi^-$ measurement (`-4520 ± 600 MeV²`) to **`+0.555%` (`+0.042σ`)** with zero free parameters. Paired with Boguta–Bodmer RMF vector couplings $(C_v^2, C_{\rho,\mathrm{eff}}^2)$, the zero-range Class-III CSB contact strength is:
$$G_{\mathrm{CSB}}^{\rho\omega,\mathrm{QOU}} = \frac{1}{2}\,\frac{|\theta_{\rho\omega}^{\mathrm{QOU}}|}{(m_\rho^{\mathrm{KSRF}})^2}\,\frac{\sqrt{C_v^2 C_{\rho,\mathrm{eff}}^2}}{M_N^2}\,(\hbar c)^3 = 4.1972\;\mathrm{MeV\cdot fm}^3.$$

---

## 2. Exact 3D Harmonic-Oscillator Closed-Shell Integrals & Closed-Form Helm Density Overlap

For the five closed-shell $\pm 1$ mirror benchmarks ($^3\mathrm{H}\text{--}^3\mathrm{He}$, $^{15}\mathrm{N}\text{--}^{15}\mathrm{O}$, $^{17}\mathrm{O}\text{--}^{17}\mathrm{F}$, $^{39}\mathrm{K}\text{--}^{39}\mathrm{Ca}$, $^{41}\mathrm{Ca}\text{--}^{41}\mathrm{Sc}$), the oscillator length $b$ is fixed without free parameters from the QOU continuum $2\pi$-surface core point-proton RMS radius $\langle r^2 \rangle_{p,\mathrm{CM}}$. The exact 3D harmonic-oscillator direct Coulomb, Fock exchange, and Pauli-filtered opposite-spin contact overlap integrals are exact rationals:

| Mirror Pair | Valence Orbital | $c_{\mathrm{dir}}$ ($\frac{e^2}{b\sqrt{2\pi}}$) | $c_{\mathrm{exch}}$ ($\frac{e^2}{b\sqrt{2\pi}}$) | $c_{\mathrm{tot}}$ | $I_{\mathrm{opp}}^{\mathrm{Pauli}}$ ($\frac{1}{(2\pi)^{3/2} b^3}$) |
|---|---|---|---|---|---|
| $^3\mathrm{H}\text{--}^3\mathrm{He}$ | $1s_{1/2}$ ($1s^2$) | `2` | `0` | `2` | `1` |
| $^{15}\mathrm{N}\text{--}^{15}\mathrm{O}$ | $1p_{1/2}^{-1}$ ($^{16}\mathrm{O}$) | `65/6` | `-2/3` | `61/6` | `7/4` |
| $^{17}\mathrm{O}\text{--}^{17}\mathrm{F}$ | $1d_{5/2}^{+1}$ ($^{16}\mathrm{O}$) | `329/30` | `-37/60` | `207/20` | `9/8` |
| $^{39}\mathrm{K}\text{--}^{39}\mathrm{Ca}$ | $1d_{3/2}^{-1}$ ($^{40}\mathrm{Ca}$) | `1487/60` | `-17/16` | `5693/240` | `83/32` |
| $^{41}\mathrm{Ca}\text{--}^{41}\mathrm{Sc}$ | $1f_{7/2}^{+1}$ ($^{40}\mathrm{Ca}$) | `2671/112` | `-967/1120` | `25743/1120` | `119/64` |

Notably, `5693/240 = 23.7208 > 22.9848 = 25743/1120` (`14 * 5693 = 79702 > 77229 = 3 * 25743`, proved in `ho_3d_a39_exceeds_a41_inversion`), establishing that $^{39}\mathrm{K}\text{--}^{39}\mathrm{Ca}$ exceeds $^{41}\mathrm{Ca}\text{--}^{41}\mathrm{Sc}$ purely from closed-shell 3D-HO geometry even before the opposite-sign electromagnetic spin-orbit stagger (`+96.1 keV` vs `-101.1 keV`).

For the three heavy IAS ($^{48}\mathrm{Ca}\text{--}^{48}\mathrm{Sc}$, $^{90}\mathrm{Zr}\text{--}^{90}\mathrm{Nb}$, $^{208}\mathrm{Pb}\text{--}^{208}\mathrm{Bi}$), the 37-mirror atlas, and the 5 IMME multiplets, the QOU $2\pi$-diffuseness profile $\langle r^2 \rangle = \frac{3}{5} R_0^2 + 3 a_{\mathrm{diff}}^2$ is an exact Helm profile whose two-body overlap density admits the closed-form 105-dps expression ($t = R_0 / a_{\mathrm{diff}}$):
$$\frac{\langle \rho_B \rangle_{\mathrm{Helm}}}{\rho_0} = \operatorname{erf}(t) - \frac{3 - e^{-t^2}}{\sqrt{\pi}\,t} + \frac{2(1 - e^{-t^2})}{\sqrt{\pi}\,t^3}.$$

---

## 3. Results: 8 Flagship IAS/Mirror CDE Benchmarks & Nolen–Schiffer Anomaly Collapse

All energies in keV; `selected = "none"` across the three zero-fit arms (`Pure EM`, `EM + CSB bulk`, `EM + CSB surf/2`):

| Benchmark | $\Delta E_C^{\mathrm{exp}}$ | Direct | Skin | Exch | EM-SO | FPS | VP | Pure EM (Err%) | NSA ($\mathrm{Exp}-\mathrm{EM}$) | QOU CSB | Total Bulk (Err%) | Total Surf/2 (Err%) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $^{3}\mathrm{H}\text{--}^{3}\mathrm{He}$ | `763.75` | `671.2` | `0.0` | `0.0` | `0.0` | `-58.8` | `+3.9` | `616.4` (`-19.29%`) | `+147.4` | `+212.6` | `829.0` (`+8.54%`) | `829.0` (`+8.54%`) |
| $^{15}\mathrm{N}\text{--}^{15}\mathrm{O}$ | `3536.53` | `3521.9` | `0.0` | `-216.7` | `+50.2` | `-93.4` | `+18.2` | `3280.1` (`-7.25%`) | `+256.4` | `+338.1` | `3618.2` (`+2.31%`) | `3618.2` (`+2.31%`) |
| $^{17}\mathrm{O}\text{--}^{17}\mathrm{F}$ | `3542.81` | `3565.3` | `0.0` | `-200.5` | `-57.4` | `-60.1` | `+18.4` | `3265.7` (`-7.82%`) | `+277.1` | `+217.3` | `3483.1` (`-1.69%`) | `3483.1` (`-1.69%`) |
| $^{39}\mathrm{K}\text{--}^{39}\mathrm{Ca}$ | `7306.84` | `7342.1` | `0.0` | `-314.8` | `+96.1` | `-104.8` | `+35.1` | `7053.6` (`-3.47%`) | `+253.2` | `+379.2` | `7432.8` (`+1.72%`) | `7432.8` (`+1.72%`) |
| $^{41}\mathrm{Ca}\text{--}^{41}\mathrm{Sc}$ | `7277.89` | `7065.0` | `0.0` | `-255.8` | `-101.1` | `-75.1` | `+33.8` | `6666.8` (`-8.40%`) | `+611.1` | `+271.8` | `6938.6` (`-4.66%`) | `6938.6` (`-4.66%`) |
| $^{48}\mathrm{Ca}\text{--}^{48}\mathrm{Sc}$ | `7173.13` | `7764.6` | `-493.5` | `-536.5` | `-91.7` | `-103.8` | `+36.7` | `6575.8` (`-8.33%`) | `+597.3` | `+450.7` | `7026.5` (`-2.04%`) | `6801.2` (`-5.19%`) |
| $^{90}\mathrm{Zr}\text{--}^{90}\mathrm{Nb}$ | `11901.36` | `12750.7` | `-689.6` | `-555.0` | `-135.4` | `-118.5` | `+56.4` | `11308.6` (`-4.98%`) | `+592.7` | `+482.3` | `11790.9` (`-0.93%`) | `11549.8` (`-2.95%`) |
| $^{208}\mathrm{Pb}\text{--}^{208}\mathrm{Bi}$ | `18825.71` | `20315.2` | `-1032.7` | `-547.9` | `-17.8` | `-112.4` | `+81.9` | `18686.3` (`-0.74%`) | `+139.4` | `+515.8` | `19202.2` (`+2.00%`) | `18944.2` (`+0.63%`) |

- **Pure EM Nolen–Schiffer Anomaly:** `8/8` positive (`NSA > 0`), median error **`7.535%`**.
- **Zero-Fit QOU Class-III $\rho^0\text{--}\omega$ CSB Collapse:** **`3.727×` error reduction** to **`2.022%`** median (`2.632%` surface-half arm).
- **Extended 37-Doublet AME2020 $T = 1/2$ Mirror Atlas ($A = 3\dots 75$):** `31/37` positive NSA under Pure EM (`2.594%` median) $\to$ **`2.063%`** median under zero-fit QOU surface-half CSB.

---

## 4. Results: Isobaric Multiplet Mass Equation (IMME) on $A = 8, 9, 20, 32, 36$

All coefficients in keV; exact finite-difference recovery verified to `< 1e-80` against the Lean `[CommRing R]` quartet and quintet identities:

| Multiplet | $a$ (FD) | $b_{\mathrm{quad}}$ | $c_{\mathrm{quad}}$ | $d$ (cubic) | $e$ (quartic) | $|d/b|$ | $b_{\mathrm{EM}}$ (Err%) | $b_{\mathrm{CSB,bulk}}$ (Err%) | $b_{\mathrm{CSB,surf/2}}$ (Err%) | $c_{\mathrm{QOU}}$ (Err%) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $A=8, T=2$ (halo) | `32435.77` | `-868.19` | `226.28` | `+7.58` | `+2.30` | `0.873%` | `-717.78` (`+17.32%`) | `-1001.22` (`-15.32%`) | `-859.50` (`+1.00%`) | `264.28` (`+16.79%`) |
| $A=9, T=3/2$ | `26340.21` | `-1332.35` | `263.43` | `+6.07` | `0.00` | `0.456%` | `-945.31` (`+29.05%`) | `-1242.22` (`+6.77%`) | `-1093.77` (`+17.91%`) | `259.93` (`-1.33%`) |
| $A=20, T=2$ | `9690.97` | `-3423.70` | `234.91` | `+5.53` | `-3.68` | `0.162%` | `-3120.52` (`+8.86%`) | `-3496.70` (`-2.13%`) | `-3308.61` (`+3.36%`) | `224.60` (`-4.39%`) |
| $A=32, T=2$ | `-13967.58` | `-5469.87` | `207.14` | `+0.89` | `-0.01` | `0.016%` | `-5097.80` (`+6.80%`) | `-5511.48` (`-0.76%`) | `-5304.64` (`+3.02%`) | `201.66` (`-2.65%`) |
| $A=36, T=2$ | `-19379.44` | `-6051.36` | `206.10` | `-3.14` | `+1.53` | `0.052%` | `-5701.25` (`+5.79%`) | `-6123.38` (`-1.19%`) | `-5912.32` (`+2.30%`) | `195.90` (`-4.95%`) |

- **Quadratic IMME Closure:** `max |d/b| = 0.873%` across all 5 multiplets (`0.016%` on $A = 32$).
- **Bound-4 IMME $b$ Error Collapse:** **`4.712×`** from **`7.829%`** (Pure EM) $\to$ **`1.661%`** (zero-fit QOU Class-III $\rho^0\text{--}\omega$ CSB bulk).
- **Bound-4 IMME $c$ Accuracy & CSB Invariance:** **`3.517%`** median error (`-1.33%` to `-4.95%`), strictly invariant under Class-III CSB by `QOU.Nuclear.IsobaricAnalogIMMEBridge.class_iii_csb_shifts_b_preserves_c_d_e`.
- **Thomas–Ehrman / Halo Diagnostic ($A = 8$):** Unbound $^8\mathrm{C}$ and 4-neutron halo $^8\mathrm{He}$ expand the physical charge radius relative to the spherical compact $A^{1/3}$ scale, producing the clean `+16.79%` diagnostic excess in compact $c_{\mathrm{QOU}}$ while surface-half CSB hits $b$ to `+1.00%`.

---

## 5. Literature & References

1. E. P. Wigner, "Isotopic Spin — A Quantum Number for Nuclei", *Proc. Robert A. Welch Found. Conf. on Chemical Research*, Vol. 1 (1957), 67–91.
2. S. Weinberg and S. B. Treiman, "Electromagnetic Corrections to Isotopic Spin Conservation", *Phys. Rev.* **116** (1959), 465–468.
3. J. A. Nolen Jr. and J. P. Schiffer, "Coulomb Energies", *Annu. Rev. Nucl. Sci.* **19** (1969), 471–526.
4. S. Shlomo, "Nuclear Coulomb energies", *Rep. Prog. Phys.* **41** (1978), 957–1023.
5. N. Auerbach, "Coulomb effects in nuclear structure", *Phys. Rep.* **98** (1983), 273–341.
6. S. A. Coon and R. C. Barrett, "$\rho\text{--}\omega$ mixing in nuclear charge asymmetry", *Phys. Rev. C* **36** (1987), 2189–2194.
7. P. G. Blunden and M. J. Iqbal, "Contribution of charge symmetry breaking forces to energy differences in mirror nuclei", *Phys. Lett. B* **198** (1987), 14–18.
8. E. M. Henley and G. Krein, "Nolen–Schiffer Anomaly and the Quenching of the $u\text{--}d$ Quark Mass Difference", *Phys. Rev. Lett.* **62** (1989), 2586–2588.
9. G. A. Miller, B. M. K. Nefkens, and I. Šlaus, "Charge symmetry, quarks and mesons", *Phys. Rep.* **194** (1990), 1–116.
10. K. Saito and A. W. Thomas, "The Nolen–Schiffer anomaly and isospin symmetry breaking in nuclear matter", *Phys. Lett. B* **335** (1994), 17–23.
11. M. S. Antony, A. Pape, and J. Britz, "Coulomb Displacement Energies Between Analog Levels for $3 \le A \le 239$", *At. Data Nucl. Data Tables* **66** (1997), 1–63.
12. Y. H. Lam, B. Blank, N. A. Smirnova, J. B. Bueb, and M. S. Antony, "The isobaric multiplet mass equation for $A \le 71$ revisited", *At. Data Nucl. Data Tables* **99** (2013), 680–703.
13. M. MacCormick and G. Audi, "Evaluated experimental isobaric analogue states with $T = 1/2, 1, 3/2,$ and $2$", *Nucl. Phys. A* **925** (2014), 61–95.
14. M. Wang, W. J. Huang, F. G. Kondev, G. Audi, and S. Naimi, "The AME 2020 atomic mass evaluation (II)", *Chin. Phys. C* **45** (2021), 030003.
