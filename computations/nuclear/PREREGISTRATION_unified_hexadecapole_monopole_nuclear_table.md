# Preregistration: Deformed-Shape `(β₂, β₄)` Shell Evaluation, Brack–Strutinsky Variational Ground-State Floor, and Heavy Otsuka Tensor Monopole Diagnostic (`qou-swm2` Slot W4 / `2026-12-14-deformed-shell-energy-plan.md`)

- **Date (UTC):** `2026-12-15`
- **Branch:** `claude/deformed-shell-hexadecapole-otsuka-2026-12-15`
- **Parent Plan:** `docs/audits/2026-12-14-deformed-shell-energy-plan.md` (§5: *"Nothing here is wired, and no math PR is opened without asking."*)
- **Backing Stage-`T2` Lean Module (unwired):** `folio/quantum-observable-universe/lean/QOU/Nuclear/HexadecapoleAndHeavyMonopoleQAlpha.lean`
- **Unwired Diagnostic Probe (authored strictly after this commit):** `computations/probes/nuclear_deformed_shell_beta2_beta4_plan_probe.py`
- **Unwired Audit Witness:** `computations/probes/nuclear-deformed-shell-beta2-beta4-plan.witness.json` (`auditOnly` pointing to `docs/audits/2026-12-15-deformed-shell-beta2-beta4-measurement.md`, written via `qou_substrate.witness.atomic_write_json`)
- **Calibration & Anti-Fit Policy (`STRICT`):**
  `NO FITTING, EXCEPT CAL-1/2/3` — `fitted_parameters = 0`, `selected = "none"`, `WORK_DPS = 95`, `OUT_DPS = 85`, `0` `float64`, `0` hardcoded AME2020 or NUBASE2020 literals (all empirical values read at comparison time from single-source `qou-mass/src/qou_mass/data/ame2020.json` and `computations/data/nubase2020.mas20.txt`), `0` numerical root-finder / quadrature / grid-scan tokens, and `0` edits to `ACCURACY.md` or production `arm_4`.

---

## 1. Literature Checked First

- Strutinsky, *Nucl. Phys. A* **95** (1967) 420 (`[strutinsky1967]`): shell energy $\delta E_{\mathrm{shell}} = E_{\mathrm{disc}} - \tilde{E}$ from Gaussian-smoothed single-particle level density at deformed shape.
- Brack, Damgaard, Jensen, Pauli, Strutinsky, Wong, *Rev. Mod. Phys.* **44** (1972) 320: equilibrium shape $(\beta_2^*, \beta_4^*)$ minimizes $E_{\mathrm{macro}}(\beta_2, \beta_4) + \delta E_{\mathrm{shell}}(Z; \beta_2, \beta_4) + \delta E_{\mathrm{shell}}(N; \beta_2, \beta_4)$, enforcing the ground-state variational inequality $E_{\mathrm{tot}}(\beta^*) \le E_{\mathrm{tot}}(0)$ ($B_{\mathrm{def+shell}}(\beta^*) \ge B_{\mathrm{shell}}(0)$) and opening deformed mid-shell stabilization where $\delta E_{\mathrm{shell}}(0) \ge 0$.
- Nilsson, *Mat. Fys. Medd. Dan. Vid. Selsk.* **29** no. 16 (1955) (`[nilsson1955]`), and Nilsson et al., *Nucl. Phys. A* **131** (1969) 1 (`[nilsson1969]`): axial quadrupole and hexadecapole $(\epsilon_2, \epsilon_4)$ splitting of spherical $j$-shells into $\Omega$ Kramers doublets with upper-shell negative-$\beta_4$ waist deformation in $174 \le A \le 206$.
- Bohr & Wheeler, *Phys. Rev.* **56** (1939) 426 (`[bohr-wheeler1939]`): macroscopic liquid-drop quadrupole/hexadecapole stiffness.
- Otsuka, Suzuki, Fujimoto, Grawe, Akaishi, *Phys. Rev. Lett.* **95** (2005) 232502 (`[otsuka2005]`): spin–isospin tensor monopole attraction between $j_>$ ($1h_{11/2}$ proton holes) and $j_< / j_>$ ($1h_{9/2}, 1i_{13/2}$ neutrons) across $Z : 64 \to 82$, satisfying the spin-weighted $(2j + 1)$ sum rule $(2\ell + 2)\Delta V_> + 2\ell\,\Delta V_< = 0$.

