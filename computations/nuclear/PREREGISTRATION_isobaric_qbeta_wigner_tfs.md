# Pre-Registration: Pre-Archimedean Shared-`A` Isobaric Perturbation Operator, Unit-Exact Cottingham `Q_n(q₀)`, Wigner `SU(4)` `|N - Z|(|N - Z| + 4)` Symmetry Kink, Lipkin–Nogami Deformed Gap Smoothing, & Zero-Fit Hartree–Thomas–Fermi–Scott Atomic Rearrangement `ΔB_e(Z)` (2026-12-09)

Bean `qou-w7a5` (`w7a5-qbeta-sub8`). Written and committed **in its own commit prior to running** `computations/nuclear/isobaric_qbeta_wigner_tfs_probe.py` against `AME2020`.

## 1. Strict Calibration, Precision & Anti-Fit Protocol (`NO FITTING, EXCEPT CAL-1/2/3`)

- **Working / output precision:** `mpmath` at `WORK_DPS = 95` (`QOU_COMPUTE_DPS=95`, `QOU_OUTPUT_DPS=85`), zero `float64` imports, casts, or literals (`parse_float=str` on all JSON loads).
- **Allowed physical inputs (CAL-1/2/3 only, zero nuclear fits):**
  1. **CAL-1:** Electron mass $m_e$ (`codata("electron mass energy equivalent in MeV")`).
  2. **Proton-pinned substrate modulus:** $q_0 = \texttt{q\_at}(95)$ from $m_p / m_e$ (`q0Anchor = "proton"`), fixing the Form-B Bring–Schwinger fine-structure root $\alpha_{\mathrm{EM}}(q_0) = \texttt{solve\_form\_b\_alpha}(q_0)$ (`137.035999127\dots^{-1}`) and categorical Hartree energy
     $$E_h(q_0) = m_e c^2\,\alpha_{\mathrm{EM}}(q_0)^2.$$
  3. **CAL-3:** Charged-pion mass $m_{\pi^\pm} = 139.57039\;\mathrm{MeV}$, fixing reduced pion Compton length $\bar{\lambda}_\pi = \hbar c / m_{\pi^\pm}$, virial Fermi-droplet symmetry scale $2 a_{\mathrm{kin}}^{\mathrm{FCC}} = \frac{1}{3}\bigl(\frac{3\pi^2}{4}\bigr)^{2/3} \frac{m_{\pi^\pm}^2}{m_p(q_0)}$, droplet surface-to-volume ratio $\kappa_{SS}(q_0) = \frac{9}{4} q_0^{-1}$, tetrahedral contact weight $w_{\mathrm{tet}}(q_0)$, and framing Thomas–Dirac spin–orbit scale $E_{\mathrm{TD}}(q_0) = \frac{(q_0 - q_0^{-1})^2 m_{\pi^\pm}^2}{2 m_p(q_0)}$.
- **Zero post-hoc selection (`selected = "none"`):** Every candidate arm below contains **zero** fitted parameters and is reported side-by-side without post-hoc arm selection across all `1,009` composite `AME2020` $\beta^-$ transitions, all `2,542` `AME2020` nuclear bindings, and all `1,051` `AME2020` $\alpha$-emitters (plus the canonical 6-emitter trans-lead/actinide Fröman+BCS WKB cohort).

## 2. Pre-Registered Zero-Fit Mathematical & Physical Mechanisms

### M1. Pre-Archimedean Shared-`A` Isobaric Difference Cancellation (`[CommRing R]`)
Decomposing nuclear binding at $A = Z + N$ into any purely $A$-dependent bulk volume, surface, and smooth Strutinsky envelope $B_{\mathrm{core}}(A)$ plus isobaric state functional $B_{\mathrm{iso}}(A, Z, N)$,
$$B(Z, N) = B_{\mathrm{core}}(A) + B_{\mathrm{iso}}(A, Z, N),$$
every $\beta^-$ step $(Z, N) \to (Z + 1, N - 1)$ ($N \ge 1$) satisfies $(Z + 1) + (N - 1) = Z + N = A$ and cancels $B_{\mathrm{core}}(A)$ identically over `[CommRing R]` before Archimedean evaluation:
$$\Delta_{\beta^-} B(Z, N) := B(Z + 1, N - 1) - B(Z, N) = B_{\mathrm{iso}}(A, Z + 1, N - 1) - B_{\mathrm{iso}}(A, Z, N).$$

