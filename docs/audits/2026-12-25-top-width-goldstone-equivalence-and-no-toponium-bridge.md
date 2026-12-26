# Gap #9 Wave-23 Audit: Zero-Fit Top-Quark Total Width, Goldstone-Equivalence Enhancement ($F_0 > 1/2$), `99.83%` Third-Row CKM Completeness & Ultra-Short $\tau_t < \tau_{\mathrm{had}}$ No-Toponium Bridge

- **Date:** 2026-12-25
- **Lean 4.24.0 Module:** [`QOU.StandardModel.TopWidthGoldstoneEquivalenceAndNoToponiumBridge`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/TopWidthGoldstoneEquivalenceAndNoToponiumBridge.lean) (registered in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean))
- **Certified Probe (115/85 dps):** [`computations/standard_model/top_width_goldstone_equivalence_and_no_toponium_probe.py`](../../computations/standard_model/top_width_goldstone_equivalence_and_no_toponium_probe.py)
- **Witness:** [`computations/standard_model/top-width-goldstone-equivalence-and-no-toponium-bridge.witness.json`](../../computations/standard_model/top-width-goldstone-equivalence-and-no-toponium-bridge.witness.json)
- **Zero-Fit Compliance:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`, `0` `float64`, `0` `import math`, `0` numerical quadrature, `0` precision-mutation tokens, max `flint.arb` radius `2.03e-112`, max 115-dps `flint.arb` vs `mpmath` difference `3.39e-105`.

---

## 1. Upstream Zero-Fit QOU Inputs Fused

| Quantity | Value (QOU Zero-Fit) | Upstream Merged Witness |
| --- | --- | --- |
| Proton-pinned $q_0$ | `1.1099785827513808...` | `top-helicity-and-w-boson-decays-bridge.witness.json` (`#19040`) |
| Promoted custodial $v_{\mathrm{weak}}$ (`σ = -1`) | `246.21964360 GeV` | `#18946` / `#19040` |
| Fermi constant $G_F = (\sqrt{2}\,v^2)^{-1}$ | `1.166378768e-5 GeV⁻²` | `#18946` / `#19040` |
| 2-loop electroweak $M_W$ | `80.35526046 GeV` | `#18954` / `#19081` / `#19040` |
| 2-loop pole top mass $m_t^{\mathrm{pole}}$ | `172.51353892 GeV` | `#18944` / `#19040` |
| 2-loop pole bottom mass $m_b^{\mathrm{pole,2L}}$ | `4.67824122 GeV` | `heavy-baryon-hqet-rlambdac-bridge.witness.json` (`#18997`) |
| 4-loop QCD coupling $\alpha_s(m_t^{\mathrm{pole}}, n_f=5)$ | `0.10760674` | `qcd-running-alpha-s-and-r-ratio-bridge.witness.json` (`#18996`) |
| 3rd-row CKM moduli $(|V_{td}|, |V_{ts}|, |V_{tb}|)$ | All 6 QOU CKM arms | `bring-curve-cp-and-heavy-quark-bridge.witness.json` (`#19059` / `#19103`) |

Dimensionless squared mass ratios: $y = M_W^2 / m_t^2 = 0.21696129$, $z_b^{\mathrm{QOU}} = (m_b^{\mathrm{pole,2L}}/m_t)^2 = 7.3539 \times 10^{-4}$.

---

## 2. Pure Stage-`T2` Lean 4.24.0 Algebraic Certifications

All theorems in `QOU/StandardModel/TopWidthGoldstoneEquivalenceAndNoToponiumBridge.lean` are proved over arbitrary `[CommRing R]` or `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0 [Field]`, `0 Matrix`, `0 Classical`, `0 ℝ/ℂ/ℚ`, `0` custom axioms, `0/0/0` lint):

