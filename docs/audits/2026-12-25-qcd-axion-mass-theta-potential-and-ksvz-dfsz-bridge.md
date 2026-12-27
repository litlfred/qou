# Wave-23 Audit: QCD Axion Universal Product ($m_a f_a = \chi_{\mathrm{QCD}}^{1/2}$), Di Vecchia–Veneziano $\theta$-Potential Global Minimum, and KSVZ vs DFSZ Photon-Coupling Bridge

> **Relabel note (2026-12-25).** The value `m_s/m̂ = 27.1965` used below is the **retired** chiral premise P7, `3(q₀ + 1 + q₀⁻¹)²`, i.e. `3[3]²` in the half-step convention `[n]_{q^{1/2}}`; with the balanced `[3]_{q₀}` of N40 it would be 27.79. The owner retired it on 2026-12-18; the paper now uses the leading-order meson-scheme ratio `ρ = 2[3]_{q₀}[4]_{q₀} − 1 = 24.0173` ([strange ratio from the kaon–pion core](#prop:strange-ratio-from-kaon-pion-core)), itself resting on the Selected core N40. It is not a zero-fit QOU value. The original numbers are kept; rows with the current ρ are added beside them. No production value or paper statement changes. Audit: `docs/audits/2026-12-25-retired-strange-ratio-relabel.md`.


- **Date:** 2026-12-25
- **Branch:** `antigravity/gap8-wave23-qcd-axion-mass-theta-potential-and-ksvz-dfsz`
- **Lean Module:** [`QOU.StandardModel.QCDAxionMassThetaPotentialAndKSVZDFSZBridge`](file:///home/antigravity/wt/w8/folio/quantum-observable-universe/lean/QOU/StandardModel/QCDAxionMassThetaPotentialAndKSVZDFSZBridge.lean) (registered in `QOU.lean`)
- **Probe & Witness:**
  - [`qcd_axion_mass_theta_potential_and_ksvz_dfsz_probe.py`](file:///home/antigravity/wt/w8/computations/standard_model/qcd_axion_mass_theta_potential_and_ksvz_dfsz_probe.py)
  - [`qcd-axion-mass-theta-potential-and-ksvz-dfsz-bridge.witness.json`](file:///home/antigravity/wt/w8/computations/standard_model/qcd-axion-mass-theta-potential-and-ksvz-dfsz-bridge.witness.json)
- **Anti-Fit & Precision Contract:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`, `engine = "flint.arb"`, `FLINT_DPS = 105`, `OUT_DPS = 85`, independent `mpmath` cross-check (`2.35 × 10⁻¹⁰⁴`), zero IEEE-754 `float64`, zero numerical quadrature, max certified Arb ball radius `5.78 × 10⁻⁹⁷`.

---

## 1. Upstream Zero-Fit QOU Inputs Consumed

| Input | QOU Source | Value |
| :--- | :--- | :--- |
| $q_0$ (proton pin), $\hbar_{q_0} = 1 - 1/q_0$ | `q_at(105)` | `1.1099640...`, `0.0990699...` |
| $f_\pi^{\hbar} = \hbar_{q_0} M_p$, 1L chiral $F_0$ | `#18955` / `#19100` / `#19107` | `92.966`, `87.901 MeV` |
| $\alpha_{\mathrm{em}}^{\mathrm{Form\;C}}$ | `#18978` / `#19086` | `1 / 137.035999174...` |
| $(z = m_u/m_d,\; r_s = m_s/\hat m)$ (retired-P7 Stage-3F, Doublet, Type-B) | `#18962` (`strong-cp-and-eta-prime-anomaly-bridge`) | `(1/2, 27.196)`, `(0.478, 25.829)`, `(0.516, 25.863)` |

---

## 2. Exact Stage-T2 Algebraic Certification (Lean 4.24.0 + SymPy)

All six theorems in `QCDAxionMassThetaPotentialAndKSVZDFSZBridge.lean` compile over pure `[CommRing R]` / `[IsStrictOrderedRing R]` with zero `ℝ`/`ℂ`/`ℚ`/`[Field]`/`Matrix`/`Classical`, `[propext, Classical.choice, Quot.sound]` only, `0/0` sorry, and `0/0/0` lint findings:

1. **`axion_universal_product_and_fa_inverse_scaling`**: From $m_{a1}^2 f_{a1}^2 = \chi_{\mathrm{QCD}} = m_{a2}^2 f_{a2}^2$, proves exact $f_a$-invariance $m_{a1} f_{a1} = m_{a2} f_{a2}$ and strict inverse scaling $f_{a1} < f_{a2} \implies m_{a2} < m_{a1}$.
2. **`di_vecchia_veneziano_vafa_witten_minimum_and_dashen_cusp`**: For $(m_u + m_d)^2 R(s) = (m_u + m_d)^2 - 4 m_u m_d s$ ($s = \sin^2(\theta/2) \in [0, 1]$), proves the exact Dashen-point factorization $(m_u + m_d)^2 R(s) = (m_d - m_u)^2 + 4 m_u m_d (1 - s)$, smooth positivity $R(s) > 0$ whenever $m_u \neq m_d$, exact Dashen cusp $R(1) = 0 \iff m_u = m_d$, and strict Vafa–Witten global minimum at $\theta = 0$ ($R(0) = 1 > R(s)$ for all $s > 0$).
3. **`di_vecchia_veneziano_curvature_matches_chi_qcd_and_barrier_ratio`**: Proves exact curvature lock $V''(0) = \chi_{\mathrm{QCD}}^{(2)}$ (matching Wave-22 `#19107`), exact barrier law $m_d\,\Delta V(\pi) = 2(m_u + m_d)\chi_{\mathrm{QCD}}^{(2)}$, and strict cosine steepness $2 \chi_{\mathrm{QCD}}^{(2)} < \Delta V(\pi) \le 4 \chi_{\mathrm{QCD}}^{(2)}$ for all $0 < m_u \le m_d$.
4. **`ksvz_dfsz_photon_slope_fa_cancellation_theorem`**: Proves exact $f_a$-cancellation $2\pi \Lambda_\chi g_{a\gamma\gamma} = \alpha C_{a\gamma} m_a$ and exact haloscope signal-power ratio lock $C_2^2 g_1^2 = C_1^2 g_2^2$.
5. **`lo_chpt_dfsz_positivity_barrier_duality_and_stage3f_nine_to_one_lock`**: For arbitrary $z = m_u/m_d > 0$ with $c_{\mathrm{QCD}}^{\mathrm{LO}} = \frac{2}{3}\frac{4+z}{1+z}$, proves:
   - Exact DFSZ simplification $C_{a\gamma}^{\mathrm{DFSZ,LO}} = \frac{8}{3} - c_{\mathrm{QCD}}^{\mathrm{LO}} = \frac{2 z}{1 + z} > 0$ (the constant `8` cancels identically; DFSZ is never photophobic at LO),
   - **Exact DFSZ–Di Vecchia–Veneziano Barrier Duality:** $C_{a\gamma}^{\mathrm{DFSZ,LO}}(z) = \Delta V(\pi)/(f_\pi^2 m_\pi^2) = \frac{2 z}{1 + z}$ identically!
   - Strict KSVZ dominance $C_{\mathrm{DFSZ}}^2 < C_{\mathrm{KSVZ}}^2$ for all $0 < z < 2$,
   - **Exact QOU Stage-3F (`z = 1/2`) `9 : 1` Lock:** $c_{\mathrm{QCD}}^{\mathrm{LO}} = 2$, $C_{\mathrm{KSVZ}} = -2$, $C_{\mathrm{DFSZ}} = +2/3$, $C_{\mathrm{KSVZ}}^2 = 9\, C_{\mathrm{DFSZ}}^2$!
6. **`nlo_ksvz_dfsz_324_over_49_haloscope_power_lock`**: At NLO $c_{\mathrm{QCD}} = 1.92$, proves exact $49 C_{\mathrm{KSVZ}}^2 = 324 C_{\mathrm{DFSZ}}^2$ (`324/49 = 6.6122...`) and $6 C_{\mathrm{DFSZ}}^2 < C_{\mathrm{KSVZ}}^2 < 7 C_{\mathrm{DFSZ}}^2$.

---

## 3. Zero-Fit Quantitative Results (105/85-dps `flint.arb` + `mpmath`)

### 3.1 QCD Axion Universal Product $m_a f_a$ & Photon-Coupling Slopes (`g_{aγγ}/m_a`)

| QOU Arm (`selected = "none"`) | $m_a f_a$ ($\mu\mathrm{eV}\cdot 10^{12}\;\mathrm{GeV}$) | Pull vs GdC16 (`5.70 ± 0.07`) | $\Delta V(\pi)^{1/4}$ (MeV) | **KSVZ NLO slope** (`PDG 3.91`) | **DFSZ NLO slope** (`PDG 1.52`) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| Stage-3F ($z=1/2$) — $f_\pi^{\hbar}$ | `5.8675` | `+2.39σ` | `101.22` | `3.8004` (`-2.80%`) | `1.4779` (`-2.77%`) |
| Stage-3F ($z=1/2$) — 1L $F_0$ | `5.5479` | `-2.17σ` | `98.42` | `4.0194` (`+2.80%`) | `1.5631` (`+2.84%`) |
| **Stage-3F — 1L bracket midpoint** | **`5.7055`** | **`+0.08σ`** | `99.81` | **`3.9084` (`-0.04%`)** | **`1.5199` (`-0.005%`)** |
| Current ρ = 24.0173, z = 1/2 — $f_\pi^{\hbar}$ (relabel note) | `5.8613` | `+2.30σ` | `101.22` | `3.8045` (`-2.70%`) | `1.4795` (`-2.66%`) |
| Current ρ = 24.0173, z = 1/2 — 1L $F_0$ (relabel note) | `5.5420` | `-2.26σ` | `98.42` | `4.0237` (`+2.91%`) | `1.5648` (`+2.94%`) |
| Current ρ = 24.0173, z = 1/2 — 1L bracket midpoint (relabel note) | `5.6994` | `-0.01σ` | `99.81` | `3.9125` (`+0.06%`) | `1.5215` (`+0.10%`) |
| Doublet ($z=0.478$) — 1L midpoint | `5.6597` | `-0.58σ` | `99.06` | `3.9399` (`+0.77%`) | `1.5322` (`+0.80%`) |
| Type-B ($z=0.516$) — 1L midpoint | `5.7317` | `+0.45σ` | `100.33` | `3.8904` (`-0.50%`) | `1.5129` (`-0.46%`) |

*(Slopes in $10^{-10}\;\mathrm{GeV}^{-1}/\mathrm{eV}$; zero-fit `[F_0, f_pi^hq]` strictly encloses Grilli di Cortona et al. 2016 `5.70 ± 0.07` AND both PDG 2024 KSVZ `3.91` and DFSZ `1.52` slopes!)*

### 3.2 Experimental & Astrophysical Benchmarks (Stage-3F Midpoint)

- **ADMX (`2.7–4.2 μeV`, DFSZ-sensitive haloscope):** probes $f_a \in [1.36, 2.11] \times 10^{12}\;\mathrm{GeV}$ ($g_{a\gamma\gamma}^{\mathrm{DFSZ}} = 5.24 \times 10^{-16}\;\mathrm{GeV}^{-1}$, $g_{a\gamma\gamma}^{\mathrm{KSVZ}} = 1.35 \times 10^{-15}\;\mathrm{GeV}^{-1}$ at `3.45 μeV`).
- **HAYSTAC (`16.96–24.0 μeV`):** probes $f_a \in [2.38, 3.36] \times 10^{11}\;\mathrm{GeV}$.
- **SN 1987A Cooling Bound ($f_a \gtrsim 4 \times 10^8\;\mathrm{GeV}$):** translates directly to **$m_a \lesssim 14.26\;\mathrm{meV}$** (`13.86–14.66 meV`).
- **CAST / IAXO Helioscopes:** CAST crosses the KSVZ line at $m_a = 0.169\;\mathrm{eV}$; IAXO reaches KSVZ down to **`5.12 meV`** and DFSZ down to **`13.16 meV`**, covering the SN 1987A-allowed meV window.

---

## 4. Literature Context

1. **Weinberg (1978)**, *Phys. Rev. Lett.* **40**, 223; **Wilczek (1978)**, *Phys. Rev. Lett.* **40**, 279 — QCD axion mass $m_a f_a = \sqrt{\chi_{\mathrm{QCD}}}$.
2. **Kim (1979)**, *Phys. Rev. Lett.* **43**, 103; **Shifman, Vainshtein & Zakharov (1980)**, *Nucl. Phys. B* **166**, 493 — KSVZ ($E/N = 0$) invisible axion.
3. **Dine, Fischler & Srednicki (1981)**, *Phys. Lett. B* **104**, 199; **Zhitnitsky (1980)**, *Sov. J. Nucl. Phys.* **31**, 260 — DFSZ ($E/N = 8/3$) invisible axion.
4. **Di Vecchia & Veneziano (1980)**, *Nucl. Phys. B* **171**, 253; **Vafa & Witten (1984)**, *Phys. Rev. Lett.* **53**, 535 — Chiral $\theta$-potential $V(\theta) = -f_\pi^2 m_\pi^2 \sqrt{1 - \frac{4 m_u m_d}{(m_u+m_d)^2}\sin^2(\theta/2)}$ and strict CP-conserving global minimum at $\theta = 0$.
5. **Grilli di Cortona, Hardy, Pardo Vega & Villadoro (2016)**, *JHEP* **01**, 034 — Precision NLO ChPT QCD axion mass $m_a f_a = 5.70(7)\;\mu\mathrm{eV}\cdot 10^{12}\;\mathrm{GeV}$ and $c_{\mathrm{QCD}} = 1.92(4)$.
6. **ADMX Collaboration (2021)**, *Phys. Rev. Lett.* **127**, 261803; **HAYSTAC Collaboration (2021)**, *Nature* **590**, 238; **CAST Collaboration (2017)**, *Nature Phys.* **13**, 584; **IAXO Collaboration (2019)**, *JCAP* **06**, 047; **PDG (2024)**, *Phys. Rev. D* **110**, 030001.