### M2. Unit-Exact Inelastic Cottingham + Reeb Foldy–Darwin Free-Neutron Endpoint $Q_n(q_0)$
Replaces the legacy `master-atlas` `q_beta_base_MeV` offset ($0.765090\;\mathrm{MeV}$, $-17.24\;\mathrm{keV}$ bias) used in `#13312` with the unit-exact four-strand Type-B $(3, 1)$ strong + Walker–Loud once-subtracted $\mathrm{SU}(6)$ Reeb-dipole Cottingham + Reeb $1 / (96 q_0^2)$ Foldy–Darwin recoil endpoint (`#13305`, `qou-w5m4`):
$$\Delta m_{np}^{\mathrm{A1}}(q_0) = \Bigl[(q_0^2 - 1)^4 m_p(q_0) + \frac{\alpha_{\mathrm{EM}}(q_0)}{2\pi} m_p(q_0)\bigl(-I_E^{\mathrm{WL}}(\kappa_{\mathrm{Reeb}}) + (\mu_n^2 - \mu_p^2)_{\mathrm{Reeb}} I_M^{\mathrm{WL}}(\kappa_{\mathrm{Reeb}})\bigr)\Bigr]\!\left(1 - \frac{1}{96 q_0^2}\right),$$
$$Q_n(q_0) = \Delta m_{np}^{\mathrm{A1}}(q_0) - m_e \approx 0.782369\;\mathrm{MeV} \quad (+0.0045\%\text{ vs }0.782334\;\mathrm{MeV}).$$
Leaves all `2,542` nuclear bindings and `1,051` derived $Q_\alpha$ values identically unchanged (`0` shift).

### M3. Zero-Fit Categorical Hartree–Thomas–Fermi–Scott Atomic Electron-Shell Rearrangement $\Delta B_e(Z)$
Tabulated `AME2020` $Q_{\beta^-}^{\mathrm{AME}}(Z, N) = [M_{\mathrm{atom}}(Z, N) - M_{\mathrm{atom}}(Z + 1, N - 1)] c^2$ measures neutral atomic mass differences, which exceed bare nuclear $Q_{\beta^-}^{\mathrm{nuclear}}(Z, N)$ by the positive neutral-atom electron binding energy gain:
$$Q_{\beta^-}^{\mathrm{atomic}}(Z, N) = Q_{\beta^-}^{\mathrm{nuclear}}(Z, N) + \Delta B_e(Z), \qquad \Delta B_e(Z) := B_e(Z + 1) - B_e(Z) > 0.$$
Using the Roberts closed-form Thomas–Fermi constant $c_{\mathrm{TF}}^{\mathrm{Rob}} = \frac{1225}{144(12\pi)^{2/3}}$ and Scott's exact inner K-shell quantum correction $-\frac{1}{2} Z^2 E_h$ (Scott 1952) at categorical Hartree scale $E_h(q_0) = m_e c^2\,\alpha_{\mathrm{EM}}(q_0)^2$:
$$B_e^{\mathrm{TFS}}(Z) = E_h(q_0)\!\left(c_{\mathrm{TF}}^{\mathrm{Rob}} Z^{7/3} - \frac{1}{2} Z^2\right), \qquad \Delta B_e^{\mathrm{TFS}}(Z) = B_e^{\mathrm{TFS}}(Z + 1) - B_e^{\mathrm{TFS}}(Z) > 0 \quad (\forall Z \ge 1).$$

