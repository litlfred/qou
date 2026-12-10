# Preregistration: Wave-8A2 Zero-Fit Miyazawa Isovector Magnetic Exchange ($\mu_p/\mu_n$), Two-Stage Heavy-Doublet Bottom-Quark Running ($\overline{m}_b(\overline{m}_b)$), and Category-6 CAL-3 Pion Scale Maps

- **Date:** 2026-12-09
- **Branch:** `claude/w8a2-miyazawa-mu-twostage-mb-and-cat6-scales-20261209`
- **Probe Script (to be authored after this commit):** `computations/standard_model/miyazawa_mu_twostage_mb_and_cat6_scales_probe.py`
- **Output Witness:** `computations/standard_model/miyazawa-mu-twostage-mb-and-cat6-scales.witness.json`
- **Companion Stage-`T2` Lean 4 Modules:**
  - `folio/quantum-observable-universe/lean/QOU/StandardModel/MiyazawaMagneticMecAndTwoStageBottomRG.lean`
  - `folio/quantum-observable-universe/lean/QOU/Observations/Category6Cal3PionScaleMap.lean`
- **Calibration Inputs Admitted (`NO FITTING, EXCEPT CAL-1/2/3`):**
  1. `CAL-1`: Electron rest mass $m_e$ (CODATA 2022)
  2. `CAL-2`: Proton-pinned deformation modulus $q_0 = \mathrm{q\_at}(95)$ (`q0Anchor = "proton"`, fixing $m_p(q_0)$)
  3. `CAL-3`: Charged-pion rest mass $m_{\pi^\pm}$ (`139.57039 MeV`, PDG 2024; $\bar\lambda_\pi = \hbar c / m_{\pi^\pm}$)
- **Fitted Parameters:** `fitted_parameters = 0` (`selected = "none"` across all theoretical arms; all arms reported side-by-side without post-hoc arm selection).
- **Precision & Exactness Discipline:** `WORK_DPS = 95`, `OUT_DPS = 85`, `0` `float64` operations (`QOU_WITNESS_STRICT_FLOAT64=1`, `probe-float64-guard.py --strict`), `0` numerical root-finders, quadratures, or ODE solvers (`nonexact-compute-audit.py --check` clean).

---

## 1. Target D2 — Zero-Fit Miyazawa / Chemtob–Rho Pion-in-Flight + Pair/Seagull Isovector Magnetic Exchange Shift on $\mu_p / \mu_n$

### 1.1 Baseline & Guardrail (Zero Unit Mixing)
In `QOU.StandardModel.NucleonMagneticMoment` (`muP 1 G = 1/6 + G/2`, `muN 1 G = 1/6 - G/2`), proton and neutron magnetic moments are expressed strictly in dimensionless constituent-quark magneton units (`S = 1`), giving:
$$\frac{\mu_p}{\mu_n}(G) \;=\; \frac{1 + 3G}{1 - 3G}, \qquad g_A(d, G_{\mathrm{ax}}) \;=\; d\,G_{\mathrm{ax}}, \qquad d(q) \;=\; \frac{[3]_q}{[2]_q^2},$$
where $[2]_q = q + q^{-1}$ and $[3]_q = q^2 + 1 + q^{-2}$. On the mirror-invariant spin-up $q$-Clebsch–Gordan nucleon state, the one-body spin–isospin element is
$$G_0(q_0) \;=\; 3 - \frac{4}{[3]_{q_0}},$$
yielding one-body $g_A(q_0) = d(q_0)\,G_0(q_0)$ and one-body $\mu_p/\mu_n(G_0(q_0)) \approx -1.49292$ (`-2.26%` vs CODATA 2022 `-1.45989806`). No nuclear-magneton conversion factor is ever mixed with $1/6$ or $G/2$.

