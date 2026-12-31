# Audit: Pure-Glue QCD & `SU(7)_dark` Glueball Spectrum, `f_0(1500)/f_0(1710)` Mixing, and Exotic Multi-Quark Thresholds (`X(3872)`, `T_{cc}^+`, `T_{bb}^-`, `P_c(4312/4440/4457)`)

- **Date:** 2026-12-30
- **Branch:** `antigravity/w6-glueballs-and-exotic-hadrons-2026-12-30`
- **Lean `v4.35.0` Module (pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]`, `0` sorry, `0` custom axioms, `0` global instances, `lean-best-practices-lint` `0/0/0`):** [`GlueballsDarkYMAndExoticHadronsKoszulBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/GlueballsDarkYMAndExoticHadronsKoszulBridge.lean) (registered in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean))
- **Dual 120-dps FLINT `arb` + 115-dps `mpmath` + Exact `SymPy` Probe & Witness:**
  - [`glueballs_dark_ym_and_exotic_hadrons_koszul_probe.py`](../../computations/standard_model/glueballs_dark_ym_and_exotic_hadrons_koszul_probe.py)
  - [`glueballs-dark-ym-and-exotic-hadrons-koszul.witness.json`](../../computations/standard_model/glueballs-dark-ym-and-exotic-hadrons-koszul.witness.json) (`5/5` assertions passed, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `q0Anchor = "proton"`, `0` measurement-based pass/fail gates, `0` `nonexact-compute-audit.py` findings).

---

## Literature

Before deriving and formalizing these pure-glue, dark-Yang–Mills, and exotic-hadron bridges, we reviewed both external literature and QOU's landed corpus (`docs/audits/`, `computations/standard_model/`, `folio/quantum-observable-universe/lean/QOU/`):

1. **Pure-Glue QCD Glueballs, Casimir Scaling, & `f_0(1500)/f_0(1710)` Mixing:**
   - N. Isgur and J. Paton, *Flux-tube model for hadrons in QCD*, Phys. Rev. D **31** (1985) 2910; A. B. Kaidalov and Yu. A. Simonov, *Glueball masses and Pomeron trajectory in nonperturbative QCD approach*, Phys. Lett. B **477** (2000) 163; G. S. Bali, *Casimir scaling of $SU(3)$ static potentials*, Phys. Rev. D **62** (2000) 114503.
   - C. J. Morningstar and M. J. Peardon, Phys. Rev. D **60** (1999) 034509; Y. Chen et al., Phys. Rev. D **73** (2006) 014516 (`0^{++} = 1710(80)`, `2^{++} = 2390(120)`, `0^{-+} = 2560(120) MeV`); A. Athenodorou and M. Teper, *The glueball spectrum of $SU(3)$ gauge theory in $3+1$ dimensions*, JHEP **11** (2020) 172 & JHEP **12** (2021) 082 ($SU(N)$ continuum ratios $M/\sqrt{\sigma}$ and large-$N_c$ $1/N_c^2$ expansion).
   - C. Amsler and F. E. Close, Phys. Rev. D **53** (1996) 295; F. E. Close and A. Kirk, Eur. Phys. J. C **21** (2001) 531 ($3\times 3$ `(N, S, G)` isoscalar mixing for $f_0(1370)/f_0(1500)/f_0(1710)$); M. Ablikim et al. (BESIII), Phys. Rev. Lett. **132** (2024) 181901 (`X(2370)` `0^{-+}` glueball candidate at `2395 ± 11 MeV`).
2. **Dark Yang–Mills & Dark-Glueball Dark Matter:**
   - K. K. Boddy, J. L. Feng, M. Kaplinghat, and T. M. P. Tait, *Self-interacting dark matter from a non-Abelian hidden sector*, Phys. Rev. D **89** (2014) 115017; A. Soni and Y. Zhang, Phys. Rev. D **93** (2016) 115025; L. Forestell, D. E. Morrissey, and K. Sigurdson, Phys. Rev. D **95** (2017) 015032.
3. **Exotic Multi-Quark Hadrons (`X(3872)`, `T_{cc}^+`, `T_{bb}^-`, `P_c(4312/4440/4457)`):**
   - M. Karliner and J. L. Rosner, *Discovery of the doubly charmed $\Xi_{cc}$ baryon implies a stable $bb\bar u\bar d$ tetraquark*, Phys. Rev. Lett. **119** (2017) 202001 (`T_{bb}^- = 10389 ± 12 MeV`, `-215 MeV` below $B^- B^{*0}$); E. J. Eichten and C. Quigg, Phys. Rev. Lett. **119** (2017) 202002.
   - N. A. Törnqvist, Phys. Lett. B **590** (2004) 209 (isospin-0 OPE attraction `-3` in $X(3872)$); R. Aaij et al. (LHCb), *Observation of an exotic narrow doubly charmed tetraquark*, Nature Phys. **18** (2022) 751 (`T_{cc}^+(3875)` at `3874.74 MeV`); R. Aaij et al. (LHCb), *Observation of a narrow pentaquark state $P_c(4312)^+$ and of the two-peak structure of the $P_c(4450)^+$*, Phys. Rev. Lett. **122** (2019) 222001; M.-Z. Liu et al., Phys. Rev. Lett. **122** (2019) 242001 (HQSS $\Sigma_c \bar D / \Sigma_c \bar D^*$ molecular triplet).
   - S. Navas et al. (Particle Data Group), Phys. Rev. D **110** (2024) 030001.
