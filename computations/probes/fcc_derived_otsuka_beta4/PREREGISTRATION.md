# Preregistration: Pure-QOU Discrete FCC Lattice Otsuka Tensor & Unclamped Two-Sided $(\beta_2, \beta_4)$ Shell Derivation (`qou-dsh3`)

- **Date:** `2026-12-15`
- **Bean / Assignment:** `qou-dsh3` (`qou-swm2` Slot W2 — Option-3 pure-QOU derivation test)
- **Branch:** `claude/derive-fcc-otsuka-deformed-shell-2026-12-15` (unwired diagnostic branch; neither `ACCURACY.md` nor production `lipkin_nogami_shared_core_qbeta_qalpha_probe.py` is touched)
- **Governing Rulings:**
  1. `AGENTS.md` (`2026-09-05` STRICT): **NO FITTING, EXCEPT CAL-1/2/3** ($m_e$, proton-pinned $q_0$ from $m_p/m_e$, $m_{\pi^\pm}$). `fitted_parameters = 0`, `selected = "none"`.
  2. `docs/coordination/owner-rulings.md` line 19 (`2026-12-15` STRICT): *"No standard nuclear-structure fix ... enters the $\alpha$-step shell derivation unless QOU drives it. Owner, verbatim: 'I don't want a standard fixed unless we can drive it from qou.'"*
  3. `qou-ifwe` / `qou-sdx0` / `qou-nt00` stranglers: `0` new `N`-table choices, `0` fractional powers of $q_0$ added (`0` $q_0^{1/3}$, `0` new $q_0^{1/2}$), `0` clamps (`min(0, ...)`), `0` Padé turn-on gates (`\theta_2^2 / (1 + \theta_2^2)`), `0` periodic-orbit second-harmonic `exp(-4 \theta_2^2)` damping, `0` float64, `0` non-exact rootfinders/quadrature/fits, Stage-`T2` `[CommRing R]` Lean formalization (`0 sorry`, `0` `ℝ`/`ℂ`, `0` `Matrix`, `0` `classical`).

---

## 1. Motivation & the 7 Audit Gaps Blocking Prior Option-3 (`arm_4` / `arm_5`)

Option 2 — the ground-state variational envelope $B(\beta_2^*) \ge B(0)$, i.e. $\Delta B_{\mathrm{sh}}^{\mathrm{opt2}} = \max\bigl(\Delta B_{\mathrm{sh}}(0),\, \Delta B_{\mathrm{sh}}(0)e^{-\theta_2^2} + \Delta B_{\mathrm{def}}\bigr)$ (`QOU.Nuclear.DeformedShellQuadrupole.βstar_min`) — is 100% derived with zero free parameters.

Option 3 in W4's diagnostic (`docs/audits/2026-12-15-deformed-shell-beta2-beta4-measurement.md`, `arm_4` and `arm_5`) was blocked from production by audit `qou-dsh3`, which identified **seven un-derived nuclear-structure ansätze/clamps**:

