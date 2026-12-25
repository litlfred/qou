# Audit: Wave-11 Zero-Fit Dimension-6 Proton Decay ($\tau(p \to e^+ \pi^0)$), Type-I Seesaw & Davidson–Ibarra Leptogenesis at $(M_R, M_U)$

- **Date:** 2026-12-24
- **Branch:** `antigravity/ew-wave11-proton-decay-and-seesaw-scale`
- **Lean Module (Stage-T2 `[CommRing R]`):** [`folio/quantum-observable-universe/lean/QOU/StandardModel/ProtonDecayAndSeesawScaleBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/ProtonDecayAndSeesawScaleBridge.lean) (registered in `QOU.lean`; `17/17` theorems, `0 sorry`, standard axioms only)
- **Certified Producer & Witness (`105`-dps `flint.arb`, `85`-dps output, `20/20` passed):**
  - [`computations/standard_model/proton_decay_and_seesaw_scale_bridge_probe.py`](../../computations/standard_model/proton_decay_and_seesaw_scale_bridge_probe.py)
  - [`computations/standard_model/proton-decay-and-seesaw-scale-bridge.witness.json`](../../computations/standard_model/proton-decay-and-seesaw-scale-bridge.witness.json)
- **Anti-Fit Contract:** `fitted_parameters = 0`, `selected = "none"`. Completes QOU's high-scale unification triad (`#18950` custodial LR `(M_R, M_U)` + `#18983` vacuum stability `Λ_inst ≈ M_R` + Wave-11 proton decay & seesaw/leptogenesis); all experimental bounds are strictly isolated to `comparison_boundary_experimental`.

---

## 1. Pillar 1 — Dimension-6 Proton Decay $\tau(p \to e^+ \pi^0)$ Across All Four `#18950` Cells

Evaluating the standard dimension-6 gauge-mediated partial width (Buras–Ellis–Gaillard–Nanopoulos 1978; Nath & Fileviez Pérez 2007; Ellis et al. 2020)
$$\Gamma(p \to e^+ \pi^0) = \frac{m_p}{32\pi}\left(1 - \frac{m_{\pi^0}^2}{m_p^2}\right)^2 \left(\frac{2\pi\alpha_U}{M_U^2}\right)^2 C_{\mathrm{ch}}\, A_R^2\, \bigl|\langle\pi^0|(ud)_R u_L|p\rangle\bigr|^2$$
with Aoki et al. (2017, PRD 96, 014506) lattice QCD matrix element $|W_0| = 0.131\;\mathrm{GeV}^2$, renormalization factor $A_R = A_L A_S = 1.247 \times 2.2 = 2.7434$ (Nihei–Arafune 1995), QOU $|V_{ud}| = 0.975428$ (`#18921`), and both $SU(5)$ ($C_5 = (1 + |V_{ud}|^2)^2 + 1 = 4.808$) and degenerate $SO(10)$ ($C_{10} = (1 + |V_{ud}|^2)^2 + 4 = 7.808$) channels delivers a sharp experimental discriminator across all four `#18950` two-stage custodial LR cells:

| `#18950` Cell `(N_H, N_Φ, N_χ, N_Δ)` | $M_U$ (GeV) | $\alpha_U^{-1}$ | $\tau_{\mathrm{SU(5)}}(p\to e^+\pi^0)$ | $\tau_{\mathrm{SO(10)}}(p\to e^+\pi^0)$ | Experimental Verdict (`Super-K 2020 > 2.4 × 10³⁴ yr`) |
|---|---|---|---|---|---|
| `typeB_2H_triplet_2101` | `3.362 × 10¹⁵` | `43.28` | **`2.27 × 10³⁴ yr`** | **`1.40 × 10³⁴ yr`** | **EXCLUDED by Super-K 2020!** |
| `custodial_minimal_triplet_1101` | `5.747 × 10¹⁵` | `43.87` | **`2.00 × 10³⁵ yr`** | **`1.23 × 10³⁵ yr`** | **HYPER-K DISCOVERY WINDOW (`~10³⁵ yr`)!** |
| **`custodial_minimal_doublet_1110`** | **`3.030 × 10¹⁶`** | **`45.73`** | **`1.68 × 10³⁸ yr`** | **`1.03 × 10³⁸ yr`** | **SAFE (`> 4300×` above Super-K!)** |
| **`custodial_minimal_bidoublet_1100`** | **`5.305 × 10¹⁶`** | **`46.35`** | **`1.62 × 10³⁹ yr`** | **`9.96 × 10³⁸ yr`** | **SAFE (`> 41,000×` above Super-K!)** |

- **Key Result:** Super-Kamiokande 2020 cleanly excludes the 2-Higgs triplet cell `2101`, Hyper-Kamiokande will directly test the 1-Higgs triplet cell `1101`, and **both `N_Δ = 0` custodial doublet/bidoublet cells (`1110`, `1100`) — the exact cells whose $M_R = 4.63 \times 10^{10}\;\mathrm{GeV}$ matched Wave-10's Higgs vacuum instability scale to `-0.0066 dex` — are completely safe from proton decay!**

---

## 2. Pillar 2 — Type-I Seesaw & Davidson–Ibarra Thermal Leptogenesis at $M_R = 4.629 \times 10^{10}\;\mathrm{GeV}$

- **Davidson–Ibarra (2002, PLB 535, 25) Thermal Leptogenesis Floor:**
  With QOU's promoted $v_{\mathrm{weak}} = 246.22\;\mathrm{GeV}$ and $m_3 \approx \sqrt{\Delta m_{31}^2} = 0.0495\;\mathrm{eV}$,
  $$\varepsilon_{\max}(M_R) = \frac{3 M_R m_3}{16\pi v_{\mathrm{weak}}^2} = \mathbf{2.256 \times 10^{-6}} \quad \text{vs} \quad \varepsilon_{\max}(10^9\;\mathrm{GeV}) = 4.875 \times 10^{-8},$$
  clearing the Davidson–Ibarra thermal leptogenesis floor ($M_{\mathrm{DI}} \approx 4.9 \times 10^8 - 10^9\;\mathrm{GeV}$) by **`46.3×`** (`davidson_ibarra_floor_clearance`)!
- **Type-I Seesaw $m_\nu = m_D^2 / M_R$ Dirac-Yukawa Discriminator:**

| Dirac Yukawa Arm (`selected = "none"`) | $m_D$ (GeV) | $m_\nu = m_D^2 / M_R^{(1110)}$ (eV) | Comparison (`√Δm₃₁² = 0.0495 eV`, `∑m_ν < 0.12 eV`) |
|---|---|---|---|
| Charm quark $m_c(m_c)$ | `1.27` | **`0.0348 eV`** | Lower edge of atmospheric bracket |
| **Exact atmospheric match $m_D^* = \sqrt{m_3 M_R}$** | **`1.514`** | `0.0495 eV` | **Sits strictly between $m_c$ and $m_\tau$!** |
| Tau lepton $m_\tau$ ($y_\nu = y_\ell$) | `1.777` | **`0.0682 eV`** | Upper edge of atmospheric bracket (`1.38×`) |
| Running bottom $m_b(M_R)$ | `1.80` | **`0.0700 eV`** | Consistent with $b-\tau$ unification |
| Pole bottom $m_b(m_b)$ | `4.18` | `0.377 eV` | Above $\sum m_\nu < 0.12\;\mathrm{eV}$ |
| Top quark $m_t(M_R) / m_t^{\mathrm{pole}}$ (unattenuated $y_\nu = y_u$) | `105` / `172.5` | `238` / `643 eV` | **Excluded (`> 2000×` above Planck/DESI)** unless $M_{R,3} \sim M_U$ (`0.36 eV`) |

- Combining `m_3 = 0.0495 eV` with `#18933`'s `F3` neutrino mass-squared ratio `r_ν = 0.02991` gives $m_2 = 0.00856\;\mathrm{eV}$ and normal-hierarchy sum **$\sum m_\nu = 0.0581\;\mathrm{eV} < 0.12\;\mathrm{eV}$** (comfortably below Planck/DESI!).

---

## 3. Literature References

1. **Minkowski (1977); Yanagida (1979); Gell-Mann, Ramond & Slansky (1979); Mohapatra & Senjanović (1980):** Type-I seesaw mechanism.
2. **Buras, Ellis, Gaillard & Nanopoulos (1978):** Nucl. Phys. B **135** (1978) 66.
3. **Fukugita & Yanagida (1986):** Phys. Lett. B **174** (1986) 45.
4. **Nihei & Arafune (1995):** Prog. Theor. Phys. **93** (1995) 665.
5. **Davidson & Ibarra (2002):** Phys. Lett. B **535** (2002) 25 (`hep-ph/0202239`).
6. **Nath & Fileviez Pérez (2007):** Phys. Rept. **441** (2007) 191 (`hep-ph/0601023`).
7. **Aoki, Izubuchi, Shintani & Soni (2017); Yoo et al. (2022):** Phys. Rev. D **96** (2017) 014506; Phys. Rev. D **105** (2022) 074501.
8. **Hyper-Kamiokande Proto-Collaboration (2018):** *Hyper-Kamiokande Design Report*, `arXiv:1805.04163`.
9. **Takenaka et al. (Super-Kamiokande Collaboration, 2020):** Phys. Rev. D **102** (2020) 112011.
10. **Ellis, Evans, Nagata, Olive & Velasco-Sevilla (2020):** Eur. Phys. J. C **80** (2020) 332.
11. **PDG (2024) & Planck (2018):** S. Navas et al., Phys. Rev. D **110** (2024) 030001; Astron. Astrophys. **641** (2020) A6.
