# Narrowing Free Factor `F20`, Few-Nucleon (`²H`, `³H`, `³He`) Pion-Exchange Magnetic Moments, and Octet Coleman–Glashow Two-Body Breaking

Date: 2026-12-24.
Lean 4.24.0 (Stage T2, pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms):
[`QOU/StandardModel/FewNucleonPionMECAndF20.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/FewNucleonPionMECAndF20.lean).
85-dps proton-pinned witness (`fitted_parameters = 0`, `selected = "none"`):
[`few_nucleon_pion_mec_and_f20_probe.py`](../../computations/standard_model/few_nucleon_pion_mec_and_f20_probe.py) →
[`few-nucleon-pion-mec-and-f20.witness.json`](../../computations/standard_model/few-nucleon-pion-mec-and-f20.witness.json).

No scored `ACCURACY.md` row or paper conjecture is altered by this note; every preregistered zero-fit QOU scale and upstream arm is reported side-by-side with `selected = "none"`.

## 1. Executive Summary

Extending PR `#18908` (`NucleonRelativisticDiracQuenching.lean`) and PR `#18924` (`NucleonTwoBodyPionCloudMoments.lean`) into the few-nucleon ($A = 2, 3$) and baryon-octet sectors resolves four interconnected questions from **zero fitted parameters** (`CAL-1/2/3`: $q_0 = q_{\mathrm{at}}(95)$, $M_p$, $m_{\pi^\pm} = 139.57039\;\mathrm{MeV}$, plus upstream zero-fit QOU deuteron $P_D$ from `deuteron-triton-coupled-tensor.witness.json` and $m_K(q_0) = \sqrt{[3]_{q_0}[4]_{q_0}}\,m_\pi$):

1. **Narrowing Open Free Factor `F20` (`δG_MEC` in `intro-named-choices.md`, row 32):**
   Legacy `F20` carried four heuristic proxies spanning `[0.003565, 0.011704]` (a `3.283×` free bracket that sits `11.4×–37.3×` below the exact CODATA requirement $\delta G_{\mathrm{req}} = 0.132863$ from `mirror_fixed_unique`'s $G_{\mathrm{cov}}(q_0) = 1.65007$). Converting our first-principles surface-coupled Cloudy Bag two-body pion-in-flight shift $\delta\mu_\pi^{(2)}$ via the exact unit-free bridge $\mu_0^{\mathrm{rel}}\,\delta G_{\mathrm{MEC}} = 2\,\delta\mu_\pi^{(2)}$ (`constituent_mec_unit_conversion`) collapses the spread across all 8 zero-fit QOU cavity arms $(R_{\mathrm{Bor}}, R_4) \times (M_p/3, M_p/[3]_{q_0}) \times (\hbar_{q_0} M_p, f_\pi^{\mathrm{GT}})$ to:
   - **Full 8-arm bracket:** **`[0.12378, 0.14132]`** (**`1.142×` spread**, **`2.88×` narrower** than legacy `F20`, and **strictly enclosing** CODATA $\delta G_{\mathrm{req}} = 0.132863$, `f20_bracket_strict_enclosure_and_underestimate_gap`);
   - **Borromean $(R_{\mathrm{Bor}}, M_p/3)$ bracket:** **`[0.13807, 0.14132]`** (**`1.024×` spread**, **`3.21×` narrower** than legacy `F20`).

2. **Isoscalar Deuteron ($^2\mathrm{H}$) Protection & Wavefunction-Independent `(Q_A, P_D)` Law:**
   Any purely isovector pion-cloud shift $\delta_\pi$ cancels identically in the isoscalar deuteron sum $(\mu_p + \delta_\pi) + (\mu_n - \delta_\pi) = 2\mu_S$ (`deuteron_isovector_mec_cancels`). Combining the exact Rarita–Schwinger $^3S_1\text{--}^3D_1$ formula with the $1S_{1/2}$ Dirac-cavity sum rule $4\mu_S = 1 + Q_A$ eliminates $\mu_S$ completely (`deuteron_dirac_cavity_qa_pd_law`):
   $$4\,\mu_d(Q_A, P_D) = 2 + (2 - 3 P_D)\,Q_A \qquad \Longleftrightarrow \qquad \mu_d = \frac{1}{2} + \frac{1}{2}\Bigl(1 - \frac{3}{2} P_D\Bigr) Q_A.$$
   Evaluating at QOU's Borromean $Q_A = 0.76701$ across all 6 realistic upstream zero-fit coupled-deuteron $P_D$ arms (`4.03%–5.36%`) yields **$\mu_d = 0.85268\text{–}0.86034\,\mu_N$ (`-0.56%` to `+0.34%` vs CODATA `0.857438 μ_N`)**, with **`0.85496 μ_N` (`-0.289%`)** at `reeb_unimodular_dipole_hbar_q_coester_core` ($P_D = 4.962\%$) and **`0.85831 μ_N` (`+0.102%`)** at `bare_dipole_q9_smooth` ($P_D = 4.379\%$).

3. **Mirror $A = 3$ ($^3\mathrm{H}, {}^3\mathrm{He}$) Moments via Universal `2 : 3` Sachs $D$-State Ratio & Gauge-Invariant Two-Nucleon OPE Sign Reversal:**
   - **Universal `2 : 3` isoscalar $D$-state ratio (`triton_helion_sachs_and_two_to_three_ratio`):** whenever $P_D^{(3)} = P_D({}^2\mathrm{H})$, Sachs's $(S, S', D)$ impulse laws force $\Delta\mu_S^{(3)} / \Delta\mu_d = 2/3 = 0.6667$ (vs CODATA `0.6364`), predicting $\mu_S^{(3)} = 0.42272\,\mu_N$ (`-0.691%` vs CODATA `0.42567`).
   - **Gauge-invariant two-nucleon OPE sign reversal (`two_nucleon_ope_mec_sign_reversal`):** on the totally antisymmetric $(0s)^3$ three-nucleon state, exact SymPy traces give $\langle {}^3\mathrm{H}\uparrow | \sum_{i<j}(\boldsymbol{\tau}_i\times\boldsymbol{\tau}_j)_3(\boldsymbol{\sigma}_i\times\boldsymbol{\sigma}_j)_z | {}^3\mathrm{H}\uparrow \rangle = +4$ (and $-4$ on $^3\mathrm{He}$), opposite to the $-4$ of symmetric three-quark nucleons. Because the exact coordinate-space kernel $(1 + x) - (2 - x) = 2x - 1$ ($x = m_\pi r$) reverses sign at $r = 1/(2 m_\pi) = 0.707\;\mathrm{fm}$, every nuclear inter-nucleon separation ($r > 0.707\;\mathrm{fm}$) produces a **strictly positive** two-nucleon isovector OPE MEC $\delta\mu_V^{(3)} > 0$.
   - At QOU's own FCC bond length $l_{\mathrm{bond}} = \frac{3}{2}\bar\lambda_\pi = 2.1208\;\mathrm{fm}$ ($x = 3/2$) and $f_\pi^{\mathrm{GT}}$: $\delta\mu_{\mathrm{KR}} = +0.2317\,\mu_N$, $\delta\mu_\pi = -0.0463\,\mu_N$, **net $\delta\mu_V^{\mathrm{MEC}} = +0.18537\,\mu_N$** (`-0.4%` vs tritium excess `+0.18612 μ_N`):
     - Pure $S$-wave + 2N OPE: **$\mu({}^3\mathrm{H}) = +2.99686\,\mu_N$ (`+0.601%`)**, **$\mu({}^3\mathrm{He}) = -2.11336\,\mu_N$ (`+0.670%` signed)**, ratio `-1.4181`.
     - With Sachs $D$-state isoscalar shift ($P_D = 4.962\%$): **$\mu({}^3\mathrm{H}) = +2.97783\,\mu_N$ (`-0.038%`)**, **$\mu({}^3\mathrm{He}) = -2.13239\,\mu_N$ (`-0.224%` signed)**, **ratio `-1.39647` (`+0.261%` vs CODATA `-1.40014`)**.
   - Exact closed-form Gaussian $(0s)^3$ wave-function averages (`erfc(s/2)`, zero quadrature) yield $\delta\mu_V^{\mathrm{MEC}} = +0.125\text{–}0.146\,\mu_N$, $\mu({}^3\mathrm{H}) = 2.937\text{–}2.962\,\mu_N$ (`-0.57%` to `-1.42%`).

4. **Octet Baryon Coleman–Glashow One-Body Obstruction & Two-Body Pion-Cloud Breaking:**
   Stage-T2 Lean proves `coleman_glashow_one_body_exact_zero`: ANY one-body constituent quark model (for arbitrary $m_s \neq m_u$ and arbitrary Dirac quenching $Q_{\mathrm{orb}}(m_s) \neq Q_{\mathrm{orb}}(m_u)$) satisfies $(\mu_p - \mu_n) + (\mu_{\Xi^0} - \mu_{\Xi^-}) - (\mu_{\Sigma^+} - \mu_{\Sigma^-}) = 0$ identically, whereas the two-body light-quark charged-pion exchange current acts only on $(p, n)$ ($\boldsymbol{\tau}_u \times \boldsymbol{\tau}_u = \boldsymbol{\tau}_d \times \boldsymbol{\tau}_d = 0$ on $\Sigma^\pm$, single light quark on $\Xi^{0,-}$) and produces an exact positive violation $+2\delta\mu_\pi^{(2)}$ (`coleman_glashow_two_body_pion_breaking`): **`+0.3659 μ_N`** ($Z_2^{(N)}$) / **`+0.5108 μ_N`** (bare 2-body, **`+4.54%`** vs PDG 2024 **`+0.4886 μ_N`**!). With QOU's constituent strange mass $m_s = M_p/3 + (m_K(q_0) - m_\pi)/2 = 489.79\;\mathrm{MeV}$, $\mu_\Lambda = -0.5798\,\mu_N$ (`+5.4%` signed) and $\mu_{\Sigma^+} = +2.549\,\mu_N$ (`+3.7%`).

## 2. Exact 85-dps Zero-Fit Tables (`selected = "none"`, `fitted_parameters = 0`)

### 2.1 Free Factor `F20` Narrowing ($\delta G_{\mathrm{MEC}}$, CODATA target `0.132863` from $G_{\mathrm{cov}}$)

| Arm | $\delta G_{\mathrm{MEC}}$ | vs CODATA `0.132863` | $\mu_p/\mu_n$ | vs CODATA `-1.459898` |
|---|---:|---:|---:|---:|
| Legacy `F20` min (`reeb_cell`) | `0.003565` | `-97.32%` | `-1.4916` | `-2.17%` (from $G_0$) |
| Legacy `F20` max (`skein_pion`) | `0.011704` | `-91.19%` | `-1.4887` | `-1.97%` (from $G_0$) |
| **CBM 2B (`R_Bor, M_p/3, f_pi^{GT}`)** | **`0.138067`** | **`+3.92%`** | **`-1.45825`** | **`+0.113%`** |
| **CBM 2B (`R_Bor, M_p/3, hbar_q M_p`)** | **`0.141324`** | **`+6.37%`** | **`-1.45723`** | **`+0.183%`** |
| CBM 2B (`R_Bor, M_p/[3]_q, f_pi^{GT}`) | `0.136192` | `+2.51%` | `-1.45884` | `+0.072%` |
| CBM 2B (`R_Bor, M_p/[3]_q, hbar_q M_p`) | `0.139044` | `+4.65%` | `-1.45794` | `+0.134%` |
| **CBM 2B (`R_4, M_p/3, hbar_q M_p`)** | **`0.130788`** | **`-1.56%`** | **`-1.46056`** | **`-0.045%`** |
| CBM 2B (`R_4, M_p/3, f_pi^{GT}`) | `0.125484` | `-5.55%` | `-1.46225` | `-0.161%` |
| CBM 2B (`R_4, M_p/[3]_q, hbar_q M_p`) | `0.128652` | `-3.17%` | `-1.46124` | `-0.092%` |
| CBM 2B (`R_4, M_p/[3]_q, f_pi^{GT}`) | `0.123785` | `-6.83%` | `-1.46280` | `-0.199%` |

### 2.2 Deuteron $\mu_d$ Across All 7 Upstream Zero-Fit Coupled-Tensor $P_D$ Arms (`CODATA: 0.857438 μ_N`)

| Upstream QOU Deuteron Arm | $B({}^2\mathrm{H})\;[\mathrm{MeV}]$ | $P_D$ (`%`) | $\mu_d\;[\mu_N]$ | vs CODATA |
|---|---:|---:|---:|---:|
| Pure $S$-wave ($2\mu_S^{\mathrm{rel}} = (1 + Q_A)/2$) | — | `0.00%` | `0.883506` | `+3.040%` |
| `bare_dipole_hbar_q_smooth` | `0.610` | `3.10%` | `0.865669` | `+0.960%` |
| `bare_dipole_hbar_q_coester_core` | `1.272` | `4.03%` | `0.860343` | `+0.339%` |
| `reeb_unimodular_dipole_hbar_q_smooth` | `1.229` | `4.13%` | `0.859738` | `+0.268%` |
| **`bare_dipole_q9_smooth`** | `1.357` | `4.38%` | **`0.858313`** | **`+0.102%`** |
| **`reeb_unimodular_dipole_hbar_q_coester_core`** | **`2.183`** | **`4.96%`** | **`0.854963`** | **`-0.289%`** |
| `bare_dipole_q9_coester_core` | `2.297` | `5.15%` | `0.853872` | `-0.416%` |
| `reeb_unimodular_dipole_q9_smooth` | `2.296` | `5.36%` | `0.852675` | `-0.555%` |

### 2.3 Mirror $A = 3$ ($^3\mathrm{H}, {}^3\mathrm{He}$) Magnetic Moments (`CODATA: +2.978962, -2.127625, ratio -1.400135`)

| Scale ($f_\pi$) | $\delta\mu_{\mathrm{KR}}$ | $\delta\mu_\pi$ | Net $\delta\mu_V^{\mathrm{MEC}}$ | $\mu({}^3\mathrm{H})$ (pure $S$ / Sachs $D$) | $\mu({}^3\mathrm{He})$ (pure $S$ / Sachs $D$) | Ratio (Sachs $D$) |
|---|---:|---:|---:|---:|---:|---:|
| QOU $l_{\mathrm{bond}} = \frac{3}{2}\bar\lambda_\pi$ ($f_\pi^{\mathrm{GT}}$) | `+0.2317` | `-0.0463` | `+0.1854` | **`2.9969`** (`+0.60%`) / **`2.9778`** (`-0.04%`) | **`-2.1134`** (`+0.67%`) / **`-2.1324`** (`-0.22%`) | **`-1.3965`** (`+0.26%`) |
| QOU $l_{\mathrm{bond}} = \frac{3}{2}\bar\lambda_\pi$ ($\hbar_q M_p$) | `+0.2394` | `-0.0479` | `+0.1915` | `3.0073` (`+0.95%`) / `2.9883` (`+0.31%`) | `-2.1238` (`+0.18%`) / `-2.1429` (`-0.72%`) | `-1.3945` (`+0.40%`) |
| QOU $R_{{}^3\mathrm{He}}^{\mathrm{FCC}} = 1.690\;\mathrm{fm}$ ($f_\pi^{\mathrm{GT}}$) | `+0.3461` | `-0.1268` | `+0.2193` | `3.0308` (`+1.74%`) / `3.0118` (`+1.10%`) | `-2.1473` (`-0.93%`) / `-2.1664` (`-1.82%`) | `-1.3903` (`+0.71%`) |
| Gaussian $(0s)^3$, $b = l_{\mathrm{bond}}/\sqrt{3}$ ($\hbar_q M_p$) | `+0.4198` | `-0.2736` | `+0.1462` | `2.9620` (`-0.57%`) | `-2.0785` (`+2.31%`) | — |
| Gaussian $(0s)^3$, $b = \bar\lambda_\pi$ ($\hbar_q M_p$) | `+0.3368` | `-0.1938` | `+0.1430` | `2.9588` (`-0.68%`) | `-2.0753` (`+2.46%`) | — |

## 3. Scope and Open Premises

- **Unconditionally proved (Stage-T2 Lean, `critical=0, major=0, minor=0`, `0 sorry`, `0` custom axioms):**
  `constituent_mec_unit_conversion`, `f20_bracket_strict_enclosure_and_underestimate_gap`, `deuteron_isovector_mec_cancels`, `deuteron_d_state_moment_identity`, `deuteron_dirac_cavity_qa_pd_law`, `triton_helion_sachs_and_two_to_three_ratio`, `deuteron_and_a3_d_state_strict_reduction`, `two_nucleon_ope_kernel_identity`, `two_nucleon_ope_mec_sign_reversal`, `triton_helion_isovector_mec_identities`, `triton_helion_isovector_mec_ratio_shift`, `coleman_glashow_one_body_exact_zero`, `coleman_glashow_two_body_pion_breaking`, and `coleman_glashow_two_body_violation_pos`.
- **Conditional physics bridges (honestly scoped):**
  1. The `F20` narrowing replaces heuristic `q`-polynomial proxies with the surface-coupled Cloudy Bag two-body pion-in-flight calculation (`selected = "none"`); retiring `F20` in `intro-named-choices.md` still awaits a first-principles colour-sheet derivation of the Dirac cavity and c.m. recoil projection.
  2. In $A = 3$, the `Sachs D` row applies the $D$-state shift to the isoscalar sum ($\mu_S^{(3)}$) while keeping the pure $S$-wave isovector impulse + 2N OPE MEC; a full Faddeev/hyperspherical 3N wave function also carries $S'$-state (`~1.5%`) and $D$-state (`~7–8%`) isovector impulse quenching that is compensated by $S\text{--}D$ tensor-coupled MEC and $\Delta$-isobar exchange currents (Schiavilla–Pandharipande–Riska 1989; Marcucci–Schiavilla–Viviani 2008).
  3. On the baryon octet, kaon-cloud loops and $\Sigma\text{--}\Lambda$ pion-cloud mixing (Théberge & Thomas 1983) remain open for closing $\Sigma^-$ (`+15%`) and $\Xi^-$ (`+26%`).

## 4. Literature

- F. Villars, *The magnetic exchange moment for $^3\mathrm{H}$ and $^3\mathrm{He}$*, Helv. Phys. Acta **20** (1947) 476.
- R. G. Sachs, *Magnetic moments of light nuclei*, Phys. Rev. **72** (1947) 91.
- H. Miyazawa, *Deviations of nuclear magnetic moments from the Schmidt lines*, Prog. Theor. Phys. **6** (1951) 801.
- S. Coleman and S. L. Glashow, *Electrodynamic properties of baryons in the unitary symmetry scheme*, Phys. Rev. Lett. **6** (1961) 423.
- M. Chemtob and M. Rho, *Meson exchange currents in nuclear weak and electromagnetic interactions*, Nucl. Phys. A **163** (1971) 1.
- D. O. Riska and G. E. Brown, *Meson exchange effects in $n + p \to d + \gamma$*, Phys. Lett. B **38** (1972) 193.
- A. W. Thomas, S. Théberge, and G. A. Miller, *Cloudy bag model of the nucleon*, Phys. Rev. D **24** (1981) 216; S. Théberge and A. W. Thomas, *Magnetic moments of the nucleon octet calculated in the cloudy bag model*, Nucl. Phys. A **393** (1983) 252.
- D. O. Riska, *Exchange currents*, Phys. Rept. **181** (1989) 207.
- R. Schiavilla, V. R. Pandharipande, and D. O. Riska, *Magnetic form factors of the trinucleons*, Phys. Rev. C **40** (1989) 2294.
- L. E. Marcucci, M. Pervin, S. C. Pieper, R. Schiavilla, and R. B. Wiringa, *Quantum Monte Carlo calculations of magnetic moments and $M1$ transitions in $A \le 7$ nuclei including meson-exchange currents*, Phys. Rev. C **78** (2008) 065501.
- S. Navas et al. (Particle Data Group), *Review of Particle Physics*, Phys. Rev. D **110** (2024) 030001; CODATA 2022.
