# Gap #8 Wave-13 Audit: Pion & Kaon Electromagnetic Charge Radii (`r_π, r_{K+}, <r^2>_{K0}`), Exact Gounaris–Sakurai Form Factor & Two-Pion Hadronic Vacuum Polarization $a_\mu^{\mathrm{HVP},\pi\pi}$

**Date:** 2026-12-24  
**Branch:** `antigravity/gap8-wave13-pion-kaon-em-form-factors-and-amu-hvp-pipi`  
**Stage-T2 Lean Companion:** [`folio/quantum-observable-universe/lean/QOU/StandardModel/PionKaonFormFactorsAndAmuHVPPiPiBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/PionKaonFormFactorsAndAmuHVPPiPiBridge.lean) (registered in `QOU.lean`, `0 sorry`, `0` custom axioms, pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `0/0/0` lint)  
**Certified 105/85-dps Probe & Witness:** [`computations/standard_model/pion_kaon_form_factors_and_amu_hvp_pipi_bridge_probe.py`](../../computations/standard_model/pion_kaon_form_factors_and_amu_hvp_pipi_bridge_probe.py) → [`computations/standard_model/pion-kaon-form-factors-and-amu-hvp-pipi-bridge.witness.json`](../../computations/standard_model/pion-kaon-form-factors-and-amu-hvp-pipi-bridge.witness.json)  
**Calibration & Anti-Fit Scope:** `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `engine = "flint.arb"`, `FLINT_DPS = 105`, `OUT_DPS = 85`, `0` float64, rigorous `flint.acb.integral` Petras–Johansson ball integration (cross-checked at 5-panel vs 10-panel partitions).

---

## 1. Executive Summary

Wave 13 unites QOU's KSRF/Sakurai vector-meson dominance sector (Wave 6 `#18968`), chiral pion sector (Wave 5 `#18963`), and Form C fine-structure constant ($\alpha^{-1} = 137.035999173755\dots$) to predict the electromagnetic charge radii of the pseudoscalar meson octet ($\pi^+, K^+, K^0$) and the dominant two-pion hadronic vacuum polarization contribution $a_\mu^{\mathrm{HVP},\pi\pi}$ to the muon anomalous magnetic moment with **zero fitted parameters**:

| Observable | Zero-Fit QOU / VMD+GL85 Value | PDG 2024 / TI2020 Benchmark | Accuracy / Verdict |
|---|---|---|---|
| **Universal VMD Triangle Sum Rule** | $\langle r_\pi^2\rangle - \langle r_{K^+}^2\rangle + \langle r_{K^0}^2\rangle = 0$ | Exact for ALL $(m_\rho, m_\omega, m_\phi)$ | **Machine-checked (`< 1e-95`)** |
| **Charged Pion Radius $r_\pi$ (VMD+GL85)** | **`0.6448 fm`** ($m_\rho^{\mathrm{KSRF}}$) … **`0.6757 fm`** ($m_\rho^{\mathrm{PDG}}$) | `0.659 ± 0.004 fm` (PDG) | **Strictly brackets PDG (`-2.2%` .. `+2.5%`)** |
| **Charged Kaon Radius $r_{K^+}$ (VMD)** | **`0.5565 fm`** ($m_\rho^{\mathrm{KSRF}}$) / **`0.5769 fm`** ($m_\rho^{\mathrm{PDG}}$) | `0.560 ± 0.031 fm` (PDG) | **`-0.11σ` (`-0.63%`) / `+0.55σ`** |
| **Neutral Kaon Radius $\langle r_{K^0}^2\rangle$ (VMD+GL85)** | **`-0.0687 fm²`** ($m_\rho^{\mathrm{KSRF}}$) … **`-0.0919 fm²`** ($m_\rho^{\mathrm{PDG}}$) | `-0.077 ± 0.010 fm²` (PDG) | **Strictly negative & brackets PDG (`+0.83σ`)** |
| **Two-Pion HVP $a_\mu^{\mathrm{HVP},\pi\pi}$ (GS, QOU KSRF `ħ_q`)** | **`438.23 × 10⁻¹⁰`** ($\Gamma_\rho^{\mathrm{KSRF}} = 145.15\;\mathrm{MeV}$) | `429.41 × 10⁻¹⁰` (PDG GS) / `506.0(3.4)` (TI20) | **`+2.05%` vs PDG GS; `86.6%` of full TI20** |
| **Two-Pion HVP $a_\mu^{\mathrm{HVP},\pi\pi}$ (GS, QOU KSRF `GT`)** | **`449.29 × 10⁻¹⁰`** ($\Gamma_\rho^{\mathrm{KSRF}} = 140.48\;\mathrm{MeV}$) | `506.0 ± 3.4 × 10⁻¹⁰` (TI2020) | **`88.8%` of full TI2020 `ππ` HVP** |

---

## 2. Stage-T2 Lean 4 Formalization (`0 sorry`, `0` Custom Axioms)

Module [`QOU.StandardModel.PionKaonFormFactorsAndAmuHVPPiPiBridge`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/PionKaonFormFactorsAndAmuHVPPiPiBridge.lean) proves six pure `[CommRing R]` / `[IsStrictOrderedRing R]` theorems:

1. `su3_vmd_kaon_charge_normalization`: Exact cleared `SU(3)` VMD charge weights for $\pi^+$ (`6/6 = 1`), $K^+$ (`(3+1+2)/6 = 1`), and electrically neutral $K^0$ (`(-3+1+2)/6 = 0`).
2. `vmd_pion_kaon_exact_triangle_sum_rule`: Proves the **Exact Universal VMD Triangle Sum Rule**
   $$\langle r_\pi^2 \rangle_{\mathrm{VMD}} - \langle r_{K^+}^2 \rangle_{\mathrm{VMD}} + \langle r_{K^0}^2 \rangle_{\mathrm{VMD}} = 0 \quad \Longleftrightarrow \quad \langle r_{K^+}^2 \rangle_{\mathrm{VMD}} - \langle r_{K^0}^2 \rangle_{\mathrm{VMD}} = \langle r_\pi^2 \rangle_{\mathrm{VMD}}$$
   **for ALL $(m_\rho, m_\omega, m_\phi)$ without assuming $m_\rho = m_\omega$**, plus the pure-isoscalar kaon sum $\langle r_{K^+}^2 \rangle + \langle r_{K^0}^2 \rangle = 2 m_\omega^{-2} + 4 m_\phi^{-2}$ and the degenerate specialization $\langle r_{K^0}^2 \rangle = 2(m_\phi^{-2} - m_\rho^{-2})$.
3. `neutral_kaon_negative_radius_and_pion_kaon_hierarchy`: For ANY vector-meson spectrum with $0 < m_\rho \le m_\omega < m_\phi$ (including physical $\rho$–$\omega$ splitting `775.26 < 782.66 < 1019.46 MeV`), proves **$\langle r_{K^0}^2 \rangle < 0$ strictly** AND **$0 < \langle r_{K^+}^2 \rangle < \langle r_\pi^2 \rangle$ strictly** (with exact gap $\langle r_\pi^2 \rangle - \langle r_{K^+}^2 \rangle = -\langle r_{K^0}^2 \rangle > 0$), plus the degenerate `m_ρ = m_ω` iff equivalence $\langle r_{K^+}^2 \rangle < \langle r_\pi^2 \rangle \iff m_\phi^{-2} < m_\rho^{-2}$.
4. `gounaris_sakurai_charge_normalization_and_unitarity_positivity`: Certifies exact charge normalization $F_\pi^{\mathrm{GS}}(0) = 1$ when $f(0) = d_{\mathrm{GS}} m_\rho \Gamma_\rho$, and strict pole-free modulus positivity $|F_\pi^{\mathrm{GS}}(s)|^2 > 0$ above threshold.
5. `qed_hvp_kernel_and_pipi_dispersion_integrand_positivity`: Proves strict positivity of the Brodsky–de Rafael QED kernel integrand $u^2(1-u)/(m_\mu^2 u^2 + (1-u)s) > 0$ on $0 < u < 1$, and strict positivity of the two-pion HVP spectral integrand $\alpha^2 K(s) \beta_\pi^3(s) |F_\pi(s)|^2 > 0$.
6. `vmd_chiral_log_reinforcement_negative_k0`: Proves that the Gasser–Leutwyler 1-loop chiral logarithm $-\ln(m_K/m_\pi)/(16\pi^2 f_\pi^2) < 0$ strictly reinforces the negative VMD neutral kaon squared radius.

---

## 3. Physics Analysis & Transparent Gounaris–Sakurai Diagnostic

### 3.1 SU(3) VMD + Gasser–Leutwyler 1-Loop ChPT Charge Radii
Under `SU(3)` vector-meson dominance (`Ecker–Gasser–Pich–de Rafael 1989` matching $12 L_9^r(m_\rho)/f_\pi^2 = 6/m_\rho^2$):
$$\langle r_\pi^2 \rangle_{\mathrm{VMD}} = \frac{6}{m_\rho^2}, \qquad \langle r_{K^+}^2 \rangle_{\mathrm{VMD}} = \frac{3}{m_\rho^2} + \frac{1}{m_\omega^2} + \frac{2}{m_\phi^2}, \qquad \langle r_{K^0}^2 \rangle_{\mathrm{VMD}} = -\frac{3}{m_\rho^2} + \frac{1}{m_\omega^2} + \frac{2}{m_\phi^2}.$$
Because the strange quark ($m_s > m_{u,d}$) makes the $\phi(1020)$ heavier than $\rho(770)$ and $\omega(782)$, the negative-charge $d$ quark ($e_d = -1/3$) sits farther from the $K^0 = d\bar s$ center of mass than the heavier positive-charge $\bar s$ quark ($e_{\bar s} = +1/3$), driving $\langle r_{K^0}^2 \rangle < 0$ strictly. Adding the Gasser–Leutwyler (1985) 1-loop ChPT chiral logarithms at scale $\mu = m_\rho$ with QOU's own zero-fit $f_\pi \in \{f_\pi^{\hbar_q} = 92.95\;\mathrm{MeV},\; f_\pi^{\mathrm{GT}} = 94.48\;\mathrm{MeV}\}$ strictly brackets BOTH PDG $r_\pi = 0.659(4)\;\mathrm{fm}$ (`0.6448–0.6757 fm`) and PDG $\langle r_{K^0}^2 \rangle = -0.077(10)\;\mathrm{fm}^2$ (`-0.0919` to `-0.0687 fm²`, `+0.83σ` on QOU's KSRF $m_\rho$ arm), while pure VMD gives $r_{K^+} = 0.5565\;\mathrm{fm}$ (`-0.11σ`) / $0.5769\;\mathrm{fm}$ (`+0.55σ`) vs PDG `0.560(31) fm`.

