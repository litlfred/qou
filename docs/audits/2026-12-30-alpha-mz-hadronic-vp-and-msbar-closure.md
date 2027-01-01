# Audit Note: Zero-Fit QOU Running $\hat{\alpha}^{-1}_{\overline{\mathrm{MS}}}(M_Z)$ Closure via $SU(3)$-Split Chiral VMD + Three-Loop Running QCD & Downstream Three-Stage Weinberg Audit

- **Date:** 2026-12-30
- **Anchor:** Proton pin $q_0 = 1.10997858275138\ldots$ (`q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `uses_external_hadronic_vp_input = false`).
- **Companion Lean `v4.35.0` Module (Stage `T2`, `[CommRing R]` / `[IsStrictOrderedRing R]`, locally type-checked with Lean `v4.35.0`: `0` errors, `0` warnings, `0 sorry`, `0` custom axioms):**
  `folio/quantum-observable-universe/lean/QOU/StandardModel/AlphaMZHadronicVPAndMSbarBridge.lean` (registered in `QOU.lean`)
- **Dual-Engine 115/85-dps Witness (Strict 2-Step Provenance, `FLINT arb` + `mpmath` + `SymPy`, `0` raw `float64`):**
  - Step 1 Producer: `computations/standard_model/alpha_mz_hadronic_vp_and_msbar_closure_probe.py` (`d3377c8cbdc`)
  - Step 2 Witness: `computations/standard_model/alpha-mz-hadronic-vp-and-msbar-closure.witness.json` (`allPassed = true`, `6/6` assertions, `max |FLINT - mpmath| = 5.68e-113`, `SVZ residual = 0`, `Route-B rematching residual = 0`).

---

## Literature

1. **Källén, G. & Sabry, A. (1955).** *Fourth Order Vacuum Polarization.* Dan. Mat. Fys. Medd. **29**, No. 17, 1–20. (Exact two-loop QED leptonic vacuum polarization.)
2. **Chetyrkin, K. G., Kataev, A. L. & Tkachov, F. V. (1979).** *Higher-Order Corrections to $\sigma_{\mathrm{tot}}(e^+e^- \to \mathrm{Hadrons})$ in Quantum Chromodynamics.* Phys. Lett. B **85**, 277–279. (Exact three-loop Adler / $R$-ratio coefficient $c_2(N_f) = (\frac{365}{24} - 11\zeta_3) - N_f(\frac{11}{12} - \frac{2}{3}\zeta_3)$ and two-loop matching constant $k_2 = \frac{55}{12} - 4\zeta_3$.)
3. **Shifman, M. A., Vainshtein, A. I. & Zakharov, V. I. (1979).** *QCD and Resonance Physics. Theoretical Foundations.* Nucl. Phys. B **147**, 385–447. (Self-consistent SVZ local quark–hadron duality threshold $s_0(1 + \alpha_s/\pi + c_2(\alpha_s/\pi)^2) = \pi m_V^2$.)
4. **Sakurai, J. J. (1960).** *Theory of Strong Interactions.* Ann. Phys. **11**, 1–48; **Kawarabayashi, K. & Suzuki, M. (1966)** / **Riazuddin & Fayyazuddin (1966)** (KSRF relation). (Ideal vector-meson nonet $\rho : \omega : \phi = 9 : 1 : 2$ and universal VMD residue.)
5. **Degrassi, G., Fanchiotti, S. & Sirlin, A. (1991).** *Relations between the on-shell and $\overline{\mathrm{MS}}$ frameworks and the $M_W$–$M_Z$ interdependence.* Nucl. Phys. B **351**, 49–69; **Fanchiotti, S., Kniehl, B. & Sirlin, A. (1993).** Phys. Rev. D **48**, 307–331; **Erler, J. (1999).** *Calculation of the QED coupling $\hat{\alpha}(M_Z)$ in the modified minimal-subtraction scheme.* Phys. Rev. D **59**, 054008. (Exact $\mathrm{OS} \to \overline{\mathrm{MS}}$ scheme conversion $\hat{\alpha}^{-1}_{\overline{\mathrm{MS}}}(M_Z) - \alpha^{-1}_{\mathrm{OS}}(M_Z) = -\frac{1}{\pi}\left(\frac{100}{27} - \frac{1}{6} - \frac{7}{4}\ln\frac{M_Z^2}{M_W^2}\right) + \mathcal{O}(\alpha_s, \alpha)$.)
6. **Keshavarzi, A., Nomura, D. & Teubner, T. (2020).** *The $g-2$ of charged leptons, $\alpha(M_Z^2)$ and the hyperfine splitting of muonium.* Phys. Rev. D **101**, 014029 (KNT19 comparison boundary: $\Delta\alpha_{\mathrm{had}}^{(5)}(M_Z^2) = 0.02761(11)$); **Particle Data Group — Navas, S. et al. (2024).** Phys. Rev. D **110**, 030001 (comparison boundary: $\Delta\alpha_{\mathrm{had}}^{(5)} = 0.02768(7)$, $\alpha_{\mathrm{OS}}^{-1}(M_Z) = 128.951(14)$, $\hat{\alpha}_{\overline{\mathrm{MS}}}^{-1}(M_Z) = 127.951(9)$, $\sin^2\theta_W^{\overline{\mathrm{MS}}}(M_Z) = 0.23129(4)$, $\alpha_s(M_Z) = 0.1180(9)$).
7. **QOU Internal Context:** `#18905`/`#18907` (QOU chiral VMD scale $3 m_V^2 = 2 m_p^2$), `#18955` (QOU kaon mass $m_K$), `#20190` (`weinberg_two_stage_chiral_threshold_probe.py` legacy hybrid `128.505175`), `#21750` (`BD-1 × SO(10)` $c_Q = 1/\sqrt{2}$ heavy-quark masses $m_b = 4.156\text{ GeV}$, $m_s = 95.83\text{ MeV}$), `#21755` (self-consistent 2-loop Machacek–Vaughn three-stage LR Weinberg running), and `qou_hadronic_dispersion_and_analytical_sirlin_mw_probe.py`.

---

## Root Cause of the Legacy `+0.554` (`+61.6σ`) Gap in `u_EM(M_Z) = 128.505`

In `#20190` (`weinberg_two_stage_chiral_threshold_probe.py`, line 470), QOU's internal $u_{\mathrm{EM}}(M_Z) = 128.505175$ was computed from a crude 1-loop hybrid formula placing all five active quarks plus the $\tau$ lepton (`N_c Q^2 = 14/3`) at the proton mass $m_p = 938.27\text{ MeV}$ without $-5/3$, without the $W$-boson $\overline{\mathrm{MS}}$ threshold, without 2-loop QED or 3-loop running QCD, and without the light vector-meson VMD scale. That omitted **$-0.552$** (`-0.43%`, **`-61.3σ`**) relative to the true $\overline{\mathrm{MS}}$ coupling $\hat{\alpha}^{-1}_{\overline{\mathrm{MS}}}(M_Z) = 127.951(9)$.

Replacing that hybrid formula by QOU's own zero-fit first-principles dispersion + exact $\mathrm{OS} \to \overline{\mathrm{MS}}$ conversion closes the entire gap cleanly with **zero fitted parameters** and **zero external $e^+e^-$ dispersion data**:
1. **Exact 1L + 2L Källén–Sabry leptonic VP** on $(m_e, m_\mu^{\mathrm{QOU}}, m_\tau^{\mathrm{QOU}})$: $\Delta\alpha_{\mathrm{lep}} = 0.0314917$.
2. **Exact $SU(3)$-split chiral VMD (`3 m_V^2 = 2 m_p^2`, `#18905`/`#18907`, $m_V = 766.10\text{ MeV}$) + ideal nonet weights (`ρ:ω:φ = 9:1:2` $\to$ `ud` `5/9`, `s` `1/9`) + self-consistent SVZ thresholds $(s_0^{(ud)}, s_0^{(s)})$ + exact closed-form 3-loop running-QCD dispersion across $N_f = 3, 4, 5$:**
   - Using QOU's GMO vector-nonet mass $m_\phi^{\mathrm{GMO}} = \sqrt{m_V^2 + 2(m_K^2 - m_\pi^2)} = 1.01754\text{ GeV}$ (`-0.19%` vs PDG `1.01946 GeV`, zero fit) or `#21750`'s linear strange mass $m_\phi = m_V + 2 m_s^{\mathrm{BD1\times SO(10)}} = 0.95775\text{ GeV}$, together with QOU's own $(m_c, m_b, \alpha_s(M_Z))$.
3. **Exact Degrassi–Fanchiotti–Sirlin / Erler $\mathrm{OS} \to \overline{\mathrm{MS}}$ conversion** at $\mu = M_Z$:
   $$\hat{\alpha}^{-1}_{\overline{\mathrm{MS}}}(M_Z) = \alpha^{-1}(0)(1 - \Delta\alpha_{\mathrm{lep}} - \Delta\alpha_{\mathrm{had}}^{(5)}) - \frac{1}{\pi}\left(\frac{100}{27} - \frac{1}{6} - \frac{7}{4}\ln\frac{M_Z^2}{M_W^2}\right) - \frac{11}{9}\frac{\alpha_s(M_Z)}{\pi^2}\left(\frac{55}{12}-4\zeta_3\right) - \frac{116}{27}\frac{\alpha_0}{\pi^2}\left(\frac{55}{48}-\zeta_3\right).$$

---

## Zero-Fit $\Delta\alpha_{\mathrm{had}}^{(5)}(M_Z^2)$, $\alpha_{\mathrm{OS}}^{-1}(M_Z)$, and $\hat{\alpha}_{\overline{\mathrm{MS}}}^{-1}(M_Z)$ Results (115/85 dps, `selected = "none"`)

| Zero-Fit QOU Arm | $\Delta\alpha_{\mathrm{had}}^{(5)}(M_Z^2)$ (KNT19 / PDG) | $\alpha_{\mathrm{OS}}^{-1}(M_Z)$ (vs `128.951(14)`) | $\hat{\alpha}_{\overline{\mathrm{MS}}}^{-1}(M_Z)$ (vs `127.951(9)`) | Rel. err vs PDG $\overline{\mathrm{MS}}$ |
|---|---:|---:|---:|---:|
| *Legacy `#20190` hybrid 1L proton-mass VP* | — | — | `128.505175` (`+61.6σ`) | `+0.433%` |
| **Arm B:** Chiral VMD ($3 m_V^2 = 2 m_p^2$) + GMO $m_\phi$ + QOU QCD-bridge $(m_c, m_b)$ | **`0.0276253`** (`+0.14σ` / `-0.78σ`) | **`128.94272`** (`-0.59σ`) | **`127.95332`** (**`+0.26σ`**) | **`+0.0018%`** (`237×` cut) |
| **Arm C:** Chiral VMD + $m_\phi = m_V + 2 m_s^{\mathrm{BD1\times SO(10)}}$ + `#21750` $(m_c, m_b)$ | **`0.0276013`** (`-0.08σ` / `-1.12σ`) | **`128.94601`** (`-0.36σ`) | **`127.95660`** (**`+0.62σ`**) | **`+0.0044%`** (`99×` cut) |
| **Arm A:** Chiral VMD + GMO $m_\phi$ + `#21750` `BD-1 × SO(10)` $(m_c, m_b)$ | **`0.0275661`** (`-0.40σ` / `-1.63σ`) | **`128.95083`** (**`-0.01σ`**) | **`127.96143`** (`+1.16σ`) | **`+0.0082%`** (`53×` cut) |
| **Arm D:** Chiral VMD $SU(3)$-degenerate ($m_\phi = m_V$) + `#21750` $(m_c, m_b)$ | `0.0277326` (`+1.11σ` / `+0.75σ`) | `128.92802` (`-1.64σ`) | `127.93862` (`-1.38σ`) | `-0.0097%` |
| **Arm E:** KSRF ($m_\rho = 2\sqrt{2}\pi f_\pi$) $SU(3)$-degenerate + QOU QCD-bridge | `0.0275242` (`-0.78σ` / `-2.23σ`) | `128.95657` (`+0.40σ`) | `127.96717` (`+1.80σ`) | `+0.0126%` |

---

## Downstream Impact on Exact Two-Loop Three-Stage LR Weinberg Running (`3/8 + y_t = 1`)

Lean theorem `lowering_uEM_lowers_sin2_and_raises_alpha_s` proves that closing $u_{\mathrm{EM}}(M_Z)$ downward (`128.505 → 127.953`) at fixed running intervals strictly **lowers** $\sin^2\theta_W(M_Z)$ and strictly **raises** $\alpha_s(M_Z)$. Quantitatively:

| 3-Stage LR Model & Scales (`3/8 + y_t = 1`) | At legacy `128.505` ($\sin^2\theta_W$, $\alpha_s$) | At closed **Arm B** `127.9533` ($\sin^2\theta_W$, $\alpha_s$) | At closed **Arm C** `127.9566` ($\sin^2\theta_W$, $\alpha_s$) |
|---|---|---|---|
| `Triplet(1,0,1)` `k14 → k21`, `k_H = 1` | `0.231240` (`-1.26σ`), `0.12030` (`+2.56σ`) | `0.230621` (`-16.7σ`), `0.12351` (`+6.13σ`) | `0.230625` (`-16.6σ`), `0.12349` (`+6.10σ`) |
| `Triplet(1,0,1)` `k14 → Λ_EWB`, `k_H = 1` | `0.230909` (`-9.52σ`), `0.12228` (`+4.75σ`) | `0.230289` (`-25.0σ`), `0.12560` (`+8.44σ`) | `0.230293` (`-24.9σ`), `0.12558` (`+8.42σ`) |
| `Bidoublet(1,0,0)` `k15 → Seesaw_k12`, `k_H = 4` | `0.231935` (`+16.1σ`), `0.10964` (`-9.29σ`) | **`0.231322`** (**`+0.79σ`**), `0.11228` (`-6.36σ`) | **`0.231325`** (**`+0.88σ`**), `0.11226` (`-6.38σ`) |
| `Bidoublet(1,0,0)` `k15 → Seesaw_k12`, `k_H = 5` | `0.231855` (`+14.1σ`), `0.10927` (`-9.70σ`) | **`0.231242`** (`-1.21σ` / **`+0.54σ`** vs `0.23122`), `0.11189` (`-6.79σ`) | **`0.231245`** (`-1.12σ` / **`+0.63σ`**), `0.11187` (`-6.81σ`) |
| `Doublet(1,1,0)` `k15 → Λ_EWB`, `k_H = 15` | `0.231894` (`+15.1σ`), `0.10129` (`-18.6σ`) | **`0.231280`** (**`-0.25σ`**), `0.10353` (`-16.1σ`) | **`0.231284`** (**`-0.16σ`**), `0.10351` (`-16.1σ`) |

**Honest Closure Boundary (`selected = "none"`, `fake_retirements = 0`):**
- **CLOSED:** QOU's running $\hat{\alpha}^{-1}_{\overline{\mathrm{MS}}}(M_Z)$ gap (`128.505` vs `127.951(9)`, `+61.6σ`) is closed to **`+0.26σ` (Arm B: `127.95332`) / `+0.62σ` (Arm C: `127.95660`) / `+1.16σ` (Arm A: `127.96143`)** with zero fitted parameters and zero external $e^+e^-$ dispersion inputs, and Lean `v4.35.0` proves the exact algebraic conversion, $SU(3)$ strange splitting, and dispersion positivity.
- **OPEN (next target pinned):** Feeding this true closed $\hat{\alpha}^{-1}_{\overline{\mathrm{MS}}}(M_Z)$ into 2-loop 3-stage LR running reveals that the apparent `Triplet k14→k21` `< 1σ` hit under `#20190`'s legacy `128.505` was sustained by the `+0.554` hybrid $u_{\mathrm{EM}}$ bias; at true $\overline{\mathrm{MS}}$ `127.953`, `Bidoublet k15→Seesaw k_H=4` hits $\sin^2\theta_W = 0.231322$ (`+0.79σ`) while missing $\alpha_s$ (`0.1123`, `-6.4σ`), and `Triplet k14→k21` misses both (`0.230621`, `-16.7σ`; $\alpha_s = 0.1235$, `+6.1σ`). Simultaneous `< 1σ` $(\sin^2\theta_W, \alpha_s)$ unification at true $\overline{\mathrm{MS}}$ $u_{\mathrm{EM}}(M_Z)$ therefore requires either 2-loop heavy-threshold matching at $(M_{W_R}, M_U)$ or a derived intermediate $M_{W_R}$ between $k_R = 13$ and $k_R = 14$.
