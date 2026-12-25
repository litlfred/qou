# Audit: Gap #9 Wave-19 — Charged-Lepton Universality in Purely Leptonic Decays ($\mu \to e\bar\nu\nu$, $\tau \to e\bar\nu\nu$, $\tau \to \mu\bar\nu\nu$), Exact Phase-Space $f(x)$, Berman–Sirlin QED Radiative Sign & Pure-QOU $\tau_\tau$ Lifetime Closure

- **Date:** 2026-12-24
- **Branch:** `antigravity/gap9-wave19-leptonic-tau-mu-universality-and-lifetime-closure`
- **Lean Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/LeptonicTauMuUniversalityAndLifetimeBridge.lean` (pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]`, 12 theorems, `0 sorry`, `0` custom axioms, `0/0/0` lint)
- **Producer:** `computations/standard_model/leptonic_tau_mu_universality_and_lifetime_probe.py` (115-dps `flint.arb` + `mpmath` cross-check, 85-dps serialization, `0` float64, `0` `import math`, `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
- **Witness:** `computations/standard_model/leptonic-tau-mu-universality-and-lifetime-bridge.witness.json` (14/14 assertions passed)

---

## 1. Executive Summary & Unification Across 4 Merged QOU Witnesses

Wave-19 unites four merged zero-fit QOU witnesses (proton anchor, `fitted_parameters = 0`, `selected = "none"`):

1. **Master Atlas (`master-atlas-80dps.witness.json`):** Proton anchor $q_0$, $m_e$, $m_\mu / m_e$.
2. **`#18926` (`muon-lepton-radiative-bridge.witness.json`):** QOU Koide $m_\tau / m_e \implies m_\tau = 1776.96937\;\mathrm{MeV}$ (matching `#19007` to rel diff `2.77 × 10⁻⁸⁵`).
3. **`#18969` (`weak-running-and-tau-lifetime-bridge.witness.json`):** Promoted `σ = -1` $G_F = 1.166378768 \times 10^{-5}\;\mathrm{GeV}^{-2}$, Form C $1/\alpha_{\mathrm{EM}}(0) = 137.035999174$, running $1/\alpha(m_\mu) = 135.95765$, 2-loop ACFW $M_W = 80.35526\;\mathrm{GeV}$.
4. **`#19007` (`hadronic-tau-decay-rtau-bridge.witness.json`):** 4-loop FOPT hadronic $\tau$-decay ratio $R_\tau$ across all 3 QOU $\alpha_s$ arms (`QOU_upward_N52`, `QOU_typeB_mid`, `QOU_cks_comparison`) + colorless $N_c = 1$ counterfactual.

### Headline Results

- **Exact Phase-Space Function $f(x) = 1 - 8x + 8x^3 - x^4 - 12 x^2 \ln x$ & Universal Stage-`T2` Sandwich:**
  - Proved over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` that:
    - Padé `[2/2]` lower bound gives the exact monomial `(x^2 + 4x + 1) f(x) > (1 - x)^5 (1 + x) > 0`,
    - Elementary upper bound gives `1 - f(x) > x (x^3 + 2(1 - x)(1 + x)) > 0`,
    - Simpson's bound on `-\ln(u^2)` gives `3(1 + u) f'(u^2) < -12 (1 - u)^4 (u^3 + 5 u^2 + 8 u + 2) < 0` on ALL of $0 < x < 1$!
  - Evaluated at 115-dps (`max_flint_arb_rad = 1.40 × 10⁻¹⁰⁸`, `mpmath` match `2.27 × 10⁻⁸⁵`):
    - $f(x_{\tau\mu}) = \mathbf{0.972563249} < f(x_{\mu e}) = \mathbf{0.999812949} < f(x_{\tau e}) = \mathbf{0.999999338}$.
- **Berman–Sirlin 1-Loop + van Ritbergen–Stuart 2-Loop QED Radiative Shift & $W$-Propagator Boost:**
  - Proved `25 - 4 π^2 < 0` directly from `3 < π`: $q_1 = 25/4 - \pi^2 = \mathbf{-3.6196044} < 0$, yielding $\delta_{\mathrm{QED}}(\mu) = -4.200 \times 10^{-3}$ and $\delta_{\mathrm{QED}}(\tau) = -4.252 \times 10^{-3}$ (strictly lengthening both lifetimes!).
  - Exact 2-loop $q_2 = 6.742679334$ matches `#18969` to `3.25 × 10⁻⁸⁷`.
  - Tree-level $W$-propagator boost $\delta_W(\ell) = \frac{3}{5} m_\ell^2 / M_W^2$ is **`282.85×` larger for $\tau$** (`+2.934 × 10⁻⁴`) than for $\mu$ (`+1.037 × 10⁻⁶`).
- **Charged-Lepton Universality Locks & Muon Lifetime Cross-Check:**
  - Pure-QOU $\tau_\mu = \mathbf{2.1969821\;\mu\mathrm{s}}$ (**`+0.474σ`** vs MuLan 2011 `2.1969811(22) μs`).
  - Zero-fit universality $B(\tau \to \mu) / B(\tau \to e) = \mathbf{0.972564}$ (`-1.05σ` PDG, `-1.30σ` HFLAV).
  - Anchored to QOU Koide $m_\tau = 1776.969\;\mathrm{MeV}$ (with HFLAV 2024 `±0.0014` correlated uncertainties):
    - $g_\mu / g_e = \mathbf{1.00181}$ (`+1.29σ` vs 1; `0.06σ` vs HFLAV `1.0019(14)`),
    - $g_\tau / g_\mu = \mathbf{1.00072}$ (**`+0.51σ`** vs 1; `0.13σ` vs HFLAV `1.0009(14)`),
    - $g_\tau / g_e = \mathbf{1.00253}$ (`+1.81σ` vs 1; `0.12σ` vs HFLAV `1.0027(14)`),
    - Exact universality triangle closure $|(g_\tau/g_e) - (g_\tau/g_\mu)(g_\mu/g_e)| \le \mathbf{1.17 \times 10^{-114}}$!
  - Pure-leptonic $\tau_\tau(B_e^{\mathrm{HFLAV}} / \Gamma_e^{\mathrm{QOU}}) = \mathbf{290.719\;\mathrm{fs}}$ (**`+0.84σ`** vs PDG `290.3 ± 0.5 fs`).
- **Pure-QOU Zero-Fit $\tau_\tau$ Lifetime Closure Fusing `#19007` $R_\tau$ (`selected = "none"`):**
  - Fusing QOU $G_F$ + Koide $m_\tau$ + Form C $\alpha$ + `#19007` 4-loop FOPT $R_\tau$ (ZERO experimental $\tau$ inputs!):
    - **`QOU_upward_N52` (`FOPT_4L_pure_pert`):** $R_\tau = 3.632673$, $B_e = 0.178405$ (`+1.29σ`), **$\tau_\tau = \mathbf{291.184\;\mathrm{fs}}$ (`+0.304%`, `+1.77σ` vs PDG `290.3 ± 0.5 fs`)**!
    - **`QOU_typeB_mid` (`FOPT_4L_pure_pert`):** $R_\tau = 3.626538$, $\tau_\tau = \mathbf{291.503\;\mathrm{fs}}$ (`+0.414%`, `+2.41σ`).
    - **`QOU_cks_comparison` (`FOPT_4L_pure_pert`):** $R_\tau = 3.611340$, $\tau_\tau = \mathbf{292.296\;\mathrm{fs}}$ (`+0.688%`, `+3.99σ`).
    - **Colorless $N_c = 1$ counterfactual (`#19007`):** $R_\tau = 1.21089 \implies \tau_\tau = \mathbf{512.699\;\mathrm{fs}}$ (**`+444.8σ` excluded!**), certifying $N_c = 3$ color directly from the $\tau$ lifetime!

---

## 2. Quantitative Tables (`selected = "none"`, `fitted_parameters = 0`)

### Table A: Pure-QOU Zero-Fit $\tau_\tau$ Lifetime Closure Fusing `#19007` $R_\tau$

| `#19007` $\alpha_s$ Arm & Scheme | $\alpha_s(m_\tau)$ | $R_\tau$ (`#19007`) | $B_e^{\mathrm{QOU}}$ | $\tau_\tau^{\mathrm{QOU}}$ (fs) | Rel. Diff vs PDG | Pull vs PDG `290.3(5) fs` |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: |
| `QOU_upward_N52` (`FOPT_4L_pure_pert`) | `0.31310` | `3.632673` | `0.178405` | **`291.184`** | **`+0.304%`** | **`+1.77σ`** |
| `QOU_upward_N52` (`FOPT_4L_plus_OPE`) | `0.31310` | `3.599860` | `0.179455` | `292.898` | `+0.895%` | `+5.20σ` |
| `QOU_typeB_mid` (`FOPT_4L_pure_pert`) | `0.31118` | `3.626538` | `0.178600` | `291.503` | `+0.414%` | `+2.41σ` |
| `QOU_typeB_mid` (`FOPT_4L_plus_OPE`) | `0.31118` | `3.593673` | `0.179655` | `293.224` | `+1.007%` | `+5.85σ` |
| `QOU_cks_comparison` (`FOPT_4L_pure_pert`) | `0.30637` | `3.611340` | `0.179086` | `292.296` | `+0.688%` | `+3.99σ` |
| `QOU_cks_comparison` (`FOPT_4L_plus_OPE`) | `0.30637` | `3.578348` | `0.180151` | `294.033` | `+1.286%` | `+7.47σ` |
| Colorless counterfactual ($N_c = 1$) | `0.31310` | `1.210891` | `0.314124` | `512.699` | `+76.61%` | **`+444.8σ`** |
| **PDG / HFLAV 2024** | — | `3.6355(81)` | `0.17812(22)` | **`290.3(5)`** | — | — |

---

## 3. Formal Lean 4.24.0 Certification (`QOU.StandardModel.LeptonicTauMuUniversalityAndLifetimeBridge`)

All 12 theorems in `folio/quantum-observable-universe/lean/QOU/StandardModel/LeptonicTauMuUniversalityAndLifetimeBridge.lean` compile over pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]` (`0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 sorry`, `0` custom axioms, `0/0/0` lint):

1. `phase_space_rational_factorization`, `phase_space_lower_bound_identity`, `phase_space_strictly_positive`, `phase_space_strictly_less_than_one`, `phase_space_slope_strictly_negative`: Exact Padé `[2/2]` lower bound `(1-x)^5(1+x)/(x^2+4x+1) < f(x)`, upper bound `f(x) < 1 - x(x^3 + 2(1-x^2))`, and universal Simpson negative slope `f'(u^2) < -4(1-u)^4(u^3 + 5u^2 + 8u + 2)/(1+u) < 0` on all of `(0, 1)`.
2. `berman_sirlin_qed_radiative_strictly_negative`, `w_propagator_boost_strictly_positive_and_ordered`: Exact `3 < π => 25 - 4 π^2 < 0` negative QED shift and `m_mu < m_tau` $W$-propagator boost ordering.
3. `leptonic_fifth_power_gf_cancellation`, `tau_mu_over_e_universality_ordering`, `tau_lifetime_and_rtau_closure`, `tau_lifetime_strictly_decreases_with_rtau`, `wave19_concrete_witness`: Exact $G_F^2$ cancellation, universality ordering $B_\mu < B_e$, exact $\tau_\tau$–$R_\tau$ closure, monotonicity in $R_\tau$, and concrete `ℤ` witness.

