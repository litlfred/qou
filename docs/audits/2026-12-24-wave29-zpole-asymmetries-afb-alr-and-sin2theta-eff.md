# Wave 29 Audit: Zero-Fit Precision LEP/SLD $Z$-Pole Asymmetries ($A_\ell, A_{\mathrm{LR}}, A_{\mathrm{FB}}^{0,\ell}, A_b, A_c, A_{\mathrm{FB}}^{0,b}, A_{\mathrm{FB}}^{0,c}, R_b, R_c, N_\nu$) & Global $\sin^2\theta_{\mathrm{eff}}^\ell$ Closure

- **Date:** 2026-12-24
- **Branch:** `antigravity/lean-wave29-zpole-asymmetries-afb-alr-and-sin2theta-eff`
- **Status:** Certified zero-fit (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
- **Lean 4.24.0 Module (Stage T2, pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `6` public theorems, `0 sorry`, `0` custom axioms, `0` boundary hits, `0/0/0` lint):**
  `folio/quantum-observable-universe/lean/QOU/StandardModel/ZPoleAsymmetriesAndSin2ThetaEffBridge.lean` (imported in `QOU.lean`)
- **110/85-dps Certified Producer & Witness (`python-flint` `arb` + `mpmath` + `SymPy`, strict 2-step SHA):**
  `computations/standard_model/zpole_asymmetries_sin2theta_eff_probe.py`
  `computations/standard_model/zpole-asymmetries-sin2theta-eff-bridge.witness.json`

---

## 1. Scope & Upstream Zero-Fit QOU Inputs

Extending Wave 4 (`#18954`, $M_W$, $\Gamma_Z$, $R_\ell$), Wave 29 evaluates the complete LEP/SLD $Z$-pole polarization, forward–backward asymmetry, and heavy-flavor branching-fraction suite with **zero fitted parameters** (`fitted_parameters = 0`, `selected = "none"`, zero `N40`) from QOU's proton-pinned electroweak stack:
- $v_{\mathrm{weak}} = 246.2196436\;\mathrm{GeV}$ (promoted custodial $\sigma = -1$, `#18946`),
- $m_H = 125.1930\;\mathrm{GeV}$ (custodial 1-loop Bring–Goldstone, `#18929`),
- $m_t^{\mathrm{pole}} = 172.5135\;\mathrm{GeV}$ (2-loop Pendleton–Ross, `#18944`),
- $\alpha_s(M_Z) = 0.11795$ (upward Lambert-$W$ 4L QCD, `#18996`),
- $\hat{s}_Z^2(\overline{\mathrm{MS}}) = 0.23124716$ (DGG witness `sin2-thetaw-kappa-hat-dgg`).

All LEP/SLD EWWG (2006), PDG (2024), and Janot–Jadach (2020) measurements are strictly isolated inside `comparison_boundary_experimental`.

---

## 2. Formalized Stage-T2 Lean Theorems (`6` Public Theorems, `0 sorry`)

`QOU/StandardModel/ZPoleAsymmetriesAndSin2ThetaEffBridge.lean` compiles constructively over pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (`0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`, `0` boundary hits, `0/0/0` lint):

1. `zpole_asymmetry_universal_bound_and_afb_factorization` — Exact cleared square deficit $(v^2+a^2)^2(1-A^2) = (v^2-a^2)^2 \ge 0$, proving $-1 \le A_f \le 1$ universally (saturating $A^2 = 1 \iff v = \pm a$, e.g., $A_\nu = 1$), plus cleared forward–backward bounds $-3 \le 4 A_{\mathrm{FB}}^{0,f} \le 3$ and $0 \le 4 A_{\mathrm{FB}}^{0,\ell} \le 3$.
2. `zpole_lepton_weinberg_quarter_zero_and_monotonicity` — Exact Weinberg-point zero $4 s = 1 \implies v_\ell = 0 \wedge A_\ell = 0 \wedge A_{\mathrm{FB}}^{0,\ell} = 0$, strict positivity $0 < A_\ell < 1$ on $0 < s < 1/4$, and exact cleared finite-difference identity $w_\ell(s_1) w_\ell(s_2)(A_1 - A_2) = 8(s_2 - s_1)(1 - v_\ell(s_1) v_\ell(s_2))$, proving strict anti-monotonicity **`s_1 < s_2 ↔ A_2 < A_1`**!
3. `zpole_lepton_vs_bottom_sensitivity_dominance` — Exact cleared $A_b$ difference identity, plus rigorous polynomial proofs across the entire electroweak window $22/100 \le s \le 24/100$ that `A_ℓ` has **`> 10×`** larger raw $s$-slope (`12.37×` at `0.23154`) and **`> 45×`** larger fractional logarithmic sensitivity (`78.5×` at `0.23154`) than `A_b` — proving algebraically why $A_{\mathrm{FB}}^{0,b} = \frac{3}{4} A_e A_b$ is **`98.7%` a measurement of $A_e$** and only `1.3%` sensitive to $A_b$!
4. `zpole_rb_rc_tree_sum_nc_cancellation_and_top_suppression` — Exact Born sum rule $2 R_c^{\mathrm{tree}} + 3 R_b^{\mathrm{tree}} = 1$, exact $N_c$-cancellation in $R_b, R_c$ (vs linear $N_c = 3$ scaling of $R_\ell$), and exact cleared heavy-top non-decoupling inequalities **`R_b^{top} < R_b^{tree}`** and **`R_c^{tree} < R_c^{top}`** for every $0 < \rho_b < 1$.
5. `nonvacuity_int_witnesses` — Concrete `ℤ` satisfiability witnesses across §§1–4.
6. `wave29_zpole_asymmetries_capstone_package` — Unified Wave-29 capstone certificate.

---

## 3. Certified 110/85-dps Predictions vs LEP / SLD / PDG 2024 (`selected = "none"`)

Both zero-fit QOU $\sin^2\theta_{\mathrm{eff}}^\ell$ arms — **Arm 1** (2-loop DFGRU/ACFW at QOU $(m_H, m_t, \alpha_s)$: `0.231543`) and **Arm 2** (QOU DGG $\hat{s}_Z^2$ + Gambino–Sirlin `+0.00029`: `0.231537`) — agree to **`5.4 × 10⁻⁶`** and cross-certify against 105-dps `mpmath` to `< 10⁻¹⁰⁴` (`12/12` assertions pass, `8/8` `SymPy` checks `0` defect):

| Observable | QOU Arm 1 (2L DFGRU) | QOU Arm 2 (DGG + GS) | LEP / SLD / PDG 2024 | Pull (Arm 2) |
|---|---:|---:|---:|---:|
| **$\sin^2\theta_{\mathrm{eff}}^\ell$** | `0.231543` | **`0.231537`** | `0.23153 ± 0.00016` | **`+0.04σ`** (`+0.08σ` Arm 1) |
| **$A_\ell$ (LEP $P_\tau$)** | `0.14686` | **`0.14690`** | `0.1465 ± 0.0033` | **`+0.12σ`** |
| **$A_\ell$ (SLD $A_{\mathrm{LR}}$)** | `0.14686` | `0.14690` | `0.15138 ± 0.00216` | `-2.07σ` *(SLD side of tension)* |
| **$A_{\mathrm{FB}}^{0,\ell}$** | `0.01618` | **`0.01619`** | `0.0171 ± 0.0010` | **`-0.91σ`** |
| **$A_c$** | `0.6678` | **`0.6678`** | `0.670 ± 0.027` | **`-0.08σ`** |
| **$A_{\mathrm{FB}}^{0,c}$** | `0.07356` | **`0.07358`** | `0.0707 ± 0.0035` | **`+0.82σ`** |
| **$A_b$** | `0.9347` | **`0.9347`** | `0.923 ± 0.020` | **`+0.58σ`** |
| **$A_{\mathrm{FB}}^{0,b}$** | `0.10295` | `0.10298` | `0.0992 ± 0.0016` | `+2.36σ` *(LEP side of tension)* |
| **$R_b$ (w/ top $Z\to b\bar b$ $\tau_b$)** | `0.21675` | **`0.21675`** | `0.21629 ± 0.00066` | **`+0.69σ`** *(6.0× collapse vs naive `+4.17σ`!)* |
| **$R_c$** | `0.17113` | **`0.17113`** | `0.1721 ± 0.0030` | **`-0.32σ`** |
| **$N_\nu$** | `3` (exact) | **`3` (exact)** | `2.9963 ± 0.0074` (JJ20) | **`+0.50σ`** (`+1.95σ` LEP06) |

- **Algebraic Diagnosis of the Famous LEP $A_{\mathrm{FB}}^{0,b}$ vs SLD $A_{\mathrm{LR}}$ Tension:** Because $A_\ell(s)$ is strictly decreasing in $s$ (`s_SLD = 0.23098 < s_QOU = 0.23154 < s_LEPb = 0.23221` $\implies$ $A_{\mathrm{LEP}b} < A_{\mathrm{QOU}} < A_{\mathrm{SLD}}$) and $A_{\mathrm{FB}}^{0,b} = \frac{3}{4} A_e A_b$ has **`78.5×`** higher fractional sensitivity to $A_e$ than to $A_b$ (**`98.7%` $A_e$ share**), both SLD $A_{\mathrm{LR}}$ (`-2.07σ`) and LEP $A_{\mathrm{FB}}^{0,b}$ (`+2.36σ`) pull $\sin^2\theta_{\mathrm{eff}}^\ell$ in exact opposite directions around QOU's zero-fit prediction (`+0.04σ` vs world average).
- **Direct Top-Quark Non-Decoupling Test ($R_b$):** Omitting the Bernabéu–Pich–Santamaría top-quark triangle vertex ($\tau_b = 0$) gives $R_b^{\mathrm{naive}} = 0.21904$ (**`+4.17σ`** excluded); turning on QOU's 2-loop $m_t = 172.51\;\mathrm{GeV}$ vertex $\tau_b = -0.00574$ collapses the residual **`6.00×`** straight down to **`0.21675` (`+0.69σ`)**!

---

## 4. Literature

1. ALEPH, DELPHI, L3, OPAL, and SLD Collaborations (LEP/SLD EWWG), *Precision electroweak measurements on the $Z$ resonance*, Phys. Rept. **427**, 257–454 (2006) [hep-ex/0509008].
2. J. Bernabéu, A. Pich, and A. Santamaría, *$\Gamma(Z \to b\bar b)$: A signature of hard mass terms for a heavy top quark*, Phys. Lett. B **200**, 569 (1988); J. Fleischer, F. Jegerlehner, P. Rączka, and O. V. Tarasov, Phys. Lett. B **293**, 437 (1992).
3. P. Gambino and A. Sirlin, *Relation between $\sin^2\hat\theta_W(m_Z)$ and $\sin^2\theta_{\mathrm{eff}}^{\mathrm{lept}}$*, Phys. Rev. D **49**, R1160 (1994).
4. M. Awramik, M. Czakon, A. Freitas, and G. Weiglein, *Complete two-loop electroweak fermionic corrections to $\sin^2\theta_{\mathrm{eff}}^{\mathrm{lept}}$*, JHEP **11** (2006) 048 [hep-ph/0608099]; M. Awramik, M. Czakon, and A. Freitas, JHEP **01** (2009) 048.
5. A. Freitas, *Higher-order electroweak corrections to the partial widths and branching ratios of the $Z$ boson*, JHEP **04** (2014) 070; I. Dubovyk, A. Freitas, J. Gluza, T. Riemann, and J. Usovitsch, Phys. Lett. B **783**, 86 (2018) [arXiv:1804.10236].
6. P. Janot and S. Jadach, *Improved Bhabha cross section at LEP and the number of light neutrino species*, Phys. Lett. B **803**, 135319 (2020) [arXiv:1912.02067].
7. S. Navas et al. (Particle Data Group), Phys. Rev. D **110**, 030001 (2024).
8. Upstream QOU PRs: `#18929` ($m_H$), `#18944` ($m_t$), `#18946` ($\sigma = -1$ $v_{\mathrm{weak}}$), `#18954` (Wave 4 EWPO $M_W/\Gamma_Z$), `#18996` (4L $\alpha_s(M_Z)$).