---

## 2. Formalized Stage-`T2` Mechanisms (`QOU/Nuclear/HexadecapoleAndHeavyMonopoleQAlpha.lean`)

1. **Cleared Legendre Moments, Kramers Polar-Cap Diamond-to-Waist Sign Flip, & Discrete Racah Tensor Orthogonality (`M1`):**
   - $P_{2,\mathrm{cl}}(x) = 3 x^2 - 1$, $P_{4,\mathrm{cl}}(x) = 35 x^4 - 30 x^2 + 3$, $\int_{-1}^1 P_4 = 0$, $\int_{-1}^1 P_2 P_4 = 0$, $35 \int_{-1}^1 (2 P_2)^3 = 32 > 0$, $35 P_{2,\mathrm{cl}}^2 = 9 P_{4,\mathrm{cl}} + 20 P_{2,\mathrm{cl}} + 28$.
   - $\Phi_{4,\mathrm{cl}}(x_f) = x_f(1 - x_f^2)(7 x_f^2 - 3)$ vanishes at $x_f \in \{0, 1\}$, is $> 0$ for $3 < 7 x_f^2$ (lower-shell polar diamond), and is $< 0$ for $7 x_f^2 < 3$ (upper-shell waist/necking).
   - Discrete Racah $T_2, T_4$ trace-zero and cross-orthogonality across $\Omega \in \{1, \dots, 7\}$.
2. **Coupled 2D $(\beta_2, \beta_4)$ Relaxation & Four-Nucleon $Q_\alpha$ Differential (`M2`):**
   - $2 K_4 E_{\beta_4} = (K_4 \beta_4 - (f_4 + \gamma \beta_2^2))^2 - (f_4 + \gamma \beta_2^2)^2 \ge -(f_4 + \gamma \beta_2^2)^2$, strictly lifting $Q_\alpha$ whenever parent $(Z, N)$ lies closer to spherical closure than mid-shell daughter $(Z - 2, N - 2)$.
3. **Otsuka Spin–Orbit Tensor-Monopole Sum Rule & Sub-Lead $Q_\alpha$ Slope (`M3`):**
   - $(\ell + 1)\Delta V_> + \ell \Delta V_< = 0$, $(2\ell + 2)\Delta V_> + 2\ell \Delta V_< = 0$, and $2 V_{\mathrm{Ots}} u_n > 0$ differential $Q_\alpha$ lift as proton $1h_{11/2}$ holes close toward $Z = 82$.
4. **Plan Step 3 Negative Theorem & Brack Variational Ground-State Floor (`§3b`):**
   - `deformed_shell_not_spherical_damping_over_ring` & `equilibrium_beta2_beta4_stabilization_and_sign_flip_obstruction`: deformed $(\beta_2^*, \beta_4^*)$ shell evaluation does NOT factor through $\delta E_{\mathrm{shell}}(0)\cdot d(\theta)$, witnessing non-zero stabilization at spherical nodes $\delta E_{\mathrm{shell}}(0) = 0$ and mid-shell sign reversal impossible under $d(\theta) \ge 0$.
   - `brack_variational_deformed_floor_and_qalpha_repair`: ground-state minimization enforces $B_{\mathrm{def+shell}}(\beta^*) \ge B_{\mathrm{shell}}(0)$, curing unphysical deformation binding loss ($B(\beta_{\mathrm{FCC}}) < B(0)$) in magic-adjacent ${}^{188-202}\mathrm{Hg}$ ($Z = 80$) and ${}^{192-206}\mathrm{Po}$ ($Z = 84$).

---

## 3. Pre-Registered 8-Arm Diagnostic Matrix & Plan §4 Evaluation Regions (`selected = "none"`)

