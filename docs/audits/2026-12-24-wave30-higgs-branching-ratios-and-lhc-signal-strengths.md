# Wave 30 Audit: Zero-Fit Precision Higgs Boson Partial Widths & Branching Ratios ($H \to b\bar b, WW^*, gg, \tau^+\tau^-, c\bar c, ZZ^*, \gamma\gamma, Z\gamma, \mu^+\mu^-$) & LHC Run-2 Closure

- **Date:** 2026-12-24
- **Branch:** `antigravity/lean-wave30-higgs-branching-ratios-and-lhc-signal-strengths`
- **Status:** Certified zero-fit (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
- **Lean 4.24.0 Module (Stage T2, pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `6` public theorems, `0 sorry`, `0` custom axioms, `0` boundary hits, `0/0/0` lint):**
  `folio/quantum-observable-universe/lean/QOU/StandardModel/HiggsBranchingRatiosAndLoopInterferenceBridge.lean` (imported in `QOU.lean`)
- **110/85-dps Certified Producer & Witness (`python-flint` `arb` + `mpmath` + `SymPy`, strict 2-step SHA):**
  `computations/standard_model/higgs_branching_ratios_and_loop_interference_probe.py`
  `computations/standard_model/higgs-branching-ratios-and-loop-interference-bridge.witness.json`

---

## 1. Scope & Upstream Zero-Fit QOU Inputs

Wave 30 evaluates **all nine** major Higgs boson decay channels ($b\bar b, WW^*, gg, \tau^+\tau^-, c\bar c, ZZ^*, \gamma\gamma, Z\gamma, \mu^+\mu^-$) and the total decay width $\Gamma_H$ directly in closed-form 110-dps `flint.arb` (**zero numerical quadrature**, **zero fitted parameters**, `fitted_parameters = 0`, `selected = "none"`, zero `N40`) from QOU's proton-pinned electroweak + QCD stack:
- $m_H = 125.1930\;\mathrm{GeV}$ (custodial 1-loop Bring–Goldstone, `#18929`),
- $v_{\mathrm{weak}} = 246.21964\;\mathrm{GeV}$ (promoted custodial $\sigma = -1$, `#18946`),
- $1/\alpha(0) = 137.0359991737$ (Form C Bloch $B_3$, `#18950`),
- $M_W = 80.35526\;\mathrm{GeV}$ (2-loop ACFW / Plancherel, `#18954`),
- $m_t^{\mathrm{pole}} = 172.5135\;\mathrm{GeV}$, $\bar m_c(m_c) = 1.2757\;\mathrm{GeV}$ (Wave 18 `#18944`),
- $\alpha_s(M_Z) = 0.11795 \xrightarrow{\text{4L RK4}} \alpha_s(m_H) = 0.112565$ (Wave 26 `#18996`),
- $m_\tau = 1.776969\;\mathrm{GeV}$ (Koide `#18940`).

All CERN LHCHWG (2016), PDG (2024), and ATLAS/CMS Run-2 benchmarks are strictly isolated in `comparison_boundary_experimental`.

---

## 2. Formalized Stage-T2 Lean Theorems (`6` Public Theorems, `0 sorry`)

`QOU/StandardModel/HiggsBranchingRatiosAndLoopInterferenceBridge.lean` compiles over pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (`0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`, `0` boundary hits, `0/0/0` lint):

1. `higgs_fermion_width_mass_squared_and_color_scaling` — Exact cleared Yukawa ratio $\Gamma_b m_\tau^2 = N_c \Delta_{\mathrm{QCD}} m_b^2 \Gamma_\tau$, charm-to-bottom ratio $\Gamma_c m_b^2 \Delta_b = \Gamma_b m_c^2 \Delta_c$, and strict dominance $N_c \Gamma_\tau < \Gamma_b$.
2. `higgs_diphoton_destructive_interference_and_sign_flip_boost` — For ANY $A_W < 0 < A_t$ with $A_t < -A_W$, proves strict destructive interference $(A_W + A_t)^2 < A_W^2 < (A_W - A_t)^2$; and via the exact algebraic identity $(A_W - A_t)^2 - 2(A_W + A_t)^2 = (5 A_t + A_W)(-A_W - A_t) + 4 A_t^2$, proves that for every $A_t < -A_W \le 5 A_t$, flipping $y_t \to -y_t$ strictly more than doubles $\Gamma(H \to \gamma\gamma)$ (**`2 (A_W + A_t)² < (A_W - A_t)²`**)!
3. `higgs_diphoton_low_energy_heavy_top_limit` — At exact low-energy limits $3 A_{1/2}(0) = 4$, $A_1(0) = -7$, $N_c = 3$, $3 Q_t = 2$: proves $|A_W(0)/A_t(0)| = 63/16 = 3.9375$, cleared SM square `(-63 + 16)² = 2209` vs flipped `(-63 - 16)² = 6241`, and `2 * 2209 < 6241` (`2.825×`).
4. `higgs_branching_ratio_simplex_and_monotonicity` — Exact 8-channel simplex $\sum \mathrm{BR}_i = 1$, $0 \le \mathrm{BR}_i \le 1$, strict self-increase $G_1 < G_1' \implies \mathrm{BR}_1 < \mathrm{BR}_1'$, and strict spectator dilution $G_1 < G_1' \implies \mathrm{BR}_2' < \mathrm{BR}_2$.
5. `nonvacuity_int_witnesses` — Concrete `ℤ` satisfiability witnesses across §§1–3.
6. `wave30_higgs_branching_ratios_capstone_package` — Unified Wave-30 capstone certificate.

---

## 3. Certified 110/85-dps Predictions vs CERN LHCHWG & ATLAS/CMS Run-2

Cross-certified independently between 110-dps `flint.arb` and 105-dps `mpmath` to **`2.97 × 10⁻¹⁰⁰`** (all `12/12` assertions pass, `7/7` `SymPy` checks `0` defect, `RK4` step-doubling `< 10⁻¹⁹`, simplex sum residual `< 10⁻¹⁰⁹`):

- **4-Loop QCD Running to $m_H = 125.1930\;\mathrm{GeV}$:** $\alpha_s(m_H) = 0.112565$, $\bar m_b(m_H) = 2.7915\;\mathrm{GeV}$, $\bar m_c(m_H) = 0.6193\;\mathrm{GeV}$.
- **Total Decay Width:** **$\Gamma_H = 4.0439\;\mathrm{MeV}$** vs LHCHWG SM `4.07 MeV` (**`-0.64%`**!) and ATLAS/CMS direct `3.2^{+2.4}_{-1.7} MeV` (`+0.35σ`).

| Decay Channel | Zero-Fit QOU $\Gamma_i$ (MeV) | Zero-Fit QOU $\mathrm{BR}_i$ | LHCHWG SM $\mathrm{BR}_i$ | Physics Notes |
|---|---:|---:|---:|---|
| **$H \to b\bar b$** | `2.4046` | **`59.46%`** | `58.24%` | 3L $\bar m_b(m_H)$ + N3LO BCK QCD + CKS $\Delta_t$ |
| **$H \to WW^*$** | `0.7977` | **`19.73%`** | `21.37%` | Exact closed-form 3-body Keung–Marciano (`+8.5%` 4-body `W*W*` $\Gamma_W$ shift → `21.4%`) |
| **$H \to gg$** | `0.3610` | **`8.93%`** | `8.19%` | Exact 1L top loop + NNLO CKS $K_{gg}$ (`-6%` $b$-loop interference → `8.4%`) |
| **$H \to \tau^+\tau^-$** | `0.2591` | **`6.41%`** | `6.27%` | Koide $m_\tau$ + exact $\beta_\tau^3$ phase space |
| **$H \to c\bar c$** | `0.1191` | **`2.945%`** | `2.89%` | 3L $\bar m_c(m_H)$ from Wave 18 `#18944` (`+1.90%` vs LHCHWG) |
| **$H \to ZZ^*$** | `0.0860` | **`2.13%`** | `2.62%` | Exact 3-body Keung–Marciano (`+23%` 4-body `Z*Z*` $\Gamma_Z$ shift → `2.62%`) |
| **$H \to \gamma\gamma$** | `0.009164` | **`0.2266%`** | **`0.227%`** | **`-0.17%` vs LHCHWG!** Destructive $A_W = -8.3320$ vs $A_t = +1.8355$ |
| **$H \to Z\gamma$** | `0.006229` | **`0.1540%`** | **`0.153%`** | **`+0.68%` vs LHCHWG!** Exact Bergström–Hulth 1L $I_1, I_2$ |
| **$H \to \mu^+\mu^-$** | `0.000917` | **`0.0227%`** | `0.0218%` | Pure Yukawa $m_\mu^2$ scaling |

- **Direct LHC Proof of Destructive $W$-vs-$t$ Interference in $H \to \gamma\gamma$:**
  - At QOU inputs: $A_1(\tau_W) = -8.3320$, $N_c Q_t^2 A_{1/2}(\tau_t) = +1.8355$ ($|A_W/A_t| = 4.539 \in (1, 5)$), sum $A_{\mathrm{SM}} = -6.4965$.
  - Flipping the top Yukawa sign ($y_t \to -y_t$) gives $A_{\mathrm{flip}} = -10.1675$, boosting $\Gamma(H \to \gamma\gamma)$ by **`2.4495×`** — **excluded by `+22.5σ`** against the ATLAS+CMS Run-2 combination $\mu_{\gamma\gamma} = 1.10 \pm 0.06$!

---

## 4. Literature

1. W.-Y. Keung and W. J. Marciano, *Higgs-scalar decays: $H \to W^\pm + X$*, Phys. Rev. D **30**, 248 (1984).
2. L. Bergström and G. Hulth, *Induced Higgs couplings to neutral bosons in $e^+e^-$ collisions*, Nucl. Phys. B **259**, 137 (1985).
3. A. Djouadi, *The Anatomy of Electro-Weak Symmetry Breaking. I: The Higgs boson in the Standard Model*, Phys. Rept. **457**, 1–216 (2008) [hep-ph/0503172].
4. K. G. Chetyrkin, B. A. Kniehl, and M. Steinhauser, *Hadronic Higgs decay to order $\alpha_s^4$*, Phys. Rev. Lett. **79**, 353 (1997); Phys. Rev. D **57**, 1790 (1998).
5. P. A. Baikov, K. G. Chetyrkin, and J. H. Kühn, *Scalar correlator at $O(\alpha_s^4)$, Higgs decay into $b$-quarks and bounds on the light quark masses*, Phys. Rev. Lett. **96**, 012003 (2006).
6. J. A. M. Vermaseren, S. A. Larin, and T. van Ritbergen, Phys. Lett. B **405**, 327 (1997); K. G. Chetyrkin, Phys. Lett. B **404**, 161 (1997).
7. LHC Higgs Cross Section Working Group (D. de Florian et al.), *Handbook of LHC Higgs Cross Sections: 4*, CERN-2017-002-M [arXiv:1610.07922].
8. S. Navas et al. (Particle Data Group), Phys. Rev. D **110**, 030001 (2024); ATLAS & CMS Collaborations, Nature **607**, 52 & 60 (2022); PRL **132**, 021803 (2024) ($H \to Z\gamma$).
9. Upstream QOU PRs: `#18929` ($m_H$), `#18940` ($m_\tau$), `#18944` ($m_t, m_c$), `#18946` ($v_{\mathrm{weak}}$), `#18950` ($\alpha$), `#18954` ($M_W$), `#18996` (4L $\alpha_s$).