1. **Goldstone-Equivalence Phase-Space Split & Ceiling:**
   - `top_phase_space_goldstone_split`: $P(x) = (1 - x)^2(1 + 2x) = (1 - x)^2 + (1 - x)^2(2x)$ cleanly separates longitudinal Goldstone $W_L$ from transverse $W_-$.
   - `top_phase_space_ceiling_identity` & `top_phase_space_strict_bounds`: $1 - P(x) = x^2(3 - 2x) \implies 0 < P(x) < 1$ for $0 < x < 1$.
   - `top_phase_space_diff_identity` & `top_phase_space_strictly_decreasing`: Zero-calculus proof that $P(x_1) - P(x_2) = (x_2 - x_1)[2x_1(1-x_1) + 2x_2(1-x_2) + x_1(1-x_2) + x_2(1-x_1)] > 0$ on $0 < x_1 < x_2 < 1$.
   - `helicity_fractions_sum_one_cleared` & `goldstone_dominance_iff_threshold`: $F_0 + F_L = 1$, and $F_L < F_0 \iff 1 < 2 F_0 \iff 2 M_W^2 < m_t^2$.
   - `born_width_gf_vev_equivalence_cleared`, `goldstone_cubic_ceiling_gap_cleared`, `finite_mb_strictly_reduces_kallen`: Cleared equivalence of $G_F$ and $v_{\mathrm{weak}}$ Born widths, exact $x^2(3-2x)$ suppression below the pure Goldstone cubic ceiling $m_t^3/(16\pi v^2)$, and strict Källén suppression for $0 < z < 2(1+y)$.
2. **Third-Row CKM Completeness (`R_b^top`):**
   - `ckm_row3_rb_top_identity`, `ckm_row3_rb_strict_floor`, `ckm_row3_total_width_invariance`: $|V_{td}|^2 + |V_{ts}|^2 + |V_{tb}|^2 = 1 \implies R_b^{\mathrm{top}} = |V_{tb}|^2$, $500(|V_{td}|^2 + |V_{ts}|^2) < 1 \implies R_b^{\mathrm{top}} > 499/500 = 0.998$, and $\Gamma_d + \Gamma_s + \Gamma_b = \Gamma_0$ identically.
3. **Exact NLO QCD Suppression Sign & Softening Sandwich:**
   - `jezabek_kuhn_asymptotic_factor_positive`: $3 < \pi \implies 0 < 4\pi^2 - 15$, certifying $f_{\mathrm{JK}}(0) = \frac{2\pi^2}{3} - \frac{5}{2} > 0$.
   - `nlo_qcd_strictly_reduces_top_width` & `nlo_qcd_finite_mw_softening_sandwich`: $0 < f_{\mathrm{JK}}(y) < f_{\mathrm{JK}}(0) \implies \Gamma_t^{\mathrm{NLO,asym}} < \Gamma_t^{\mathrm{NLO,exact}} < \Gamma_t^{(0)}$ strictly.
4. **No-Toponium Hadronization Equivalence & Fadin–Khoze Washout:**
   - `no_toponium_lifetime_iff_width` & `no_toponium_factor_k_separation`: $K \Lambda_{\mathrm{QCD}} < \Gamma_t \iff K \tau_t < \tau_{\mathrm{had}}$ for any $K > 0$.
   - `fadin_khoze_toponium_washout_iff`: $\Delta E_{2S-1S} < 2\Gamma_t \iff 3 m_t (C_F \alpha_s)^2 < 32 \Gamma_t$.
   - `concrete_top_goldstone_and_no_toponium_int_witness`: Concrete $\mathbb{Z}$ witness at QOU MeV scales verifying simultaneously $2(80355)^2 < 172514^2$, $5(250) < 1325$, and $1440 < 2(1325)$.

---

## 3. Quantitative Zero-Fit Results (115/85 dps)

### 3.1 Multi-Order Top-Quark Width $\Gamma_t$ Ladder (Reference Arm: `stage3_wave15_ribbon_framed_ad`)

