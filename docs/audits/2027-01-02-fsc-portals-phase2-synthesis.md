# Fine-Structure Constant ($\alpha_{\mathrm{EM}}$) Derivation — Phase 2 Synthesis: Complete Audit of Portals 1–4

Date: 2027-01-02. Branch: `claude/fsc-derivation-leads-2027-01-02` (PR `#22924`). Work item: `qou-vwl3`.
Pre-registration commit: `b99536abdca` (`docs/audits/2027-01-02-fsc-portals-preregistration.md`), committed **before** any Phase-2 evaluation.
Script: [`docs/audits/scripts/fsc_phase2_portals_audit.py`](scripts/fsc_phase2_portals_audit.py) (exact symbolic `sympy` + 65-dps `mpmath`, full 2-loop Machacek–Vaughn SM RGE integrator, exit 0, zero `float64`).
Status: **Research synthesis (no paper pages, Lean files, or `ACCURACY.md` modified).**

---

## 0. Executive Summary — Phase 2 Classification Table

Phase 1 (`#22924`) proved 11 independent obstructions classifying `q[9]_q[10]_q` as a selected IR ($q^2 = 0$) ansatz and collapsed the first-principles axiom space to two 1-gap portals (Portal 1: spectral moment $f_0$; Portal 2: meeting rate $\nu = 1/(2f) \in [8.226, 10.700]$ + cutoff $l_0$). Phase 2 attacked **BOTH** surviving portals directly, plus **Portal 3** (zero-$f_0$ elimination via QOU gauge unification) and **Portal 4** (WRT/CS level quantization & parameter-free polylogarithms):

