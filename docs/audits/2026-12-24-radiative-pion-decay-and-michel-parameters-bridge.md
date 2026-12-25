# Audit: Gap #9 Wave-11 — Radiative Pion Decay ($\pi^+ \to e^+ \nu_e \gamma$), Charged-Pion Polarizability ($\alpha_{E1}^{\pi^+}$) & Muon-Decay Michel Parameters (TWIST)

- **Date:** 2026-12-24
- **Branch:** `antigravity/gap9-wave11-radiative-pion-decay-and-michel-parameters`
- **Lean Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/RadiativePionDecayAndMichelParametersBridge.lean` (pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0/0/0` lint)
- **Producer:** `computations/standard_model/radiative_pion_decay_and_michel_parameters_bridge_probe.py` (115-dps `flint.arb` + `flint.acb.integral`, 85-dps serialization, `0` float64, `0` `import math`, `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
- **Witness:** `computations/standard_model/radiative-pion-decay-and-michel-parameters-bridge.witness.json` (14/14 assertions passed)

---

## 1. Executive Summary & Unification Across 5 Merged QOU Sectors

Wave-11 unites five previously merged zero-fit QOU witnesses (proton anchor, zero fitted parameters, `selected = "none"`):

1. **`#18963` (`pion-anomaly-decays-scattering.witness.json`):** Zero-fit pion decay scales $f_\pi^{\hbar_q} = 92.9656\;\mathrm{MeV}$ and $f_\pi^{\mathrm{GT,cav}} = 94.4980\;\mathrm{MeV}$, KSRF vector meson mass $m_\rho^{\mathrm{KSRF}} = 2\sqrt{2}\pi f_\pi$ ($826.071\;\mathrm{MeV}$ / $839.687\;\mathrm{MeV}$), and ABJ anomaly width $\Gamma(\pi^0 \to \gamma\gamma)$.
2. **`#18969` (`weak-running-and-tau-lifetime-bridge.witness.json`):** Zero-fit muon lifetime $\tau_\mu = 2.19698266\;\mu\mathrm{s}$ (`+0.71σ` vs PDG 2024), running $\alpha^{-1}(m_\mu) = 135.95765$, and $O(\alpha)$ Kinoshita–Sirlin radiative shift $\delta_{q_1} = -0.0042371866$.
3. **`#18992` / `#18950` (`proton-decay-and-seesaw-scale-bridge.witness.json`):** Custodial $SU(2)_R$ scale $M_R = 4.6286 \times 10^{10}\;\mathrm{GeV}$.
4. **Electroweak 2-Loop Bridge (`electroweak-precision-mw-and-zwidth-bridge.witness.json`):** $M_W = 80.35526\;\mathrm{GeV}$.
5. **Master Atlas (`master-atlas-80dps.witness.json`):** Form C Dyson–Bloch fine-structure constant $\alpha^{-1}(0) = 137.03599917\dots$ and pion masses $m_{\pi^+}, m_{\pi^0}$.

### Key Exact Structural & Quantitative Discoveries

- **Exact CVC–ABJ Squared Identity (Zero Non-Zero Hypotheses over Any `[CommRing R]`):**
  In PDG/PIBETA normalization ($F_V^{\mathrm{CVC}} = \frac{m_{\pi^+}}{4\sqrt{2}\pi^2 f_\pi}$), combining $32\pi^4 f_\pi^2 F_V^2 = m_{\pi^+}^2$ with the ABJ anomaly $64\pi^3 f_\pi^2 \Gamma(\pi^0 \to \gamma\gamma) = \alpha^2 m_{\pi^0}^3$ cancels $f_\pi^2$ identically over any commutative ring to yield
  $$\pi \alpha^2 m_{\pi^0}^3 F_V^2 = 2 m_{\pi^+}^2 \Gamma(\pi^0 \to \gamma\gamma)$$
  (and $4 m_{\pi^+}^2 \Gamma(\pi^0 \to \gamma\gamma)$ in Bryman–Depommier–Leroy normalization $F_V^{\mathrm{BDL}} = \sqrt{2}\,F_V$). Cross-certified directly against `#18963`'s `Gamma_Nc3_LO_85dps` to relative residual **`4.48 × 10⁻⁸⁶`**!
- **Exact QOU KSRF + Weinberg-Sum-Rule Cancellation $\gamma \equiv F_A / F_V = 1/2$ Identically:**
  Under Weinberg sum rules ($m_{a_1}^2 = 2 m_\rho^2$, $f_\rho^2 = 2 f_\pi^2$) and VMD low-energy constants ($L_9 = f_\pi^2 / (2 m_\rho^2)$, $L_{10} = -3 f_\pi^2 / (8 m_\rho^2) \implies L_9 + L_{10} = f_\pi^2 / (8 m_\rho^2)$), the axial-to-vector form-factor ratio is $\gamma_{\mathrm{WSR}} = 4\pi^2 f_\pi^2 / m_\rho^2$. Substituting QOU's `#18963` KSRF mass relation $m_\rho^2 = 8\pi^2 f_\pi^2$ cancels both $\pi^2$ and $f_\pi^2$ identically, proving:
  $$\gamma_{\mathrm{WSR+KSRF}} \equiv \frac{F_A}{F_V} = \frac{1}{2} = 0.50000000\dots$$
  independent of $f_\pi$, $m_\pi$, and $m_\rho$! Against PSI PIBETA's free-fit $\gamma = 0.461 \pm 0.031$, this exact QOU KSRF+WSR value lies at **`+1.27σ`**, improving on the PDG-$m_\rho$ VMD+WSR benchmark (`0.5568`, `+3.12σ`) by **`2.5×`**.
- **Exact Terent'ev (1973) + VMD/WSR Cancellation in Charged-Pion Polarizability $\alpha_{E1}^{\pi^+}$:**
  Substituting $\gamma_{\mathrm{WSR}}$ into Terent'ev's chiral relation $\alpha_{E1}^{\pi^+} = -\beta_{M1}^{\pi^+} = \frac{\alpha(\hbar c)^3}{8\pi^2 m_{\pi^+} f_\pi^2}\frac{F_A}{F_V}$ cancels $\pi^2$ and $f_\pi^2$ identically to yield $\alpha_{E1}^{\pi^+,\mathrm{WSR}} = \frac{\alpha(\hbar c)^3}{2 m_{\pi^+} m_\rho^2}$ (verified to `1.59 × 10⁻¹¹⁴` in Arb). At QOU's KSRF scale this gives **`2.9435 × 10⁻⁴ fm³`** (`+1.02σ` vs COMPASS 2015 `(2.0 ± 0.6 ± 0.7) × 10⁻⁴ fm³`); at $O(p^4)$ ChPT $L_9^r + L_{10}^r = 1.39 \times 10^{-3}$ it gives `2.5844 × 10⁻⁴ fm³` (`+0.63σ`).
- **Muon-Decay Michel Spectrum & Custodial $W_R$ Certification (TRIUMF TWIST):**
  Exact Stage-`T2` polynomial primitives prove $\int_0^1 x^2(4x - 3)\,dx = 0$ over any `[CommRing R]`, certifying both $\rho$-independence of the total decay rate and $\delta$-independence of the integrated forward–backward asymmetry $A_{\mathrm{FB}} = -\frac{1}{3} P_\mu \xi$ (also verified via `flint.acb.integral` across $\rho,\delta \in \{0, 1/2, 3/4, 1\}$ with max ball radius **`8.96 × 10⁻¹¹⁶`**). All four $V-A$ Michel parameters $(\rho = 3/4, \eta = 0, \xi = 1, \delta = 3/4)$ agree with TRIUMF TWIST / PDG within `1.44σ`, and QOU's custodial $SU(2)_R$ scale $M_R = 4.6286 \times 10^{10}\;\mathrm{GeV}$ suppresses the right-handed defect to
  $$1 - P_\mu \xi = 1 - \frac{P_\mu \xi \delta}{\rho} = 2\left(\frac{M_W}{M_R}\right)^4 = 1.8167 \times 10^{-35},$$
  certifying TWIST's 90% CL bound $P_\mu \xi \delta / \rho > 0.99909$ by **`31.70` orders of magnitude** (`5.01 × 10³¹×` below experimental reach).

---

## 2. Quantitative Multi-Arm Comparison (`selected = "none"`, `fitted_parameters = 0`)

### 2.1 Radiative Pion Decay $\pi^+ \to e^+ \nu_e \gamma$ & Polarizability $\alpha_{E1}^{\pi^+}$

| Arm | $f_\pi$ (MeV) | $m_\rho$ (MeV) | $F_V^{\mathrm{CVC}}(m_{\pi^+})$ (pull vs PIBETA) | $F_V^{\mathrm{CVC}}(m_{\pi^0})$ (pull vs PIBETA) | $F_A$ (rel vs PIBETA) | $\gamma = F_A/F_V$ (pull vs PIBETA) | $\alpha_{E1}^{\pi^+}$ ($10^{-4}\;\mathrm{fm}^3$, pull vs COMPASS) |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `arm1_qou_hbar_q_ksrf_wsr` | `92.9656` | `826.071` | `0.026890` (`+0.64σ`) | `0.026005` (**`+0.12σ`**) | `0.013445` (`+12.98%`) | **`0.500000`** (`+1.27σ`) | `2.9435` (`+1.02σ`) |
| `arm2_qou_hbar_q_pdg_mrho_wsr` | `92.9656` | `775.260` | `0.026890` (`+0.64σ`) | `0.026005` (`+0.12σ`) | `0.015265` (`+28.28%`) | `0.567688` (`+3.47σ`) | `3.3420` (`+1.46σ`) |
| `arm3_qou_GT_cav_ksrf_wsr` | `94.4980` | `839.687` | `0.026454` (`+0.38σ`) | `0.025584` (`-0.13σ`) | `0.013227` (`+11.15%`) | **`0.500000`** (`+1.27σ`) | `2.8488` (`+0.92σ`) |
| `arm4_qou_hbar_q_chpt_op4` | `92.9656` | $O(p^4)$ ChPT | `0.026890` (`+0.64σ`) | `0.026005` (`+0.12σ`) | `0.011805` (**`-0.80%`**) | `0.439000` (`-0.73σ`) | `2.5844` (**`+0.63σ`**) |
| `arm5_pdg_fpi_pdg_mrho_wsr` | `92.0700` | `775.260` | `0.027152` (`+0.80σ`) | `0.026258` (`+0.27σ`) | `0.015118` (`+27.04%`) | `0.556803` (`+3.12σ`) | `3.3420` (`+1.46σ`) |
| **Experiment (PIBETA / COMPASS)** | `92.07` | `775.26` | `0.0258 ± 0.0017` | `0.0259 ± 0.0005` (CVC) | `0.0119 ± 0.0001` | `0.461 ± 0.031` | `2.0 ± 0.6 ± 0.7` (`±0.922`) |

**Honest Physical Diagnosis:**
- For $F_V^{\mathrm{CVC}}$, both QOU $f_\pi$ scales agree cleanly with PSI PIBETA (`+0.12σ` to `+0.64σ`), and the `3.3%` $m_{\pi^+}$ vs $m_{\pi^0}$ isospin-breaking difference matches the well-known chiral ambiguity documented by Unterdorfer & Pichl (2008).
- For $F_A$ and $\gamma = F_A / F_V$, tree-level VMD+WSR with PDG $m_\rho$ overshoots PIBETA by `+27%` (`+3.12σ`) because $O(p^6)$ chiral loops and finite resonance widths reduce $L_9^r + L_{10}^r$ from the tree-level VMD value `1.76 × 10⁻³` down to `1.39 × 10⁻³`. Remarkably, QOU's KSRF mass relation $m_\rho^{\mathrm{KSRF}} = 2\sqrt{2}\pi f_\pi$ cuts this VMD overshoot by more than half (locking $\gamma = 1/2$ exactly, `+1.27σ`), while combining QOU's $f_\pi^{\hbar_q}$ with the standard $O(p^4)$ ChPT $L_9^r + L_{10}^r = 1.39 \times 10^{-3}$ reproduces PIBETA $F_A$ to `-0.80%` and COMPASS $\alpha_{E1}^{\pi^+}$ to `+0.63σ`.

### 2.2 Precision Muon-Decay Michel Parameters (TRIUMF TWIST & PDG 2024)

| Observable | QOU Zero-Fit ($V-A$ + Custodial $W_R$) | Experimental Benchmark | Pull / Margin |
| :--- | ---: | ---: | ---: |
| $\rho$ | `3/4 = 0.750000` | `0.74977 ± 0.00026` (TWIST 2011) | `+0.88σ` |
| $\delta$ | `3/4 = 0.750000` | `0.75049 ± 0.00034` (TWIST 2011) | `-1.44σ` |
| $P_\mu \xi$ | `1 - 1.8167 × 10⁻³⁵` | `1.00084 ± 0.00175` (TWIST 2011) | `-0.48σ` |
| $\eta$ | `0` | `-0.0036 ± 0.0069` (PDG 2024) | `+0.52σ` |
| $P_\mu \xi \delta / \rho$ | `1 - 1.8167 × 10⁻³⁵` | `> 0.99909` (90% CL, TWIST 2011) | **`31.70` orders inside bound** |
| $\delta_{\mathrm{KS}}^{(1)}(\alpha(m_\mu))$ | `-0.0042371866` | `#18969` upstream witness | diff `1.59 × 10⁻⁸⁷` |
| $\tau_\mu$ (`#18969`) | `2.19698266 μs` | `2.1969811 ± 0.0000022 μs` (PDG 2024) | `+0.71σ` |

---

## 3. Formal Lean 4.24.0 Certification (`QOU.StandardModel.RadiativePionDecayAndMichelParametersBridge`)

All 21 theorems in `folio/quantum-observable-universe/lean/QOU/StandardModel/RadiativePionDecayAndMichelParametersBridge.lean` compile over pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]` (`0 ℝ/ℂ`, `0 [Field]`, `0 sorry`, `0` custom axioms):

1. `michel_shape_prim_taylor`, `michel_iso_prim12_taylor`, `michel_aniso_prim12_taylor`: Exact finite-difference Taylor expansions certifying polynomial primitives of the Michel isotropic and anisotropic spectra over any `[CommRing R]`.
2. `michel_shape_integral_zero`, `michel_iso_integral_rho_independent`, `michel_aniso_integral_delta_independent`, `michel_integrated_asymmetry_ratio`: Exact vanishing of $\int_0^1 x^2(4x - 3)\,dx = 0$, proving $\rho$-independence of the total decay rate, $\delta$-independence of the integrated anisotropy, and the exact $3:1$ integrated ratio ($A_{\mathrm{FB}} = -\frac{1}{3} P_\mu \xi$).
3. `michel_endpoint_readout`, `michel_va_spectrum_forms`, `michel_va_iso_nonneg`: Exact $x = 1$ endpoint asymmetry $P_\mu \xi \delta / \rho$, exact $V-A$ spectrum forms $3 x^2 (3 - 2x) \ge 0$ and $3 x^2 (2x - 1)$ (zero crossing at $x = 1/2$).
4. `michel_va_identities`, `custodial_wr_michel_positivity_defect`, `custodial_wr_quartic_suppression_bound`: Exact $V-A$ bounds, Herczeg left-right positivity defect $1 - P_\mu \xi = 2(\zeta^2 + d_{LR}^2) \ge 0$ with $\zeta = 0$ protecting $\rho = 3/4$, and quartic $W_R$ suppression $K^4 M_W^4 \le M_R^4$.
5. `cvc_abj_squared_identity`, `cvc_abj_squared_identity_bdl`: Exact CVC–ABJ squared identities over any `[CommRing R]` without non-zero hypotheses.
6. `weinberg_sum_rules_a1_mass_sq`, `vmd_wsr_l9_plus_l10_identity`, `wsr_ksrf_gamma_exact_half`: Exact Weinberg sum rules ($m_{a_1}^2 = 2 m_\rho^2$), VMD $L_9 + L_{10} = f_\pi^2 / (8 m_\rho^2) > 0$, and exact KSRF+WSR cancellation $2\gamma = 1$.
7. `terentev_polarizability_positivity_iff`, `terentev_wsr_pi_fpi_cancellation`, `wave11_concrete_witness`: Exact Terent'ev sign equivalence $0 < \alpha_{E1} \iff 0 < F_A$, exact cancellation of $\pi^2$ and $f_\pi^2$ yielding $2 m_\pi m_\rho^2 \alpha_{E1} = \alpha$, and concrete `ℤ` non-vacuity witness.

---

## 4. Literature References

1. M. Bychkov et al. (PIBETA Collaboration), *"New Precise Measurement of the Pion Weak Form Factors in $\pi^+ \to e^+ \nu \gamma$ Decay"*, Phys. Rev. Lett. **103**, 051802 (2009), arXiv:0804.1815.
2. E. Frlež et al. (PIBETA Collaboration), *"Precise Measurement of the Pion Axial Form Factor in the $\pi^+ \to e^+ \nu \gamma$ Decay"*, Phys. Rev. Lett. **93**, 181803 (2004).
3. D. A. Bryman, P. Depommier & C. Leroy, *"$\pi \to e\nu$, $\pi \to e\nu\gamma$ Decays and Related Processes"*, Phys. Rep. **88**, 151–205 (1982).
4. R. Unterdorfer & H. Pichl, *"On the Radiative Pion Decay"*, Eur. Phys. J. C **55**, 273–283 (2008), arXiv:0801.2482.
5. G. Ecker, J. Gasser, A. Pich & E. de Rafael, *"The Role of Resonances in Chiral Perturbation Theory"*, Nucl. Phys. B **321**, 311–342 (1989).
6. S. Weinberg, *"Precise Relations between the Spectra of Vector and Axial-Vector Mesons"*, Phys. Rev. Lett. **18**, 507–509 (1967).
7. M. V. Terent'ev, *"Pion Polarizability, Virtual Compton Effect, and the Decay $\pi \to e\nu\gamma$"*, Sov. J. Nucl. Phys. **16**, 87 (1973) [Yad. Fiz. **16**, 162 (1972)].
8. C. Adolph et al. (COMPASS Collaboration), *"Measurement of the Charged-Pion Polarizability"*, Phys. Rev. Lett. **114**, 062002 (2015), arXiv:1405.6377.
9. L. Michel, *"Interaction between Four Half-Spin Particles and the Decay of the $\mu$-Meson"*, Proc. Phys. Soc. A **63**, 514 (1950).
10. T. Kinoshita & A. Sirlin, *"Radiative Corrections to Fermi Interactions"*, Phys. Rev. **113**, 1652 (1959); *"Muon Decay with Parity Nonconserving Interactions and Radiative Corrections in the Two-Component Theory"*, Phys. Rev. **107**, 593 (1957).
11. R. Bayes et al. (TWIST Collaboration), *"Experimental Constraints on Left-Right Symmetric Models from Muon Decay"*, Phys. Rev. Lett. **106**, 041804 (2011); *"Measurement of the $\rho$ and $\delta$ Parameters in Muon Decay"*, Phys. Rev. D **85**, 092013 (2012).
12. J. F. Bueno et al. (TWIST Collaboration), *"Precise Measurement of Parity Violation in Polarized Muon Decay"*, Phys. Rev. D **84**, 032005 (2011).
13. P. Herczeg, *"On Muon Decay in Left-Right-Symmetric Electroweak Models"*, Phys. Rev. D **34**, 3449–3456 (1986).
14. S. Navas et al. (Particle Data Group), *"Review of Particle Physics"*, Phys. Rev. D **110**, 030001 (2024).