---

## 4. Literature References

1. S. M. Berman, *"Radiative Corrections to Muon and Neutron Decay"*, Phys. Rev. **112**, 267–270 (1958).
2. T. Kinoshita & A. Sirlin, *"Radiative Corrections to Fermi Interactions"*, Phys. Rev. **113**, 1652–1660 (1959).
3. T. van Ritbergen & R. G. Stuart, *"Complete 2-Loop Quantum Electrodynamic Contributions to the Muon Lifetime in the Fermi Model"*, Phys. Rev. Lett. **82**, 488–491 (1999); Nucl. Phys. B **564**, 343–390 (2000).
4. W. J. Marciano & A. Sirlin, *"Electroweak Radiative Corrections to $\tau$ Decay"*, Phys. Rev. Lett. **61**, 1815–1818 (1988).
5. A. Pich, *"Precision Tau Physics"*, Prog. Part. Nucl. Phys. **75**, 41–85 (2014), arXiv:1310.7922.
6. D. M. Webber et al. (MuLan Collaboration), *"Measurement of the Positive Muon Lifetime and Determination of the Fermi Constant to Part-per-Million Precision"*, Phys. Rev. Lett. **106**, 041803 (2011).
7. K. Belous et al. (Belle Collaboration), *"Measurement of the $\tau$-Lepton Lifetime at Belle"*, Phys. Rev. Lett. **112**, 031801 (2014).
8. Y. Amhis et al. (HFLAV Collaboration), *"Averages of $b$-Hadron, $c$-Hadron, and $\tau$-Lepton Properties as of 2021"*, Phys. Rev. D **107**, 052008 (2023) & 2024 updates.
9. S. Navas et al. (Particle Data Group), *"Review of Particle Physics"*, Phys. Rev. D **110**, 030001 (2024).