| Portal | Mechanism Tested | Verdict | Exact Quantitative & Structural Result |
|---|---|---|---|
| **P1a** | Continuum $q$-deformed filters ($e^{-u}, e_q, E_q, e_{q^{-2}}$), Jackson integral, & KMS thermal weights | **NO-GO PROVED** | Every normalized filter with $f(0)=1$ gives $f_0^{\mathrm{cont}} = 1$ ($1/\alpha(0) = 30.73$, $4.46\times$ miss). Jackson $\int e^{-u}d_q u = 0.9496$. KMS weights at $\beta \in \{\ln q, 2\ln q, \hbar_q, h\}$ give $f_0 \in [4.30, 10.09]$, ALL below the QCD Landau-pole floor ($f_0^{\min} \approx 11.1$)! |
| **P1b** | Discrete QOU Reeb-clock proper-time Poisson sum $f_0^{\mathrm{disc}}(q;\alpha) = \sum_{k\in\mathbb{Z}} q^{-\alpha k}\tilde{f}(q^{-\alpha k})$ | **NO-GO PROVED** (exact match); **BRACKETS $f_0$** | Exact Poisson summation gives $f_0^{\mathrm{disc}} = \frac{1}{\alpha\ln q}$ up to $3.24\times 10^{-40}$ oscillation! **QCD Landau-pole lower bound** kills $\alpha = 1$ ($9.584$, $\alpha_s<0$) and $\alpha = 2$ ($4.792$). Half-tick $\alpha=1/2$ ($2/\ln q_0 = 19.168$) survives QCD Landau pole, giving $1/\alpha(0) = 154.48$ ($+12.7\%$ from $\mu_{12}$) or $159.28$ ($+16.2\%$ from $\mu_{23}$). Brackets required $f_0 \in [15.88, 18.11]$, but misses by $13\text{–}32\%$ and lacks axiom for dropping $\ln q$ and choosing $\alpha$. |
| **P1c** | Discrete $q$-Dirac / $q$-Casimir spectral zeta residues $\operatorname{Res}_{s=0}\zeta_{D_q}(s)$ | **NO-GO PROVED** | **Exact Laurent Theorem:** Across all 4 book discrete spectra ($q^n$ mult $1$ and $n+1$, $S^2_q$ $[n][n+1]$ mult $1$ and $2n+1$, super-time $q^{(n^2-1)/2}$), $\operatorname{Res}_{s=0} \in \{0,\, \frac{1}{2\ln q},\, \frac{1}{\ln q}\} = \{0,\, 4.792,\, 9.584\}$ — ALL below the QCD Landau-pole floor! |
| **P1d** | Exact 2-loop SM RG shift of required $f_0$ window | **BENCHMARKED** | 2-loop shifts $f_0$ by $<0.6\%$: at $\mu_{12} = 1.089\times 10^{13}\text{ GeV}$, $f_0(\text{B}) = 16.571$ ($33.142$ A); at $\mu_{23} = 2.888\times 10^{16}\text{ GeV}$, $f_0(\text{B, EM}) = 15.879$ ($18.115$ from $g_2=g_3$). |
| **P2a–P2c** | Kinematic tick formulas (`#22869` `(S-time)`), $A_4^*$ lattice Green's function, Bring / $4_1$ ratios | **NO-GO PROVED** | All 5 minimal kinematic formulas give $\nu \in \{0.50, 5.05, 31.71, 45.88, 288.3\}$ — ALL strictly outside $[8.226, 10.700]$. $A_4^*$ is isotropic by $S_5$ Schur's lemma $\implies$ universal $4\pi = 12.566 > 10.700$. Only diagnostic $\mathrm{Area}(\Sigma_4)/g = 3\pi = 9.425$ falls in window, with ZERO derivation as a turn duration. |
| **P3a** | Zero-$f_0$ elimination via `thm:generic-qou-completeness` #5 ($g_1=g_2=g_3$) in minimal 1-Higgs SM | **NO-GO PROVED** (minimal SM) | Eliminating $f_0$ with $(\alpha_s, \sin^2\theta_W)$ predicts $1/\alpha(0) = \mathbf{86.07}$ (1-loop, $-37.2\%$) / $\mathbf{91.07}$ (2-loop, $-33.5\%$). Eliminating $f_0$ with $(\alpha_s, \Lambda_U = M_{\mathrm{Pl}})$ (ZERO weak input!) predicts **$173.81$** (2-loop, $+26.8\%$, $\sin^2\theta_W = 0.2023$). Minimal SM unification **brackets** $137.036$ from opposite sides ($91.1$ vs $173.8$) and cannot derive it! |
| **P3b** | Zero-$f_0$ elimination with corpus Left–Right stage ($M_R$) | **REDUCED TO $M_R$** (diagnostic; $k=14$ fitted) | With 1 bidoublet + 1 doublet pair: $k=12$ gives $109.83$ ($-19.9\%$, $f_0=13.72$); fitted $k=14$ gives **$141.41$** ($+3.19\%$, $\mu_U = 1.44\times 10^{17}\text{ GeV}$, $1/\alpha_U = 47.46 \implies f_0 = \mathbf{18.64}$). Needs an axiom deriving $M_R$. |
| **P4a–P4b** | WRT $SU(2)_k$ Chern–Simons level at real $q_0 > 1$ & parameter-free polylogarithms | **NO-GO PROVED** | $q_0 = e^{i\pi/(k+2)} \implies k+2 = 30.109\,i \notin \mathbb{Z}$ (no integer CS level at real $q_0>1$). All polylogs ($\mathrm{Vol}(4_1) = 2.030$, $\mathrm{Li}_2 = 1.099$, Rogers $L = 1.273$, $\mathrm{Li}_3 = 0.926$, $\zeta(3)-\mathrm{Li}_3 = 0.276$) are $O(0.3\text{–}2.0)$. |

---

## 1. Portal 1 — Spectral Action Cutoff Moment $f_0$ (P1a–P1d)

### 1.1 Exact 2-Loop SM RG Benchmark of the Required $f_0$ Window (P1d)

Integrating the full coupled 2-loop Machacek–Vaughn SM RGEs $(g_1, g_2, g_3, y_t)$ at 65 dps from PDG 2024 inputs at $M_Z = 91.1876\text{ GeV}$ ($\hat{\alpha}^{-1}(M_Z) = 127.951$, $\sin^2\hat{\theta}_W = 0.23122$, $\alpha_s = 0.1180$, $\bar{m}_t(M_Z) = 162.5\text{ GeV}$):