| Perturbative Order / Arm | $\Gamma_t$ (GeV) | Shift vs Prior | Post-Hoc Pulls / Notes |
| --- | ---: | ---: | --- |
| Pure Goldstone cubic ceiling $m_t^3|V_{tb}|^2/(16\pi v^2)$ | `1.682094` | — | $M_W \to 0$ limit ($P(0) = 1$) |
| Born ($m_b = 0$) | `1.478912` | `-12.079%` | $P(y) = 0.879209$; matches `v_weak` vs `G_F` to `< 1e-84` |
| Born (QOU $m_b^{\mathrm{pole,2L}} = 4.678\;\mathrm{GeV}$) | `1.475029` | `-0.263%` | Strict Källén suppression (`PDG m_b = 4.78 GeV`: `1.474858`) |
| NLO QCD asymptotic ($y \to 0$, $f_{\mathrm{JK}}(0) = 4.0797$) | `1.341137` | `-9.316%` | Strict lower edge of NLO softening sandwich |
| **NLO QCD exact finite-$M_W$** ($f_{\mathrm{JK}}(y) = 3.7566$, $m_b = 0$) | `1.352049` | `-8.578%` | Matches `#19040` FGKM Eq. (14) to `< 1e-82` |
| NLO QCD exact finite-$M_W$ + QOU $m_b$ | `1.348499` | `-0.263%` | Exact finite-$M_W$ + finite-$m_b$ NLO QCD |
| NNLO QCD (BCST/GLZ, $\delta_{\mathrm{QCD}}^{(2)} = -1.586\%$) | `1.325103` | `-1.735%` | 2-loop QCD reduction |
| NNLO QCD + NLO EW (Denner–Sack $K_{\mathrm{EW}} = 1.0168$) | `1.347365` | `+1.680%` | On-shell $W$ total width (`-0.11σ` CMS, `-0.48σ` PDG) |
| **NNLO QCD + NLO EW + Off-Shell $W$ ($K_W = 0.9846$)** | **`1.326616`** | `-1.540%` | **`-0.082%` vs SM `1.3277 GeV`, `-0.30σ` CMS, `-0.62σ` PDG** |

Across all 3 QOU 4-loop $\alpha_s(m_t)$ arms (`#18996`), $\Gamma_t^{\mathrm{NNLO+EW+offshell}}$ spans only `1.32662 – 1.32779 GeV` (`-0.30σ` to `-0.29σ` vs CMS `1.36 +0.14/-0.11 GeV`).

### 3.2 Exact Goldstone-Equivalence Helicity Lock

- Threshold parameter $2 M_W^2 / m_t^2 = 0.4339226 < 1 \implies$ Born longitudinal Goldstone dominance **$F_0 = 0.6973877 > 1/2 > F_L = 0.3026123$** ($F_0 / F_L = 2.3046\times$, exact cross-witness match to `#19040` to `< 1e-82`).
- Cross-linked NLO QCD FGKM (`#19040`): $F_0^{\mathrm{NLO}} = 0.6898567$ (**`-0.22σ`** vs ATLAS+CMS `0.693 ± 0.014`).

### 3.3 Third-Row CKM Completeness Across ALL 6 QOU CKM Arms

| QOU CKM Arm | $|V_{tb}|$ | $R_b^{\mathrm{top}} = |V_{tb}|^2$ (%) | $\mathcal{B}(t \to sW)$ | $\mathcal{B}(t \to dW)$ | $\Gamma(t\to bW)$ (GeV) | CMS $R_b^{\mathrm{top}}$ Pull |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `stage2_wave14_jm_h5_unframed` | `0.99918937` | `99.8379%` | `1.560e-3` | `6.052e-5` | `1.326615` | `-0.49σ` |
| `stage3_wave15_ribbon_framed_ad` | `0.99918978` | `99.8380%` | `1.553e-3` | `6.658e-5` | `1.326616` | `-0.49σ` |
| `stage3_wave15_asym_iwahori_ad` | `0.99918977` | `99.8380%` | `1.553e-3` | `6.641e-5` | `1.326616` | `-0.49σ` |
| `stage3_wave15_ribbon_down_sector` | `0.99916458` | `99.8330%` | `1.603e-3` | `6.746e-5` | `1.326549` | `-0.49σ` |
| `stage3_wave15_ribbon_down_and_cu` | `0.99910074` | `99.8202%` | `1.724e-3` | `7.389e-5` | `1.326379` | `-0.49σ` |
| `stage3_wave15_p7_chiral_non_n40` | `0.99918978` | `99.8380%` | `1.553e-3` | `6.656e-5` | `1.326616` | `-0.49σ` |

All 6 arms satisfy third-row unitarity to `< 1e-80` and exceed `99.82%` (vs CMS `1.014 ± 0.032`).

### 3.4 Ultra-Short Lifetime $\tau_t < \tau_{\mathrm{had}}$ & Fadin–Khoze Coulombic Washout