Every arm is scored at 85 dps (`WORK_DPS = 95`, zero fitted parameters) on all five evaluation regions required by `docs/audits/2026-12-14-deformed-shell-energy-plan.md` §4:
1. **`Pb Q_α (Z = 82, N = 108..122)`** signed residual median $\Delta Q_\alpha$ ($\mathrm{MeV}$) & **`Z = 82` isotonic binding spike** $S_{\mathrm{raw}}(N) = \Delta B(82, N) - \tfrac{1}{2}[\Delta B(80, N) + \Delta B(84, N)]$ ($N = 104..124$ even);
2. **Mid-mass `Q_α` (`150 <= A <= 209`, `544` emitters)**, sub-bands `150..179` & `180..209`, and **Actinide `Q_α` (`A >= 210`, `337` emitters)** + `N = 126` Po cliff $Q_\alpha({}^{212}\mathrm{Po}) - Q_\alpha({}^{210}\mathrm{Po})$ & `6`-emitter WKB $t_{1/2}$ median $|\mathrm{dex}|$;
3. **Full `1,051` `Q_α` median & interquartile range (IQR)** (`%`) + `${}^{208}\mathrm{Pb}$ $\alpha$-stability control;
4. **Full `2,548` binding `B` median & mean** (`%`) + deformed rare-earth (`Z = 62..70, N = 90..104`) and actinide (`Z = 90..96, N = 140..150`) signed $\Delta B$ ($\mathrm{MeV}$);
5. **Full `1,013` unified & `1,009` canonical `Q_{β⁻}` median** (`%`) on the scored (C3) neutron.

| Arm ID | Shell / Deformation Prescription (`0` fitted parameters) | Brack Floor $B(\beta^*)\ge B(0)$ | Strutinsky $k^2=4$ ($P_2$) | Coupled $(\beta_2,\beta_4)$ Neck | Heavy Otsuka Monopole |
| --- | --- | :---: | :---: | :---: | :---: |
| `arm_0_prod_d0_exp_theta2` | Production `arm_4` `(sh_Z + sh_N) exp(-θ²) + db_def` | OFF | OFF | OFF | OFF |
| `arm_1_t12_d2_undamped` | T12 undamped `(sh_Z + sh_N) + db_def` | OFF | OFF | OFF | OFF |
| `arm_2_brack_variational_floor` | Variational floor `max(sh_sph, sh_d + db_def)` | ON | OFF | OFF | OFF |
| `arm_3_brack_floor_plus_2h` | Variational floor + periodic-orbit `e^{-θ²} P_1 + e^{-4θ²} P_2` | ON | ON | OFF | OFF |
| `arm_4_brack_floor_2h_otsuka` | `arm_3` + 30-subshell LN-smoothed Otsuka monopole | ON | ON | OFF | ON |
| `arm_5_brack_floor_2h_beta4_otsuka` | `arm_4` + coupled 2D `(β₂, β₄)` Kramers waist relaxation | ON | ON | ON | ON |
| `arm_6_closure_retention_beta4_otsuka` | Positive closure retention `sh_+ + sh_- exp(-θ²)` + `(β₂, β₄)` + Otsuka | ON (`sh_+`) | OFF | ON | ON |
| `arm_7_isoscalar_2h_k4_beta4_otsuka` | Isoscalar openness `(Ω_p u_p + Ω_n u_n)/Ω_tot` + `2h` + `K_4` + `(β₂, β₄)` + Otsuka | OFF | ON | ON | ON |

In addition, the probe evaluates the 85-dps closed-form generalized-Laguerre $p = 3$ Kruppa–Strutinsky shell correction $\delta B_{\mathrm{KS}}(M; \beta_2, \beta_4)$ directly on QOU's 98-doublet `(1, C_K(q_0), 11/500)` Nilsson–Racah spectrum across magic, magic-adjacent, and mid-shell particle numbers $M \in \{20, 28, 50, 66, 80, 82, 84, 104, 114, 126\}$, quantifying both the mid-shell deformed sign-flip ($\delta B_{\mathrm{KS}}(66): -5.36 \to +0.32\;\mathrm{MeV}$, $\delta B_{\mathrm{KS}}(104): -8.88 \to +2.62\;\mathrm{MeV}$) and the necessity of oscillator volume conservation $\omega_\perp^2 \omega_z = \omega_0^3$.