| Loop Order | Crossing Scale | $\mu$ (GeV) | $1/\alpha_2(\mu)$ | $1/\alpha_{\mathrm{EM}}(\mu)$ | Required $f_0$ (Reading B, $\operatorname{Tr}Q^2=32$) | Required $f_0$ (Reading A, $\operatorname{Tr}Q^2=16$) |
|---|---|---:|---:|---:|---:|---:|
| 1-loop SM | $\mu_{12}$ ($\sin^2\theta_W = 3/8$) | $1.031 \times 10^{13}$ | $42.412$ | $113.099$ | **$16.655$** | $33.310$ |
| **2-loop SM** | $\mu_{12}$ ($\sin^2\theta_W = 3/8$) | $1.089 \times 10^{13}$ | $42.198$ | $112.528$ | **$16.571$** | $33.142$ |
| 1-loop SM | $\mu_{23}$ ($g_2 = g_3$) | $9.710 \times 10^{16}$ | $47.024$ | $107.759$ | $15.869$ (EM) / $18.466$ ($g_{2,3}$) | $31.738$ |
| **2-loop SM** | $\mu_{23}$ ($g_2 = g_3$) | $2.888 \times 10^{16}$ | $46.129$ | $107.828$ | **$15.879$ (EM) / $18.115$ ($g_{2,3}$)** | $31.758$ |

Two-loop running moves the required $f_0$ by less than $0.6\%$.

### 1.2 Continuum Filters, KMS Weights, and the Discrete Reeb-Clock Poisson Theorem (P1a–P1b)

1. **Continuum Theorem (P1a):** For every continuum filter normalized by $f(0) = 1$ ($e^{-u}$, Jackson $e_q(-u), E_q(-u)$, $q$-Gaussian $e_{q^{-2}}(-u^2)$), $f_0^{\mathrm{cont}} = f(0) = 1$ identically regardless of $q$, giving $1/\alpha_{\mathrm{EM}}(0) = 30.73$ (Reading B, $4.46\times$ miss). The Jackson $q$-integral $\int_0^\infty e^{-u}\,d_q u = 0.9495977760 \approx \hbar_{q_0}/\ln q_0$ remains $O(1)$.
2. **Exact Poisson Summation on the Discrete QOU Reeb Clock (P1b):**
   Replacing the continuum proper-time integral $\int_0^\infty t\tilde{f}(t)\,dt/t = f(0)$ with the unweighted discrete multiplicative clock sum $f_0^{\mathrm{disc}}(q;\alpha) = \sum_{k\in\mathbb{Z}} q^{-\alpha k}\tilde{f}(q^{-\alpha k})$ yields:
   $$f_0^{\mathrm{disc}}(q; \alpha) = \frac{f(0)}{\alpha\ln q}\left(1 + \delta_{\mathrm{osc}}(q;\alpha)\right), \qquad |\delta_{\mathrm{osc}}(q_0; 1)| = 3.24 \times 10^{-40} \text{ for } \tilde{f}(t)=e^{-t}.$$
   Running the resulting unified coupling $1/\alpha_1 = 1/\alpha_2 = 1/\alpha_3 = \frac{8}{\pi} f_0^{\mathrm{disc}}$ (Reading B) down to $M_Z$ and $q^2 = 0$ via exact 2-loop SM RG exposes a **hard QCD Landau-pole lower bound**:
   - Because $\Delta_3(\mu_{12}\to M_Z) \approx 28.4$ and $\Delta_3(\mu_{23}\to M_Z) \approx 37.2$, any Reading-B $f_0 < 11.1$ (at $\mu_{12}$) or $f_0 < 14.6$ (at $\mu_{23}$) drives $1/\alpha_3(M_Z) < 0$ (QCD Landau pole **above** $M_Z$, unphysical!).
   - Consequently, $\alpha = 1$ ($f_0 = 1/\ln q_0 = 9.584$), $\alpha = 2$ ($4.792$), $1/\hbar_{q_0} = 10.093$, and ALL Bose KMS weights at $\beta \in \{\ln q, 2\ln q, \hbar_q, h\}$ ($f_0 \in [4.30, 10.09]$) are **ruled out** (giving $1/\alpha(0) \approx 58\text{–}97$ AND $\alpha_s(M_Z) < 0$).
   - Only the half-tick clock $\alpha = 1/2$ ($s^2 = q$, $f_0 = 2/\ln q_0 = 19.168$) and half-tick Bose weight $1/(\sqrt{q_0}-1) = 18.672$ survive the QCD Landau-pole floor:

| Discrete Clock / KMS Candidate (Reading B) | $f_0$ | $1/\alpha(0)$ from $\mu_{12}$ (2L) | $1/\alpha(0)$ from $\mu_{23}$ (2L) | $\alpha_s(M_Z)$ from $\mu_{23}$ | Status |
|---|---:|---:|---:|---:|---|
| Full $\mathbb{Z}$-clock, $\alpha=1$ ($1/\ln q_0$) | $9.584$ | $89.62$ | $93.77$ ($-31.6\%$) | $-0.080$ (Landau pole!) | **NO-GO** |
| Unweighted $q$-step $1/\hbar_{q_0}$ | $10.093$ | $93.05$ | $97.37$ ($-29.0\%$) | $-0.087$ (Landau pole!) | **NO-GO** |
| Half-sided $k\ge 0$, $\alpha=1/2$, $g=te^{-t}$ | $12.300$ | $108.40$ | $114.43$ ($-16.5\%$) | $-0.124$ (Landau pole!) | **NO-GO** |
| Half-tick Bose $1/(\sqrt{q_0}-1)$ | $18.672$ | — | $155.94$ ($+13.8\%$) | $+0.1008$ | Off by $+13.8\%$; unmotivated |
| Full $\mathbb{Z}$-clock, $\alpha=1/2$ ($2/\ln q_0$) | $19.168$ | $154.48$ ($+12.7\%$) | $159.28$ ($+16.2\%$) | $+0.0892$ | Off by $+13\text{–}16\%$; $\alpha$, $\ln q$ drop unproved |
| Half-tick $q$-step $2/\hbar_{q_0}$ | $20.185$ | $161.37$ ($+17.8\%$) | $166.14$ ($+21.2\%$) | $+0.0722$ | Off by $+18\text{–}21\%$ |

### 1.3 Discrete $q$-Dirac / $q$-Casimir Spectral Zeta Residues (P1c — Exact Laurent Theorem)

Exact symbolic Laurent expansions of $\zeta_{D_q}(s) = \sum_{n\ge 1} \mathrm{mult}(n)\,\lambda_n^{-s}$ at $s = 0$:
1. Clock $\lambda_n = q^n$, $\mathrm{mult} = 1$: $\zeta(s) = \frac{1}{s\ln q} - \frac{1}{2} + \frac{\ln q}{12}s + O(s^2) \implies \operatorname{Res}_{s=0} = \frac{1}{\ln q} = 9.584$.
2. Quantum plane $\lambda_n = q^n$, $\mathrm{mult} = n+1$: $\zeta(s) = \frac{1}{s^2\ln^2 q} + \frac{1}{s\ln q} - \frac{7}{12} + O(s) \implies \operatorname{Res}_{s=0} = \frac{1}{\ln q} = 9.584$.
3. $S^2_q$ Cartan $\lambda_n = [n]_q[n+1]_q$, $\mathrm{mult} = 1$: $\operatorname{Res}_{s=0} = \frac{1}{2\ln q} = 4.792$.
4. Full $S^2_q$ $\lambda_n = [n]_q[n+1]_q$, $\mathrm{mult} = 2n+1$: pure double pole $\frac{1}{2s^2\ln^2 q} - \frac{11}{12} + O(s) \implies \mathbf{\operatorname{Res}_{s=0} = 0}$.
5. Book's super-time $T = q^{(n^2-1)/2}$: decays super-exponentially $\implies$ **entire in $s$, $\operatorname{Res}_{s=0} = 0$**.

