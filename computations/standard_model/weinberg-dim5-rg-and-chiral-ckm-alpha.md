# Wave-7 Accuracy & Derivation-Gap Audit: Dim-5 Weinberg RG & Chiral Kaplan-Manohar CKM `alpha` (`qou-w7a3`)

- **Stage-`T2` Lean 4 module (`0 sorry`, `0 [Field]`, `0 R/C`, `0 Matrix`):** `folio/quantum-observable-universe/lean/QOU/StandardModel/WeinbergOperatorRgAndChiralQuarkRatio.lean`
- **Precision & anti-fit discipline:** `WORK_DPS = 95`, `OUT_DPS = 85`, `0` float64, `free_parameters = 0`, `selected = "none"`
- **Proton-pinned $q_0$:** `1.10997858275138080759166909561`
- **Stage-`T2` SymPy symbolic defects:** `0`

## 1. Closed-Form 1-Loop Dim-5 Weinberg Operator ($\alpha_\kappa > 0$) & Two-Way Higgs-Leg Cancellation

In QOU's SM Higgs convention $\mathcal{L} \supset +\mu_{\mathrm{H}}^2 (H^\dagger H) - \lambda_{\mathrm{H}}(H^\dagger H)^2$ ($m_H^2 = 2\lambda_{\mathrm{H}} v^2 \iff \lambda_{\mathrm{AKLR}} = 4\lambda_{\mathrm{H}}$, $\lambda_{\mathrm{Pl}}(q_0) = [3]_{q_0}^2 / 72 = 0.12866872$), Antusch-Drees-Kersten-Lindner-Ratz (2001, correcting Babu-Leung-Pantaleone 1993's $+2\lambda_{\mathrm{H}}$ to $+4\lambda_{\mathrm{H}}$) gives $\alpha_\kappa = -3 g_2^2 + 4\lambda_{\mathrm{H}} + 6 y_t^2 + 6 y_b^2 + 2 y_\tau^2 > 0$ and $\gamma_{\kappa,3} = \alpha_\kappa - 3 y_\tau^2 > 0$. Because $d\ln\kappa / d\ln\mu > 0$, running **downward** $\mu_{\mathrm{UV}} \to M_Z$ strictly suppresses $\kappa_3(M_Z)/\kappa_3(\mu_{\mathrm{UV}}) < 1$, while running $y_\tau$ **upward** $M_Z \to \mu_{\mathrm{UV}}$ cancels the $+6 y_t^2 + 6 y_b^2$ Higgs-leg loops identically via $2\gamma_{y_\tau} - \gamma_{\kappa,3} = 6 y_\tau^2 - 4\lambda_{\mathrm{H}} - \tfrac{3}{2}g_2^2 - \tfrac{9}{2}g_1^2 < 0$:

| Interval $[M_Z, \mu_{\mathrm{hi}}]$ | $\mu_{\mathrm{hi}}$ (GeV) | $\alpha_\kappa(M_Z)$ | $\alpha_\kappa(\mu_{\mathrm{hi}})$ | $\kappa_3(M_Z)/\kappa_3(\mu_{\mathrm{hi}})$ | $[y_\tau(\mu_{\mathrm{hi}})/y_\tau(M_Z)]^2$ | Net 2-Way LR ($y_\tau^2 \kappa_3$) | Net 2-Way PS ($y_c^2 \kappa_3$) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `M4C_k7_lam_Plancherel` | `2.51309e+6` | `4.86696` | `2.12087` | `0.816112` | `1.06875` | `0.872222` | `0.345037` |
| `MR_k12_lam_Plancherel` | `3.73488e+9` | `4.86696` | `1.48052` | `0.752123` | `1.04967` | `0.789479` | `0.218166` |
| `MR_k14_lam_Plancherel` | `6.93593e+10` | `4.86696` | `1.31522` | `0.732965` | `1.03414` | `0.757987` | `0.187367` |
| `MR_k14_lam_UV_IR_mid` | `6.93593e+10` | `4.61327` | `1.06152` | `0.757447` | `1.03414` | `0.783305` | `0.193625` |
| `Lambda_EWB_lam_UV_IR_mid` | `2.14391e+15` | `4.61327` | `1.1701` | `0.633337` | `1.08254` | `0.685612` | `0.125102` |