### M4. Shared-`A` Hellmann–Feynman Deformation-Averaged Nilsson Isobaric Difference & Complete Magic-Core Coverage
Across all doubly-magic floor cores $c_A = Z_{\mathrm{floor}} + N_{\mathrm{floor}} \ge 4$ of `CLOSURES = (0, 2, 8, 20, 28, 50, 82, 126, 184, 258)`, let $\beta_2(i) = \beta_2^{\mathrm{eff}}(Z, N)$ and $\beta_2(f) = \beta_2^{\mathrm{eff}}(Z + 1, N - 1)$ be the level-crossing-saturated Nilsson deformations, with shared-`A` midpoint and step
$$\bar{\beta}_2 := \frac{\beta_2(i) + \beta_2(f)}{2}, \qquad \Delta\beta_2 := \beta_2(f) - \beta_2(i), \qquad \bar{\theta}_{\mathrm{eff}}^2 := \left(\frac{\bar{\beta}_2}{\beta_0(A)}\right)^2.$$
By variational stationarity $\partial E_{\mathrm{def}} / \partial\beta_2 |_{\beta_2^*} = 0$ (Hellmann–Feynman theorem), expanding around $\bar{\beta}_2$ eliminates spurious first-order $\bar{S}_0 (e^{-\theta_f^2} - e^{-\theta_i^2})$ subtraction jitter and cancels the shared-`A` surface stiffness $\frac{2}{5} a_{\mathrm{surf}} A^{2/3}$ inside $C_2^{\mathrm{BW}}(Z, A)$, leaving the fixed-shape Nilsson shell step plus quadratic shape relaxation:
$$\Delta_{\beta^-}^{\mathrm{HF}} B_{\mathrm{sh}}(Z, N) = \bigl(S_0(Z + 1, N - 1) - S_0(Z, N)\bigr)\,e^{-\bar{\theta}_{\mathrm{eff}}^2} + \frac{\eta_{\mathrm{BW}}}{8}\bigl(C_2^{\mathrm{BW}}(Z + 1, A) - C_2^{\mathrm{BW}}(Z, A)\bigr)(\Delta\beta_2)^2$$
(with $\eta_{\mathrm{BW}} = 1$ unnormalized or $\eta_{\mathrm{BW}} = \frac{5}{2\pi}$ for spherical-harmonic $Y_{20}$ stiffness $\frac{5}{4\pi} C_2^{\mathrm{BW}} \beta_2^2$).

### M5. Wigner `SU(4)` Supermultiplet Symmetry Kink `|N - Z|(|N - Z| + 4)` vs `(N - Z)²` & Lipkin–Nogami Deformed Gap Smoothing
1. **Wigner `SU(4)` Casimir ablation (`I = N - Z ↦ I - 2`):**
   - Pure parabola control: $C_{\mathrm{par}}(I) = I^2$ (step $4(|I| - 1)$ for $I \ge 2$; `0` at $I = 1$).
   - Virial kinetic parabola + Wigner `SU(4)` Majorana interaction: $\frac{1}{2}\bigl(I^2 + |I|(|I| + 4)\bigr) = |I|(|I| + 2)$ (step $4|I| = 4(|I| - 1) + 4$ for $I \ge 2$).
   - Full Wigner `SU(4)` supermultiplet Casimir $4 T(T + 2)$: $C_{\mathrm{SU}(4)}(I) = |I|(|I| + 4) = I^2 + 4|I|$ (step $4(|I| + 1) = 4(|I| - 1) + 8$ for $I \ge 2$; `0` at $I = 1$; invariant under $\Delta Z = -2, \Delta N = -2$ $\alpha$-decay!).
2. **Lipkin–Nogami deformed gap smoothing (`k = 12` FCC coordination $\implies \Omega = 6$ Kramers pairs):**
   Particle-number projection ($\lambda_2 = G/4$, Lipkin 1960; Nogami 1964) lifts the spherical $\Omega = 6$ pairing gap from mean-field BCS $\frac{\Omega}{2} G = 3\frac{w_{\mathrm{tet}}(q_0)}{\sqrt{A}}$ to the exact Racah seniority three-point gap $\frac{\Omega + 1}{2} G = \frac{7}{2}\frac{w_{\mathrm{tet}}(q_0)}{\sqrt{A}}$, while Nilsson level spreading $\bar{\theta}_{\mathrm{eff}}^2 \in [0, 1)$ smoothly quenches the $+2\lambda_2 (1 - \bar{\theta}_{\mathrm{eff}}^2)$ degeneracy boost:
   $$\Delta_{\mathrm{LN}}(A, \bar{\theta}_{\mathrm{eff}}) = \frac{7 - \bar{\theta}_{\mathrm{eff}}^2}{2}\,\frac{w_{\mathrm{tet}}(q_0)}{\sqrt{A}}, \qquad \delta_{np}(A) = \frac{6\,w_{\mathrm{tet}}(q_0)}{A}.$$

## 3. Pre-Registered Zero-Fit Candidate Arms (`selected = "none"`)

