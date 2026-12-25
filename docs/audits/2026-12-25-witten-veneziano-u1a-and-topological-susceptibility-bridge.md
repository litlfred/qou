# Wave-22 Audit: Witten–Veneziano $U(1)_A$ Resolution, Weinberg Bound Falsification, Pure Yang–Mills $\chi_{\mathrm{top}}^{1/4}$, Large-$N_c$ Scaling, and Leutwyler–Smilga Full-QCD Screening Bridge

> **Relabel note (2026-12-25).** The value `m_s/m̂ = 27.1965` used below is the **retired** chiral premise P7, `3(q₀ + 1 + q₀⁻¹)²`, i.e. `3[3]²` in the half-step convention `[n]_{q^{1/2}}`; with the balanced `[3]_{q₀}` of N40 it would be 27.79. The owner retired it on 2026-12-18; the paper now uses the leading-order meson-scheme ratio `ρ = 2[3]_{q₀}[4]_{q₀} − 1 = 24.0173` ([strange ratio from the kaon–pion core](#prop:strange-ratio-from-kaon-pion-core)), itself resting on the Selected core N40. It is not a zero-fit QOU value. The original numbers are kept; rows with the current ρ are added beside them. No production value or paper statement changes. Audit: `docs/audits/2026-12-25-retired-strange-ratio-relabel.md`.


- **Date:** 2026-12-25
- **Branch:** `antigravity/gap8-wave22-witten-veneziano-u1a-and-topological-susceptibility`
- **Lean Module:** [`QOU.StandardModel.WittenVenezianoU1AAndTopologicalSusceptibilityBridge`](file:///home/antigravity/wt/w8/folio/quantum-observable-universe/lean/QOU/StandardModel/WittenVenezianoU1AAndTopologicalSusceptibilityBridge.lean) (registered in `QOU.lean`)
- **Probe & Witness:**
  - [`witten_veneziano_u1a_and_topological_susceptibility_probe.py`](file:///home/antigravity/wt/w8/computations/standard_model/witten_veneziano_u1a_and_topological_susceptibility_probe.py)
  - [`witten-veneziano-u1a-and-topological-susceptibility-bridge.witness.json`](file:///home/antigravity/wt/w8/computations/standard_model/witten-veneziano-u1a-and-topological-susceptibility-bridge.witness.json)
- **Anti-Fit & Precision Contract:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`, `engine = "flint.arb"`, `FLINT_DPS = 105`, `OUT_DPS = 85`, independent `mpmath` cross-check (`8.37 × 10⁻¹⁰⁴`), zero IEEE-754 `float64`, zero numerical quadrature, max certified Arb ball radius `5.84 × 10⁻⁹⁶`.

---

## 1. Upstream Zero-Fit QOU Inputs Consumed

| Input | QOU Source | Value |
| :--- | :--- | :--- |
| $q_0$ (proton pin), $\hbar_{q_0} = 1 - 1/q_0$ | `q_at(105)` | `1.1099640...`, `0.0990699...` |
| $f_\pi^{\hbar} = \hbar_{q_0} M_p$, $f_\pi^{\mathrm{GT}} = g_A^{\mathrm{Bor}} M_p / (4\pi)$ | `#18924` / `#18955` / `#19079` | `92.966`, `94.498 MeV` |
| $m_\pi^{\mathrm{Cal}_3},\; m_K^{\mathrm{QOU}}$ | `#18955` (`hadron-octet-decuplet-spectrum-bridge`) | `139.570`, `493.677 MeV` |
| $(m_u / m_d,\; m_s / \hat m)$ (retired-P7 Stage-3F, Doublet, Type-B) | `#18962` (`strong-cp-and-eta-prime-anomaly-bridge`) | `(0.500, 27.196)`, `(0.478, 25.829)`, `(0.516, 25.863)` |

---

## 2. Exact Stage-T2 Algebraic Certification (Lean 4.24.0 + SymPy)

All six theorems in `WittenVenezianoU1AAndTopologicalSusceptibilityBridge.lean` compile over pure `[CommRing R]` / `[IsStrictOrderedRing R]` with zero `ℝ`/`ℂ`/`ℚ`/`[Field]`/`Matrix`/`Classical`, `[propext, Classical.choice, Quot.sound]` only, `0/0` sorry, and `0/0/0` lint findings:

1. **`witten_veneziano_trace_invariance_and_u1a_excess`**: Links directly to Wave-21 (`#19100`) octet GMO ($3 m_{\eta_8}^2 = 4 m_K^2 - m_\pi^2$) and pure-quark $U(3)$ singlet ($3 m_{\eta_0,q}^2 = 2 m_K^2 + m_\pi^2$), proving exact $m_\pi^2$ cancellation ($m_{\eta_8}^2 + m_{\eta_0,q}^2 = 2 m_K^2$), the Witten–Veneziano trace formula $M_0^2 = m_\eta^2 + m_{\eta'}^2 - 2 m_K^2$, and $0 < M_0^2 \iff 2 m_K^2 < m_\eta^2 + m_{\eta'}^2$.
2. **`witten_veneziano_susceptibility_and_large_nc_scaling`**: From $f_\pi^2 M_0^2 = 2 N_f \chi_{\mathrm{YM}}$ and 't Hooft's $f_\pi^2(N_c) = N_c c_f$, proves $M_0^2 > 0$, exact planar invariance $M_0^2(N_{c1}) N_{c1} = M_0^2(N_{c2}) N_{c2}$, and strict $1/N_c$ suppression $0 < M_0^2(N_{c2}) < M_0^2(N_{c1})$ for $0 < N_{c1} < N_{c2}$.
3. **`weinberg_u1a_bound_falsification_and_u3_determinant_identity`**: Proves the exact $U(3)$ factorized determinant identity
   $$3(m_\eta^2 - m_\pi^2)(m_{\eta'}^2 - m_\pi^2) = 4(m_K^2 - m_\pi^2)\, M_0^2$$
   proving that $M_0^2 = 0$ collapses the lighter eigenstate strictly inside Weinberg's bound ($m_\eta^2 = m_\pi^2 < 3 m_\pi^2$, $m_{\eta'}^2 = 2 m_K^2 - m_\pi^2$), while violation of Weinberg's bound ($3 m_\pi^2 < m_\eta^2 \le m_{\eta'}^2$) strictly forces $M_0^2 > 0$.
4. **`leutwyler_smilga_qcd_susceptibility_and_isospin_bound`**: Proves strict strange-quark screening $0 < \chi_{\mathrm{QCD}}^{(3)} < \chi_{\mathrm{QCD}}^{(2)}$, the exact AM–GM isospin upper bound $4 \chi_{\mathrm{QCD}}^{(2)} \le f_\pi^2 m_\pi^2$ (strict whenever $m_u \neq m_d$), and exact saturation at $m_u = m_d$.
5. **`dynamical_quark_topological_screening_theorem`**: Eliminating $f_\pi^2$ identically between $f_\pi^2 M_0^2 = 6 \chi_{\mathrm{YM}}$ and $4 \chi_{\mathrm{QCD}}^{(2)} \le f_\pi^2 m_\pi^2$, proves the parameter-free inequality $2 M_0^2 \chi_{\mathrm{QCD}}^{(3)} < 2 M_0^2 \chi_{\mathrm{QCD}}^{(2)} \le 3 m_\pi^2 \chi_{\mathrm{YM}}$ and strict pure-glue dominance $\chi_{\mathrm{QCD}}^{(3)} < \chi_{\mathrm{QCD}}^{(2)} \le \chi_{\mathrm{YM}}$ whenever $3 m_\pi^2 \le 2 M_0^2$.
6. **`massless_up_quark_complete_screening_theorem`**: Proves $m_u = 0 \implies \chi_{\mathrm{QCD}}^{(2)} = \chi_{\mathrm{QCD}}^{(3)} = 0$ identically (complete topological screening by a single massless quark).

---

## 3. Zero-Fit Quantitative Results (105/85-dps `flint.arb` + `mpmath`)

### 3.1 Witten–Veneziano $M_0^2$, Weinberg Bound Violation & Pure Yang–Mills $\chi_{\mathrm{YM}}^{1/4}$

| Kinematic Regime | $M_0^2$ ($\mathrm{GeV}^2$) | $M_0$ (MeV) | $\sqrt{3}\,m_\pi$ (MeV) | $m_\eta / (\sqrt{3}m_\pi)$ | $m_{\eta'} / (\sqrt{3}m_\pi)$ | **$\chi_{\mathrm{YM}}^{1/4}(f_\pi^{\hbar})$** (`Ce 180±3`) | **$\chi_{\mathrm{YM}}^{1/4}(f_\pi^{\mathrm{GT}})$** (`Bonati 181±2`) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| PDG 2024 isospin-avg | **`0.7262`** | `852.16` | `239.09` | `2.291×` | `4.006×` | **`179.84 MeV` (`-0.05σ`)** | **`181.31 MeV` (`+0.16σ`)** |
| PDG 2024 neutral $\pi^0$ | **`0.7262`** | `852.16` | `233.79` | **`2.343×`** | **`4.097×`** | **`179.84 MeV` (`-0.05σ`)** | **`181.31 MeV` (`+0.16σ`)** |
| Pure QOU ($m_\pi^{\mathrm{Cal}_3}, m_K^{\mathrm{QOU}}$) | `0.7301` | `854.44` | `241.74` | `2.266×` | `3.962×` | **`180.08 MeV` (`+0.03σ`)** | **`181.56 MeV` (`+0.28σ`)** |

- Doubling the number of colors ($N_c = 3 \to 6$) at fixed pure-glue $\chi_{\mathrm{YM}}$ compresses $M_0$ by exact $1/\sqrt{2}$ from `852.16` to `602.57 MeV`.

### 3.2 Leutwyler–Smilga Full-QCD $\chi_{\mathrm{QCD}}^{1/4}$ & Exact Dynamical-Quark Screening (`30.4×–30.9×`)

| QOU Quark-Ratio Arm (`#18962`) | $f_\pi$ / $m_\pi$ Arm | $\chi_{\mathrm{QCD}}^{(2)\,1/4}$ (MeV) | **$\chi_{\mathrm{QCD}}^{(3)\,1/4}$ (MeV)** | Pull vs Borsanyi (`75.6 ± 1.8`) | **Screening $\chi_{\mathrm{YM}} / \chi_{\mathrm{QCD}}^{(3)}$** |
| :--- | :--- | :---: | :---: | :---: | :---: |
| **Stage-3F ($z = 1/2, r_s = 27.20$)** | $f_\pi^{\hbar} + m_{\pi^0}$ | `76.91` | **`76.60`** | **`+0.56σ`** | **`30.38×`** |
| **Stage-3F ($z = 1/2, r_s = 27.20$)** | 1L chiral $F_0 + m_{\pi^0}$ | `74.79` | **`74.48`** | **`-0.62σ`** | **`30.38×`** |
| Current ρ ($z = 1/2, r_s = 24.02$, relabel note) | $f_\pi^{\hbar} + m_{\pi^0}$ | `76.91` | `76.56` | `+0.53σ` | `30.45×` |
| Current ρ ($z = 1/2, r_s = 24.02$, relabel note) | 1L chiral $F_0 + m_{\pi^0}$ | `74.79` | `74.44` | `-0.64σ` | `30.45×` |
| **Doublet ($z = 0.478, r_s = 25.83$)** | $f_\pi^{\hbar} + m_{\pi^0}$ | `76.61` | **`76.29`** | **`+0.38σ`** | **`30.88×`** |
| **Doublet ($z = 0.478, r_s = 25.83$)** | 1L chiral $F_0 + m_{\pi^0}$ | `74.50` | **`74.18`** | **`-0.79σ`** | **`30.88×`** |
| Type-B ($z = 0.516, r_s = 25.86$) | $f_\pi^{\hbar} + m_{\pi^0}$ | `77.11` | `76.78` | `+0.65σ` | `30.10×` |

- **Strict Lattice QCD Bracketing:** Zero-fit 1-loop chiral $F_0$ (`74.48 MeV`) and physical $f_\pi^{\hbar}$ (`76.60 MeV`) strictly bracket BOTH Borsanyi et al. (*Nature* 2016 `75.6 ± 1.8 MeV`) AND Gorghetto–Villadoro (2019 `75.5 ± 0.5 MeV`), while exhibiting the exact $f_\pi$-independent **`~30.4×–30.9×`** dynamical-quark topological screening relative to pure Yang–Mills!

---

## 4. Literature Context

1. **Weinberg (1975)**, *Phys. Rev. D* **11**, 3583 — The $U(1)_A$ problem and bound $m_\eta \le \sqrt{3}\,m_\pi$ in the absence of a $U(1)_A$ anomaly.
2. **Witten (1979)**, *Nucl. Phys. B* **156**, 269; **Veneziano (1979)**, *Nucl. Phys. B* **159**, 213 — Large-$N_c$ $U(1)_A$ resolution $M_0^2 = 2 N_f \chi_{\mathrm{YM}} / f_\pi^2 \propto 1/N_c$.
3. **Leutwyler & Smilga (1992)**, *Phys. Rev. D* **46**, 5607 — Full-QCD topological susceptibility $\chi_{\mathrm{QCD}} = \Sigma / (\sum_f m_f^{-1})$ and complete screening as $m_u \to 0$.
4. **Del Debbio, Giusti & Pica (2005)**, *Phys. Rev. Lett.* **94**, 032003; **Cè, Consonni, Engel & Giusti (2015)**, *Phys. Rev. D* **92**, 074502 (`180 ± 3 MeV`); **Bonati, D'Elia, Rossi & Vicari (2016)**, *Phys. Rev. D* **94**, 085017 (`181 ± 2 MeV`) — Pure $SU(3)$ Yang–Mills lattice topological susceptibility.
5. **Borsanyi et al. (2016)**, *Nature* **539**, 69 (`75.6 ± 1.8 MeV`); **Gorghetto & Villadoro (2019)**, *JHEP* **03**, 033 (`75.5 ± 0.5 MeV`) — Full-QCD topological susceptibility and NLO ChPT benchmark.
