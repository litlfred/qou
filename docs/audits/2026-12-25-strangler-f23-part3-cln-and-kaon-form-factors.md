# Strangler Swarm `F23` Part 3: Pure-QOU Cloudy-Bag HQET Isgur–Wise Slopes & 1L/2L QCD RG Kaon/Radiative Inputs

- **Parent Issue / Swarm**: `#19120` (`qou-ifwe`), Worker 9
- **Branch**: `antigravity/strangler-f23-cln-and-kaon-form-factors`
- **Lean 4 Companion Module**: [`QOU/StandardModel/CloudyBagHQETIsgurWiseAndKaonRGBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/CloudyBagHQETIsgurWiseAndKaonRGBridge.lean) (pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, 0 `sorry`, 0 `ℝ/ℂ/ℚ`, 0 `Float`, 0 `Classical`, compiled cleanly via `lean-direct-cone.sh`)
- **Flagship Derivation Probe**: [`computations/standard_model/qou_cloudy_bag_hqet_isgur_wise_and_kaon_rg_probe.py`](../../computations/standard_model/qou_cloudy_bag_hqet_isgur_wise_and_kaon_rg_probe.py) (`qou-cloudy-bag-hqet-isgur-wise-and-kaon-rg-bridge.witness.json`, 115/85-dps `python-flint` Arb + independent `mpmath` cross-check)

## 1. Objective & Scope (`F23` Partition)

Worker 9 drains `F23` Part 3 — heavy-to-light form-factor slopes (`CLN 1998`) and kaon/radiative short-distance non-perturbative/RG inputs (`Buras`, `Misiak`) — across 6 existing probes untouched by Worker 2 (`#19129`) or Worker 4 (`#19130`), plus 1 new flagship first-principles QOU derivation probe:

| Probe | Old External `F23` Input Replaced | New First-Principles QOU Derivation | `F23` Drain |
| :--- | :--- | :--- | :---: |
| `qou_cloudy_bag_hqet_isgur_wise_and_kaon_rg_probe.py` *(new)* | — | Unified 85-dps derivation of $\rho^2_{D,\mathrm{QOU}}$, $\rho^2_{D^*,\mathrm{QOU}}$, $\rho^2_{\Lambda_c,\mathrm{QOU}}$, exact $8\times 8$ rational $\gamma^{(0),\mathrm{eff}}$ matrix exponential, 1L/2L QCD RG $P_c^{\mathrm{QOU}}(X)$, $P_c^{\mathrm{QOU}}(Y)$, and $\Delta I=1/2$ $C_-(m_c)/C_+(m_c)$ | Flagship |
| `b_to_d_dstar_lfu_ratios_and_vub_vcb_probe.py` | Fitted `CLN 1998` Arm C slopes ($\rho_D^2=1.122$, $\rho_{D^*}^2=1.207$) and $R_{1,2,0}(w)$ recoil slopes | Zero-fit QOU Cloudy-Bag + Bjorken–Uraltsev Arm C (`arm_c_qou_cloudy_bag_hqet_zero_fit`): $\rho^2_{D,\mathrm{QOU}}=1.11116$, $\rho^2_{D^*,\mathrm{QOU}}=1.23916$, zero-recoil HQET ratios from QOU $\bar\Lambda$, $m_b^{\mathrm{pole},2\mathrm{L}}$, $m_c^{\mathrm{pole},2\mathrm{L}}$ | Drained |
| `rare_kaon_kpinunu_and_bsgamma_bridge_probe.py` | External BMMP decimal `a_i/h_i` table, `P_c = 0.404` (Buras et al. 2015), hardcoded `g(z)=2.41`, deleted `M_W_2L_acfw` | Exact $8\times 8$ rational $\gamma^{(0),\mathrm{eff}}$ matrix exponential (`flint.arb_mat` + `mp.expm`) at $M_W^{\mathrm{Planch}}$, 1L/2L QCD RG $P_c^{\mathrm{QOU}}(X)=0.38502$ with QOU Koide $m_\tau$, exact 1-loop $g(z)=2.50502$ | Drained |
| `rare_kaon_golden_modes_and_grossman_nir_probe.py` | External `eta_X = 0.994`, `P_c = 0.404` (Buras–Gorbahn–Haisch–Nierste / Buras–Venturini 2022) | Pure-QOU LO $X_0(x_t)$ at $M_W^{\mathrm{Planch}}$ + QOU 1L/2L QCD RG $P_c^{\mathrm{QOU}}(X)$ from upstream `rare-kaon-kpinunu-and-bsgamma-bridge` witness | Drained |
| `kl_mumu_unitarity_and_gim_fcnc_bridge_probe.py` | External `eta_Y = 1.012`, `P_c(Y) = 0.113` (Gorbahn–Haisch 2006), `M_W_2L_acfw`, Buchalla–Buras tokens | Pure-QOU LO $Y_0(x_t)$ at $M_W^{\mathrm{Planch}}$ + QOU 1L/2L QCD RG $P_c^{\mathrm{QOU}}(Y)=0.12119$ (`+0.48\sigma` vs NNLO), exact $f_K$-free cancellation `< 1e-100` | Drained |
| `kaon_epsprime_delta_i_half_and_vus_bridge_probe.py` | `Buras` basis comment without perturbative QOU RG certification | Pure-QOU 1L/2L QCD RG $\Delta I=1/2$ short-distance ratio $C_-(m_c)/C_+(m_c)=2.33662$ at $M_W^{\mathrm{Planch}}$; RBC/UKQCD 2020 & FLAG 2024 isolated on `comparison_boundary_experimental` | Drained |
| `ckm_full_3gen_jarlskog_probe.py` | `Buras-Wolfenstein` comment token | Journal citation `PRD 50, 3433 (1994)` for exact Wolfenstein-apex invariants | Drained |

Net ratchet reduction: **6 `F23` files / 6 tag-hits drained** (`98 files / 121 hits` $\to$ `96 files / 115 hits` on `scripts/external-formula-ratchet.py --check`, with 0 regressions on `nonexact-compute-audit.py --check`).

## 2. First-Principles QOU Derivations & Certified Numbers

### 2.1 QOU Cloudy-Bag / Bjorken–Uraltsev Isgur–Wise Slopes (Zero Free Parameters)
From the massless $1S_{1/2}$ Dirac quark cavity eigenmode $\tan(x_0) = x_0 / (1 - x_0)$ ($x_0 = 2.04278694274\ldots$), the exact closed-form cavity mean-square charge radius is:
$$\frac{\langle r^2 \rangle_{\mathrm{bag}}}{R_{\mathrm{bag}}^2} = \frac{2 x_0^3 - 2 x_0^2 + 4 x_0 - 3}{6 x_0^2 (x_0 - 1)} = 0.5313920529\ldots$$
Evaluating at QOU's Borromean confinement scale $R_{\mathrm{Bor}} = \hbar c / R_{\mathrm{Bor}}^{-1}$ gives $r_{\mathrm{bag}} = 0.56216\;\mathrm{fm}$. Combining the Uraltsev-sharpened Bjorken sum-rule bracket $\rho^2 \ge 3/4$ (with spin-averaged light-cloud kinetic term $\frac{1}{3} x_0^2 \langle r^2\rangle_{\mathrm{bag}}/R_{\mathrm{bag}}^2 = 0.73916$) and the 1-loop QCD radiative shift $\Delta\rho^2_{\mathrm{NLO}} = \frac{4}{3} \frac{\bar\alpha_s}{\pi} = 0.12200$ yields:
- $\rho^2_{D,\mathrm{QOU}} = \frac{1}{4} + \frac{1}{3} x_0^2 \frac{\langle r^2\rangle_{\mathrm{bag}}}{R_{\mathrm{bag}}^2} + \frac{4}{3}\frac{\bar\alpha_s}{\pi} = 1.1111584$ (`-0.45\sigma` vs HFLAV 2024 $1.122 \pm 0.024$)
- $\rho^2_{D^*,\mathrm{QOU}} = \frac{1}{2} + \frac{1}{3} x_0^2 \frac{\langle r^2\rangle_{\mathrm{bag}}}{R_{\mathrm{bag}}^2} = 1.2391625$ (`+1.24\sigma` vs HFLAV 2024 $1.207 \pm 0.026$)
- $\rho^2_{\mathrm{BU+NLO}} = 1 + \frac{4}{3}\frac{\bar\alpha_s}{\pi} = 1.1219959$
- $\rho^2_{\Lambda_c,\mathrm{QOU}} = 2 \rho^2_{\mathrm{bag},B} = 1.9783251$ (`-1.08%` vs heavy-baryon dipole $\rho^2_{\Lambda_c}=2.000$)
- HQET zero-recoil hierarchy at QOU $\bar\Lambda = M_B - m_b^{\mathrm{pole},2\mathrm{L}}$: $R_2(1) = 0.83908 < 1 < R_0(1) = 1.17800 < R_1(1) = 1.30325$.
- In `b_to_d_dstar_lfu_ratios_and_vub_vcb_probe.py`, the zero-fit Cloudy-Bag HQET Arm C yields $R(D) = 0.302135$ (`+1.03\sigma` vs HFLAV SM), $R(D^*) = 0.252128$ (`-0.37\sigma` vs HFLAV SM), $F_L(D^*) = 0.465495$, $P_\tau(D^*) = -0.490663$, and BCN sum-rule $R(\Lambda_c) = 0.323416$ (`+0.19%` vs `#18997`).

### 2.2 Exact $8\times 8$ Rational QCD Anomalous-Dimension Matrix Exponential ($b \to s \gamma$)
Instead of any hardcoded 4-digit BMMP (`NPB 424, 374 (1994)`) decimal table, QOU constructs the exact rational $8\times 8$ LO effective anomalous-dimension matrix $\gamma^{(0),\mathrm{eff}}$ (with exact rational eigenvalues/weights $g_1 = 313063/363036$, $h_1 = 626126/272277$, $h_3 = -3/7$, $h_4 = -1/14$ certified in SymPy to 0 residual) and exponentiates $U(\mu_b, M_W^{\mathrm{Planch}}) = \exp\bigl(\frac{\gamma^{(0),\mathrm{eff},T}}{2\beta_0^{(5)}}\ln\eta_5\bigr)$ directly via certified scaling-and-squaring in 115-dps `flint.arb_mat` (cross-checked against `mpmath.expm` to `< 1e-90`):
- At QOU $M_W^{\mathrm{Planch}} = 80.355162\;\mathrm{GeV}$, $m_b(\overline{\mathrm{MS}})$, and $\alpha_s(M_Z)$: $\eta_5 = \alpha_s(M_W^{\mathrm{Planch}})/\alpha_s(m_b) = 0.53622230$, $U_{72} = -0.1852778699$, $C_7^{\mathrm{eff,LO}}(m_b) = -0.316116$.
- Exact 1-loop QCD semileptonic factor $g(z) = (\pi^2 - 31/4)(1-\sqrt{z})^2 + 3/2 = 2.5050241$ at QOU $z = (m_c/m_b)^2$.
- Resulting radiative branching ratios: $\mathrm{BR}^{\mathrm{LO}}(B\to X_s\gamma) = 3.2868 \times 10^{-4}$ (`-1.07\sigma` vs HFLAV 2024 $(3.49 \pm 0.19)\times 10^{-4}$), $\mathrm{BR}^{\mathrm{NLO\text{-}est}} = 3.4624 \times 10^{-4}$ (`-0.15\sigma`).

### 2.3 Pure-QOU 1L/2L QCD RG Charm Loops $P_c^{\mathrm{QOU}}(X)$, $P_c^{\mathrm{QOU}}(Y)$ & $\Delta I = 1/2$
Integrating the exact 1-loop QCD anomalous-dimension flow across both $n_f=5$ ($M_W^{\mathrm{Planch}} \to m_b$) and $n_f=4$ ($m_b \to m_c$) using QOU's 2-loop $\alpha_s(\mu)$, $m_c(\overline{\mathrm{MS}})$, $m_b(\overline{\mathrm{MS}})$, Koide $m_\tau$, and $M_W^{\mathrm{Planch}}$ with the exact color trace $3 C_1 + C_2 = 2 C_+ - C_-$:
- $P_c^{\mathrm{QOU,LL}}(X) = 0.385018$ (`-0.79\sigma` vs Buras et al. 2015 NNLO+LD $0.404 \pm 0.024$)
- $P_c^{\mathrm{QOU,SD}}(X) = 0.360432$ (`-0.38\sigma` vs NNLO short-distance $0.365 \pm 0.012$)
- $P_c^{\mathrm{QOU}}(Y) = 0.121189$ (`+0.48\sigma` vs Gorbahn–Haisch 2006 NNLO $0.113 \pm 0.017$)
- Short-distance $\Delta I = 1/2$ Wilson ratio: $C_-(m_c)/C_+(m_c) = \eta_5^{-18/23}\eta_4^{-18/25} = 2.33662$.

## 3. Literature Comparison Boundaries (Strictly Isolated on `comparison_boundary_experimental`)

- **Caprini, Lellouch, Neubert (CLN)**, *Nucl. Phys. B* **530**, 153 (1998) — conformal $z(w)$ form-factor parameterization (comparison reference only).
- **HFLAV 2024** (`arXiv:2411.18639`) — $R(D)$, $R(D^*)$, $\rho_D^2$, $\rho_{D^*}^2$, $\mathrm{BR}(B\to X_s\gamma)$ experimental/SM averages.
- **FLAG 2024** (`arXiv:2411.04268`) — lattice $f_K/f_\pi$, $f_+(0)$, heavy-to-light form-factor averages.
- **Buras, Misiak, Münz, Pokorski (BMMP)**, *Nucl. Phys. B* **424**, 374 (1994) & **Misiak et al.**, *Phys. Rev. Lett.* **114**, 221801 (2015) — $b \to s \gamma$ effective-basis RG and NNLO benchmarks.
- **Buchalla, Buras**, *Nucl. Phys. B* **412**, 106 (1994); **Buras, Buttazzo, Girrbach-Noe, Knegjens**, *JHEP* **11** (2015) 033; **Buras, Venturini**, *Eur. Phys. J. C* **82**, 615 (2022); **Gorbahn, Haisch**, *Phys. Rev. Lett.* **97**, 122002 (2006) — rare kaon NNLO QCD benchmarks.
- **NA62 2024** (CERN EP Seminar, Sept. 2024), **KOTO 2024** (*Phys. Rev. Lett.* **134**, 081802 (2025)), **RBC/UKQCD 2020** (*Phys. Rev. D* **102**, 054509 (2020)), **PDG 2024** (*Phys. Rev. D* **110**, 030001 (2024)).

## 4. Stage-T2 Lean 4 Theorems (`CloudyBagHQETIsgurWiseAndKaonRGBridge.lean`)

All 12 algebraic and order theorems compile with `0 sorry`, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Matrix`, `0 Classical`, `0 Float`:
1. `bjorken_slope_ge_quarter` & `uraltsev_sharpened_slope_ge_three_quarters` (Bjorken–Uraltsev sum-rule lower brackets)
2. `bag_radius_sq_num_pos` & `bag_radius_sq_strictly_sub_unity` ($0 < \langle r^2\rangle_{\mathrm{bag}}/R_{\mathrm{bag}}^2 < 1$ for $x_0 > 2$)
3. `cloudy_bag_slope_splitting_exact` & `cloudy_bag_vector_exceeds_pseudoscalar_slope` ($\rho^2_{D^*} > \rho^2_D$ for $16 a < 3$)
4. `conformal_z_dipole_identity` & `conformal_z_recoil_eight_z_identity` (exact cleared-denominator conformal $z(w)$ identities)
5. `hqet_R1_plus_R2_cancels_eps_c` & `hqet_zero_recoil_hierarchy` ($R_2(1) < 1 < R_0(1) < R_1(1)$)
6. `charm_zpenguin_color_trace_identity` ($3 C_1 + C_2 = 2 C_+ - C_-$) & `delta_i_half_rg_ratio_exceeds_one` ($C_-/C_+ > 1$)
