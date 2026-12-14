# Preregistration: Wave-8 Coupled QOU Beyond-SM & Neutral-Atomic Comparison-Boundary Predictive System (`w8a6`)

- **Date:** `2026-12-09`
- **Branch:** `claude/w8a6-coupled-qou-beyond-sm-predictive-system-20261209`
- **Stage-`T2` Lean module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/CoupledBeyondSmPredictiveSystem.lean`
- **Probe script:** `computations/standard_model/coupled_qou_beyond_sm_predictive_probe.py`
- **Witness output:** `computations/standard_model/coupled-qou-beyond-sm-predictive.witness.json`
- **Precision discipline:** `QOU_COMPUTE_DPS = 95`, `QOU_OUTPUT_DPS = 85`, `QOU_WITNESS_STRICT_FLOAT64 = 1`, zero `float64` on any production or probe path, zero numerical quadratures, zero numerical root-finders, zero ODE solvers.
- **Anti-fit & selection lock (`STRICT`):**
  - `fitted_parameters = 0`
  - `selected = "none"`
  - Calibration inputs permitted: `CAL-1` ($m_e$), proton-pinned $q_0$ ($m_p / m_e$), and `CAL-3` ($m_{\pi^\pm}$) only; PDG electroweak/quark/neutrino benchmarks and AME2020/NUBASE2020 neutral-atom decay data enter **exclusively** at `COMPARISON_BOUNDARY` for post-prediction comparison, never as inputs or selection filters.

---

## 1. Purpose & Motivation

Prior probes evaluated individual beyond-Standard-Model thresholds or comparison-boundary corrections in partial isolation (for example, holding two-stage `N_H = 2` gauge running fixed at `M_Z` while varying the heavy-doublet decoupling threshold $M_{H_2}^{(k_H)}$ only in the bottom-Yukawa sector, or applying the Hartree–Thomas–Fermi–Scott neutral-atomic electron rearrangement $\Delta B_e^{(\beta)}(Z) = B_e(Z + 1) - B_e(Z) > 0$ to $Q_{\beta^-}$ while comparing bare-nuclear $Q_\alpha^{\mathrm{nuc}}$ directly against neutral-atom AME2020 $Q_\alpha^{\mathrm{atom}}$).

This preregistration locks a **single coupled zero-fit predictive system** implementing both QOU's coupled multi-threshold beyond-SM tower ($M_Z \to M_{H_2}^{(k_H)} \to M_{4C}^{(k_U)} \to M_R^{(k_R)} \to \Lambda_{\mathrm{EWB}}$) and the typed `BareNuclearEnergy -> NeutralAtomicEnergy` comparison-boundary operator simultaneously across $\beta^-$ and $\alpha$ decay cohorts.

---

## 2. Stage-`T2` Formal Foundations (`CoupledBeyondSmPredictiveSystem.lean`)

Over arbitrary commutative rings `[CommRing R]` and strict linearly ordered commutative rings `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms, `0` `ℝ/ℂ/Float/Matrix`, `0` division `/`, importing `QOU.Core.OperatorAndMultipoleCompleteness`):

1. **Coupled Multi-Stage Gauge + Bottom-Tau Yukawa + Dimension-5 Weinberg Operator Running Algebra:**
   - **`30×`-cleared 1-loop gauge slope jump at $M_{H_2}$ (`N_H : 1 -> 2`):** At $N_g = 3$, decoupling the Type-B second reflection Higgs doublet $H_2$ shifts $(B_1, B_2, B_3)$ from $(123, -95, -210)$ below $M_{H_2}$ ($B_1 - B_2 = 218$) to $(126, -90, -210)$ above $M_{H_2}$ ($B_1 - B_2 = 216$, jump $(\Delta B_1, \Delta B_2, \Delta B_3) = (+3, +5, 0)$, slope-difference shift $\Delta(B_1 - B_2) = -2$ and electromagnetic combination $5 \Delta B_1 + 3 \Delta B_2 = +30$).
   - **Exact 3-stage projective Georgi–Quinn–Weinberg telescoping & strict monotonicity in $L_{H_2}$:** Across any three log-stages $L_1 + L_2 + L_3 = L_{\mathrm{tot}}$ ($[M_Z, M_{H_2}]$, $[M_{H_2}, M_R]$, $[M_R, \Lambda_{\mathrm{EWB}}]$), $8\,\mathrm{num}(\sin^2\theta_W(M_Z)) - 3\,\mathrm{den}(\sin^2\theta_W(M_Z)) = -15\sum_{s=1}^3 (B_{1,s} - B_{2,s}) L_s$ cancels `inv_aU` identically, telescopes additively across intermediate sub-thresholds (such as $M_{4C} \in [M_{H_2}, M_R]$), and varies strictly monotonically with the $H_2$ decoupling log-height $L_1 = \ln(M_{H_2}/M_Z)$ (`+30 (L_1' - L_1)` shift relative to pure `N_H = 2`).
   - **Coupled `20×`-cleared bottom-to-tau top-Yukawa slope flip:** Across $M_{H_2}$, $20\,\Delta\beta_{b/\tau}$ jumps by $+40\,y_t^2$ ($c_{\mathrm{top}} : -3/2 \to +1/2$), yielding the cleared downward exponent $3 I_{\mathrm{IR}} - I_{\mathrm{UV}} = 4 I_{\mathrm{IR}} - I_{\mathrm{tot}}$.
   - **Coupled 1-loop dimension-5 Weinberg Majorana operator $(L_L H)^2$ shift & telescoping:** Below $M_{H_2}$ (1HDM), $\alpha_\kappa^{(1\mathrm{HDM})} = -3 g_2^2 + 4 \lambda_H + 6 y_t^2 + 6 y_b^2 + 2 y_\tau^2$ and $\gamma_{\kappa,3}^{(1\mathrm{HDM})} = -3 g_2^2 + 4 \lambda_H + 6 y_t^2 + 6 y_b^2 - y_\tau^2$; above $M_{H_2}$ in the Type-II 2HDM sector where $(L_L H_u)^2$ couples exclusively to $H_u$, the $H_u$ wave-function carries $6 y_t^2$ with zero $6 y_b^2 + 2 y_\tau^2$ trace and zero 1HDM self-quartic $4\lambda_H$ double-counting (while lepton-doublet wave-function renormalization without the crossed charged-Higgs vertex shifts $-3 y_\tau^2 \to +y_\tau^2$), giving $\gamma_{\kappa,3}^{(2\mathrm{HDM})} = -3 g_2^2 + 6 y_t^2 + y_\tau^2$, exact `15×`-cleared $SU(2)_L$ gauge elimination $15 \gamma_{\kappa,3}^{(2\mathrm{HDM})} = 20 \gamma_t + 160 g_3^2 + 17 g_1^2 + 15 y_\tau^2$, and exact two-stage telescoping across $M_R \to M_{H_2} \to M_Z$.

