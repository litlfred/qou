# Audit: Wave-5 Zero-Fit Anomalous Magnetic Moments ($a_e, a_\mu^{\mathrm{QED+EW}}$) & Top-Quark Total Width ($\Gamma_t$)

- **Date:** 2026-12-24
- **Branch:** `antigravity/ew-wave5-ae-amu-top-width-precision`
- **Lean Module (Stage-T2 `[CommRing R]`):** [`folio/quantum-observable-universe/lean/QOU/StandardModel/LeptonGMinus2AndTopWidthBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/LeptonGMinus2AndTopWidthBridge.lean) (registered in `QOU.lean`; `19/19` theorems, `0 sorry`, standard axioms only)
- **Certified Producer & Witness (`105`-dps `flint.arb`, `85`-dps output, `19/19` passed):**
  - [`computations/standard_model/lepton_gminus2_and_top_width_bridge_probe.py`](../../computations/standard_model/lepton_gminus2_and_top_width_bridge_probe.py)
  - [`computations/standard_model/lepton-gminus2-and-top-width-bridge.witness.json`](../../computations/standard_model/lepton-gminus2-and-top-width-bridge.witness.json)
- **Anti-Fit Contract:** `fitted_parameters = 0`, `selected = "none"`. All assertions verify pure algebraic identities, monotonicity/positivity theorems, and series residuals; experimental targets (Fan et al. 2023, Fermilab/BNL 2023, PDG 2024, CMS, ATLAS) and external hadronic HVP/HLbL benchmarks are strictly isolated to `comparison_boundary_experimental`.

---

## 1. Zero-Fit QOU Input Stack

All observables are evaluated strictly at QOU's proton-pinned ($q_0$) zero-fit outputs:
- **Form C Bloch $B_3$ fine-structure constant** (PR #18950): $1/\alpha = 137.0359991737$ (`-0.0241 ppb`, `-0.157σ` vs CODATA 2022).
- **Promoted custodial $\sigma = -1$ electroweak VEV** (PR #18917, #18946): $v_{\mathrm{weak}} = 246.2196436\;\mathrm{GeV}$ (`-29.22 ppb`, `-0.114σ`).
- **Custodial 1-loop Bring–Goldstone Higgs mass** (PR #18929): $m_H = 125.1930\;\mathrm{GeV}$ (`-0.064σ`).
- **2-loop Pendleton–Ross top pole mass** (PR #18944): $m_t^{\mathrm{pole}} = 172.5135\;\mathrm{GeV}$ (`-0.19σ`).
- **2-loop ACFW / Plancherel $W$ mass** (PR #18954): $M_W = 80.35526\;\mathrm{GeV}$ (agreeing with independent Plancherel trace $80.35516\;\mathrm{GeV}$ to $0.099\;\mathrm{MeV}$).
- **Bring-curve CKM $|V_{tb}|$ & $\alpha_s(m_t)$** (PR #18921): $|V_{tb}| = 0.999188$, $\alpha_s(m_t) = 0.108559$.

---

## 2. Pillar 1 — Electron Anomalous Magnetic Moment $a_e = (g_e - 2)/2$

### 2.1 Exact Algebraic & Analytic QED + EW Structure (`LeptonGMinus2AndTopWidthBridge.lean`, §1–§2)
- Universal mass-independent QED coefficients evaluated at 105 dps in `flint.arb`:
  - 1-loop Schwinger (1948): $A_1^{(2)} = 1/2$.
  - 2-loop Petermann (1957) / Sommerfield (1957): $A_1^{(4)} = \frac{197}{144} + \frac{\pi^2}{12} - \frac{\pi^2}{2}\ln 2 + \frac{3}{4}\zeta(3) = -0.328478965579194$.
  - 3-loop Laporta–Remiddi (1996, PLB 379, 283): $A_1^{(6)} = +1.181241456587200$ (with certified 380-term $\operatorname{Li}_4(1/2)$ `arb` ball).
  - 4-loop Laporta (2017, PLB 772, 232): $A_1^{(8)} = -1.912245764926446$.
  - 5-loop Aoyama–Kinoshita–Nio (2019): $A_1^{(10)} = +6.737$.
- Lean theorems `schwinger_positive_and_petermann_reduces_below_schwinger` and `qed_3loop_alternating_bracket` prove over any ordered commutative ring the exact alternating bracket $0 < a_{2\mathrm{L}} < a_{3\mathrm{L}} < a_{1\mathrm{L}}$.
- Mass-dependent $\mu/\tau$ vacuum polarization (Li–Mendel–Samuel 1993 + 3-loop AKN 2019) + 1-loop EW ($a_e^{\mathrm{EW}} = 0.030 \times 10^{-12}$) evaluated at QOU Form C $1/\alpha$ yield:
  - Pure QED + EW (zero hadronic input): $a_e^{\mathrm{QED+EW}} = 0.001159652178824$ (`-1.52 ppb` from Fan et al. 2023).
  - With external hadronic benchmark ($a_e^{\mathrm{had}} = 1.693 \times 10^{-12}$, AKN 2019 / PDG 2024):
    **$a_e = 0.001159652180517$** vs Fan et al. (2023, PRL 130, 071801) **`0.00115965218059(13)`** (**`-0.56 σ`**, **`-0.063 ppb`**!).

---

## 3. Pillar 2 — Muon Anomalous Magnetic Moment $a_\mu^{\mathrm{QED+EW}}$

- **Exact 5-loop QED at QOU Form C $1/\alpha$:** Combining the universal 1L–5L series with the exact Elend (1966) / Passera (2005, J. Phys. G 31, R75) electron-loop $A_2^{(4)}(m_\mu/m_e) = 1.09425826$, Li–Mendel–Samuel (1993) tau-loop $A_2^{(4)}(m_\mu/m_\tau) = 7.812 \times 10^{-5}$, and AKN (2019) 3L–5L mass-dependent coefficients yields **$a_\mu^{\mathrm{QED}} = 116\,584\,718.82 \times 10^{-11}$** (matching White Paper 2020 / PDG 2024 `116584718.93 × 10⁻¹¹` to `0.11 × 10⁻¹¹`, `< 1 ppb`).
- **1-Loop & 2-Loop Electroweak ($a_\mu^{\mathrm{EW}}$):**
  - Lean proves unconditional positivity $0 < a_\mu^{\mathrm{EW},(1)}$, exact quarter-angle minimum $5 + (1 - 4 s_W^2)^2 \ge 5$ (`amu_ew_one_loop_strictly_positive`, `amu_ew_quarter_angle_minimum`), exact quadratic mass scaling $m_\mu^2 a_e^{\mathrm{EW}} = m_e^2 a_\mu^{\mathrm{EW}}$ (`lepton_mass_scaling_a_ew_ratio`), and 1-loop Higgs positivity (`amu_ew_higgs_one_loop_positive`).
  - Evaluated at QOU's promoted $v_{\mathrm{weak}}$, $M_W$, and custodial $m_H$: $a_\mu^{\mathrm{EW},(1)} = 194.79 \times 10^{-11}$ (gauge $194.79$, Higgs $+0.0022$), and with 2-loop Czarnecki–Krause–Marciano / Gnendiger et al. (2013) ($-41.2 \times 10^{-11}$): **$a_\mu^{\mathrm{EW}} = 153.59 \times 10^{-11}$** vs WP2020/PDG 2024 **`153.6(1.0) × 10⁻¹¹`** (**`-0.01 σ`**!).
- **Transparent Hadronic Separation (`amu_decomposition_transparency`, `selected = "none"`):**
  - QOU supplies zero-fit $a_\mu^{\mathrm{QED+EW}}$; external hadronic HVP+HLbL benchmarks are reported side-by-side without selection (WP 2020 dispersive HVP `6845` + HLbL `92` $\Rightarrow \Delta a_\mu \approx +249 \times 10^{-11}$; BMW lattice HVP `7075` + HLbL `92` $\Rightarrow \Delta a_\mu \approx +19 \times 10^{-11}$ vs Fermilab+BNL 2023 `116592059(22) × 10⁻¹¹`).

---

## 4. Pillar 3 — Top-Quark Total Width $\Gamma_t$ ($t \to W^+ b$)

### 4.1 Pure Algebraic Phase-Space & Helicity Proofs (`LeptonGMinus2AndTopWidthBridge.lean`, §3)
- **Calculus-free Jeżabek–Kühn Monotonicity (`jk_phase_space_difference_identity`, `jk_phase_space_strictly_decreasing`):**
  With $y = M_W^2 / m_t^2 \in (0, 1)$, $f(y) = (1 - y)^2 (1 + 2y) = 1 - 3 y^2 + 2 y^3$ satisfies
  $$f(y_1) - f(y_2) = (y_2 - y_1)\bigl[2 y_1(1 - y_1) + 2 y_2(1 - y_2) + y_1(1 - y_2) + y_2(1 - y_1)\bigr],$$
  proving $0 < f(y) < 1$ and strict monotonicity $y_1 < y_2 \implies f(y_2) < f(y_1)$ over every ordered commutative ring.
- **Exact $\sqrt{2}$ Cancellation (`top_width_born_sqrt2_cancellation`), QCD Reduction (`top_width_qcd_correction_reduces_born`), & $W$-Helicity Fractions (`top_width_helicity_fractions_sum_one`):**
  Proves $0 < \Gamma_t^{\mathrm{NLO}} < \Gamma_t^{\mathrm{Born}}$, $f_0 + f_L = 1$, and longitudinal dominance $f_L < f_0$ for all $0 < y < 1/2$ (at QOU $y = 0.21696$: Born $f_0 = 0.6974$, $f_L = 0.3026$ vs ATLAS 2023 $f_0 = 0.684(15)$, $f_L = 0.318(9)$).

### 4.2 Certified 105-dps Predictions at QOU Zero-Fit Inputs (`PDG 2024: 1.42 +0.19/-0.15 GeV`, `CMS: 1.36 +0.14/-0.11 GeV`)

| Arm (`selected = "none"`) | $\Gamma_t$ (GeV) | Pull vs PDG 2024 | Pull vs CMS |
|---|---|---|---|
| Born ($m_b = 0$) | `1.47891` | `+0.31σ` | `+0.85σ` |
| Born (finite $m_b = 4.78\;\mathrm{GeV}$) | `1.47485` | `+0.29σ` | `+0.82σ` |
| Arm 1: Leading Jeżabek–Kühn 1L QCD (PDG Eq. 61.1) | **`1.3399`** (`1.3362` w/ $m_b$) | **`-0.53σ`** | **`-0.18σ`** |
| Arm 2: NNLO QCD (BCST 2004/05) + NLO EW (`1.0168`) + finite $m_b$ & off-shell $W$ | **`1.3249`** | **`-0.63σ`** | **`-0.32σ`** |
| Arm 3: NNNLO QCD + NLO EW (Chen–Chen–Guan–Ma 2026 `arXiv:2309.01937v2` Eq. 7) | **`1.3079`** | **`-0.75σ`** | **`-0.47σ`** |

---

## 5. Literature References

1. **Schwinger (1948):** J. Schwinger, Phys. Rev. **73** (1948) 416.
2. **Petermann (1957); Sommerfield (1957):** A. Petermann, Helv. Phys. Acta **30** (1957) 407; C. M. Sommerfield, Phys. Rev. **107** (1957) 328.
3. **Elend (1966):** H. H. Elend, Phys. Lett. **20** (1966) 682.
4. **Jackiw & Weinberg (1972); Fujikawa, Lee & Sanda (1972):** Phys. Rev. D **5** (1972) 2396; Phys. Rev. D **6** (1972) 2923.
5. **Jeżabek & Kühn (1989, 1993):** Nucl. Phys. B **314** (1989) 1–6; Phys. Rev. D **48** (1993) R1910.
6. **Denner & Sack (1991):** Nucl. Phys. B **358** (1991) 46–58.
7. **Li, Mendel & Samuel (1993):** G. Li, R. Mendel, and M. A. Samuel, Phys. Rev. D **47** (1993) 1723.
8. **Czarnecki, Krause & Marciano (1995, 1996):** Phys. Rev. D **52** (1995) R2619; Phys. Rev. Lett. **76** (1996) 3267.
9. **Laporta & Remiddi (1996):** Phys. Lett. B **379** (1996) 283–291.
10. **Czarnecki & Melnikov (1999); Blokland, Czarnecki, Ślusarczyk & Tkachov (2004, 2005):** Nucl. Phys. B **544** (1999) 520; Phys. Rev. Lett. **93** (2004) 062001 (`hep-ph/0404249`); Phys. Rev. D **71** (2005) 054004.
11. **Passera (2005):** M. Passera, J. Phys. G **31** (2005) R75 (`hep-ph/0411168`).
12. **Gnendiger, Stöckinger & Stöckinger-Kim (2013):** Phys. Rev. D **88** (2013) 053005.
13. **Laporta (2017):** S. Laporta, Phys. Lett. B **772** (2017) 232–238.
14. **Aoyama, Kinoshita & Nio (2019); Aoyama et al. (Muon $g-2$ Theory Initiative WP 2020):** Atoms **7** (2019) 28; Phys. Rept. **887** (2020) 1.
15. **Fan, Myers, Sukra & Gabrielse (2023):** Phys. Rev. Lett. **130** (2023) 071801.
16. **Muon $g-2$ Collaboration (Fermilab 2023):** D. P. Aguillard et al., Phys. Rev. Lett. **131** (2023) 161802.
17. **Chen, Chen, Guan & Ma (2026):** *Top-Quark Decay at NNNLO in QCD*, `arXiv:2309.01937v2`.
18. **PDG 2024 & ATLAS (2023):** S. Navas et al., Phys. Rev. D **110** (2024) 030001; ATLAS, Phys. Lett. B **843** (2023) 137829.