1. `arm_0_w7a2_skew4_baseline`: Exact `#13312` (`qou-w7a2` `arm_3`) baseline (`q_n_T3`, direct state subtraction, 6-core `polar_by_core`, bare BCS `3 w_tet / sqrt(A)` + GM `6 w_tet / A`, `|I|(|I|+2)`, `k_skew = 4`, `ΔB_e = 0`).
2. `arm_1_cottingham_qn_plus_tfs_atomic`: `#13312` `arm_3` + unit-exact Cottingham–Foldy–Darwin $Q_n(q_0)$ + Hartree–Thomas–Fermi–Scott $\Delta B_e^{\mathrm{TFS}}(Z)$ (`0` change to `2,542` bindings and `1,051` bare $Q_\alpha$).
3. `arm_2_shared_a_hf_nilsson_ln_virial_su4_skew4`: + Pre-Archimedean shared-`A` Hellmann–Feynman midpoint-deformation Nilsson operator (complete magic-core `polar_by_core`, `k_skew = 4`) + Lipkin–Nogami deformed gap smoothing $\Delta_{\mathrm{LN}}(A, \bar{\theta}_{\mathrm{eff}})$ + virial kinetic $I^2$ / Wigner `SU(4)` $|I|(|I|+4)$ split.
4. `arm_3_shared_a_hf_nilsson_ln_parabola_no_wigner`: Same as `arm_2` with pure $(N - Z)^2$ parabola (`0` Wigner linear term — negative control isolating the Wigner kink).
5. `arm_4_shared_a_hf_nilsson_ln_full_wigner_su4`: Same as `arm_2` with full Wigner `SU(4)` $|N - Z|(|N - Z| + 4)$ Casimir (`4 T(T + 2)`).
6. `arm_5_shared_a_hf_nilsson_ln_virial_su4_sym_shell`: Same as `arm_2` evaluated on the symmetric Strutinsky intra-shell parabola (`k_skew = 0`, comparing symmetric vs trans-lead-skewed shell derivatives under shared-`A` Hellmann–Feynman perturbation).
7. `arm_6_shared_a_hf_nilsson_ln_virial_su4_y20_bw`: Same as `arm_2` evaluated on the `Y_{20}` Bohr–Wheeler macroscopic stiffness surface (`(5 / (4\pi)) C_2^{\mathrm{BW}} (\beta_2^{\mathrm{eff}})^2`), testing simultaneous `< 0.90%` `2,542`-nuclide binding accuracy, closed trans-lead $Q_\alpha$, and sub-`10%` composite `1,009`-transition $Q_{\beta^-}$.

For every arm, report: `1,009`-transition median `|ΔQ|/Q` (`%`), mean `|ΔQ|/Q` (`%`), median `|ΔQ|` (`keV`), mean `|ΔQ|` (`keV`), exothermic count `/ 1,009`, `odd-A` / `ee -> oo` / `oo -> ee` sub-cohort median `%`, `2,542`-nuclide binding median `%`, `1,051`-emitter $Q_\alpha$ invariance/accuracy, ${}^{208}\mathrm{Pb}$ $\alpha$-stability, and 6-emitter derived-$Q_\alpha$ Fröman+BCS WKB `|dex|`.

## 4. Batch-2 Zero-Fit Theoretical Addendum (Committed Prior to Batch-2 Execution)