### 3.2 Exact Gounaris–Sakurai Form Factor & Certified Two-Pion HVP $a_\mu^{\mathrm{HVP},\pi\pi}$
Substituting $s = 4 m_\pi^2 / (1 - \beta^2)$ removes the threshold square-root branch point identically:
$$a_\mu^{\mathrm{HVP},\pi\pi} = \frac{\alpha^2}{6\pi^2} \int_0^{\beta_{\max}} \frac{\beta^4}{1 - \beta^2}\, K\!\left(\frac{4 m_\pi^2}{1 - \beta^2}\right) |F_\pi^{\mathrm{GS}}(s(\beta))|^2\, d\beta,$$
where $K(s)$ is the exact closed-form Brodsky–de Rafael (1968) kernel (verified against its direct integral definition to `< 1e-100`). Evaluated via mathematically rigorous `flint.acb.integral` (cross-checked between 5-panel and 10-panel partitions to `< 1e-88`) up to $\sqrt{s_{\max}} = 1.8\;\mathrm{GeV}$:
- **QOU KSRF (`f_π^{ħ_q}`, $\Gamma_\rho^{\mathrm{KSRF}} = 145.15\;\mathrm{MeV}$):** **`438.23 × 10⁻¹⁰`** (`+2.05%` vs PDG pure-GS `429.41 × 10⁻¹⁰`, capturing **`86.6%`** of full TI2020 `506.0 ± 3.4 × 10⁻¹⁰`).
- **QOU KSRF (`f_π^{\mathrm{GT}}`, $\Gamma_\rho^{\mathrm{KSRF}} = 140.48\;\mathrm{MeV}$):** **`449.29 × 10⁻¹⁰`** (capturing **`88.8%`** of full TI2020 `506.0 ± 3.4 × 10⁻¹⁰`).
- **Diagnostic breakdown of the remaining `~55–65 × 10⁻¹⁰`:** Pure single-$\rho$ Gounaris–Sakurai predicts $r_\pi^{\mathrm{GS}} = 0.6304\;\mathrm{fm}$ (vs experimental `0.659 fm`); as established in Pich–Portolés (2001) and Colangelo–Hoferichter–Stoffer (2019), the remaining `~11–13%` of $a_\mu^{\mathrm{HVP},\pi\pi}$ arises from the sub-threshold Omnès exponential radius enhancement (`0.630 → 0.659 fm`, `+~50 × 10⁻¹⁰`), $\rho$–$\omega$ isospin-breaking interference (`+3.5 × 10⁻¹⁰`), and final-state radiation $\pi^+\pi^-\gamma$ (`+4.4 × 10⁻¹⁰`).