### Unadjusted Seesaw Neutrino Spectrum Arms (`selected = "none"`)

| Arm | $m_3$ (meV) | $m_2$ (meV) | $\Sigma m_\nu$ (meV) | $\Delta m_{31}^2$ ($\mathrm{eV}^2$) | vs NuFIT 6.0 | $\Delta m_{21}^2$ ($\mathrm{eV}^2$) | vs NuFIT 6.0 |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `LR_k14_bare_mtau_tree_no_RG` | `45.52553` | `11.25836` | `56.78390` | `0.00207257` | `-17.525%` | `0.000126751` | `71.0537%` |
| `LR_k14_ribbon_q0_mtau_tree_no_RG` | `50.53236` | `12.49654` | `63.02891` | `0.00255352` | `1.61242%` | `0.000156164` | `110.747%` |
| `LR_k14_bare_upward_ytau_only_diagnostic` | `45.49618` | `11.25110` | `56.74729` | `0.0020699` | `-17.632%` | `0.000126587` | `70.8332%` |
| `LR_k14_bare_full_two_way_ytau_and_kappa3_RG` | `34.46096` | `8.522122` | `42.98308` | `0.00118756` | `-52.743%` | `7.26266e-5` | `-1.9884%` |
| `LR_k14_ribbon_q0_full_two_way_ytau_and_kappa3_RG` | `38.25092` | `9.459373` | `47.71030` | `0.00146313` | `-41.777%` | `8.94798e-5` | `20.7554%` |
| `PS_M4C_k7_threshold_ribbon_q0_two_way_RG` | `42.59296` | `10.53315` | `53.12611` | `0.00181416` | `-27.808%` | `0.000110947` | `49.7263%` |
| `PS_SU4c_k12_fundamental_yc_two_way_RG` | `23.41835` | `5.791310` | `29.20966` | `0.00054842` | `-78.176%` | `3.35393e-5` | `-54.737%` |
| `SO10_LambdaEWB_over_q2q3_gU_downward_kappa3_RG` | `97.33729` | `24.07130` | `121.4085` | `0.00947455` | `277.021%` | `0.000579428` | `681.953%` |

## 2. Weinberg-Dashen-Kaplan-Manohar Chiral Quark-Mass Ellipse (`selected = "none"`)

Anchored to QOU's zero-fit Georgi-Jarlskog $m_d(2\;\mathrm{GeV}) = 4.054425\;\mathrm{MeV}$, $m_s(2\;\mathrm{GeV}) = 95.01104\;\mathrm{MeV}$, and $m_c(2\;\mathrm{GeV}) = 1.082045\;\mathrm{GeV}$:

| Chiral Arm | $\varepsilon_{\mathrm{EM}}$ | $Q_{\mathrm{KM}}$ | $m_u / m_d$ | Pull vs PDG `0.474(56)` | $m_u(2\;\mathrm{GeV})$ (MeV) | $\theta_{12}^u = \sqrt{m_u/m_c}$ | Ellipse Resid |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `weinberg_1977_LO_dashen_eps_1` | `1.000000` | `24.31265` | `0.558514` | `1.5091 sigma` | `2.264454` | `0.045746` | `1.92e-93` |
| `weinberg_qou_typeB_eps_qDim3_half_LO_S` | `1.521853` | `22.86452` | `0.515843` | `0.7471 sigma` | `2.091447` | `0.043964` | `3.84e-93` |
| `weinberg_qou_doublet_eps_qDim2_LO_S` | `2.010896` | `21.71285` | `0.477922` | `0.0700 sigma` | `1.937701` | `0.042317` | `7.67e-93` |
| `kaplan_manohar_NLO_ellipse_typeB_Q_and_gmor_n40_S` | `1.521853` | `22.86452` | `0.568176` | `1.6817 sigma` | `2.303628` | `0.046140` | `1.92e-93` |