### 1.2 Stage-`T2` Algebraic & $G$-Parity Protection Laws
1. **$G$-Parity Protection of One-Nucleon $g_A$:** With single-pion $G$-parity $G(\pi) = -1$ and $n$-pion multiplicativity $G(n\pi) = (-1)^n$, a two-pion intermediate pair/in-flight state $(\pi^+\pi^-)$ has $G(\pi^+\pi^-) = (-1)^2 = +1$. The isovector electromagnetic current carries $G(J_\mu^{\mathrm{EM,IV}}) = +1 = G(\pi^+\pi^-)$ (allowed), whereas the isovector axial current carries $G(A_\mu^{\mathrm{IV}}) = -1 \neq G(\pi^+\pi^-)$ (forbidden for pure two-pion pair/in-flight exchange without $\Delta(1232)$ excitation). Thus $\delta g_A^{\pi\pi}(0) = 0$ ($G_{\mathrm{ax}} = G_0(q_0)$ unchanged) while $G_{\mathrm{mag}} = G_0(q_0) + \delta G_{\mathrm{MEC}}$ receives $\delta G_{\mathrm{MEC}} > 0$.
2. **Isoscalar Conservation & Strict Monotonicity Bypassing `both_close_iff`:** Over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
   - $\mu_p(1, G + \delta G) + \mu_n(1, G + \delta G) = \mu_p(1, G) + \mu_n(1, G)$ (isoscalar magnetic sum invariant);
   - $(1 + 3(G + \delta G))(1 - 3G) - (1 + 3G)(1 - 3(G + \delta G)) = 6\,\delta G > 0$ for $\delta G > 0$; when $1 - 3G < 0$ and $1 - 3(G + \delta G) < 0$, $(1 - 3G)(1 - 3(G + \delta G)) > 0$, proving $\frac{1 + 3(G + \delta G)}{1 - 3(G + \delta G)} > \frac{1 + 3G}{1 - 3G}$ (strict monotonic shift upward from $-1.49292$ toward $-1.45990$).