- **Top lifetime:** $\tau_t = \hbar / \Gamma_t = 4.96159 \times 10^{-25}\;\mathrm{s} = 0.49616\;\mathrm{ys}$ (half a yoctosecond).
- **Hadronization separation $\Gamma_t / \Lambda_{\mathrm{QCD}} = \tau_{\mathrm{had}} / \tau_t$:**
  - $\Lambda_{\mathrm{QCD}} = 210\;\mathrm{MeV}$ ($\overline{\mathrm{MS}}, n_f = 5$): $\tau_{\mathrm{had}} = 3.134 \times 10^{-24}\;\mathrm{s}$ $\implies$ **`6.317×`** faster than hadronization.
  - $\Lambda_{\mathrm{QCD}} = 250\;\mathrm{MeV}$ (canonical): $\tau_{\mathrm{had}} = 2.633 \times 10^{-24}\;\mathrm{s}$ $\implies$ **`5.306×`** faster than hadronization.
  - $\Lambda_{\mathrm{QCD}} = 300\;\mathrm{MeV}$ (upper): $\tau_{\mathrm{had}} = 2.194 \times 10^{-24}\;\mathrm{s}$ $\implies$ **`4.422×`** faster than hadronization.
- **Fadin–Khoze (1987) `2S–1S` Toponium Washout ($\Gamma_{t\bar t} = 2\Gamma_t = 2.6532\;\mathrm{GeV}$):**
  - At $\mu = m_t$ ($\alpha_s = 0.10761$): $E_{1S} = 0.888\;\mathrm{GeV}$, $\Delta E_{2S-1S} = 0.666\;\mathrm{GeV}$ $\implies$ $2\Gamma_t / \Delta E_{2S-1S} = 3.985\times$.
  - At self-consistent 4-loop Bohr scale $\mu_B = \frac{1}{2} m_t C_F \alpha_s(\mu_B) = 18.013\;\mathrm{GeV}$ ($\alpha_s(\mu_B) = 0.15663$): $E_{1S} = 1.881\;\mathrm{GeV}$, $\Delta E_{2S-1S} = 1.411\;\mathrm{GeV}$ $\implies$ **$2\Gamma_t / \Delta E_{2S-1S} = 1.881\times$** — proving discrete toponium resonances dissolve into a broad $t\bar t$ threshold enhancement even at the stronger Bohr coupling.

---

## 4. Literature References

1. M. Jeżabek and J. H. Kühn, *QCD corrections to semileptonic decays of heavy quarks*, Nucl. Phys. B **314**, 1 (1989).
2. V. S. Fadin and V. A. Khoze, *Threshold behavior of heavy top production in $e^+e^-$ collisions*, JETP Lett. **46**, 525 (1987).
3. A. Denner and T. Sack, *The top width*, Nucl. Phys. B **358**, 46 (1991).
4. M. Fischer, S. Groote, J. G. Körner, and M. C. Mauser, *Complete angular analysis of polarized top decay at $O(\alpha_s)$*, Phys. Rev. D **63**, 031501 (2001).
5. I. R. Blokland, A. Czarnecki, M. Ślusarczyk, and F. Tkachov, *Next-to-next-to-leading order calculations for heavy-to-light decays*, Phys. Rev. D **71**, 054004 (2005).
6. J. Gao, C. S. Li, and H. X. Zhu, *Top quark decay at next-to-next-to-leading order in QCD*, Phys. Rev. Lett. **110**, 042001 (2013).
7. CMS Collaboration, *Measurement of the ratio $\mathcal{B}(t \to Wb)/\mathcal{B}(t \to Wq)$ in $pp$ collisions at $\sqrt{s} = 8\;\mathrm{TeV}$*, Phys. Lett. B **736**, 33 (2014); *Measurement of the top quark decay width*, Eur. Phys. J. C **80**, 658 (2020).
8. ATLAS and CMS Collaborations, *Combination of the $W$ boson polarization measurements in top quark decays using ATLAS and CMS data at $\sqrt{s} = 8\;\mathrm{TeV}$*, JHEP **08** (2020) 051.
9. Particle Data Group (S. Navas et al.), *Review of Particle Physics*, Phys. Rev. D **110**, 030001 (2024).
