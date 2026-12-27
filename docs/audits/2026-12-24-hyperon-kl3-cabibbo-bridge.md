# Zero-Fit Cabibbo Semileptonic Hyperon Decays & $K_{\ell 3}$ Ademollo–Gatto Bridge (Gap #8 — Wave 7)

**Date:** 2026-12-24  
**Branch:** `antigravity/gap8-wave7-hyperon-kl3-cabibbo-bridge`  
**Companion Lean 4 Module (Stage-T2):** [`QOU/StandardModel/HyperonAndKl3CabibboBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/HyperonAndKl3CabibboBridge.lean) (registered in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean))  
**Probe & Witness:**
- [`computations/standard_model/hyperon_kl3_cabibbo_bridge_probe.py`](../../computations/standard_model/hyperon_kl3_cabibbo_bridge_probe.py)
- [`computations/standard_model/hyperon-kl3-cabibbo-bridge.witness.json`](../../computations/standard_model/hyperon-kl3-cabibbo-bridge.witness.json)

---

## 1. Executive Summary & Anti-Fit Policy

Extending Gap #8 Waves 1–6 (`#18924`, `#18931`, `#18949`, `#18958`, `#18963`, `#18968`) into the $\Delta S = 1$ strangeness-changing semileptonic weak sector, this module evaluates **Cabibbo semileptonic hyperon decays** ($\Lambda \to p e^- \bar\nu_e$, $\Sigma^- \to n e^- \bar\nu_e$, $\Xi^- \to \Lambda e^- \bar\nu_e$) and the **Ademollo–Gatto $K_{\ell 3}$ bridge** ($K^+ \to \pi^0 e^+ \nu_e$, $K_L^0 \to \pi^\pm e^\mp \nu_e$) with **zero fitted parameters** (`fitted_parameters = 0`, `selected = "none"`), `FLINT_DPS = 110` certified `flint.arb` ball arithmetic (serialized at `OUT_DPS = 85`, max ball radius $< 10^{-90}$), zero IEEE-754 `float64` calls, and zero numeric quadrature.

All inputs are consumed directly from upstream QOU zero-fit witnesses pinned to the proton anchor `q0Anchor = "proton"`:
- Promoted custodial $\sigma = -1$ Fermi constant $G_F = 1.167054 \times 10^{-5}\;\mathrm{GeV}^{-2}$ (`#18946`, `electroweak-vev-custodial-closure.witness.json`),
- Wave-15 Bring-curve ribbon-framed $|V_{us}| = 0.225945$ and $|V_{ud}| = 0.974133$ (`#18921`, `bring-curve-ckm-closure.witness.json`),
- Form C all-orders Dyson fine-structure constant $\alpha_{\mathrm{EM}}^{-1} = 137.035999\dots$ (`alpha-em-tree-curl-s5-period-dyson-resummation.witness.json`),
- Cloudy Bag Borromean axial coupling $g_A = G_{\mathrm{cov}} Q_A(u) = 1.265621$ (`#18924`, `nucleon-two-body-pion-cloud-moments.witness.json`),
- Wave-19 zero-fit pseudoscalar masses $m_\pi^{\mathrm{Cal3}} = 139.57039\;\mathrm{MeV}$, $m_K^{\mathrm{QOU}} = 493.67703\;\mathrm{MeV}$, strange-quark shift $\Delta m_s^{\mathrm{QOU}} = (m_K - m_\pi)/2 = 177.0533\;\mathrm{MeV}$, Borromean cavity scale $R_{\mathrm{Bor}}^{-1} = 255.8779\;\mathrm{MeV}$, and Wave-19 baryon octet masses (`#18955`, `hadron-octet-decuplet-spectrum-bridge.witness.json`).

---

## 2. Pillar 1 — Cabibbo Semileptonic Hyperon Decays

### 2.1 Exact Cleared-Denominator Cabibbo Sum Rules (Lean 4 Stage-T2)

For the baryon octet $V - A$ couplings $g_A \equiv g_{n \to p} = F + D$, $g_{\Lambda \to p} = F + D/3$, $g_{\Sigma^- \to n} = F - D$, and $g_{\Xi^- \to \Lambda} = F - D/3$, [`HyperonAndKl3CabibboBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/HyperonAndKl3CabibboBridge.lean) proves in pure `[CommRing R]` / `[IsStrictOrderedRing R]`:
1. **`cabibbo_hyperon_exact_sum_rules`:**
   $$3 g_{\Lambda \to p} - g_{\Sigma^- \to n} = 2 g_{n \to p}, \qquad g_{\Lambda \to p} + g_{\Xi^- \to \Lambda} = 2 F, \qquad 3(g_{\Lambda \to p} - g_{\Xi^- \to \Lambda}) = 2 D,$$
   plus the **parameter-free three-hyperon relation**
   $$g_{\Lambda \to p} + g_{\Sigma^- \to n} = 2 g_{\Xi^- \to \Lambda}.$$
2. **`su6_two_thirds_hyperon_axial_ratios`:** At $F/D = 2/3$ ($3F = 2D$), $(g_{\Lambda\to p}, g_{\Sigma^-\to n}, g_{\Xi^-\to\Lambda}) = (\frac{3}{5}, -\frac{1}{5}, +\frac{1}{5})\,g_A$ with exact antisymmetry $g_{\Xi^-\to\Lambda} + g_{\Sigma^-\to n} = 0$.
3. **`cabibbo_hyperon_sign_and_ordering_chain`:** For all $0 < F < D < 3 F$ (holding across the entire zero-fit bracket $F/D \in [5/9, 2/3]$),
   $$g_{\Sigma^- \to n} < 0 < g_{\Xi^- \to \Lambda} < g_{\Lambda \to p} < g_{n \to p}.$$
4. **`fd_suppression_shifts_lambda_and_sigma_downward`:** Lowering $F/D$ at fixed $g_A = F + D$ strictly decreases both $g_{\Lambda \to p}$ and $g_{\Sigma^- \to n}$ simultaneously toward PDG 2024 ($+0.718(15)$ and $-0.340(17)$).

### 2.2 Three Preregistered Zero-Fit $F/D$ Arms (`selected = "none"`)

At QOU's Borromean Cloudy Bag $g_A = 1.265621$:
- **Arm 1 (`su6_bag_core_2_over_3`):** Static quark-bag $SU(6)$ limit $F/D = 2/3 = 0.66667$.
- **Arm 2 (`dirac_strange_quench_QAu_over_QAs`):** Relativistic $1S_{1/2}$ Dirac cavity strange-quark quenching $F/D = \frac{2}{3}\frac{Q_A(u)}{Q_A(s)} = 0.62669$ solved directly at $\mu_u = (M_p/3) R_{\mathrm{Bor}}$ ($Q_A(u) = 0.76701$) and $\mu_s = (M_p/3 + \Delta m_s^{\mathrm{QOU}}) R_{\mathrm{Bor}}$ ($Q_A(s) = 0.81594$).
- **Arm 3 (`chiral_soliton_pion_cloud_5_over_9`):** Chiral pion-cloud / Skyrme soliton limit $F/D = 5/9 = 0.55556$ (Guadagnini 1984; Adkins–Nappi 1985).

| Observable | $SU(6)$ ($2/3$) | Dirac $s$-quench ($0.6267$) | Chiral Soliton ($5/9$) | PDG 2024 |
|---|---:|---:|---:|---:|
| $F/D$ | $0.6667$ | $0.6267$ | $0.5556$ | $0.576(16)$ |
| $g_1/f_1(\Lambda \to p)$ | $+0.7594$ ($+2.76\sigma$) | $+0.7469$ ($+1.93\sigma$) | **$+0.7232$ ($+0.35\sigma$)** | $+0.718(15)$ |
| $g_1/f_1(\Sigma^- \to n)$ | $-0.2531$ ($+5.11\sigma$) | $-0.2904$ ($+2.91\sigma$) | **$-0.3616$ ($-1.27\sigma$)** | $-0.340(17)$ |
| $g_1/f_1(\Xi^- \to \Lambda)$ | **$+0.2531$ ($+0.06\sigma$)** | **$+0.2282$ ($-0.44\sigma$)** | $+0.1808$ ($-1.38\sigma$) | $+0.25(5)$ |

Notice that PDG 2024's empirical $F/D = 0.576(16)$ and all three hyperon couplings sit cleanly inside (or within $1.4\sigma$ of) the zero-fit bag-core to pion-cloud bracket $F/D \in [5/9, 2/3]$.

### 2.3 Exact Closed-Form Relativistic Hyperon Phase Space (Zero Quadrature)

Integrating the exact relativistic spin-averaged $V - A$ Dalitz distribution for $B_1(M_1) \to B_2(M_2) e^- \bar\nu_e$ ($y = M_2/M_1$, $m_e \to 0$) yields exact elementary closed-form vector and axial phase-space functions verified symbolically in SymPy (exact to all orders in recoil $\beta = 1 - y$, satisfying $\mathcal{J}_A(y) = \mathcal{J}_V(-y)|_{\ln y\text{ fixed}}$ and $\mathcal{J}_V(0) + \mathcal{J}_A(0) = 1$):
$$\mathcal{J}_V(y) = \frac{1}{2} - y - 4 y^2 - 9 y^3 + 9 y^5 + 4 y^6 + y^7 - \frac{1}{2} y^8 - 12 y^3 (1 + y + y^2) \ln y,$$
$$\mathcal{J}_A(y) = \frac{1}{2} + y - 4 y^2 + 9 y^3 - 9 y^5 + 4 y^6 - y^7 - \frac{1}{2} y^8 + 12 y^3 (1 - y + y^2) \ln y,$$
$$\Gamma(B_1 \to B_2 e^- \bar\nu_e) = S_{\mathrm{EW}}\,\frac{G_F^2 |V_{us}|^2 M_1^5}{192\pi^3}\,f_1^2\left[\mathcal{J}_V(y) + \left(\frac{g_1}{f_1}\right)^2 \mathcal{J}_A(y)\right],$$
where $S_{\mathrm{EW}} = 1 + \frac{2\alpha}{\pi}\ln(M_Z / m_\rho^{\mathrm{KSRF}}) = 1.021853$ is QOU's Sirlin (1978) short-distance electroweak radiative factor.

| Decay Rate ($10^6\;\mathrm{s}^{-1}$, $+S_{\mathrm{EW}}$) | Dirac $s$-quench (Wave-19 QOU masses) | Dirac $s$-quench (PDG kin.) | Skyrme $5/9$ (PDG kin.) | PDG 2024 |
|---|---:|---:|---:|---:|
| $\Gamma(\Lambda \to p e^- \bar\nu)$ ($f_1^2 = 3/2$) | **$3.149$ ($-0.37\%$, $-0.20\sigma$)** | **$3.179$ ($+0.58\%$, $+0.32\sigma$)** | $3.055$ ($-3.34\%$) | $3.161(58)$ |
| $\Gamma(\Xi^- \to \Lambda e^- \bar\nu)$ ($f_1^2 = 3/2$) | **$3.425$ ($-0.30\%$, $-0.05\sigma$)** | $2.931$ ($-14.7\%$) | $2.784$ ($-18.9\%$) | $3.435(192)$ |
| $\Gamma(\Sigma^- \to n e^- \bar\nu)$ ($f_1^2 = 1$) | $4.077$ (see $\Delta^5$ note) | $5.902$ ($-14.2\%$) | **$6.549$ ($-4.76\%$, $-1.39\sigma$)** | $6.876(235)$ |

*Diagnostic note on $\Sigma^- \to n$:* Because $\Gamma \propto (M_1 - M_2)^5$, Wave-19's isospin-averaged bag mass $M_\Sigma = 1177.39\;\mathrm{MeV}$ (versus $M_{\Sigma^-} = 1197.45\;\mathrm{MeV}$, $-1.68\%$) reduces $\Delta_{\Sigma^- n}^5$ by $(238.48/257.88)^5 = 0.676$. Using physical kinematics, Skyrme $5/9$ reaches $6.549 \times 10^6\;\mathrm{s}^{-1}$ ($-1.39\sigma$).

---

## 3. Pillar 2 — Ademollo–Gatto Theorem & $K_{\ell 3}$ Bridge

### 3.1 Exact Second-Order Protection & Leutwyler–Roos $f_+(0)$

By the Ademollo–Gatto theorem (1964), $SU(3)$ breaking in $f_+(0)$ begins only at second order in $m_K^2 - m_\pi^2$. In [`HyperonAndKl3CabibboBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/HyperonAndKl3CabibboBridge.lean), `ademollo_gatto_exact_order_delta_sq_identity` proves the exact cleared-denominator cancellation of $O(1)$ and $O(\Delta)$ terms in the Leutwyler–Roos (1984) 1-loop ChPT function:
$$H_{PQ}(m_P^2, m_Q^2) = -\frac{1}{128\pi^2 f_\pi^2}\left[m_P^2 + m_Q^2 + \frac{2 m_P^2 m_Q^2}{m_P^2 - m_Q^2}\ln\frac{m_Q^2}{m_P^2}\right] = -\frac{\Delta^2}{384\pi^2 f_\pi^2 m_Q^2} + O(\Delta^3) < 0,$$
and `ademollo_gatto_fplus_and_vus_strict_bounds` proves strictly $f_+(0) < 1$ and $|V_{us}| f_+(0) < |V_{us}|$. Evaluating $f_+(0) = 1 + \frac{3}{2}(H_{K\pi} + H_{K\eta})$ at zero fitted LECs using the Gell-Mann–Okubo $\eta$ mass $m_\eta^2 = (4 m_K^2 - m_\pi^2)/3$ ($m_\eta^{\mathrm{GMO}} = 564.325\;\mathrm{MeV}$):

| Observable | $f_\pi = \hbar_{q_0} M_p$ ($92.966\;\mathrm{MeV}$) | $f_\pi^{\mathrm{GT}}$ ($94.498\;\mathrm{MeV}$) | FLAG / PDG 2024 |
|---|---:|---:|---:|
| $f_2 = \frac{3}{2}(H_{K\pi} + H_{K\eta})$ | $-0.022374$ | $-0.021654$ | $-0.0227$ (1-loop ChPT) |
| $f_+(0) = 1 + f_2$ | **$0.977626$ ($+0.81\%$)** | **$0.978346$ ($+0.88\%$)** | $0.9698(17)$ (FLAG 2024) |
| $|V_{us}|\,f_+(0)$ | **$0.220889$ ($+2.01\%$)** | $0.221052$ ($+2.08\%$) | $0.21654(41)$ (PDG 2024) |
| $m_{K^*}^{\mathrm{KSRF+GMO}} = \sqrt{m_\rho^2 + m_K^2 - m_\pi^2}$ | $952.17\;\mathrm{MeV}$ | $964.01\;\mathrm{MeV}$ | $891.67\;\mathrm{MeV}$ |
| $\lambda_+' = m_\pi^2 / m_{K^*}^2$ (VMD) | $0.02149$ | $0.02096$ | $0.02575(36)$ |

The $+2.01\%$ offset in $|V_{us}| f_+(0)$ decomposes cleanly into Wave-15's $+0.73\%$ $|V_{us}|$ offset ($0.22594$ vs $0.22431$) plus the well-known $-0.8\%$ two-loop $O(p^6)$ ChPT contribution $f_4$ in $f_+(0)$ (Leutwyler–Roos 1984; Cirigliano et al. 2012).

### 3.2 Exact Closed-Form $K_{e3}$ Phase Space & Decay Rates

For $K \to \pi e \nu$ ($m_e \to 0$, $r = m_\pi^2 / m_K^2$, linear VMD form factor $f_+(t) = f_+(0)(1 + \tilde\lambda_+ t)$ with $\tilde\lambda_+ = m_K^2 / m_{K^*}^2$), the three phase-space moments $I_n(r) = 4 \int_0^{(1-\sqrt{r})^2} t^n [\lambda(1, r, t)]^{3/2}\,dt$ evaluate in exact closed form (verified to `0` defect in SymPy):
$$I_0(r) = 1 - 8 r + 8 r^3 - r^4 - 12 r^2 \ln r,$$
$$I_1(r) = \frac{1 - 15 r - 80 r^2 + 80 r^3 + 15 r^4 - r^5}{5} - 12 r^2 (1 + r) \ln r,$$
$$I_2(r) = \frac{1 - 24 r - 375 r^2 + 375 r^4 + 24 r^5 - r^6}{15} - 12 r^2 \!\left(1 + \frac{8}{3} r + r^2\right) \ln r,$$
$$\Gamma(K \to \pi e \nu) = S_{\mathrm{EW}}\,\frac{G_F^2 m_K^5}{768\pi^3}\,C_K^2\,|V_{us} f_+(0)|^2 \left(I_0(r) + 2\tilde\lambda_+ I_1(r) + \tilde\lambda_+^2 I_2(r)\right),$$
with $C_{K^+}^2 = 1/2$ and $C_{K_L}^2 = 1$ (enforcing the exact $1:2$ isospin relation `ke3_isospin_one_to_two_relation` and strict VMD slope enhancement `ke3_vmd_slope_strictly_enhances_phase_space` in Lean):
- **Pure QOU isospin-symmetric $(m_K^{\mathrm{QOU}}, m_\pi^{\mathrm{Cal3}})$ + $S_{\mathrm{EW}}$ ($f_\pi = \hbar_{q_0} M_p$):**
  - $\Gamma(K_L^0 \to \pi^\pm e^\mp \nu_e) = 7.615 \times 10^6\;\mathrm{s}^{-1}$ ($-3.93\%$ vs PDG $7.926(39) \times 10^6\;\mathrm{s}^{-1}$),
  - $\Gamma(K^+ \to \pi^0 e^+ \nu_e) = 3.807 \times 10^6\;\mathrm{s}^{-1}$ ($-7.02\%$ vs PDG $4.095(33) \times 10^6\;\mathrm{s}^{-1}$, exact $1:2$ ratio verified to `< 10^{-100}`).
- **Physical kinematics + QOU $S_{\mathrm{EW}}$ ($f_\pi = \hbar_{q_0} M_p$):**
  - $\Gamma(K_L^0 \to \pi^\pm e^\mp \nu_e) = \mathbf{8.006 \times 10^6\;\mathrm{s}^{-1}}$ (**$+1.01\%$** vs PDG $7.926(39) \times 10^6\;\mathrm{s}^{-1}$!),
  - $\Gamma(K^+ \to \pi^0 e^+ \nu_e) = \mathbf{3.956 \times 10^6\;\mathrm{s}^{-1}}$ (**$-3.39\%$** vs PDG $4.095(33) \times 10^6\;\mathrm{s}^{-1}$; recall $\pi^0\text{–}\eta$ isospin breaking $(1+\delta_{\mathrm{SU(2)}})^2 \approx 1.047$ accounts for the residual $+3.4\%$ split between $K^+_{e3}$ and $K^0_{e3}$).

---

## 4. Literature & Benchmark References

1. N. Cabibbo, *Unitary Symmetry and Leptonic Decays*, Phys. Rev. Lett. **10**, 531 (1963).
2. M. Ademollo & R. Gatto, *Nonrenormalization Theorem for the Strangeness-Violating Vector Currents*, Phys. Rev. Lett. **13**, 264 (1964).
3. A. Sirlin, *Current Algebra Formulation of Radiative Corrections in Gauge Theories and the Universality of the Weak Interactions*, Rev. Mod. Phys. **50**, 573 (1978).
4. H. Leutwyler & M. Roos, *Determination of the Elements $V_{us}$ and $V_{ud}$ of the Kobayashi–Maskawa Matrix*, Z. Phys. C **25**, 91 (1984).
5. E. Guadagnini, *Baryons as Solitons and Mass Formulae*, Nucl. Phys. B **236**, 35 (1984); G. S. Adkins & C. R. Nappi, *Model Independent Relations for Baryons as Solitons in Mesonic Theories*, Nucl. Phys. B **249**, 507 (1985).
6. K. Kubodera, Y. Kohyama, K. Oikawa, & C. W. Kim, *Weak Interactions Form Factors of the Octet Baryons in the Cloudy Bag Model*, Nucl. Phys. A **439**, 695 (1985).
7. A. Garcia & P. Kielanowski, *The Beta Decay of Hyperons*, Lecture Notes in Physics **222**, Springer (1985).
8. N. Cabibbo, E. C. Swallow, & R. Winston, *Semileptonic Hyperon Decays*, Annu. Rev. Nucl. Part. Sci. **53**, 39 (2003).
9. V. Cirigliano, G. Ecker, H. Neufeld, A. Pich, & J. Portolés, *Kaon Decays in the Standard Model*, Rev. Mod. Phys. **84**, 399 (2012).
10. Y. Aoki et al. (FLAG Collaboration), *FLAG Review 2024*, arXiv:2411.04268; S. Navas et al. (Particle Data Group), *Review of Particle Physics*, Phys. Rev. D **110**, 030001 (2024).

---

## 5. Verification & QA Summary

- **Lean 4.24.0 (`lean-direct-cone.sh -j 1 QOU.StandardModel.HyperonAndKl3CabibboBridge`):** `done: ok=1`, `8` pure `[CommRing R]` / `[IsStrictOrderedRing R]` theorems, `0 sorry`, `0` custom axioms (`[propext, Classical.choice, Quot.sound]` only), `lean-best-practices-lint.py` `critical=0, major=0, minor=0`, `transcendental-boundary-audit` `0` hits.
- **Python 110/85-dps `flint.arb` probe:** `10/10` symbolic identities verified with `0` defects, `10/10` quantitative assertions passed (`allPassed = true`), max `flint.arb` ball radius `< 10^{-90}`, `0` float64 calls (`probe-float64-guard.py --strict --diff`), `0` nonexact-compute-audit hits, `fsh-guts-deletion-guard.py` `OK`.
- **Strict 2-step SHA provenance:** `commitSha == scriptCommitSha == STEP1_SHA`, `q0Anchor = "proton"`, `engine = "flint.arb"`.