2. **Typed `BareNuclearEnergy -> NeutralAtomicEnergy` Comparison-Boundary Operator for Both $Q_{\beta^-}$ and $Q_\alpha$:**
   - **Typed neutral-atomic $\alpha$-decay decomposition (`alpha_atomic_qalpha_decomposition`):** Defining `bareNuclearQAlpha` on `BareNuclearEnergy R` and `neutralAtomicQAlpha` on `NeutralAtomicEnergy R`, applying `toNeutralAtom` to parent $(A, Z)$, daughter $(A - 4, Z - 2)$, and ${}^4\mathrm{He}$ $(4, 2)$ for $2 \le Z$ cancels all $Z$ electron rest masses $((Z - 2)m_e + 2 m_e = Z m_e)$ identically and yields
     $$Q_\alpha^{\mathrm{atom}}(A, Z) = Q_\alpha^{\mathrm{nuc}}(A, Z) + \bigl(B_e(Z - 2) + B_e(2) - B_e(Z)\bigr).$$
   - **Strict lowering of neutral-atom $Q_\alpha$ under superadditive/convex $B_e$ (`alpha_atomic_qalpha_lt_bare`):** Whenever $B_e(Z - 2) + B_e(2) < B_e(Z)$, $Q_\alpha^{\mathrm{atom}}(A, Z) < Q_\alpha^{\mathrm{nuc}}(A, Z)$, opposite in sign to the neutral-atom $Q_{\beta^-}$ lift $B_e(Z + 1) - B_e(Z) > 0$.
   - **Division-free polynomial & cube-root Thomas–Fermi–Scott superadditivity over `[IsStrictOrderedRing R]`:**
     * Integer-power convexity witnesses: $(Z - 2)^2 + 2^2 < Z^2$ (difference $4(Z - 2) > 0$) and $(Z - 2)^3 + 2^3 < Z^3$ (difference $6 Z (Z - 2) > 0$) for $Z > 2$;
     * Exact cleared Thomas–Fermi–Scott identity on $r_{\mathrm{par}}^3 = r_{\mathrm{dau}}^3 + r_{\mathrm{he}}^3$:
       $$\bigl(2 c_{\mathrm{num}} r_{\mathrm{par}}^7 - c_{\mathrm{den}} r_{\mathrm{par}}^6\bigr) - \bigl(2 c_{\mathrm{num}} r_{\mathrm{dau}}^7 - c_{\mathrm{den}} r_{\mathrm{dau}}^6\bigr) - \bigl(2 c_{\mathrm{num}} r_{\mathrm{he}}^7 - c_{\mathrm{den}} r_{\mathrm{he}}^6\bigr)$$
       $$= 2 c_{\mathrm{num}}\bigl(r_{\mathrm{dau}}^6(r_{\mathrm{par}} - r_{\mathrm{dau}}) + r_{\mathrm{he}}^6(r_{\mathrm{par}} - r_{\mathrm{he}})\bigr) + 2(2 r_{\mathrm{par}} c_{\mathrm{num}} - c_{\mathrm{den}})\,r_{\mathrm{dau}}^3 r_{\mathrm{he}}^3 > 0$$
       for all $r_{\mathrm{dau}}, r_{\mathrm{he}}, r_{\mathrm{par}} > 0$ with $r_{\mathrm{par}} \ge 1$ and $c_{\mathrm{den}} \le 2 c_{\mathrm{num}}$ (plus strict superadditivity of the $+c_{\mathrm{DS}} r^5$ Dirac–Schwinger term $(r_{\mathrm{par}}^2 - r_{\mathrm{dau}}^2)r_{\mathrm{dau}}^3 + (r_{\mathrm{par}}^2 - r_{\mathrm{he}}^2)r_{\mathrm{he}}^3 > 0$).

