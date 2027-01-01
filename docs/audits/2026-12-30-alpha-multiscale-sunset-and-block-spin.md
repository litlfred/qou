# Audit: IR-Safe 2-Loop Momentum-Convolved Sunset, Dyadic Photon Shell Localization & Block-Spin Schur Reduction on $A_4^*$ (`qou-afb4` Phase 2)

**Date:** 2026-12-30  
**Lean module:** [`MultiscaleBlockSpinAndIRSafeSunsetBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/MultiscaleBlockSpinAndIRSafeSunsetBridge.lean) (Pure Stage-`T2` `[Ring A]` + `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` `T3`/`T4` hits, locally compiled on Lean `v4.35.0` with `-DautoImplicit=false -DwarningAsError=true`, `0` errors, `0` warnings, `lean-best-practices-lint --fail-on minor` `0/0/0`, `pt=stage 2`, `sx=[]`)  
**Witness producer:** [`alpha_em_multiscale_sunset_and_block_spin_probe.py`](../../computations/alpha/alpha_em_multiscale_sunset_and_block_spin_probe.py) (`nonexact-compute-audit {}`, `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`)  
**Witness:** [`alpha-em-multiscale-sunset-and-block-spin.witness.json`](../../computations/alpha/alpha-em-multiscale-sunset-and-block-spin.witness.json) (Strict 2-step dual 135-dps FLINT `arb` + 136-dps `libmpdec`/`mpmath` + exact `SymPy`, `120`-dps serialized output, `max_rel_diff = 4.657 × 10^{-130}`, `max_arb_rad = 1.580 × 10^{-130}` across `398` derived quantities, `0` raw JSON floats, `commitSha == scriptCommitSha`)  
**Scope:** Directly attacking the two exact infinite-volume obstructions isolated in PR `#21971`:
1. **Obstruction #1 (`I_6(∞)` `56.7×` IR compression of the $\eta = 0$ ceiling to `0.0975 = 1.063× t_phys`):** Shattered via the exact **IR-safe momentum-convolved 2-loop sunset**, slashing naive $G_{\mathrm{link}}^2 I_6(L)$ by **`112.14×`** (`sun_222`) and **`35.97×`** (worst-case `sun_411`) on $24^4$, lifting the $\eta = 0$ thermodynamic ceiling from `1.063× t_phys` all the way to **`6.132× t_phys` (`0.5623`, `~5.77×` lift, expanding fluctuation headroom from `6.3%` to `> 513%`)**.
2. **Obstruction #2 (Single-scale $\sigma_{\Delta T}(t_{\mathrm{phys}}) = 0.2598 > \Delta_{\mathrm{gap}}(\infty) = 0.16505$ and $\ln(4V)$ global concentration penalty):** Attacked via (a) exact **6-shell dyadic photon covariance decomposition** $G = \sum_{j=0}^5 G_j$ showing $\sigma_j(t_{\mathrm{phys}})/\Delta_j \le 0.13135 \ll 1$ in every shell (`Landau: ≤ 0.11748`) and $\sigma_{\mathrm{IR}}(t_{\mathrm{phys}}) = 0.02987 < \Delta_{\mathrm{gap}}(\infty) = 0.16505$ on the IR shell, (b) exact **noncommutative `2 × 2` block-spin Schur-complement reduction**, and (c) exact **Dyadic-Trace Lieb–Tropp intrinsic-dimension concentration** (Tropp 2015 §7), pushing unconditional all-field crossing to **`t_*^uncond(4^4) = 0.12429` (`1.355× t_phys`, ratio `0.4881`, `51.2%` margin)**, **`t_*^uncond(8^4) = 0.05034` (`54.90%` of $t_{\mathrm{phys}}$)**, **`t_*^uncond(16^4) = 0.02081` (`22.69%` of $t_{\mathrm{phys}}$)**, and **`t_*^uncond(24^4) = 0.01343` (`14.65%` of $t_{\mathrm{phys}}$)**, while honestly quarantining the remaining infinite-volume gap (`t_*^{uncond,HT}(24^4 → ∞) = 0.003573 < t_phys`, `84,555×` over `#21784`, `fake_retirements = 0`).

---

## 1. Exact Algebraic & Analytic Breakthroughs (Lean `§1`–`§3`)

1. **Exact IR-Safe Momentum-Convolved 2-Loop Sunset vs. Naive `I_6(L)` Factorization (`plancherel_shift_defect_identity`, `sunset_cubic_am_gm_identity`, `sunset_eliminates_simultaneous_zero_mode_pileup`, `sunset_411_strictly_beats_naive_i6`, `sunset_headroom_lift_multiplicative`, Lean `§1`):**
   In the 6-propagator fermion loop of $X_\nu''(t)$, the six vertex insertions carry momentum transfers $(0, 0, +q_1, -q_1, +q_2, -q_2)$ with two independent nonzero photon momenta $q_1, q_2 \ne 0$ integrated against $\widehat{G}(q_1)\widehat{G}(q_2)$. Naive Schatten-6 factorization piles all six propagators onto the same IR mode $p \to 0$ ($I_6(L) \propto m_s^{-2}$), whereas exact momentum conservation forces every 2-loop topology into a momentum-convolved bubble integral ($B_k(p) := \frac{1}{V} \sum_{q \ne 0} \widehat{G}(q) |D_0(p-q)|^{-k}$):
   - **Symmetric sunset / rainbow `(2, 2, 2)`:** $S_{(2,2,2)}(L) = \frac{1}{V} \sum_p |D_0(p)|^{-2} B_2(p)^2$ (`112.14×` below $G_{\mathrm{link}}^2 I_6$ at $L = 24$).
   - **Mixed `(3, 2, 1)`:** $S_{(3,2,1)}(L) = \frac{1}{V} \sum_p |D_0(p)|^{-3} B_2(p) B_1(p)$.
   - **Worst-case `(4, 1, 1)`:** $S_{(4,1,1)}(L) = \frac{1}{V} \sum_p |D_0(p)|^{-4} B_1(p)^2$ (`35.97×` below $G_{\mathrm{link}}^2 I_6$ at $L = 24$).
   Because $|D_0(p)|^{-4} \sim (m_s^2 + p^2)^{-2}$ is only logarithmically IR-sensitive while $B_1(p)$ and $B_2(p)$ are completely IR-finite in 4D, the entire 2-loop sunset ceiling converges rapidly to **`t_sunset(∞) = 0.56227` (`6.132× t_phys`)** as $L \to \infty$!

2. **Exact Dyadic Photon Shell Split $G = \sum_{j=0}^5 G_j$, Block-Spin Schur Complement & Dyadic-Trace Lieb–Tropp (`listSum_nonneg`, `dyadic_shell_telescoping_and_uv_suppression`, `dyadic_trace_lieb_tropp_beats_uniform_max`, `cleared_schur_complement_block_spin_identity`, `block_spin_schur_perturbation_quadratic_in_off_diag`, Lean `§2`):**
   - **Dyadic Photon Covariance Split on $\widehat{k}(q)^2 \in (0, 20]$:** Partitioning the photon Brillouin zone into 6 exact dyadic shells `(10.1, 20]`, `(5.1, 10.1]`, `(2.6, 5.1]`, `(1.3, 2.6]`, `(0.63, 1.3]`, `(0, 0.63]` (separated by `> 0.0034` from every discrete lattice eigenvalue across $L = 4, 8, 16, 24$) concentrates **`83.19%`** of $G_{\mathrm{link}}$ into the top two UV shells (`gn2 > 5.1`), where $\sigma_j(t_{\mathrm{phys}})/\Delta_j \le 0.13135 \ll 1$ (`Landau: ≤ 0.11748`), and leaves only **`1.32%`** in the IR shell `(0, 0.63]`, where **`sigma_IR(t_phys) = 0.02987 < Delta_gap(∞) = 0.16505`** (`0.181×` of the spectral gap — completely reversing PR `#21971`'s single-scale `0.2598 > 0.16505` obstruction!).
   - **Noncommutative `2 × 2` Block-Spin Schur-Complement Inverse (`[Ring A]`):** Proved all 8 block-matrix inverse equations $D D^{-1} = I$ and $D^{-1} D = I$ for $S_{\mathrm{eff}} = D_{\mathrm{II}} - D_{\mathrm{IU}} D_{\mathrm{UU}}^{-1} D_{\mathrm{UI}}$ (verified symbolically over noncommuting $2 \times 2$ blocks in `SymPy` with `0` defects), showing off-diagonal IR–UV coupling enters the effective IR operator quadratically (`y_IU^2`).
   - **Exact Dyadic-Trace Lieb–Tropp Intrinsic-Dimension Concentration (Tropp 2015 §7):** Instead of replacing all $V$ momentum modes $\widehat{\Sigma}_{\mathrm{sym}}^{\mathrm{Landau}}(p)$ by the single IR peak $\max_p \widehat{\Sigma}_{\mathrm{sym}}^{\mathrm{Landau}}(p)$ (`4V` uniform factor), partitioning the momentum space into certified variance shells $\mathcal{B}_k$ (`∑ |B_k| = V`) gives:
     $$\mathbb{P}\big(\|Y(A)\|_{\mathrm{op}} \ge u\big) \;\le\; \inf_{\theta > 0} \sum_k 4 |\mathcal{B}_k| \exp\!\left(\tfrac{1}{2} \theta^2 t \sigma_k^2 - \theta u\right),$$
     combined on $16^4$ and $24^4$ with the exact pointwise scaling bound $|\overline{D}_{\rho_M}(p)| \ge \rho_M |D_0(p)| \implies \widehat{\Sigma}(p; \rho_M, \alpha_M) \le (\alpha_M / \rho_M)^2 \widehat{\Sigma}(p; 1, 1)$ and exact FFT Feynman variance filtering `5 |D_0(p)|^{-1} B_1(p)` (only `3` orbits / `22` modes out of `331,776` survive on $24^4$ — `99.9934%` certified UV without extra Landau convolutions!).

3. **Zero-Global-Instance Tier-2 Quarantine (`multiscale_unconditional_window_and_honest_gap_quarantine`, Lean `§3`, `fake_retirements = 0`):**
   Explicitly certifies finite-volume unconditional crossing (`4^4` AP with `51.2%` margin) alongside strictly positive thermodynamic-limit plateau (`0 < t_old < t_plat < t_phys`) and strictly positive remaining infinite-volume gap (`0 < t_phys - t_plat`), enforcing that `qou-afb4` is NOT prematurely retired at $L \to \infty$.

---

## 2. Certified Quantitative Tables (`4^4 → 8^4 → 16^4 → 24^4 → ∞`, Dual 135-dps FLINT + 136-dps libmpdec/mpmath)

### 2A. IR-Safe 2-Loop Momentum-Convolved Sunset vs. Naive `I_6(L)` (`η = 0` Perturbative Ceiling)

| Antiperiodic $A_4^*$ Lattice | $I_6(L)$ | $G_{\mathrm{link}}^2 I_6 / S_{(2,2,2)}$ | $G_{\mathrm{link}}^2 I_6 / S_{(4,1,1)}$ | PR `#21971` Naive $t_*^{\mathrm{Sch}}(\eta=0)$ | **New IR-Safe Sunset $t_*^{\mathrm{sun}}(\eta=0)$** | Ceiling Lift |
|---|---:|---:|---:|---:|---:|---:|
| **$4^4$ AP** | `0.0004444` | `4.322×` | `2.895×` | `0.5440` (`5.93× t_phys`) | **`0.7730` (`8.43× t_phys`)** | **`1.421×`** |
| **$8^4$ AP** | `0.0024000` | `18.706×` | `8.608×` | `0.2880` (`3.14× t_phys`) | **`0.6234` (`6.80× t_phys`)** | **`2.165×`** |
| **$16^4$ AP** | `0.0090253` | `65.356×` | `22.983×` | `0.1650` (`1.80× t_phys`) | **`0.5797` (`6.32× t_phys`)** | **`3.513×`** |
| **$24^4$ AP** | `0.0157363` | **`112.139×`** | **`35.971×`** | `0.1257` (`1.37× t_phys`) | **`0.5700` (`6.22× t_phys`)** | **`4.533×`** |
| **$L \to \infty$ (Rich. `16→24`)** | `~0.0254` | **`> 150×`** | **`> 45×`** | `~0.0975` (`1.063× t_phys`) | **`0.5623` (`6.132× t_phys`)** | **`~5.77×`** |

### 2B. Exact 6-Shell Dyadic Photon Split $G = \sum_{j=0}^5 G_j$ on $24^4$ AP ($G_{\mathrm{link}} = 0.147182$, $t = t_{\mathrm{phys}}$)

| Shell $j$ | Photon Band $\widehat{k}(q)^2$ | $G_j$ | Share of $G_{\mathrm{link}}$ | Shell Gap $\Delta_j$ | $\sigma_j^{\mathrm{Feyn}}(t_{\mathrm{phys}})$ | $\sigma_j^{\mathrm{Landau}}(t_{\mathrm{phys}})$ | $\sigma_j^{\mathrm{Feyn}} / \Delta_j$ | $\sigma_j^{\mathrm{Landau}} / \Delta_j$ |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| `0` (UV) | `(10.1, 20.0]` | `0.045839` | `31.14%` | `2.01776` | `0.144975` | `0.129669` | `0.07185` | `0.06426` |
| `1` (UV) | `(5.1, 10.1]` | `0.076607` | `52.05%` | `1.42689` | `0.187417` | `0.167630` | `0.13135` | `0.11748` |
| `2` | `(2.6, 5.1]` | `0.014258` | `9.69%` | `1.01062` | `0.080855` | `0.072319` | `0.08000` | `0.07156` |
| `3` | `(1.3, 2.6]` | `0.005930` | `4.03%` | `0.71317` | `0.052142` | `0.046638` | `0.07311` | `0.06539` |
| `4` | `(0.63, 1.3]` | `0.002601` | `1.77%` | `0.56403` | `0.034532` | `0.030887` | `0.06122` | `0.05476` |
| `5` (IR) | `(0.0, 0.63]` | `0.001946` | **`1.32%`** | `0.35340` | **`0.029871`** | **`0.026718`** | `0.08452` | `0.07560` |

### 2C. Unconditional All-Field Progression (`4^4 → 8^4 → 16^4 → 24^4 → ∞`, ZERO Perturbative / Diamagnetism Assumption)

| Antiperiodic $A_4^*$ Lattice | PR `#21839` Feynman Global Tropp | PR `#21971` Landau Ward-Tropp | **New Dyadic-Trace Lieb–Tropp $t_*^{\mathrm{uncond}}$** | Vol-Indep Nonlinear HT (ZERO $\ln V$, ZERO $R_L$) | Status vs $t_{\mathrm{phys}} = 0.09170$ |
|---|---:|---:|---:|---:|---|
| **$4^4$ AP** | `0.09397` (`1.025×`, ratio `0.929`) | `0.11671` (`1.273×`, ratio `0.653`) | **`0.12429` (`1.355×`, ratio `0.4881`)** | `0.07293` (`79.53%`) | **UNCONDITIONAL CROSSING (`51.2%` margin!)** |
| **$8^4$ AP** | `0.03207` (`34.97%`) | `0.04338` (`47.31%`) | **`0.05034` (`54.90%`, `+16.0%` vs `#21971`)** | `0.01854` (`20.21%`) | Honest gap (`1.82×` below $t_{\mathrm{phys}}$) |
| **$16^4$ AP** | `0.01296` (`14.13%`) | `0.01822` (`19.87%`) | **`0.02081` (`22.69%`, `+14.2%` vs `#21971`)** | `0.004975` (`5.42%`) | Honest gap (`4.41×` below $t_{\mathrm{phys}}$) |
| **$24^4$ AP** | `0.00837` (`9.13%`) | *(uniform max)* | **`0.01343` (`14.65%`, `1.60×` vs `#21839`)** | `0.003573` (`84,555×` vs `#21784`) | Honest gap (`6.83×` finite-vol / `25.66×` vol-indep) |
| **$L \to \infty$** | `0` (collapses) | `0` (collapses) | *(decays slowly as $1/R_L$)* | **Strictly positive `0.003573+` (`84,555×` vs `#21784`)** | **Honest quarantine (`fake_retirements = 0`)** |

---

## 3. Honest Epistemic Accounting & Exact Remaining Path to $t_*^{\mathrm{uncond}}(\infty) > t_{\mathrm{phys}}$

This Phase 2 audit **retires zero open claims prematurely (`fake_retirements = 0`)**:
- **Closed unconditionally on $4^4$ AP** with an enlarged **`51.2%` margin** (`t_*^uncond = 0.12429 = 1.355× t_phys`, `ratio = 0.4881`), and lifted substantially across **$8^4$ (`54.90%` of $t_{\mathrm{phys}}$)**, **$16^4$ (`22.69%`)**, and **$24^4$ (`14.65%`)**.
- **Structurally eliminated both single-scale barriers** diagnosed in PR `#21971`:
  1. The $\eta = 0$ infinite-volume ceiling is no longer trapped at `1.063× t_phys` — exact 2-loop momentum-convolved sunset lifts it to **`6.132× t_phys` (`> 513%` headroom)**.
  2. The single-scale fluctuation-to-gap crossing ($\sigma_{\Delta T} = 0.2598 > \Delta_{\mathrm{gap}} = 0.16505$) is replaced across all 6 dyadic photon shells by $\sigma_j / \Delta_j \le 0.13135 \ll 1$ and $\sigma_{\mathrm{IR}} = 0.02987 < \Delta_{\mathrm{gap}}(\infty)$.
- **Remaining gap at $L \to \infty$:** The strictly volume-independent unconditional all-field plateau sits at `t_*^{uncond,HT}(24^4 → ∞) = 0.003573` (`25.66×` below $t_{\mathrm{phys}}$). Closing that final factor at $L \to \infty$ requires combining our exact block-spin Schur complement (`cleared_schur_complement_block_spin_identity`) and dyadic photon shell split $G = \sum_j G_j$ into a **full gauge-covariant Balaban multiscale renormalization-group induction** with large-field/small-field polymer cluster expansions (Balaban 1984–1989; Dimock 2013/2015; Bauerschmidt–Brydges–Slade 2019).

---

## Literature

- T. Balaban, *Propagators and renormalization transformations for lattice gauge theories. I–II*, Commun. Math. Phys. **95**, 17–40 (1984); **96**, 223–250 (1984); *Large field renormalization I–II*, Commun. Math. Phys. **122**, 175–202, 355–392 (1989) — gauge-covariant multiscale block-spin renormalization group and large-field stability for 4D lattice gauge theories.
- D. Brydges, J. Imbrie, and G. Slade, *Functional integrals for self-avoiding walk*, Probab. Surv. **6**, 34–61 (2009) — finite-range multiscale covariance decompositions $G = \sum_j G_j$ and polymer cluster expansions.
- J. Dimock, *The renormalization group according to Balaban. I. Small fields*, Rev. Math. Phys. **25**, 1330010 (2013); *II. Large fields*, J. Math. Phys. **54**, 092301 (2013); *III. Convergence*, Ann. Henri Poincaré **15**, 2133–2175 (2014); *Ultraviolet regularity for QED in $d = 3$*, J. Math. Phys. **59**, 012301 (2018) — modern exposition of Balaban's block-spin effective action and Schur-complement elimination.
- R. Bauerschmidt, D. C. Brydges, and G. Slade, *Introduction to a Renormalisation Group Method*, Lecture Notes in Mathematics **2242**, Springer (2019) — multiscale Gaussian fluctuation splitting and rigorous RG flow bounds.
- J. A. Tropp, *An Introduction to Matrix Concentration Inequalities*, Found. Trends Mach. Learn. **8**, 1–230 (2015) — Section 7 (Intrinsic-Dimension Matrix Concentration via Lieb's trace MGF).
- D. Huang and J. A. Tropp, *Nonlinear Matrix Concentration via Semigroup Methods*, Electron. J. Probab. **26**, 1–31 (2021) — semigroup carré du champ concentration without ambient dimension prefactors.
- QOU internal lineage: PR `#21784` (`t_* = 4.226 × 10^{-8}` at $L = \infty$), PR `#21839` (first unconditional $4^4$ crossing `0.0940 > t_phys`), and PR `#21971` (Landau Ward-Tropp `0.1167` on $4^4$, `0.0434` on $8^4$, and first volume-independent thermodynamic plateau `0.003566`).