**Verdict P1c (NO-GO PROVED):** Every book discrete $q$-spectrum has $\operatorname{Res}_{s=0}\zeta_{D_q}(s) \in \{0,\, 4.792,\, 9.584\}$, strictly below the QCD Landau-pole floor ($11.1$) and the required $f_0 \approx 16.57$.

---

## 2. Portal 2 — Turn Duration $\nu = 1/(2f) \in [8.226, 10.700]$ Beyond `#22869` (P2a–P2c)

1. **Minimal Kinematic Readings of `#22869`'s `(S-time)` (P2a — NO-GO PROVED):**
   Using $\hbar_q = 1 - q^{-1}$, $c_q = 1/(q-1)$, $t_P = 1/\hbar_q = q/(q-1)$ with $c = 3/4$ (`#22870` `BoundToLine`):
   - $T_{\mathrm{turn}} = t_P$ at $r = c_q t_P$: $\nu = 1/2 = 0.500$ ($1/\alpha_{\mathrm{bare}} = 6.39$) — **OUTSIDE**;
   - $T_{\mathrm{turn}} = t_P$ at $r = c_q$: $\nu = 1/(2\hbar_{q_0}) = 5.046$ ($1/\alpha_{\mathrm{bare}} = 64.49$) — **OUTSIDE**;
   - $T_{\mathrm{turn}} = 2\pi t_P$ at $r = c_q$: $\nu = \pi/\hbar_{q_0} = 31.707$ ($1/\alpha_{\mathrm{bare}} = 405.17$) — **OUTSIDE**;
   - $T_{\mathrm{turn}} = t_P$ at $r = 1$: $\nu = q_0/(2(q_0-1)^2) = 45.885$ ($1/\alpha_{\mathrm{bare}} = 586.35$) — **OUTSIDE**;
   - $T_{\mathrm{turn}} = 2\pi t_P$ at $r = 1$: $\nu = \pi q_0/(q_0-1)^2 = 288.30$ ($1/\alpha_{\mathrm{bare}} = 3684.1$) — **OUTSIDE**.
2. **$A_4^*$ Lattice Green's Function (P2b — NO-GO PROVED):** By $S_5$-irreducibility of the 4-dimensional standard representation on $A_4^*$, the lattice Laplacian $E(k) = \sum_{i=1}^5 2(1-\cos(k\cdot e_i))$ is strictly isotropic at $k \to 0$ (Schur's lemma), so its long-distance 3D Green's function carries the universal solid angle $4\pi = 12.5664 > 10.700$ — strictly outside $[8.226, 10.700]$.
3. **Diagnostic Bring / $4_1$ Geometric Ratios (P2c — NO DERIVATION):**
   $\mathrm{Area}(\Sigma_4) = 12\pi = 37.70$, $\mathrm{Area}(\Sigma_4)/|\chi| = 2\pi = 6.283$, $\mathrm{Area}(\Sigma_4)/b_1 = 3\pi/2 = 4.712$, $4\pi/\mathrm{Vol}(4_1) = 6.191$, $2\pi\,\mathrm{Vol}(4_1) = 12.754$ are all outside; only $\mathrm{Area}(\Sigma_4)/g = 3\pi = 9.4248$ ($1/\alpha_{\mathrm{bare}} = 120.44$) lands inside $[8.226, 10.700]$, and carries **no axiomatic derivation** as a Reeb turn duration.

---

## 3. Portal 3 — Zero-$f_0$ Elimination via QOU Gauge Unification (`thm:generic-qou-completeness` #5)

Because $f_0$ is a common factor across $1/\alpha_1(\Lambda_U) = 1/\alpha_2(\Lambda_U) = 1/\alpha_3(\Lambda_U) = \frac{8}{\pi}f_0$, imposing unification eliminates $f_0$ completely!

### 3.1 Minimal 1-Higgs SM Unification Predictions (P3a — NO-GO PROVED!)

