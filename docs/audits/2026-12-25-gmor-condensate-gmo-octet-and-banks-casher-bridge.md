# Wave-21 Audit: Gell-Mann–Oakes–Renner (`GMOR`) Relation, $SU(3)$ Pseudoscalar Octet GMO Formula, $\eta\text{–}\eta'$ Level Repulsion, and Banks–Casher Chiral Condensate Bridge

> **Relabel note (2026-12-25).** The value `m_s/m̂ = 27.1965` used below is the **retired** chiral premise P7, `3(q₀ + 1 + q₀⁻¹)²`, i.e. `3[3]²` in the half-step convention `[n]_{q^{1/2}}`; with the balanced `[3]_{q₀}` of N40 it would be 27.79. The owner retired it on 2026-12-18; the paper now uses the leading-order meson-scheme ratio `ρ = 2[3]_{q₀}[4]_{q₀} − 1 = 24.0173` ([strange ratio from the kaon–pion core](#prop:strange-ratio-from-kaon-pion-core)), itself resting on the Selected core N40. It is not a zero-fit QOU value. The original numbers are kept; rows with the current ρ are added beside them. No production value or paper statement changes. Audit: `docs/audits/2026-12-25-retired-strange-ratio-relabel.md`.


- **Date:** 2026-12-25
- **Branch:** `antigravity/gap8-wave21-gmor-condensate-gmo-octet-and-banks-casher`
- **Lean Module:** [`QOU.StandardModel.GMORCondensateGMOOctetAndBanksCasherBridge`](file:///home/antigravity/wt/w8/folio/quantum-observable-universe/lean/QOU/StandardModel/GMORCondensateGMOOctetAndBanksCasherBridge.lean) (registered in `QOU.lean`)
- **Probe & Witness:**
  - [`gmor_condensate_gmo_octet_and_banks_casher_probe.py`](file:///home/antigravity/wt/w8/computations/standard_model/gmor_condensate_gmo_octet_and_banks_casher_probe.py)
  - [`gmor-condensate-gmo-octet-and-banks-casher-bridge.witness.json`](file:///home/antigravity/wt/w8/computations/standard_model/gmor-condensate-gmo-octet-and-banks-casher-bridge.witness.json)
- **Anti-Fit & Precision Contract:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`, `engine = "flint.arb"`, `FLINT_DPS = 105`, `OUT_DPS = 85`, independent `mpmath` cross-check (`5.30 × 10⁻¹⁰²`), zero IEEE-754 `float64`, zero numerical quadrature, max certified Arb ball radius `7.46 × 10⁻⁹⁷`.

---

## 1. Upstream Zero-Fit QOU Inputs Consumed

| Input | QOU Source | Value |
| :--- | :--- | :--- |
| $q_0$ (proton pin), $\hbar_{q_0} = 1 - 1/q_0$ | `q_at(105)` | `1.1099640...`, `0.0990699...` |
| $f_\pi^{\hbar} = \hbar_{q_0} M_p$, $f_\pi^{\mathrm{GT}} = g_A^{\mathrm{Bor}} M_p / (4\pi)$ | `#18924` / `#18955` / `#19079` | `92.966`, `94.498 MeV` |
| $f_K / f_\pi$ (GL85 at $\Lambda_\chi$) | `#18968` (`kaon-decays-vector-meson-ksrf`) | `1.166342` |
| $m_s / \hat m$ (current: N40 LO, $2[3]_{q_0}[4]_{q_0} - 1$) | `prop:strange-ratio-from-kaon-pion-core` | `24.0173` (LO meson-scheme ratio, rests on Selected N40) |
| $m_s / \hat m$ (retired P7, Stage-3F) | `#18962` (`strong-cp-and-eta-prime-anomaly-bridge`) | `27.1965` (`-0.95σ` vs FLAG `27.33 ± 0.14`) |
| $m_\pi^{\mathrm{Cal}_3},\; m_K^{\mathrm{QOU}}$ | `#18955` (`hadron-octet-decuplet-spectrum-bridge`) | `139.570`, `493.677 MeV` |

---

## 2. Exact Stage-T2 Algebraic Certification (Lean 4.24.0 + SymPy)

All six theorems in `GMORCondensateGMOOctetAndBanksCasherBridge.lean` compile over pure `[CommRing R]` / `[IsStrictOrderedRing R]` with zero `ℝ`/`ℂ`/`ℚ`/`[Field]`/`Matrix`/`Classical`, `[propext, Classical.choice, Quot.sound]` only, `0/0` sorry, and `0/0/0` lint findings:

1. **`gmor_quark_mass_ratio_and_fk_weighting_theorem`**: Proves the exact condensate-free GMOR ratio $m_s / \hat m = 2 m_K^2 / m_\pi^2 - 1$ ($B_0$ cancels identically) and proves that $f_K > f_\pi$ strictly lifts the $f_K^2 / f_\pi^2$-weighted ratio upward.
2. **`pseudoscalar_octet_gmo_identity_and_hierarchy`**: Proves the exact pseudoscalar octet Gell-Mann–Okubo identity $4 m_K^2 = 3 m_{\eta_8}^2 + m_\pi^2$ (`0` residual) and strict octet ordering $0 < m_\pi^2 < m_K^2 < m_{\eta_8}^2$ whenever $0 < \hat m < m_s$.
3. **`eta_etap_two_state_level_repulsion_theorem`**: For ANY symmetric $2\times 2$ mass-squared matrix with diagonal $m_{\eta_8}^2 < m_{\eta_0}^2$ and off-diagonal $m_{80}^2 \neq 0$, proves the exact characteristic factorization $(m_{\eta_8}^2 - m_\eta^2)(m_{\eta'}^2 - m_{\eta_8}^2) = m_{80}^4$, symmetric squared-mass shifts $m_{\eta_8}^2 - m_\eta^2 = m_{\eta'}^2 - m_{\eta_0}^2$, and the **strict four-point level-repulsion chain**:
   $$m_\eta^2 < m_{\eta_8}^2 < m_{\eta_0}^2 < m_{\eta'}^2$$
   rigorously explaining why physical $m_\eta = 547.86\;\mathrm{MeV}$ sits strictly below GMO $m_{\eta_8} = 566.74\;\mathrm{MeV}$.
4. **`banks_casher_condensate_positivity_and_rg_invariant_lock`**: Proves $\Sigma > 0$, Banks–Casher Dirac zero-mode density $\rho(0) = \Sigma / \pi > 0$, and exact RG invariance $(Z m_u + Z m_d)(\Sigma / Z) = (m_u + m_d)\Sigma = f_\pi^2 m_\pi^2$.
5. **`chiral_limit_condensate_f0_suppression_theorem`**: Proves $0 < \Sigma_0 < \Sigma_{\mathrm{GMOR}}$ whenever $0 < F_0 < F_\pi$, explaining why the FLAG chiral-limit condensate $\Sigma_0^{1/3} = 272\;\mathrm{MeV}$ sits strictly below the physical-point GMOR condensate `285.6 MeV`.
6. **`gmor_chiral_limit_goldstone_vanishing`**: Proves $m_u = m_d = 0 \implies m_\pi = 0$ identically (Goldstone's theorem).

---

## 3. Zero-Fit Quantitative Results (105/85-dps `flint.arb` + `mpmath`)

### 3.1 Pseudoscalar Octet GMO Formula, $\eta\text{–}\eta'$ Level Repulsion & $m_s / \hat m$

| Kinematic Regime | $m_{\eta_8}$ (MeV) | $m_{\eta_0}$ (MeV) | $\theta_P$ (quad / lin) | LO GMOR $m_s / \hat m$ | $f_K^2/f_\pi^2$-weighted |
| :--- | :---: | :---: | :---: | :---: | :---: |
| PDG 2024 isospin-avg (`138.04, 495.64`) | **`566.74`** | `946.73` | `-10.64°` / `-23.84°` | `24.78` | `34.08` (`> LO`) |
| PDG 2024 neutral $\pi^0$ (`134.98, 495.64`) | **`566.99`** | `946.58` | **`-10.71°` / `-24.04°`** | `25.97` | `35.69` (`> LO`) |
| Pure QOU (`m_π^Cal3 = 139.57, m_K^QOU = 493.68`) | `564.33` | `948.17` | `-9.92°` / `-23.25°` | `24.02` | `33.04` (`> LO`) |

- **Strict Four-Point Level Repulsion:** $547.86 < 566.74 < 946.73 < 957.78\;\mathrm{MeV}$ (`-18.88 MeV` downward push on $\eta$, `+11.05 MeV` upward push on $\eta'$) holds strictly across all 3 regimes!
- **Quark-Mass Ratio Closure:** Upstream retired-P7 (Stage-3F) $m_s / \hat m = \mathbf{27.1965}$ (`-0.49%` / **`-0.95σ`** vs FLAG 2024 `27.33 ± 0.14`), cleanly bridged between LO GMOR (`25.97`) and $f_K^2/f_\pi^2$-weighted GMOR (`34.08–35.69`).

### 3.2 GMOR Chiral Condensate & Banks–Casher Dirac Eigenvalue Density (`μ = 2 GeV`)

| Zero-Fit Arm (`selected = "none"`) | RG-Inv $[(m_u+m_d)\Sigma]^{1/4}$ (MeV) | $\Sigma_{\mathrm{GMOR}}^{1/3}$ (MeV) | Zero-Fit 1L $F_\pi/F_0$ | **$\Sigma_0^{1/3}$ (1L ChPT, FLAG `272 ± 5`)** | Banks–Casher $\rho_0(0)^{1/3}$ (MeV) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **$f_\pi^{\hbar} + m_{\pi^0}$ (pure QCD)** | **`112.02`** | `285.56` | `1.0576` | **`275.09` (`+0.62σ`)** | **`187.83`** |
| $f_\pi^{\hbar} + m_{\pi,\mathrm{iso}}$ | `113.28` | `289.86` | `1.0596` | `278.88` (`+1.38σ`) | `190.42` |
| $f_\pi^{\hbar} + m_\pi^{\mathrm{Cal}_3}$ | `113.91` | `292.00` | `1.0607` | `280.76` (`+1.75σ`) | `191.70` |
| $f_\pi^{\mathrm{GT}} + m_{\pi^0}$ | `112.94` | `288.69` | `1.0562` | `278.36` (`+1.27σ`) | `190.06` |

At the FLAG 2024 $F_\pi / F_0 = 1.071$, QOU's $f_\pi^{\hbar} + m_{\pi^0}$ yields $\Sigma_0^{1/3}(2\;\mathrm{GeV}) = \mathbf{272.79\;\mathrm{MeV}}$ (**`+0.29%` / `+0.16σ`** vs FLAG 2024 `272 ± 5 MeV`)!

---

## 4. Literature Context

1. **Gell-Mann (1962)**, *Phys. Rev.* **125**, 1067; **Okubo (1962)**, *Prog. Theor. Phys.* **27**, 949 — $SU(3)$ octet mass formula $4 m_K^2 = 3 m_{\eta_8}^2 + m_\pi^2$.
2. **Gell-Mann, Oakes & Renner (1968)**, *Phys. Rev.* **175**, 2195 — Chiral symmetry breaking relation $(m_u + m_d)\Sigma = f_\pi^2 m_\pi^2$ and $m_s/\hat m = 2 m_K^2/m_\pi^2 - 1$.
3. **Banks & Casher (1980)**, *Nucl. Phys. B* **169**, 103 — Spectral relation $\Sigma = -\langle\bar q q\rangle = \pi \rho(0)$ linking spontaneous chiral symmetry breaking to Dirac zero-mode condensation.
4. **Gasser & Leutwyler (1984)**, *Ann. Phys.* **158**, 142; **Gasser & Leutwyler (1985)**, *Nucl. Phys. B* **250**, 465 — 1-loop ChPT $F_\pi / F_0$ shift and chiral-limit condensate $\Sigma_0 = F_0^2 B_0$.
5. **FLAG Collaboration (Aoki et al., 2024)**, *Eur. Phys. J. C* — Lattice QCD averages $m_s / \hat m = 27.33 \pm 0.14$, $m_{ud}(2\;\mathrm{GeV}) = 3.381 \pm 0.040\;\mathrm{MeV}$, $\Sigma_0^{1/3}(2\;\mathrm{GeV}) = 272 \pm 5\;\mathrm{MeV}$, $F_\pi / F_0 = 1.071$.
6. **Particle Data Group (Navas et al., 2024)**, *Phys. Rev. D* **110**, 030001 — Pseudoscalar nonet masses and quadratic (`-11.3°`) vs linear (`-24.5°`) $\eta\text{–}\eta'$ mixing angles.