## 3. Skew-Cayley $U_u^\dagger U_d \in SU(3)$ Unitarity-Triangle $\alpha$, $|V_{ub}|$, $J_{\mathrm{CP}}$, & Exact $\bar\theta_{\mathrm{tree}} = 0$ (`selected = "none"`)

| CKM Arm | $m_u/m_d$ | $\sqrt{m_u/m_c}$ | $|V_{ub}|$ (pull) | $J_{\mathrm{CP}}$ (pull) | $\alpha\;({}^\circ)$ (pull vs `85.2(4.8)`) | $\beta\;({}^\circ)$ | $\gamma\;({}^\circ)$ | $|\bar\theta_{\mathrm{tree}}|$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `geometric_step_foil_q0_framed_orth_pi2` | `0.95807` | `0.059916` | `0.0039511` (`2.434s`) | `3.076e-5` (`-0.02s`) | `93.743` (`1.7798s`) | `25.07` | `61.187` | `6.36e-99` |
| `chiral_weinberg_LO_q0_framed_orth_pi2` | `0.55851` | `0.045747` | `0.0035963` (`-1.50s`) | `2.755e-5` (`-2.16s`) | `96.114` (`2.2736s`) | `22.959` | `60.927` | `3.17e-99` |
| `chiral_qou_doublet_eps_q2_q0_framed_orth_pi2` | `0.47792` | `0.042318` | `0.0035129` (`-2.43s`) | `2.68e-5` (`-2.66s`) | `96.795` (`2.4155s`) | `22.437` | `60.768` | `1.2e-98` |
| `chiral_kaplan_manohar_NLO_q0_framed_orth_pi2` | `0.56818` | `0.046141` | `0.0036059` (`-1.40s`) | `2.764e-5` (`-2.10s`) | `96.038` (`2.2579s`) | `23.019` | `60.943` | `1.06e-98` |
| `chiral_weinberg_typeB_q0_framed_bring_Z5_pentagon` | `0.51584` | `0.043964` | `0.0034498` (`-3.13s`) | `2.378e-5` (`-4.67s`) | `83.852` (`-0.280s`) | `26.499` | `69.649` | `2.77e-100` |
| `chiral_qou_doublet_q0_framed_bring_Z5_pentagon` | `0.47792` | `0.042318` | `0.0034154` (`-3.51s`) | `2.351e-5` (`-4.85s`) | `84.084` (`-0.232s`) | `26.266` | `69.65` | `1.89e-99` |
| `chiral_kaplan_manohar_NLO_q0_framed_bring_Z5_pentagon` | `0.56818` | `0.046141` | `0.0034955` (`-2.62s`) | `2.414e-5` (`-4.44s`) | `83.556` (`-0.342s`) | `26.805` | `69.639` | `1.94e-98` |
| `chiral_weinberg_oakes_LO_q0_framed_orth_pi2` | `0.55851` | `0.045747` | `0.0037832` (`0.569s`) | `3.094e-5` (`0.096s`) | `96.682` (`2.3920s`) | `22.412` | `60.906` | `9.37e-99` |
| `chiral_weinberg_oakes_doublet_q0_framed_orth_pi2` | `0.47792` | `0.042318` | `0.003775` (`0.477s`) | `3.151e-5` (`0.470s`) | `97.569` (`2.5768s`) | `21.74` | `60.691` | `5.99e-99` |
| `chiral_weinberg_oakes_typeB_q0_framed_bring_Z5_pentagon` | `0.51584` | `0.043964` | `0.0036797` (`-0.58s`) | `2.747e-5` (`-2.21s`) | `84.301` (`-0.187s`) | `25.889` | `69.81` | `3.35e-98` |
| `chiral_weinberg_oakes_doublet_q0_framed_bring_Z5_pentagon` | `0.47792` | `0.042318` | `0.0036819` (`-0.55s`) | `2.778e-5` (`-2.01s`) | `84.599` (`-0.125s`) | `25.59` | `69.811` | `2.45e-98` |
| `chiral_qou_doublet_unframed_bring_Z5_pentagon` | `0.47792` | `0.042318` | `0.0031391` (`-6.58s`) | `2.145e-5` (`-6.23s`) | `82.723` (`-0.516s`) | `24.595` | `72.682` | `3.49e-99` |