### 1.3 Preregistered Zero-Fit Theoretical Arms for $\delta G_{\mathrm{MEC}}(q_0, \mu_\pi)$ (`selected = "none"`, $\mu_\pi := m_{\pi^\pm}/m_p(q_0)$)
All four parameter-free dimensionless arms added onto $G_0(q_0) = 3 - 4/[3]_{q_0}$ are evaluated and reported unadjusted side-by-side:
- **Arm `D2_reeb_hbar_q_miyazawa`:** Reeb-step $\hbar_{q_0}$-gated $(2,1)$-depleted Miyazawa pion-range shift (electromagnetic partner of `#13321`'s Reeb-$\hbar_{q_0}$ axial MEC):
  $$\delta G_{\mathrm{MEC}}^{(\hbar_q)}(q_0) \;=\; \hbar_{q_0}\,d(q_0)\,\frac{m_{\pi^\pm}}{m_p(q_0)}, \qquad \hbar_{q_0} = 1 - q_0^{-1}.$$
- **Arm `D2_skein_half_h_miyazawa`:** Balanced bar-covariant skein-crossing $\frac{1}{2}h_{q_0}$-gated Miyazawa shift ($\mathfrak{E}_\times(q_0) = \frac{1}{2}(q_0 - q_0^{-1})$):
  $$\delta G_{\mathrm{MEC}}^{(h_q/2)}(q_0) \;=\; \frac{q_0 - q_0^{-1}}{2}\,d(q_0)\,\frac{m_{\pi^\pm}}{m_p(q_0)}.$$
- **Arm `D2_chiral_1loop_pair_inflight`:** One-loop constituent-quark chiral pion-in-flight + pair/seagull shift (`Sym³` 3-pair trace factor $4 \times \frac{1}{2\pi} d(q_0)^2$, equivalently $\frac{1}{4\pi} d(q_0)^2$ per pair $\times 3$ pairs $\to$ we report both normalized 1-pair-per-diquark $\frac{1}{2\pi} d(q_0)^2 \mu_\pi$ and 3-pair $\frac{3}{4\pi} d(q_0)^2 \mu_\pi$ explicitly without post-hoc choice; to fix a single unique 1-loop chiral formula here before execution, we preregister the standard Caldi–Pagels / Manohar–Georgi constituent-quark chiral loop $\delta G_{\mathrm{MEC}}^{(1\text{-loop})}(q_0) = \frac{1}{2\pi}\,d(q_0)^2\,\frac{m_{\pi^\pm}}{m_p(q_0)}$):
  $$\delta G_{\mathrm{MEC}}^{(1\text{-loop})}(q_0) \;=\; \frac{1}{2\pi}\,\Bigl(\frac{[3]_{q_0}}{[2]_{q_0}^2}\Bigr)^2\,\frac{m_{\pi^\pm}}{m_p(q_0)}.$$
- **Arm `D2_h3_jucys_murphy_diquark`:** Stage-`T2` $H_3(q_0)$ Jucys–Murphy $(2,1)$ diquark-pole commutator fraction (`h3DiquarkExchangeShift`):
  $$\delta G_{\mathrm{MEC}}^{(J_2)}(q_0) \;=\; \frac{h_{q_0}^2\,(h_{q_0}^2 + 2)}{[3]_{q_0}}\,\frac{m_{\pi^\pm}}{m_p(q_0)}, \qquad h_{q_0} = q_0 - q_0^{-1}.$$

---

## 2. Target D1 — Two-Stage Heavy-Doublet Decoupling Threshold $M_{H_2}^{(k_H)}(q_0)$ on $\overline{m}_b(\overline{m}_b)$

### 2.1 Stage-`T2` 1HDM vs Type-II 2HDM Top-Yukawa Slope & Two-Stage Interpolation Laws
In `heavy_quark_unification_rg_probe.py`, 1-stage running from Pati–Salam $M_{4C}^{(k_U)}(q_0) = M_Z(q_0)(q_0^2 - 1)^{-k_U}$ ($k_U = 7$: $\sqrt{M_Z M_R}$) to $\mu_{t0} = v_{\mathrm{EW}}(q_0)/\sqrt{2}$ with pure `NH2` ($c_{\mathrm{top}} = +1/2$) gives $\overline{m}_b(\overline{m}_b) = 4.0966\;\mathrm{GeV}$ (`-2.07%`), whereas pure `NH1` ($c_{\mathrm{top}} = -3/2$) gives $4.3634\;\mathrm{GeV}$ (`+4.31%`).

In QOU's two-doublet Type-B Higgs sector (`#13291`), the heavy doublet $H_2$ decouples at an intermediate Sweedler rung
$$M_{H_2}^{(k_H)}(q_0) \;=\; M_Z(q_0)\,(q_0^2 - 1)^{-k_H}, \qquad k_H \in \{1, 2, 3, 4, 5, 6\}:$$
- **Above $M_{H_2}^{(k_H)}$ ($\mu \in [M_{H_2}^{(k_H)}, M_{4C}^{(k_U)}]$, Type-II 2HDM, $N_H = 2$):** $H_d$ carries zero top-Yukawa loop ($T_{H_d} = 3 y_b^2 + y_\tau^2$), so
  $$16\pi^2 \frac{d\ln(y_b/y_\tau)}{d\ln\mu} \;=\; +\frac{1}{2} y_t^2 - 8 g_3^2 + 2 g_1^2, \qquad (b_3, b_2, b_1) = \Bigl(-7, -3, \frac{21}{5}\Bigr).$$
- **Below $M_{H_2}^{(k_H)}$ ($\mu \in [\mu_{t0}, M_{H_2}^{(k_H)}]$, 1HDM SM, $N_H = 1$):** Both $y_b$ and $y_\tau$ couple to the single light Higgs doublet $H$, so the $+3 y_t^2$ Higgs wave-function trace cancels identically between $\beta(\ln y_b)$ and $\beta(\ln y_\tau)$, leaving the $Q_L$ wave-function ($+\frac{1}{2}y_t^2$) plus charged-Goldstone vertex ($-2 y_t^2$):
  $$16\pi^2 \frac{d\ln(y_b/y_\tau)}{d\ln\mu} \;=\; -\frac{3}{2} y_t^2 - 8 g_3^2 + 2 g_1^2, \qquad (b_3, b_2, b_1) = \Bigl(-7, -\frac{19}{6}, \frac{41}{10}\Bigr).$$

### 2.2 Closed-Form Two-Stage Evaluation (`selected = "none"`, Zero Pole-Mass Double Counting)
For each color-lepton unification threshold $k_U \in \{6, 7, 8\}$ ($M_{4C}^{(k_U)} = M_Z(q_0)(q_0^2 - 1)^{-k_U}$) and every integer Sweedler decoupling rung $k_H \in \{1, 2, 3, 4, 5, 6\}$ (with $k_H \le k_U$, plus single-stage boundary cross-checks $k_H = 0$ pure-2HDM and $k_H = k_U$ pure-1HDM), we evaluate in closed form (zero ODEs/quadratures):
1. Closed-form two-stage Bernoulli–Hill hypergeometric top-Yukawa integrals $I_{\mathrm{UV}} = \frac{1}{16\pi^2}\int_{M_{H_2}}^{\mu_U} y_t^2\,d\ln\mu$ ($N_H = 2$) and $I_{\mathrm{IR}} = \frac{1}{16\pi^2}\int_{\mu_{t0}}^{M_{H_2}} y_t^2\,d\ln\mu$ ($N_H = 1$), producing the downward top-Yukawa factor $\exp\bigl(\frac{1}{2}(3 I_{\mathrm{IR}} - I_{\mathrm{UV}})\bigr)$;
2. Two-stage 1-loop $U(1)_Y$ factor $(g_1^2(\mu_U)/g_1^2(M_{H_2}))^{-1/b_1^{(2)}} \cdot (g_1^2(M_{H_2})/g_1^2(M_Z))^{-1/b_1^{(1)}}$;
3. Exact 3-loop Chetyrkin–Vermaseren QCD running $c^{(6)}(\alpha_s(\mu_{t0}))/c^{(6)}(\alpha_s(\mu_U)) \cdot c^{(5)}(\alpha_s(M_Z))/c^{(5)}(\alpha_s(\mu_{t0}))$ via closed-form 2-loop Lambert-$W_{-1}$ $\alpha_s$ transport (using QOU's zero-PDG-input Type-B $\alpha_s(M_Z; q_0)$, cross-checked on bare $\mu_{\mathrm{cell}}$);
4. Self-consistent $\overline{\mathrm{MS}}$ fixed point $\overline{m}_b(\overline{m}_b)$ via closed-form Lambert-$W_0$ + contraction (`residual < 1e-88`) and 1-loop QED running below $M_Z$ (**strictly $\overline{\mathrm{MS}}$, zero pole-mass $+4\alpha_s/(3\pi)$ double-counting**).

---

## 3. Target E4 — Category-6 (`Table 3.7b–c`) Zero-Fit CAL-3 Dimensional Scale Maps

Using exclusively CAL-1 ($m_e$), CAL-2 ($q_0, m_p(q_0)$), CAL-3 ($m_{\pi^\pm}, \bar\lambda_\pi = \hbar c / m_{\pi^\pm}$), Form-B $\alpha_{\mathrm{EM}}(q_0)$, grounded 3-strand Borromean Tait-network invariants $(R_0(q_0), \alpha_{\mathrm{SM}}(q_0), \beta_{\mathrm{SM}}(q_0), D_\infty(q_0) = \alpha_{\mathrm{SM}}/\beta_{\mathrm{SM}})$, and gyrator modulus $\gamma(q_0) = \frac{1 + q_0^{-1}}{2}$ (`selected = "none"`):

1. **$NN$ Scattering Lengths $(a_t, a_s)$ in $\mathrm{fm}$ & ${}^1S_0$ Crossover $E_{\mathrm{lab}}$ in $\mathrm{MeV}$:**
   - Zero-fit deuteron binding $B_d(q_0) = \frac{m_e}{3}[3]_{q_0}[4]_{q_0}(1 + h_{q_0}^2)$ (`deuteron-counit-skein-binding`) $\implies \gamma_d(q_0) = \sqrt{m_p(q_0) B_d(q_0)}/(\hbar c)$.
   - Triplet ${}^3S_1$ effective-range map $a_t = \bigl[\gamma_d(q_0)\bigl(1 - \frac{1}{2}\gamma_d(q_0)\,r_{0t}\bigr)\bigr]^{-1} > 0$ across:
     * **Arm `E4_at_uniform_pair`:** $r_{0t} = \frac{6}{5}\bar\lambda_\pi$;
     * **Arm `E4_at_tait_cushion`:** $r_{0t} = D_\infty(q_0)\,\frac{6}{5}\bar\lambda_\pi$.
   - Singlet ${}^1S_0$ Pauli-blocked sub-saddle virtual-state map $a_s < 0$ from the positive Tait cushion compliance excess $D_\infty(q_0) - 1 > 0$ across:
     * **Arm `E4_as_tait_bare`:** $a_s = -\frac{\bar\lambda_\pi}{2\,(D_\infty(q_0) - 1)}$;
     * **Arm `E4_as_tait_gyrator`:** $a_s = -\frac{\bar\lambda_\pi}{2\,\gamma(q_0)\,(D_\infty(q_0) - 1)}$.
   - ${}^1S_0$ grazing-to-repulsive phase-shift crossover $E_{\mathrm{lab}}$ from QOU's bare-nucleon Compton core $r_{\mathrm{core}}(q_0) = 2\bar\lambda_p(q_0) = 2\hbar c / m_p(q_0)$ (`2(\hbar c)^2 / (m_p r_{\mathrm{core}}\bar\lambda_\pi) = m_{\pi^\pm}`) and Tait grazing slope $\alpha_{\mathrm{SM}}(q_0) = -U'_{\mathrm{eff}}(0)$ across:
     * **Arm `E4_Elab_tait_bare`:** $E_{\mathrm{lab}} = \alpha_{\mathrm{SM}}(q_0)\,m_{\pi^\pm}$;
     * **Arm `E4_Elab_tait_gyrator`:** $E_{\mathrm{lab}} = \gamma(q_0)^2\,\alpha_{\mathrm{SM}}(q_0)\,m_{\pi^\pm}$.

2. **Proton Static Dipole Polarizabilities $(\alpha_E^{(p)}, \beta_M^{(p)})$ in $10^{-4}\;\mathrm{fm}^3$:**
   Using QOU's Goldberger–Treiman chiral ratio $g_A(q_0)/f_\pi(q_0) = 4\pi / m_p(q_0)$ (`cottingham_inelastic_polarizability_probe.py`) inside leading-order chiral Compton polarizability $\frac{5\alpha_{\mathrm{EM}} g_A^2}{96\pi f_\pi^2 m_{\pi^\pm}} = \frac{5\pi}{6}\alpha_{\mathrm{EM}}(q_0)\bigl(\frac{m_{\pi^\pm}}{m_p(q_0)}\bigr)^2\bar\lambda_\pi^3$:
   - **Arm `E4_pol_hbchpt_bare`:** $\alpha_E^{(p)} = \frac{5\pi}{6}\alpha_{\mathrm{EM}}(q_0)\bigl(\frac{m_{\pi^\pm}}{m_p(q_0)}\bigr)^2\bar\lambda_\pi^3$, with both pure $\mathcal{O}(p^3)$ diamagnetic $\beta_M^{(p),\pi} = \frac{1}{10}\alpha_E^{(p)}$ and $[2]_{q_0}^2$-depleted Tait-gyrator inductance $\beta_M^{(p),\mathrm{gyr}} = \frac{\gamma(q_0)^2}{[2]_{q_0}^2}\alpha_E^{(p)}$;
   - **Arm `E4_pol_tait_gyrator`:** $\alpha_E^{(p)} = \gamma(q_0)^2\,\frac{5\pi}{6}\alpha_{\mathrm{EM}}(q_0)\bigl(\frac{m_{\pi^\pm}}{m_p(q_0)}\bigr)^2\bar\lambda_\pi^3$ and $\beta_M^{(p)} = \frac{\gamma(q_0)^2}{[2]_{q_0}^2}\,\alpha_E^{(p)}$.

3. **Hadron Deconfinement Crossover Temperature $T_c$ in $\mathrm{MeV}$ at $q_{\mathrm{eff}}(T_c) \in \{q_D, q_N\}$:**
   Evaluated at both algebraic Hecke deconfinement roots $q_D$ ($h_D^2 = (\sqrt{19}-3)/2$, pair dissociation in $H_6$) and $q_N$ ($h_N^2 = \sqrt{3}-1$, nucleon $(2,1)$ Chebyshev root in $H_3$), with $f_\pi(q_0) = \frac{m_p(q_0)\,g_A^{(0)}(q_0)}{4\pi}$ ($g_A^{(0)}(q_0) = \frac{5}{3}\frac{[3]_{q_0}}{[2]_{q_0}^2}$):
   - **Arm `E4_Tc_cal3_crossing_energy`:** Direct CAL-3 pion crossing-energy map (`deconfinement-golden-threshold`) $T_c(q_{\mathrm{crit}}) = \frac{1}{2}(q_{\mathrm{crit}} + q_{\mathrm{crit}}^{-1})\,m_{\pi^\pm}$;
   - **Arm `E4_Tc_gasser_leutwyler_exp`:** 1-loop $SU(2)_L\times SU(2)_R$ Gasser–Leutwyler exponential thermal holonomy $q_{\mathrm{eff}}(T) = q_0 \exp\bigl(\frac{T^2}{8 f_\pi(q_0)^2}\bigr) \implies T_c(q_{\mathrm{crit}}) = \sqrt{8}\,f_\pi(q_0)\,\sqrt{\ln(q_{\mathrm{crit}}/q_0)}$;
   - **Arm `E4_Tc_gasser_leutwyler_linear`:** 1-loop Gasser–Leutwyler additive thermal holonomy $q_{\mathrm{eff}}(T) = q_0 + \frac{T^2}{8 f_\pi(q_0)^2} \implies T_c(q_{\mathrm{crit}}) = \sqrt{8}\,f_\pi(q_0)\,\sqrt{q_{\mathrm{crit}} - q_0}$.

---

## 4. Empirical Comparison Boundary (Strictly Comparison-Side Only)
No value below enters any model equation:
- CODATA 2022 nucleon magnetic-moment ratio: $\mu_p/\mu_n = -1.45989806(34)$ (`codata("proton-neutron magnetic moment ratio")`)
- PDG 2024 $\overline{\mathrm{MS}}$ bottom-quark mass: $\overline{m}_b(\overline{m}_b) = 4.183 \pm 0.007\;\mathrm{GeV}$
- Nijmegen PWA / PDG 2024 $np$ scattering lengths & ${}^1S_0$ crossover: $a_t = +5.419 \pm 0.007\;\mathrm{fm}$, $a_s = -23.740 \pm 0.020\;\mathrm{fm}$, $E_{\mathrm{lab}}(\delta_{{}^1S_0}=0) \approx 250\;\mathrm{MeV}$, $r_c \approx 0.45\;\mathrm{fm}$
- PDG 2024 proton static dipole polarizabilities: $\alpha_E^{(p)} = (11.2 \pm 0.4)\times 10^{-4}\;\mathrm{fm}^3$, $\beta_M^{(p)} = (2.5 \pm 0.4)\times 10^{-4}\;\mathrm{fm}^3$
- HotQCD / Wuppertal–Budapest lattice QCD chiral/deconfinement crossover temperature: $T_c = 156.5 \pm 1.5\;\mathrm{MeV}$