| Zero-$f_0$ Elimination Route | Inputs Used | Loop Order | Predicted $1/\alpha_{\mathrm{EM}}(0)$ | Residual vs $137.036$ | Implied $\mu_U$ (GeV) | Implied $1/\alpha_U$ ($f_0$) |
|---|---|---|---:|---:|---:|---:|
| Scale-free $(\alpha_s, \sin^2\theta_W)$ | PDG $\alpha_s=0.1180$, $\sin^2\theta_W=0.23122$ | 1-loop | **$86.22$** | **$-37.08\%$** | $4.20 \times 10^8$ | $25.57$ ($10.04$) |
| Scale-free $(\alpha_s, \sin^2\theta_W)$ | QOU dressed $\alpha_s=0.11824$, PDG $\sin^2\theta_W$ | 1-loop | **$86.07$** | **$-37.20\%$** | $4.07 \times 10^8$ | $25.52$ ($10.02$) |
| Scale-free $(\alpha_s, \sin^2\theta_W)$ | QOU bare-cell $\alpha_s=0.11687$, PDG $\sin^2\theta_W$ | 1-loop | **$86.97$** | **$-36.54\%$** | $4.88 \times 10^8$ | $25.82$ ($10.14$) |
| Scale-free $(\alpha_s, 1-M_W^2/M_Z^2)$ | QOU dressed $\alpha_s$, QOU $M_W/M_Z$ ($0.22347$) | 1-loop | **$97.57$** | **$-28.80\%$** | $1.04 \times 10^{10}$ | $29.12$ ($11.44$) |
| Scale-free $(\alpha_s, \sin^2\theta_W)$ | PDG $\alpha_s=0.1180$, $\sin^2\theta_W=0.23122$ | **2-loop** | **$91.07$** | **$-33.54\%$** | $1.15 \times 10^9$ | $27.00$ ($10.60$) |
| **Pure $(\alpha_s, \Lambda_U = M_{\mathrm{Pl}})$** (ZERO weak input!) | QOU dressed $\alpha_s=0.11824$, $\Lambda_U = M_{\mathrm{Pl}}$ | 1-loop | **$171.81$** | **$+25.38\%$** | $1.22 \times 10^{19}$ | $52.39$ ($20.57$) |
| **Pure $(\alpha_s, \Lambda_U = M_{\mathrm{Pl}})$** (ZERO weak input!) | QOU dressed $\alpha_s=0.11824$, $\Lambda_U = M_{\mathrm{Pl}}$ | **2-loop** | **$173.81$** | **$+26.84\%$** | $1.22 \times 10^{19}$ | $52.89$ ($20.77$) |
| **Pure $(\alpha_s, \Lambda_U = M_{\mathrm{Pl}})$** (ZERO weak input!) | QOU bare-cell $\alpha_s=0.11687$, $\Lambda_U = M_{\mathrm{Pl}}$ | **2-loop** | **$174.06$** | **$+27.02\%$** | $1.22 \times 10^{19}$ | $52.99$ ($20.81$) |

**Sharp Structural Conclusion (P3a):** Eliminating $f_0$ via `thm:generic-qou-completeness` #5 in the minimal 1-Higgs SM **brackets** $137.036$ from opposite sides — undershooting by $-33.5\%$ ($91.07$) when fixing $(\alpha_s, \sin^2\theta_W)$ and overshooting by $+26.8\%$ ($173.81$, with $\sin^2\theta_W = 0.2023$) when fixing $(\alpha_s, M_{\mathrm{Pl}})$. Minimal SM gauge unification **cannot** derive $\alpha_{\mathrm{EM}}(0)$ without intermediate-scale BSM physics!

### 3.2 Two-Stage Left–Right Chiral Threshold $M_R$ (P3b — Diagnostic)

With the corpus's Left–Right stage (1 bidoublet + 1 doublet pair, $b_{1,\mathrm{eff}}^{\mathrm{LR}} = 1/10$, $b_{2L}^{\mathrm{LR}} = -17/6$, $b_3^{\mathrm{LR}} = -7$; `left-right-one-coupling-comparison.md`):
- $k = 12$ ($M_R = 3.735\times 10^9\text{ GeV}$): $\mu_U = 1.88\times 10^{12}\text{ GeV}$, $1/\alpha_U = 34.93$ ($f_0 = 13.72$), $1/\alpha_{\mathrm{EM}}(0) = \mathbf{109.83}$ ($-19.85\%$).
- $k = 14$ ($M_R = 6.936\times 10^{10}\text{ GeV}$, explicitly recorded as **fitted** in the corpus): $\mu_U = 1.44\times 10^{17}\text{ GeV}$, $1/\alpha_U = 47.46$ (**$f_0 = 18.64$**), $1/\alpha_{\mathrm{EM}}(0) = \mathbf{141.41}$ ($+3.19\%$).

