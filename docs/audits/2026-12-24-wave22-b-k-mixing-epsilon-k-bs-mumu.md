# Wave 22 Audit: Zero-Fit Neutral Meson Mixing ($\Delta m_{B_d}, \Delta m_{B_s}$), Indirect CP Violation $|\varepsilon_K|$ & Rare Decay $\mathrm{BR}(B_s \to \mu^+\mu^-)$

- **Date:** 2026-12-24
- **Scope:** Uniting QOU's Bring-curve CKM matrix (`#18921`, `#18944`), 2-loop `m_t(m_t) = 163.4125 GeV` & `m_c(m_c) = 1.2757 GeV` (`#18944`), promoted `σ = -1` Fermi constant `G_F = 1.166379 × 10^{-5} GeV^{-2}` (`#18946`), and 2-loop `M_W = 80.35526 GeV` (`#18954`) in zero-fit Standard Model $\Delta F = 2$ & $\Delta F = 1$ FCNC predictions.
- **Lean module (Stage `T2`, `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0` `transcendental-boundary` hits):**
  [`folio/quantum-observable-universe/lean/QOU/StandardModel/BMixingAndRareDecayFCNCBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BMixingAndRareDecayFCNCBridge.lean)
- **85-dps certified probe & witness (`python-flint` 384-bit ball arithmetic + `mpmath` 100-dps cross-check, `q0Anchor = "proton"`):**
  [`computations/standard_model/b_mixing_and_rare_decay_fcnc_bridge_probe.py`](../../computations/standard_model/b_mixing_and_rare_decay_fcnc_bridge_probe.py) → `computations/standard_model/b-mixing-and-rare-decay-fcnc-bridge.witness.json`
- **Epistemic protocol:** `free_parameters = 0`, `selected = "none"`, all FLAG 2024 / PDG 2024 / HFLAV 2024 hadronic & experimental parameters strictly isolated in `comparison_boundary_experimental`, zero float64 arithmetic, zero quadrature.

---

## 1. Executive Summary

### 1.1 Exact Inami–Lim Loop Functions & Universal Rational Bounds
- At QOU's zero-fit electroweak + top ratio $x_t = (m_t(m_t)/M_W)^2 = 4.135634$:
  $$S_0(x_t) = 2.321040, \qquad Y_0(x_t) = 0.948430, \qquad S_0(x_c) = 2.5200 \times 10^{-4}, \qquad S_0(x_c, x_t) = 2.2287 \times 10^{-3}.$$
- **Stage-`T2` Universal Rational Bounds (`inamiLim_universal_rational_lower_bounds`, `inamiLim_Y0_upper_envelope`):** Using ONLY the elementary logarithm inequality $2(x - 1) \le (x + 1) \ln x$ for $x > 1$, we prove over `[IsStrictOrderedRing R]` that BOTH Inami–Lim functions share the exact rational lower envelope up to a factor of 2:
  $$S_0(x) \ge \frac{x(x + 4)}{4(x + 1)} > 0, \qquad \frac{x}{8} < \frac{x(x + 4)}{8(x + 1)} \le Y_0(x) \le \frac{x}{2},$$
  plus exact removable-singularity limits $S_0(1) = 3/4$, $Y_0(1) = 5/16$ (`inamiLim_removable_singularity_limits_at_one`) and heavy-top asymptotic decompositions (`inamiLim_S0_asymptotic_x_over_4_decomposition`, `inamiLim_Y0_asymptotic_x_over_8_decomposition`).

### 1.2 Buras (2003) Universal `|V_cb|`- and `f_{Bs}`-Free Ratio
- `buras_double_cancellation_cleared` proves over `[CommRing R]` that in $\overline{\mathrm{BR}}(B_s \to \mu^+\mu^-) / \Delta m_{B_s}$, ALL THREE factors $|V_{tb} V_{ts}^*|^2$, $f_{B_s}^2$, and $m_{B_s}$ cancel identically:
  $$\frac{\overline{\mathrm{BR}}(B_s \to \mu^+\mu^-)}{\Delta m_{B_s}} = 1.9571 \times 10^{-10}\;\mathrm{ps}$$
  across ALL six Wave 18 CKM arms identically!
- Normalized to PDG $\Delta m_{B_s} = 17.765\;\mathrm{ps}^{-1}$, QOU's universal electroweak/top prediction is:
  $$\overline{\mathrm{BR}}(B_s \to \mu^+\mu^-)_{\mathrm{Buras}} = \mathbf{3.477 \times 10^{-9}} \quad (\mathbf{+0.84\sigma}\text{ vs PDG } 3.09^{+0.46}_{-0.43} \times 10^{-9},\; \mathbf{+0.51\sigma}\text{ vs HFLAV } 3.34 \pm 0.27 \times 10^{-9})!$$

---

## 2. Zero-Fit FCNC Predictions Across All 6 Wave 18 CKM Arms (`selected = "none"`)

| Wave 18 CKM Arm | $\Delta m_{B_s}$ ($\mathrm{ps}^{-1}$) | Rel. err | $\Delta m_{B_d}$ ($\mathrm{ps}^{-1}$) | Rel. err | $\Delta m_{B_s}/\Delta m_{B_d}$ | Rel. err | $\overline{\mathrm{BR}}(B_s \to \mu^+\mu^-)$ | $|\varepsilon_K|$ ($10^{-3}$) | Rel. err |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| **PDG 2024 / HFLAV** | **17.765** | — | **0.5069** | — | **35.046** | — | **3.09 / 3.34 $\times 10^{-9}$** | **2.228** | — |
| Stage 2 (unframed) | 18.088 | `+1.82%` | 0.4654 | `-8.18%` | 38.241 | `+9.12%` | $3.540 \times 10^{-9}$ | 1.687 | `-24.26%` |
| **Stage 3A (ribbon $a_d$)** | **18.009** | **`+1.37%`** | **0.5121** | **`+1.02%`** | **34.607** | **`-1.25%`** | **$3.524 \times 10^{-9}$** (`+0.94σ`) | 1.817 | `-18.46%` |
| **Stage 3B (asym Iwahori)** | **18.011** | **`+1.38%`** | **0.5108** | **`+0.76%`** | **34.698** | **`-0.99%`** | **$3.525 \times 10^{-9}$** (`+0.95σ`) | 1.813 | `-18.62%` |
| **Stage 3C (down ribbon)** | 18.581 | `+4.59%` | 0.5188 | `+2.35%` | **35.241** | **`+0.56%`** | $3.637 \times 10^{-9}$ | 1.925 | `-13.62%` |
| **Stage 3D (down + $c_u$)** | 19.983 | `+12.49%` | 0.5682 | `+12.09%` | 34.606 | `-1.26%` | $3.911 \times 10^{-9}$ | **2.180** | **`-2.16%`** |
| **Stage 3F ($P_7$ chiral)** | **18.009** | **`+1.37%`** | **0.5119** | **`+0.99%`** | **34.617** | **`-1.23%`** | **$3.525 \times 10^{-9}$** (`+0.94σ`) | 1.816 | `-18.48%` |

- **Honest `|V_cb|` Quadratic-vs-Quartic Correlation (`vcb_quadratic_vs_quartic_scaling_dichotomy`):** Stage 3A/3B/3F hit $\Delta m_{B_s}$ (`+1.37%`), $\Delta m_{B_d}$ (`+0.76%`–`+1.02%`), $\Delta m_{B_s}/\Delta m_{B_d}$ (`-0.99%` to `-1.25%`), and $\overline{\mathrm{BR}}(B_s \to \mu^+\mu^-)$ (`+0.94σ` PDG / `+0.68σ` HFLAV) simultaneously inside `1σ` of FLAG 2024 hadronic uncertainties (`±5.8%`, `±8%`), while Stage 3D's `+4.8%` larger $|V_{cb}|$ lifts $|\varepsilon_K| \propto |V_{cb}|^4$ directly to **`2.180 × 10^{-3}` (`-2.16%`)** at the cost of `+12%` on $\Delta m_{B_q}$ — the exact textbook Buras–Guadagnoli $|V_{cb}|^2$ vs $|V_{cb}|^4$ correlation!

---

## 3. Literature & Corpus References

1. T. Inami and C. S. Lim, *Effects of superheavy quarks and leptons in low-energy weak processes $K_L \to \mu\bar\mu$, $K^+ \to \pi^+\nu\bar\nu$ and $K^0 \leftrightarrow \bar K^0$*, Prog. Theor. Phys. **65** (1981) 297–314 [Erratum **65** (1981) 1772].
2. A. J. Buras, M. Jamin, and P. H. Weisz, *Leading and next-to-leading QCD corrections to $\varepsilon$-parameter and $B^0-\bar B^0$ mixing in the presence of a heavy top quark*, Nucl. Phys. B **347** (1990) 491–536.
3. A. J. Buras, *Relations between $\Delta M_{s,d}$ and $B_{s,d} \to \mu\bar\mu$ in models with minimal flavor violation*, Phys. Lett. B **566** (2003) 115–119.
4. A. J. Buras and D. Guadagnoli, *Correlations among new CP violating effects in $\Delta F = 2$ observables*, Phys. Rev. D **78** (2008) 033005.
5. C. Bobeth, M. Gorbahn, T. Hermann, M. Misiak, E. Stamou, and M. Steinhauser, *$B_{s,d} \to \ell^+\ell^-$ in the Standard Model with reduced theoretical uncertainty*, Phys. Rev. Lett. **112** (2014) 101801.
6. J. Brod and M. Gorbahn, *Next-to-next-to-leading-order charm-quark contribution to the CP violation parameter $\varepsilon_K$ and $\Delta M_K$*, Phys. Rev. Lett. **108** (2012) 121801; J. Brod, M. Gorbahn, and E. Stamou, *Standard-Model prediction of $\varepsilon_K$ with manifest quark-mixing unitarity*, Phys. Rev. Lett. **125** (2020) 171803.
7. FLAG 2024 (Y. Aoki et al.), *FLAG Review 2024*, arXiv:2411.04268.
8. Particle Data Group (S. Navas et al.), *Review of Particle Physics*, Phys. Rev. D **110** (2024) 030001; HFLAV 2024 averages.
9. QOU antecedents: `#18921` (`BringCurveCKMClosure`), `#18944` (`BringCurveCPAndHeavyQuarkBridge`), `#18946` (promoted $\sigma = -1$ $G_F$), and `#18954` (`electroweak-precision-mw-and-zwidth-bridge`).