Batch-1 (`arm_0`–`arm_6`) confirmed:
- Exact Stage-`T2` identities hold to `< 10^{-85}`, Cottingham–Foldy–Darwin $Q_n(q_0) = 0.782369\;\mathrm{MeV}$ (`+0.0045%`), and omitting Wigner's linear term (`arm_3`, pure $(N - Z)^2$) degrades composite $Q_{\beta^-}$ to `16.02%` (`970 / 1,009` exothermic), whereas `arm_5` (symmetric Strutinsky parabola $k_{\mathrm{skew}} = 0$) reaches `10.10%` (`oo -> ee = 8.857%`, `1,006 / 1,009` exothermic, mean $|\Delta Q| = 659.73\;\mathrm{keV}$).
- Two zero-parameter structural artifacts separated `arm_2` (`11.08%`) and `arm_5` (`10.10%`):
  1. **Second-harmonic Strutinsky wavenumber damping (`strutinsky1967`):** Across each major shell $[M_c, M_{c+1}]$, the symmetric parabola $P_0(f) = 1 - 6 f(1 - f)$ is the $k = 1$ fundamental mode (damping as $e^{-1^2\bar{\theta}^2} = e^{-\bar{\theta}^2}$), whereas the cubic particle–hole cliff skewness $P_{\mathrm{skew}}(f) = -4 f(1 - f)(1 - 2f)$ is the $k = 2$ second harmonic (with wrong-sign mid-shell slope $P_4'(1/2) = +2 > 0$ if under-damped) and damps with deformation wavenumber $k^2 = 4$ as $e^{-4\bar{\theta}^2}$. At spherical magic closures ($\bar{\theta} = 0$: ${}^{208}\mathrm{Pb}, {}^{210}\mathrm{Po}, {}^{212}\mathrm{Po}$), $e^{-4\bar{\theta}^2} = 1$ preserves trans-lead $Q_\alpha$ identically while eliminating the deformed mid-shell inflection.
  2. **Droplet-screened bulk parabola vs unscreened volume Wigner `SU(4)` linear cusp (`moller1995` Eq. (5)):** In droplet theory (`myers-swiatecki1969`, `danielewicz2003`, `moller1995` Eq. (5)), neutron-skin screening $1 / (1 + \kappa_{SS} A^{-1/3})$ softens the macroscopic bulk $(N - Z)^2 / A$ parabola, whereas the Wigner `SU(4)` $T = 0$ space-exchange cusp (`(|I|(|I|+4) - I²)/2 = 2|I|`, weighted by interaction scale $a_{\mathrm{kin}}^{\mathrm{FCC}}$) is a pure $1/A$ volume overlap $-2 a_{\mathrm{kin}}^{\mathrm{FCC}} |N - Z| / A$ ($W_0 = 2 a_{\mathrm{kin}}^{\mathrm{FCC}} = 26.2852\;\mathrm{MeV}$), avoiding artificial neutron-skin amplification of $W(A)$ to $39.3\;\mathrm{MeV}$ at heavy $A$.

We pre-register two parameter-free arms (`arm_7` and `arm_8`, keeping `arm_0`–`arm_6` intact and `selected = "none"`):
8. `arm_7_shared_a_hf_2harm_strutinsky_vol_wigner_ln_tfs`: Shared-`A` Hellmann–Feynman Nilsson with 2-harmonic Strutinsky damping ($S_{\mathrm{par}} e^{-\bar{\theta}^2} + S_{\mathrm{skew}} e^{-4\bar{\theta}^2}$) + droplet-screened $(N - Z)^2$ parabola + unscreened volume Wigner `SU(4)` cusp $2 a_{\mathrm{kin}}^{\mathrm{FCC}} |N - Z| / A$ + Lipkin–Nogami deformed gap smoothing + Cottingham $Q_n(q_0)$ + TFS $\Delta B_e(Z)$.
9. `arm_8_shared_a_hf_2harm_strutinsky_vol_wigner_ln_tfs_y20_bw`: Same as `arm_7` on the spherical-harmonic `Y_{20}` Bohr–Wheeler macroscopic stiffness surface (`(5 / (4\pi)) C_2^{\mathrm{BW}} (\beta_2^{\mathrm{eff}})^2`).

## 5. Batch-3 Zero-Fit Theoretical Addendum: Self-Consistent Packed `Λ_FCC` Wigner–Seitz Isobaric Slope `(r_0^FCC, J_FCC = (14/15) ε_F^FCC)` (Committed Prior to Batch-3 Execution)

Batch-2 (`arm_7`, `arm_8`) reduced 6-emitter WKB error to `1.522 dex` and mean $|\Delta Q|$ to `666.1 keV`, but composite $Q_{\beta^-}$ remained at `10.25%–10.56%` across all arms using `#13312`'s un-packed pion radius $r_{0,\pi} = \bar{\lambda}_\pi = 1.41382\;\mathrm{fm}$ ($a_C = 0.6111\;\mathrm{MeV}$) and $2 a_{\mathrm{kin}} = 26.2852\;\mathrm{MeV}$. In the two ratios, $J / a_C$ placed the valley center $Z_0(A)$ near stability, whereas the isobaric valley curvature $\left|\partial Q_{\beta^-} / \partial Z\right|_A = 8 a_{\mathrm{sym}}^{\mathrm{eff}}(A) / A + 2 a_C^{\mathrm{eff}}(A) / A^{1/3}$ adds both terms with the same sign and was systematically $-19\%$ too shallow across every isobaric chain.

Evaluating both the isobaric Davies–Nix Coulomb displacement step and the Fermi-virial symmetry step self-consistently at the **already-derived 3D close-packed $\Lambda_{\mathrm{FCC}}$ Wigner–Seitz radius** (`FramingSpinOrbitShellAndYukawaMirrorCoulomb`, `#13312` line 185, zero new parameters):
$$r_0^{\mathrm{FCC}} = \left(\frac{3}{4\pi\sqrt{2}}\right)^{1/3}\frac{3}{2}\,\frac{\hbar c}{m_{\pi^\pm}} = 1.172058\dots\;\mathrm{fm}, \qquad k_F^{\mathrm{WS}} = \left(\frac{9\pi}{8}\right)^{1/3}\frac{1}{r_0^{\mathrm{FCC}}}, \qquad \varepsilon_F^{\mathrm{FCC}} = \frac{(\hbar c\,k_F^{\mathrm{WS}})^2}{2 m_p(q_0)} = 35.0467\dots\;\mathrm{MeV},$$
yields the parameter-free Fermi-virial volume symmetry coefficient (Fermi kinetic symmetry curvature $\frac{1}{3}\varepsilon_F^{\mathrm{FCC}}$ plus unitary virial mean Fermi kinetic energy $\bar{T}_{\mathrm{Fermi}} = \frac{3}{5}\varepsilon_F^{\mathrm{FCC}}$):
$$J_{\mathrm{FCC}} = \left(\frac{1}{3} + \frac{3}{5}\right)\varepsilon_F^{\mathrm{FCC}} = \frac{14}{15}\,\varepsilon_F^{\mathrm{FCC}} = 32.7103\dots\;\mathrm{MeV}, \qquad a_{\mathrm{sym}}^{\mathrm{WS}}(A) = \frac{J_{\mathrm{FCC}}}{1 + \kappa_{SS}(q_0) A^{-1/3}}.$$
Because this operator acts strictly within the fixed-`A` pre-Archimedean shared-`A` isobaric perturbation fiber $\Delta_{\beta^-} B(Z, N)$ (paired with `#13312`'s radial binding surfaces `arm_3` and `arm_4`), **every single one of the `2,542` nuclear bindings (`1.018%` / `0.8605%`) and all `1,051` derived $Q_\alpha$ values (`max_diff = 0`, ${}^{208}\mathrm{Pb} < 0$, ${}^{210}\mathrm{Po} = 4.832\;\mathrm{MeV}$, ${}^{238}\mathrm{U} = 4.2700\;\mathrm{MeV}$, `1.836 dex` WKB) are preserved identically to 85 decimal places**.

We pre-register two zero-fit Wigner–Seitz $\Lambda_{\mathrm{FCC}}$ isobaric perturbation arms (`arm_9` and `arm_10`, keeping `arm_0`–`arm_8` intact and `selected = "none"`):
10. `arm_9_ws_fcc_shared_a_hf_2harm_virial_su4_ln_tfs`: Shared-`A` $\Lambda_{\mathrm{FCC}}$ Wigner–Seitz $(r_0^{\mathrm{FCC}}, J_{\mathrm{FCC}} = \frac{14}{15}\varepsilon_F^{\mathrm{FCC}})$ isobaric operator with virial kinetic $I^2$ + Wigner `SU(4)` $|I|(|I|+4)$ (`= |I|(|I|+2)`), 2-harmonic Strutinsky–Nilsson damping across all open-shell magic floors $Z_{\mathrm{floor}}, N_{\mathrm{floor}} \ge 2$, Lipkin–Nogami deformed gap smoothing, Cottingham $Q_n(q_0)$, and TFS $\Delta B_e(Z)$ (radial $B(Z, N)$ and $Q_\alpha$ on `#13312` `k_skew = 4` surface: `max_diff(Q_α) = 0`).
11. `arm_10_ws_fcc_shared_a_hf_2harm_vol_wigner_ln_tfs_y20_bw`: Same shared-`A` $\Lambda_{\mathrm{FCC}}$ Wigner–Seitz $(r_0^{\mathrm{FCC}}, J_{\mathrm{FCC}} = \frac{14}{15}\varepsilon_F^{\mathrm{FCC}})$ operator with droplet-screened $(N - Z)^2$ parabola + unscreened volume Wigner `SU(4)` cusp $2 a_{\mathrm{kin}}^{\mathrm{FCC}} |N - Z| / A$ (and Hartree–Fock Slater proton exchange $-\frac{3}{4}(\frac{3}{2\pi})^{2/3} e^2 Z^{4/3} / (r_0^{\mathrm{FCC}} A^{1/3})$ on $Z^2 F_{\mathrm{DN}}$), paired with `#13312`'s `0.8605%`-binding $Y_{20}$ Bohr–Wheeler radial surface (`max_diff(Q_α) = 0` vs `#13312` `arm_4`).