---

## 3. Preregistered Coupled Numerical Evaluation (`selected = "none"`, `fitted_parameters = 0`)

1. **Coupled Beyond-SM Electroweak & Flavour Vector Across Sweedler Rungs $k_H \in \{0, 1, 2, 3, 7\}$ (plus $k_H = 14$ Full-Desert Pure-1HDM Reference) at $k_U = 7, k_R = 14$:**
   - Simultaneously evaluate $(\sin^2\theta_W(M_Z)_{\overline{\mathrm{MS}}}, M_W, \overline{m}_b(\overline{m}_b), \overline{m}_s(2\;\mathrm{GeV}), \overline{m}_c(\overline{m}_c), \sqrt{\Delta m_{31}^2})$ with **all gauge couplings $(g_U, g_1, g_2)$ dynamically coupled to $k_H$** through the 3-stage unification equation $\Lambda_{\mathrm{EWB}} \to M_R^{(14)} \to M_{H_2}^{(k_H)} \to M_Z$, feeding those exact $k_H$-coupled couplings into closed-form Bernoulli top-Yukawa running, 3-loop Chetyrkin quark-mass running, and 2-stage dimension-5 Weinberg neutrino operator running (reporting `SO10_LambdaEWB_over_q3_2stage_RG`, `LR_k14_ribbon_q0_two_way_2stage_RG`, and `LR_k14_ribbon_q0_tree` side-by-side with `selected = "none"`).

2. **Zero-Fit Categorical Hartree–Thomas–Fermi–Scott Neutral-Atomic Operator Across `1,009` $Q_{\beta^-}$ & `1,051` $Q_\alpha$ Emitters + `6` Actinide WKB Half-Lives (`selected = "none"`):**
   - Using QOU's derived Hartree scale $E_h(q_0) = m_e c^2 \alpha_{\mathrm{EM}}(q_0)^2 \approx 27.211386\;\mathrm{eV}$ (`0` fitted parameters), evaluate bare-nuclear ($\Delta B_e = 0$) side-by-side against four zero-fit analytical Thomas–Fermi–Scott profiles $B_e(Z) = E_h(q_0)\bigl[c_{\mathrm{TF}} Z^{7/3} - \tfrac{1}{2} Z^2 + c_{\mathrm{DS}} Z^{5/3}\bigr]$ (`selected = "none"`):
     * `bare_nuclear_no_atomic_boundary`: $B_e(Z) = 0$ (quantifies the type-boundary omission error);
     * `tfs_roberts_variational`: $c_{\mathrm{TF}}^{\mathrm{Rob}} = \frac{1225}{144(12\pi)^{2/3}}$, $c_{\mathrm{DS}} = 0$ (canonical QOU variational exponential screening);
     * `tfs_tietz_closed_form`: $c_{\mathrm{TF}}^{\mathrm{Tietz}} = \frac{12}{7}\bigl(\frac{8}{9\pi^2}\bigr)^{1/3}$, $c_{\mathrm{DS}} = 0$ (rational-screening analytical Thomas–Fermi coefficient);
     * `tfs_fermi_ball_lower_bound`: $c_{\mathrm{TF}}^{\mathrm{ball}} = \frac{12}{7}\bigl(\frac{2}{9\pi^2}\bigr)^{1/3}$, $c_{\mathrm{DS}} = 0$ (uncompressed Fermi-ball analytical lower bound);
     * `tfsd_roberts_dirac_schwinger`: $c_{\mathrm{TF}}^{\mathrm{Rob}} = \frac{1225}{144(12\pi)^{2/3}}$, $c_{\mathrm{DS}}^{\mathrm{TS}} = \frac{22}{9\pi^2}\bigl(\frac{4}{3}\bigr)^{1/3}$ (closed-form Tietz–Schwinger $\frac{11}{9}$ Dirac exchange-kinetic integral $\int_0^\infty (1 + (\pi/8)^{2/3} x)^{-4}\,dx = \frac{4}{3\pi^{2/3}}$, zero fitted parameters and zero numerical ODE/quadrature inputs).
   - Evaluate across all `1,009` `w8a1` composite $Q_{\beta^-}$ transitions and all `1,051` `w8a1` $Q_\alpha$ emitters (on both `w8a1` Davies–Nix `arm_3` and single-Yukawa Landé–Nordheim `arm_7` nuclear cores, `selected = "none"`), plus the 6 canonical trans-lead/actinide Fröman+BCS WKB $\alpha$ half-lives (`210Po`, `212Po`, `214Po`, `222Rn`, `226Ra`, `238U`).