1. **Gap 1:** `k_skew = 4` + Strutinsky–Magner periodic-orbit second-harmonic damping $\Delta B_{\mathrm{sh}}^{(2)}\,e^{-4\theta_2^2}$ (`use_2h = True`).
2. **Gap 2:** Continuum dipole regulator $\eta_{\mathrm{reeb}} = q_0^{1/3}\frac{\sqrt{3}}{2}\frac{m_p}{m_\pi}$ and $J_2(\eta_{\mathrm{reeb}}) = 3\ln\eta_{\mathrm{reeb}} - \frac{3}{2}(1 - \eta_{\mathrm{reeb}}^{-2})$ (introduces fractional power $q_0^{1/3}$ and continuum short-distance dipole cutoff).
3. **Gap 3:** Dependence of `u_ots_ln_raw` on literature Nilsson `N50` ($D_{\mathrm{Nilsson}} = 11/500$) and hardcoded reference mass $A_{\mathrm{ref}} = 150$.
4. **Gap 4:** Piecewise-linear baseline subtraction `uo_zm` across hardcoded magic `CLOSURES` (which artificially forced `uo_zm[82] = uo_zm[126] = 0`, contradicting Otsuka's theorem that $Z = 82$ $1h_{11/2}^{12}$ and $N = 126$ $1i_{13/2}^{14}$ are maximally spin-unsaturated $jj$-intruder closures).
5. **Gap 5:** Phenomenological $(1/A)\exp(-\theta_2^2)$ volume-dilution and Gaussian deformation damping envelope on `d_ots_v`.
6. **Gap 6:** One-sided clamp $p_{4,\mathrm{tot}} = \min\bigl(0,\, \Phi_4(Z) + \Phi_4(N)\bigr)$ discarding positive $\beta_4 > 0$ lower-shell diamond driving.
7. **Gap 7:** Ad-hoc Padé turn-on $\theta_2^2 / (1 + \theta_2^2)$, textbook Bohr–Mottelson $\hbar\omega_0^{\mathrm{BM}}$, and double-counting of the $\beta_4$ minimum alongside `(b4_eff * comp_42)^2`.

This preregistration defines and locks pure-QOU replacements for **Attack A** (Gaps 2–5) and **Attack B** (Gaps 1, 6–7) **before** running any numerical evaluation.

---

## 2. Literature Checked

### External Nuclear-Theory Literature
1. **Otsuka, Suzuki, Fujimoto, Grawe & Akaishi (2005)**, *Evolution of Nuclear Shells due to the Tensor Force*, Phys. Rev. Lett. **95**, 232502; and **Otsuka et al. (2010)**, Phys. Rev. Lett. **104**, 012501 — establishes the exact $(2j + 1)$-weighted spin–orbit doublet cancellation $(2j_> + 1)V_{j_>, j'}^T + (2j_< + 1)V_{j_<, j'}^T = 0$, vanishing identically on spin-saturated $LS$-closed cores ($M \in \{2, 8, 20, 40\}$) and peaking at spin-unsaturated $jj$-intruder closures ($1f_{7/2}$ $M = 28$, $1g_{9/2}$ $M = 50$, $1h_{11/2}$ $M = 82$, $1i_{13/2}$ $M \in [114, 126]$), with repulsive parallel $(j_>^p, j_>^n)$ and attractive antiparallel $(j_>^p, j_<^n)$ one-pion-exchange tensor monopole shifts.
2. **Brack, Damgaard, Jensen, Pauli, Strutinsky & Wong (1972)**, *Funny Hills: The Shell-Correction Approach to Nuclear Shell Effects and Its Applications to the Fission Process*, Rev. Mod. Phys. **44**, 320–405; and **Strutinsky (1967, 1968)**, Nucl. Phys. A **95**, 420 & Nucl. Phys. A **122**, 1 — variational definition of ground-state deformed binding $B_{\mathrm{gs}} = \max_{\beta_2, \beta_4} B(\beta_2, \beta_4) \ge B(0, 0)$.
3. **Bohr & Wheeler (1939)**, Phys. Rev. **56**, 426; and **Myers & Swiatecki (1966, 1969)**, Nucl. Phys. **81**, 1 & Ann. Phys. (N.Y.) **55**, 395 — multipole surface + Coulomb stiffnesses $(C_2^{\mathrm{BW}}, C_4^{\mathrm{BW}})$ and second-order Legendre $35 P_2^2 = 9 P_4 + 20 P_2 + 28$ liquid-drop coupling $\gamma_{\mathrm{LD}} = \frac{18}{7\sqrt{4\pi}} C_2^{\mathrm{BW}}$ driving two-sided $\beta_4^* > 0$ (lower-shell diamond) and $\beta_4^* < 0$ (upper-shell waist) equilibrium shapes.
4. **Nilsson, Tsang, Sobiczewski, Szymański, Wycech, Gustafson, Lamm, Möller & Nilsson (1969)**, Nucl. Phys. A **131**, 1–66; and **Möller, Sierk, Ichikawa & Sagawa (2016)**, At. Data Nucl. Data Tables **109–110**, 1–204 — systematic two-sided $(\beta_2, \beta_4)$ ground-state hexadecapole deformations ($\beta_4 > 0$ at beginning of rare-earth and actinide shells; $\beta_4 < 0$ in upper rare-earth $A \approx 176..196$ and sub-lead transitional nuclei).

### Internal QOU Corpus Checked
1. `folio/quantum-observable-universe/lean/QOU/Nuclear/OtsukaMonopoleTensor.lean` & `computations/nuclear/otsuka_monopole_tensor_pf_probe.py` (`#13335`) — Stage-`T2` `otsukaSpinPol`, `(2j + 1)` sum rule, `otsuka_two_shell_monopole_matrix_identity`, `otsuka_spin_flip_minus_monopole_square`, and bare chiral OPE prefactor $V_0^{\mathrm{OPE}}(q_0)$.
2. `folio/quantum-observable-universe/lean/QOU/Nuclear/DeformedShellQuadrupole.lean` — Option-2 variational floor `βstar_min`.
3. `computations/probes/bulk_coefficients_derived/RESULTS.md` & `tensor.py` (`#14965`) — discrete FCC lattice $\Lambda_{\mathrm{FCC}} = \{(x, y, z) \in \mathbb{Z}^3 : x + y + z \text{ even}\}$ with derived nearest-neighbor bond distance $d_{\mathrm{FCC}} = \frac{3}{2}\bar\lambda_\pi$ ($x_{\mathrm{nn}} = \frac{3}{2}$), bare Yukawa tensor radial kernel $Y_2(x) = (1 + \frac{3}{x} + \frac{3}{x^2})\frac{e^{-x}}{x}$, and nearest-neighbor deuteron-bond calibration $3 c_{\mathrm{nn}} Y_0(\frac{3}{2}) = b_{\mathrm{pair}}(q_0)$.
4. `docs/audits/2026-12-10-second-cumulant-double-row.md` (`#13387`) — QOU's derived FCC Fermi kinetic energy $\varepsilon_F^{\mathrm{FCC}} = 3\,a_{\mathrm{kin}}^{\mathrm{FCC}} = \frac{1}{2}\bigl(\frac{3\pi^2}{4}\bigr)^{2/3}\frac{m_\pi^2}{m_p(q_0)}$ and Pauli oscillator spacing $\hbar\omega_F^{\mathrm{FCC}}(A) = \varepsilon_F^{\mathrm{FCC}}\bigl(\frac{2}{3A}\bigr)^{1/3}$.

---

## 3. Exact Mathematical Definitions (Zero Ansätze, Zero Fitting)

### 3.1 Attack A — Discrete FCC Lattice Yukawa Tensor Pair Sum & Exact Rational Subshell Polarization

1. **Parameter-Free Rational Subshell Spin Polarization $\widehat{u}(M)$ (Eliminates Gaps 3 & 4):**
   Fill $M$ nucleons sequentially into QOU's parameter-free 30-subshell sequence `CHAMBER_ORDERED_SUBSHELLS_30` (independent of $D_{\mathrm{Nilsson}} = 11/500$, $A_{\mathrm{ref}} = 150$, or $\hbar\omega_0^{\mathrm{BM}}$). For each orbital doublet $d = (n_{\mathrm{osc}}, \ell_d)$ with $\ell_d \ge 1$, let $n_{>, d}(M) \in [0, 2\ell_d + 2]$ and $n_{<, d}(M) \in [0, 2\ell_d]$ be the integer occupancies of $j_> = \ell_d + \tfrac{1}{2}$ and $j_< = \ell_d - \tfrac{1}{2}$ ($s_{1/2}$ orbitals carry $\ell_d = 0$ and zero tensor polarization by `otsukaSpinPol_s_wave_zero`). Define the co-planar magnetic-substate-projected subshell alignment fraction:
   $$\widehat{u}(M) := \sum_{d:\,\ell_d \ge 1} \frac{\mathrm{otsukaSpinPol}\bigl(\ell_d, n_{>, d}(M), n_{<, d}(M)\bigr)}{2\ell_d(2\ell_d + 2)} = \sum_{d:\,\ell_d \ge 1} \left(\frac{n_{>, d}(M)}{2\ell_d + 2} - \frac{n_{<, d}(M)}{2\ell_d}\right) \in \mathbb{Q}_{\ge 0}.$$
   - **No `uo_zm` baseline subtraction:** Because $j_>$ fills before $j_<$ in every doublet of `CHAMBER_ORDERED_SUBSHELLS_30`, $0 \le \widehat{u}_d(M) \le 1$ holds identically for every $M$, $\widehat{u}(M) = 0$ **identically** on every spin-saturated $LS$-closed shell ($M \in \{0, 2, 8, 20, 40, 70\}$), and $\widehat{u}(M)$ remains strictly positive on $jj$-intruder closures:
     $$\widehat{u}(28) = 1,\quad \widehat{u}(50) = 1,\quad \widehat{u}(80) = \frac{5}{6},\quad \widehat{u}(82) = 1,\quad \widehat{u}(84) = \frac{5}{4},\quad \widehat{u}(118) = 3,\quad \widehat{u}(124) = 2,\quad \widehat{u}(126) = 1.$$
   - Consequence across $\alpha$-decay: on sub-lead $\mathrm{Pb}$ ($Z = 82, N = 118 \to 80, 116$), $\widehat{u}(82)\widehat{u}(118) - \widehat{u}(80)\widehat{u}(116) = 3 - \frac{25}{12} = +\frac{11}{12} > 0$ (lifts sub-lead $\mathrm{Pb}$ $Q_\alpha$), while at $^{208}\mathrm{Pb}$ ($Z = 82, N = 126 \to 80, 124$, after $3p_{1/2}$ closes), $\widehat{u}(82)\widehat{u}(126) - \widehat{u}(80)\widehat{u}(124) = 1 - \frac{5}{3} = -\frac{2}{3} < 0$ (lowers $^{208}\mathrm{Pb}$ $Q_\alpha$ toward the AME2020 $+0.51672\;\mathrm{MeV}$ anchor), with zero baseline subtraction.

2. **Discrete FCC Lattice Yukawa Tensor Pair Sums (Eliminates Gaps 2 & 5):**
   On $\Lambda_{\mathrm{FCC}} = \{\mathbf{v} = (x, y, z) \in \mathbb{Z}^3 : x + y + z \in 2\mathbb{Z}\}$ with $d_{\mathrm{FCC}} = \frac{3}{2}\bar\lambda_\pi$, every distinct pair of occupied sites $\mathbf{v}_i \neq \mathbf{v}_j$ has squared integer separation $s_{ij}^2 = |\mathbf{v}_i - \mathbf{v}_j|^2 \ge 2$ and dimensionless pion distance
   $$x_{ij} = \frac{3}{2}\sqrt{\frac{s_{ij}^2}{2}} \ge \frac{3}{2}, \qquad Y_2(x_{ij}) = \left(1 + \frac{3}{x_{ij}} + \frac{3}{x_{ij}^2}\right)\frac{e^{-x_{ij}}}{x_{ij}}.$$
   No $r \to 0$ singularity exists on $\Lambda_{\mathrm{FCC}}$, so no continuum dipole regulator $\eta_{\mathrm{reeb}}$ and no $q_0^{1/3}$ enter.
   - **Spherical $A$-site FCC cluster pair average (`100%` independent of $\eta(Z, N)$ and `get_ln_sph`):**
     $$\overline{Y}_2\bigl(\mathcal{C}_{\mathrm{sph}}(A)\bigr) := \frac{1}{A(A - 1)} \sum_{\substack{i, j \in \mathcal{C}_{\mathrm{sph}}(A) \\ i \neq j}} Y_2(x_{ij}), \qquad \mathcal{C}_{\mathrm{sph}}(A) = \mathrm{fcc\_pts}[:A].$$
   - **Deformed $A$-site FCC cluster equatorial tensor projection (eliminates `(1/A) exp(-θ₂²)`):**
     For any pair $\Delta\mathbf{v}_{ij} = (\Delta x, \Delta y, \Delta z)$ with $s_{ij}^2 = \Delta x^2 + \Delta y^2 + \Delta z^2$, the equatorial tensor projection factor
     $$1 - P_2(\cos\theta_{ij}) = 1 - \frac{2\Delta z^2 - \Delta x^2 - \Delta y^2}{2 s_{ij}^2} = \frac{3(\Delta x^2 + \Delta y^2)}{2 s_{ij}^2} \ge 0$$
     has exact average $1$ over every cubic $O_h$-symmetric FCC shell (since $\sum_{\text{perm}} (2\Delta z^2 - \Delta x^2 - \Delta y^2) = 0$), and decreases geometrically as valence sites populate the prolate polar caps $\mathcal{C}_{\mathrm{pol}}(A_c, A) = \mathrm{pts\_p}(A_c)[:A]$ (`|C_pol(A_c, A)| = A = Z + N`):
     $$\overline{Y}_{2, 1-P_2}(Z, N) := \bigl(1 - \eta(Z, N)\bigr)\,\overline{Y}_{2, 1-P_2}\bigl(\mathcal{C}_{\mathrm{sph}}(A)\bigr) + \eta(Z, N)\,\overline{Y}_{2, 1-P_2}\bigl(\mathcal{C}_{\mathrm{pol}}(A_c, A)\bigr),$$
     where $\overline{Y}_{2, 1-P_2}(\mathcal{C}) := \frac{1}{A(A - 1)}\sum_{i \neq j \in \mathcal{C}} \frac{3(\Delta x_{ij}^2 + \Delta y_{ij}^2)}{2 s_{ij}^2}\,Y_2(x_{ij})$.

3. **Zero-Fit QOU Tensor Vertex Scales:**
   - **Chiral bare OPE reading (`#13335`):** $V_0^{\mathrm{OPE}}(q_0) = \left(\frac{g_A^{(0)}(q_0)}{2 f_\pi(q_0)}\right)^2 \frac{m_\pi^3}{12\pi}$ with $g_A^{(0)}(q_0) = \frac{5}{3}\frac{[3]_{q_0}}{[2]_{q_0}^2}$ and $f_\pi(q_0) = (1 - q_0^{-1})m_p(q_0)$ (direct isospin weight $1$ vs singlet $T = 0$ deuteron-channel weight $|\langle T=0 | \boldsymbol{\tau}_1 \cdot \boldsymbol{\tau}_2 | T=0 \rangle| = 3$).
   - **Nearest-neighbor deuteron-bond reading (`#14965` `tensor.py`):** $c_{\mathrm{nn}}(q_0) = \frac{b_{\mathrm{pair}}(q_0)}{3 Y_0(3/2)} = \frac{e^{3/2}}{2} b_{\mathrm{pair}}(q_0)$.

### 3.2 Attack B — Unclamped Two-Sided $(\beta_2, \beta_4)$ Completing-the-Square Minimization (Eliminates Gaps 1, 6 & 7)

1. **No `exp(-4 θ₂²)` Second-Harmonic Periodic-Orbit Damping (`use_2h = False`):**
   Every arm uses single-mode deformed shell attenuation $\Delta B_{\mathrm{sh}}(0)\,e^{-\theta_2^2}$ inside the Option-2 Brack variational floor $\max\bigl(\Delta B_{\mathrm{sh}}(0),\, \Delta B_{\mathrm{sh}}(0)e^{-\theta_2^2} + \Delta B_{\mathrm{def}}\bigr)$, plus an explicit symmetric `k_skew = 0` (`sh_tbl_p1`) test arm removing `k_skew = 4`.
2. **Unclamped Two-Sided Completing-the-Square over $\beta_4 \in \mathbb{R}$:**
   Minimizing $E_{\beta_4}(\beta_2, \beta_4) = \frac{1}{2} K_4 \beta_4^2 - (f_4 + \gamma_{\mathrm{LD}} \beta_2^2)\beta_4$ with $K_4 = Y_{40}^{\mathrm{norm}} C_4^{\mathrm{BW}}$ and $\gamma_{\mathrm{LD}} = \frac{18}{7\sqrt{4\pi}} C_2^{\mathrm{BW}}$ yields the **single** unified binding gain (replacing `(y40_norm / 2) * c4_bw * (b4_eff * comp_42)^2`, with zero double-counting, zero `min(0, ...)` clamp, and zero $\theta_2^2/(1 + \theta_2^2)$ gate):
   $$\Delta B_{\mathrm{def}}^{(2\mathrm{D})}(\beta_2) = \frac{1}{2} Y_{20}^{\mathrm{norm}} C_2^{\mathrm{BW}} \beta_{2,\mathrm{eff}}^2 + \frac{\bigl(f_4(Z, N) + \gamma_{\mathrm{LD}}\,\beta_{2,\mathrm{eff}}^2\bigr)^2}{2\,Y_{40}^{\mathrm{norm}}\,C_4^{\mathrm{BW}}},$$
   tested under two parameter-free QOU drives $f_4(Z, N)$:
   - **Drive `B2` (Geometric FCC Cluster Hexadecapole Drive):** $f_4^{\mathrm{FCC}}(Z, N) = Y_{20}^{\mathrm{norm}} C_2^{\mathrm{BW}} \beta_{4,\mathrm{eff}}^{\mathrm{FCC}}(Z, N)$ (`0` $\hbar\omega_0^{\mathrm{BM}}$, vanishes identically at closed shells, two-sided $\beta_4^* > 0$ lower-shell diamond and $\beta_4^* < 0$ upper-shell waist).
   - **Drive `B3` (Unclamped Two-Sided Polar-Cap Drive at Derived FCC Fermi Spacing):** $f_4^{\mathrm{cap}}(Z, N) = \hbar\omega_F^{\mathrm{FCC}}(A)\sqrt{Y_{40}^{\mathrm{norm}}}\,\bigl(\Phi_4(Z) + \Phi_4(N)\bigr)$ with $\hbar\omega_F^{\mathrm{FCC}}(A) = 3 a_{\mathrm{kin}}^{\mathrm{FCC}}\bigl(\frac{2}{3A}\bigr)^{1/3}$ (`#13387`), `0` `min(0, ...)` clamp, and `0` $\theta_2^2/(1 + \theta_2^2)$ gate.

---

## 4. Preregistered Arms (13 Arms, `selected = "none"`)

| Arm ID | Base Shell Envelope | Attack A (FCC Lattice Otsuka) | Attack B (Unclamped 2D $(\beta_2, \beta_4)$) | Purpose |
|---|---|---|---|---|
| `B0_prod_d0` | Production `arm_4` (`sh_skew4 * e^{-\theta_2^2}`) | None | Production `(b4_eff * comp_42)^2` | Production `#13354` reference |
| `B1_option2_brack_floor` | Option-2 Brack floor (`sh_skew4`) | None | Production `(b4_eff * comp_42)^2` | **Primary Option-2 baseline** (`0` new terms) |
| `B1s_option2_kskew0` | Option-2 Brack floor (`k_skew = 0`, `sh_p1`) | None | Production `(b4_eff * comp_42)^2` | Isolates removing `k_skew = 4` (Gap 1) |
| `A1_fcc_otsuka_monopole_ope` | `B1` | $-V_0^{\mathrm{OPE}} \overline{Y}_2(\mathcal{C}_{\mathrm{sph}}(A))\,\widehat{u}(Z)\widehat{u}(N)$ | Production | Pure spherical FCC site sum (`0` $\eta$, `0` LN) |
| `A2_fcc_otsuka_deformed_p2_ope` | `B1` | $-V_0^{\mathrm{OPE}} \overline{Y}_{2,1-P_2}(Z, N)\,\widehat{u}(Z)\widehat{u}(N)$ | Production | Deformed FCC $1 - P_2(\cos\theta_{ij})$ site sum |
| `A3_fcc_otsuka_t0_triplet_ope` | `B1` | $-3 V_0^{\mathrm{OPE}} \overline{Y}_{2,1-P_2}(Z, N)\,\widehat{u}(Z)\widehat{u}(N)$ | Production | Singlet-isospin $T = 0$ (`\|\tau_1\cdot\tau_2\| = 3`) OPE reading |
| `A4_fcc_otsuka_bpair_bond` | `B1` | $-c_{\mathrm{nn}} \overline{Y}_{2,1-P_2}(Z, N)\,\widehat{u}(Z)\widehat{u}(N)$ | Production | `#14965` nearest-neighbor $b_{\mathrm{pair}}$ bond reading |
| `A5_fcc_otsuka_spin_flip_sq` | `B1` | $+\frac{1}{2} V_0^{\mathrm{OPE}} \overline{Y}_2(\mathcal{C}_{\mathrm{sph}}(A))(\widehat{u}(Z) - \widehat{u}(N))^2$ | Production | `#13335` charge-symmetric $(\widehat{u}_p - \widehat{u}_n)^2$ variance reading |
| `B2_unclamped_fcc_cluster_2d_beta4` | `B1` | None | Unified 2D cluster $f_4^{\mathrm{FCC}} + \gamma_{\mathrm{LD}}\beta_2^2$ | Unclamped 2D FCC cluster $(\beta_2, \beta_4)$ |
| `B3_unclamped_polar_cap_fermi_beta4` | `B1` | None | Unclamped $\Phi_4(Z)+\Phi_4(N)$ at $\hbar\omega_F^{\mathrm{FCC}}(A)$ | Tests ungated/unclamped polar-cap $\Phi_4$ |
| `AB1_joint_fcc_otsuka_p2_plus_cluster_beta4` | `B1` | `A2` | `B2` | **Joint pure-QOU Option 3** (direct OPE + 2D cluster $\beta_4$) |
| `AB2_joint_fcc_otsuka_t0_plus_cluster_beta4` | `B1` | `A3` | `B2` | **Joint pure-QOU Option 3** ($T=0$ OPE + 2D cluster $\beta_4$) |
| `AB3_joint_kskew0_fcc_otsuka_p2_plus_cluster_beta4` | `B1s` (`k_skew = 0`) | `A2` | `B2` | Joint pure-QOU Option 3 with `k_skew = 0` |

---

## 5. Five Evaluation Regions & Falsifiable Pass / Refutation Criteria

Every arm is scored identically at 85-dps output (`WORK_DPS = 95`) on the single-source AME2020 + NUBASE2020 corpus across all five Plan §4 regions:
1. **Region 1:** Sub-lead $\mathrm{Pb}$ $Q_\alpha$ ($Z = 82, N = 108..122$, $15$ parents median signed $\Delta Q_\alpha$ MeV) & $Z = 82$ isotonic binding spike $S_{\mathrm{raw}}$ ($N = 104..124$ even, median MeV).
2. **Region 2:** Mid-mass $A \in [150, 209]$ $Q_\alpha$ median % (plus $150..179$ and $180..209$ sub-bands), actinide $A \ge 210$ $Q_\alpha$ median %, $\mathrm{Po}$ $N = 126$ cliff ($^{212}\mathrm{Po} - {}^{210}\mathrm{Po}$ MeV), and 6-emitter Fröman+BCS WKB half-life median $|\mathrm{dex}|$.
3. **Region 3:** Full $1,051$-emitter $Q_\alpha$ median % (and IQR %) + $^{208}\mathrm{Pb}$ $Q_\alpha$ (MeV vs AME2020 $+0.51672\;\mathrm{MeV}$).
4. **Region 4:** Full $2,548$-nuclide binding $B$ median % & mean %, plus rare-earth ($Z = 62..70, N = 90..104$) and actinide ($Z = 90..96, N = 140..150$) signed median $\Delta B$ (MeV).
5. **Region 5:** Full $1,013$-transition shared-core $Q_{\beta^-}$ median %, $1,009$ canonical $Q_{\beta^-}$ median %, and $1,013$ two-mass $Q_{\beta^-}$ median % (with consistent fixed-$A$ isobaric differences included in both `shared_core` and `two_mass`).

### Falsifiable Predictions & Pass Bar (Relative to Option-2 Baseline `B1`)
- **P1 (Sub-lead $\mathrm{Pb}$ vs $^{208}\mathrm{Pb}$ Otsuka Sign Reversal):** `A1` and `A2` will simultaneously move Region-1 sub-lead $\mathrm{Pb}$ median $\Delta Q_\alpha$ **closer to $0$** than `B1` (`|ΔQ_Pb| < |ΔQ_Pb(B1)|`) AND move $^{208}\mathrm{Pb}$ $Q_\alpha$ **closer to AME2020 $+0.51672\;\mathrm{MeV}$** (`|Q_α(208Pb) - 0.51672| < |Q_α(208Pb, B1) - 0.51672|`), while reducing heavy actinide overbinding (`ΔB_actinide < ΔB_actinide(B1)`).
- **P2 (Global Non-Regression Pass Bar for Pure-QOU Option 3):** A pure-QOU Option-3 arm (`AB1`, `AB2`, or `AB3`) **passes** as an Option-2 upgrade candidate only if, relative to `B1_option2_brack_floor`:
  1. Full $1,051$ $Q_\alpha$ median % strictly improves (`< B1`),
  2. Mid-mass $150..209$ $Q_\alpha$ median % AND sub-lead $\mathrm{Pb}$ $|\Delta Q_\alpha|$ AND $|Q_\alpha(^{208}\mathrm{Pb}) - Q_\alpha^{\mathrm{AME}}(^{208}\mathrm{Pb})|$ all improve or hold within $0.02\;\mathrm{MeV}$,
  3. Global $2,548$ binding median % improves or degrades by at most $+0.015$ percentage points (`<= B1 + 0.015%`), and
  4. $1,013$ shared-core $Q_{\beta^-}$ median % degrades by at most $+0.10$ percentage points (`<= B1 + 0.10%`).
- **P3 (Honest Refutation Reporting):** Any arm (for example ungated `B3` if polar-cap $\Phi_4(N)$ over-deforms spherical singly-magic isotopes, or `A3`/`A4` if stronger tensor coupling overshoots $^{208}\mathrm{Pb}$ or $Q_{\beta^-}$) that fails any clause of **P2** will be recorded intact in `fcc-derived-otsuka-beta4.witness.json` and marked **FAILED / REFUTED** in `RESULTS.md` with no retroactive parameter adjustment.