4. **QOU Landed Antecedents Extended:**
   - `#21804` (`SelfDualMesonKoszulSquaredMassBridge`), `#21810` (`NonAbelianKoszulAsymptoticFreedomAndDarkBaryonBridge`, `SU(7)_dark` ADM baryon bracket `[14/3, 6] × m_p`), `#21818` (`ChiralWeinbergAndChromomagneticBridge`), `#21833` (`GenericBBNAndLeptogenesisPullback`, `SU(7)_dark` co-genesis), `#21834` (`HiggsTopWidthsAndBaryonKoszulBridge`, `B6` `A_B = 48.514 MeV`), `#21860` ($\sigma_K = \Delta M_0^2/\pi = 0.185138\;\mathrm{GeV}^2$), `#21876` (`H1` $\Sigma_c = 2453.05\;\mathrm{MeV}$, `D*-D`, `B*-B`).

---

## 1. Pillar 1 — Pure-Glue Adjoint Casimir Scaling, QCD Glueballs, `f_0` Mixing, & `SU(7)_dark` Dark Glueballs

### 1.1 Tier-1 Pure Algebra vs Tier-2 Lattice Benchmarks (`adjoint_casimir_scaling_and_large_nc_monotonicity`, `pure_ym_unscreening_and_pomeron_casimir_bounds`)
- **Tier-1 Unconditional Casimir Scaling:** Over `[CommRing R]`, `(N_c² - 1) · R_adj = 2 N_c²` forces strict large-$N_c$ monotonic descent toward the planar limit `2`:
  $$2 \;<\; \frac{49}{24}\;\bigl[SU(7)_{\mathrm{dark}}\bigr] \;<\; \frac{25}{12}\;\bigl[SU(5)_{\mathrm{dark}}\bigr] \;<\; \frac{9}{4}\;\bigl[SU(3)_c\bigr].$$
  At QOU's `#21860` Koszul tension $\sqrt{\sigma_K} = 430.28\;\mathrm{MeV}$, $\sqrt{\sigma_{\mathrm{adj}}} = \frac{3}{2}\sqrt{\sigma_K} = 645.41\;\mathrm{MeV}$ ($\sigma_{\mathrm{adj}} = \frac{9}{4}\sigma_K > 2\sigma_K$ by $\sigma_K/4$).
- **Tier-1 Pure Algebraic Glueball Estimates (ZERO lattice ratio imports):**
  - Closed-string Pomeron Regge: $M(2^{++}) = 3\sqrt{\Delta M_0^2} = \mathbf{2287.9\;\mathrm{MeV}}$ (`3 m_ρ = 2325.9 MeV`, **`-0.53σ`** vs Chen et al. `2390 ± 120 MeV`).
  - Kaidalov–Simonov pure-linear 2-gluon einbein flux tube: $M_{\mathrm{ein}}(S\text{-wave avg}) = 2141.4\;\mathrm{MeV}$, $M_{\mathrm{ein}}(P\text{-wave } 0^{-+}) = 2811.5\;\mathrm{MeV}$ (before adjoint Coulomb $-3\alpha_s/r$).