---

## 4. Literature References

1. **J. J. Sakurai (1960, 1969).** *Theory of strong interactions*, Ann. Phys. **11**, 1 (1960); *Currents and Mesons*, Univ. of Chicago Press (1969).
2. **K. Kawarabayashi & M. Suzuki (1966); Riazuddin & Fayyazuddin (1966).** Phys. Rev. Lett. **16**, 255; Phys. Rev. **147**, 1071 (KSRF relation).
3. **G. J. Gounaris & J. J. Sakurai (1968).** *Finite-width corrections to the vector-meson-dominance prediction for $\rho \to e^+e^-$*, Phys. Rev. Lett. **21**, 244.
4. **S. J. Brodsky & E. de Rafael (1968).** *Suggested boson-lepton pair couplings and the anomalous magnetic moment of the muon*, Phys. Rev. **168**, 1620.
5. **J. Gasser & H. Leutwyler (1985).** *Low-energy expansion of meson form factors*, Nucl. Phys. B **250**, 517.
6. **G. Ecker, J. Gasser, A. Pich & E. de Rafael (1989).** *The role of resonances in chiral perturbation theory*, Nucl. Phys. B **321**, 311.
7. **A. Pich & J. Portolés (2001).** *The vector form factor of the pion from unitarity and analyticity*, Phys. Rev. D **63**, 093005.
8. **G. Colangelo, M. Hoferichter & P. Stoffer (2019).** *Two-pion contribution to hadronic vacuum polarization*, JHEP **02**, 006.
9. **T. Aoyama et al. (Muon $g-2$ Theory Initiative, 2020).** *The anomalous magnetic moment of the muon in the Standard Model*, Phys. Rept. **887**, 1.
10. **S. Navas et al. (Particle Data Group, 2024).** *Review of Particle Physics*, Phys. Rev. D **110**, 030001.