**Diagnostic Cross-Portal Observation (NOT a derivation):** At the Left–Right unification point ($k=14$), the implied spectral moment is $f_0 = \mathbf{18.64}$, which sits remarkably close to the Portal-1 half-tick discrete clock / Bose values $1/(\sqrt{q_0}-1) = 18.67$ and $2/\ln q_0 = 19.17$. However, because $k = 14$ is fitted ($M_R$ is not derived) and neither $\alpha = 1/2$ nor the unweighted clock sum is derived from the axioms, this is strictly recorded as a **diagnostic target for future axiom work**, NOT a derivation.

---

## 4. Portal 4 — WRT Chern–Simons Level & Polylogarithmic Invariants (P4a–P4b)

1. **WRT $SU(2)_k$ Level Obstruction at Real $q_0 > 1$ (P4a — NO-GO PROVED):** WRT level quantization requires $q = e^{i\pi/(k+2)}$ (or $e^{2\pi i/(k+2)}$) on $|q|=1$. At QOU's real substrate $q_0 > 1$, $k + 2 = \frac{i\pi}{\ln q_0} = 30.109\,i \notin \mathbb{Z}$ (or $60.218\,i$). No integer CS level exists.
2. **Parameter-Free Polylogarithms at $q_0$ (P4b — NO-GO PROVED):** $\mathrm{Vol}(4_1) = 2.029883$, $\mathrm{Li}_2(q_0^{-2}) = 1.098499$, Rogers $L(q_0^{-2}) = 1.272693$, $\mathrm{Li}_3(q_0^{-2}) = 0.926320$, $\zeta(3) - \mathrm{Li}_3(q_0^{-2}) = 0.275737$ ($1/(\zeta(3)-\mathrm{Li}_3) = 3.627$). All are $O(0.3\text{–}2.0)$; none yields $\sim 137$ or $f_0 \sim 16\text{–}19$ without free constants.

---

## 5. Master Conclusion Across Phases 1 & 2 (Complete Map of the FSC Problem in QOU)

Across **Phases 1 and 2** (Leads A–E + Portals 1–4, 2 pre-registration commits, 4 exact scripts, zero fitting):
1. **No current QOU axiom or book construction derives $1/\alpha_{\mathrm{EM}}(0) = 137.035999177$ without at least one unfixed datum.**
2. **The corpus formula $q[9]_q[10]_q + \dots$ is definitively classified as a selected IR ($q^2=0$) ansatz** (11 independent proved obstructions + incompatible with UV bare coupling at any scale $\ge 5.16\text{ MeV}$).
3. **Every direct algebraic/braided/topological/spectral-zeta/WRT/polylog/minimal-SM-unification route has now been exhausted with exact proofs.**
4. **What genuinely survives for future axiom development (the exact 2-ingredient frontier):**
   - **Route I (Spectral Action + Left–Right Unification):** Requires **two** new axioms/derivations: (i) a QOU derivation of the Left–Right breaking scale $M_R \sim 7\times 10^{10}\text{ GeV}$ (removing the fitted $k=14$), AND (ii) a QOU derivation of the discrete half-tick ($s^2=q$) spectral filter yielding $f_0 \approx 18.6$ (or eliminating $f_0$ completely from QOU's own $\alpha_s(M_Z)$ + derived $M_R$!).
   - **Route II (Direct Categorical Turn Duration, `#22858` + `#22869` + `#22870`):** Requires deriving BOTH the kinematic-spatial action link `(S-time) + (S-space)` AND a mechanism placing $\nu = 1/(2f)$ strictly inside $[8.226, 10.700]$ together with the lattice cutoff $l_0$.