- **Tier-2 Continuum Lattice Dimensionless Ratios (`Athenodorou–Teper 2020`, clearly separated from Tier-1 algebra):**
  Applying $N_f = 3 \to 0$ pure-YM unscreening $\sqrt{\beta_0(0)/\beta_0(3)} = \sqrt{11/9}$ yields $\sqrt{\sigma_{\mathrm{YM},K}} = 475.69\;\mathrm{MeV}$ and $\sqrt{\sigma_{\mathrm{YM},\rho}} = \mathbf{483.59\;\mathrm{MeV}}$ (**`-0.29%`** vs AT20's `485 MeV`!):

| Glueball Arm (`0` fit, Tier-2 AT20 ratios `3.405 / 4.73 / 5.12`) | $\sqrt{\sigma}$ (MeV) | $M(0^{++})$ (MeV) | $M(2^{++})$ (MeV) | $M(0^{-+})$ (MeV) | Pull vs AT20 (`1653(26) / 2294(35) / 2483(50)`) |
|---|---:|---:|---:|---:|---|
| **G1** Bare QCD $\sqrt{\sigma_K}$ | `430.28` | `1465.1` | `2035.2` | `2203.0` | Screened ($N_f = 3$) lower bound |
| **G2** Pure-YM $\sqrt{\frac{11}{9}\sigma_K}$ | `475.69` | **`1619.7`** | **`2250.0`** | **`2435.5`** | `-1.28σ / -1.26σ / -0.95σ` |
| **G3** Pure-YM $\sqrt{\frac{11}{9}\sigma_{K,\rho}}$ | **`483.59`** | **`1646.6`** | **`2287.4`** | **`2476.0`** | **`-0.25σ / -0.19σ / -0.14σ`!!** |

### 1.2 `f_0(1370) / f_0(1500) / f_0(1710)` $3 \times 3$ Mixing (`glueball_scalar_3x3_mixing_sum_rules`)
Lean proves exact trace invariance and strict `+18 z²` squared-gap level repulsion. Feeding QOU's zero-fit bare inputs (`m_N = √(m_ρ² + 2 ΔM_0²) = 1328.3 MeV`, ideal-nonet `m_S = 1488.9 MeV`, `G2` `m_G = 1619.7 MeV`, and chiral mixing `z = f_π = 92.97 MeV`) into `mp.eigh` + `flint.arb_mat.eig` (`diff = 2.86 × 10⁻¹¹²`) produces:
- **`f_0(1370)`:** `1272.12 MeV` (`15.0%` glueball, `82%` $u\bar u + d\bar d$)
- **`f_0(1500)`:** **`1459.31 MeV`** (`-3.10%` vs PDG `1506 MeV`, `8.4%` glueball)
- **`f_0(1710)`:** **`1705.45 MeV` (`-0.27%` vs PDG `1710 ± 6 MeV`!! `76.58%` glueball content!!)**

### 1.3 `SU(7)_dark` Pure-YM Dark-Glueball DM Ladder (`su7_dark_glueball_adm_stability_ordering`)
Evaluating AT20's large-$N_c$ ratios at $N_c = 7$ (`0++: 3.1336`, `2++: 4.8102`, `0-+: 4.8253`) across `#21810`'s `SU(7)_dark` ADM scale bracket (`k ∈ [1, 14/3, 5.011, 6]`):

| `#21810` `SU(7)_dark` Scale Arm | $k$ | $m_{B,\mathrm{dark}}$ (GeV) | $\sqrt{\sigma_{\mathrm{dark}}}$ (GeV) | **$M(0^{++}_{\mathrm{dark}})$ (GeV)** | **$M(2^{++}_{\mathrm{dark}})$ (GeV)** | **$M(0^{-+}_{\mathrm{dark}})$ (GeV)** | ADM Baryon Stable? |
|---|---:|---:|---:|---:|---:|---:|---|
| **D1** Equal-$\Lambda$ | `1.000` | `0.938` | `0.430` | `1.348` | `2.070` | `2.076` | Yes (`m_B < M_0++`) |
| **D2** ADM cover $14/3$ | `4.667` | `4.379` | `2.008` | **`6.292`** | **`9.659`** | **`9.689`** | **Yes (`m_B < M_0++`)** |
| **D3** ADM $q_0$-cover $2[7]/[3]$ | `5.011` | `4.701` | `2.156` | **`6.756`** | **`10.371`** | **`10.404`** | **Yes (`m_B < M_0++`)** |
| **D4** ADM flux $\dim(\mathrm{adj})/8$ | `6.000` | `5.630` | `2.582` | **`8.090`** | **`12.418`** | **`12.457`** | **Yes (`m_B < M_0++`)** |

Lean proves `m_{B,dark} < M(0^{++}_dark)` unconditionally for every `k > 0`: in `#21810`/`#21833`'s `SU(7)_dark` ADM window (`[4.38, 5.63] GeV`), the lightest pure-YM dark glueball sits in **`[6.29, 8.09] GeV`**, kinematically above the dark baryon (ensuring dark-baryon stability) while also providing a concrete `6.3–8.1 GeV` pure-YM dark-glueball DM candidate if the dark sector is fermion-free!

---

## 2. Pillar 2 — Exotic Multi-Quark Thresholds (`X(3872)`, `T_{cc}^+(3875)`, `T_{bb}^-`, `P_c(4312/4440/4457)`)

### 2.1 Pure Tier-1 Theorems (`karliner_rosner_tetraquark_binding_inequality`, `ope_isospin_singlet_attraction_and_molecular_threshold`, `hqss_pentaquark_triplet_sum_rule`)
- Lean proves unconditionally that $B(bb) > B(cc)$, $x_b < x_c$, and $\Delta(B^*-B) < \Delta(D^*-D)$ force $\Delta E(T_{bb}^-) < \Delta E(T_{cc}^+)$, proves exact isospin-0 OPE attraction (`-3 < 0 < +1`) for `X(3872)` & `T_{cc}^+`, and proves the HQSS pentaquark spin-average identity $\bar M(\Sigma_c \bar D^*) - M(\Sigma_c \bar D) = M(D^*) - M(D)$.

### 2.2 Zero-Fit Threshold & Binding Predictions vs PDG 2024 / LHCb

| Exotic State / Observable | QOU Zero-Fit Prediction | PDG 2024 / LHCb / KR17 Reference | Comparison / Status |
|---|---|---|---|
| **`X(3872)` ($D^0\bar D^{*0}$ threshold)** | **`3872.28 MeV`** | `3871.65 MeV` | **`+0.016%`** (`I = 0` OPE `-3`!) |
| **`T_{cc}^+(3875)` ($D^0 D^{*+}$ threshold)** | **`3876.76 MeV`** | LHCb `3874.74 MeV` | **`+0.052%`** (compact KR: `3887.3 MeV`, `+10.6 MeV`) |
| **Falsifiable `T_{bb}^-` ($bb\bar u\bar d$, compact KR)** | **`10393.16 MeV`** (**`-210.62 MeV`** bound!) | KR17 `10389 ± 12 MeV` (`-215 MeV`) | **`+0.35σ`** (stable vs strong & EM decays!) |
| **`P_c(4312)^+` (`Σ_c D̄` threshold, `#21876` `H1`)** | **`4320.30 MeV`** | LHCb `4311.9 MeV` | **`8.40 MeV` molecular binding** |
| **`P_c(4440)^+, P_c(4457)^+` (`Σ_c D̄*` threshold)** | **`4462.73 MeV`** | LHCb `4440.3 / 4457.3 MeV` | **`22.43 / 5.43 MeV` bindings** |
| **HQSS Spin-Avg Split `M̄(Σ_c D̄*) - M(Σ_c D̄)`** | **`142.43 MeV`** (QOU `D* - D`) | LHCb `139.73 MeV` | **`+1.93%`!!** |
| **Falsifiable Partner `P_c(Σ_c^* D̄, 3/2^-)`** | **`4370.0 MeV`** (thresh `4378.36 MeV`) | Unobserved (LHCb Run 3 test!) | Bracketed strictly `4312 < 4370 < 4440` |

*Honest note on `T_{cc}^+` / `T_{bb}^-`:* Our QOU baryon-to-meson constituent mass shift $\Delta_b = m_q^{\mathrm{baryon}} - m_q^{\mathrm{meson}} = 53.30\;\mathrm{MeV}$ matches Karliner–Rosner's `53.0 MeV` to `0.57%` with zero fits; the compact KR diquark binding $B(QQ) = \frac{1}{2}(2 m_Q^{\mathrm{meson}} - \bar M_{1S}(Q\bar Q))$ uses spin-averaged `1S` quarkonia as a Tier-2 anchor (`selected = "none"`).

---

## 3. Verification & Tier-1 / Tier-2 Separation

- **Tier-1 (Lean `v4.35.0`):** All 8 theorems in [`GlueballsDarkYMAndExoticHadronsKoszulBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/GlueballsDarkYMAndExoticHadronsKoszulBridge.lean) compiled cleanly (`-DautoImplicit=false -DwarningAsError=true` EXIT 0, `0` sorry, `0` custom axioms, `0` global instances, `lean-best-practices-lint --fail-on minor` `0/0/0`, `0` forbidden token hits).
- **Tier-2 (Honest Conditional Boundary, ZERO Global Instances):** `GlueballsDarkYMAndExoticHadronsPremise` declares zero global instances (`fake_retirements = 0`, `selected = "none"`), cleanly separating Tier-1 pure Casimir/sum-rule algebra from Tier-2 continuum lattice ratios and molecular/diquark binding dynamics.
- **Dual-Engine 120/115-dps Certification:** `5/5` assertions passed, `0` SymPy defects across 6 algebraic pillars, max FLINT `arb` vs `mpmath` relative discrepancy `1.49 × 10⁻¹¹⁴` across 54 derived quantities, max Arb relative ball radius `6.71 × 10⁻¹¹⁸`, `3 × 3` `f_0` mixing `flint.arb_mat` vs `mp.eigh` diff `2.86 × 10⁻¹¹²`, `+18 z²` repulsion residual `2.66 × 10⁻¹¹⁰`, `0` `nonexact-compute-audit.py` findings, `ruff check` clean, `literature-first-check.py` clean.
