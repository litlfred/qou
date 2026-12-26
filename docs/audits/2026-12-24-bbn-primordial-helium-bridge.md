# Audit: Gap #9 Wave-3 Zero-Fit Big Bang Nucleosynthesis (BBN) Freeze-Out & Primordial Helium-4 Mass Fraction $Y_p$

- **Date:** 2026-12-24
- **Tracking:** Gap #9 Wave-3 (`antigravity/gap9-wave3-bbn-primordial-helium`)
- **Stage-T2 Lean 4.24.0 Module:** [`folio/quantum-observable-universe/lean/QOU/StandardModel/BBNPrimordialHeliumBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BBNPrimordialHeliumBridge.lean) (registered in `QOU.lean`, pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0` `ℝ`/`ℂ`, `0` `[Field]`, `0` `Classical`, `0 sorry`, `0` custom axioms, `0/0/0` lint, `0` half-power hits)
- **Zero-Fit Producer & Certified Witness:** [`computations/standard_model/bbn_primordial_helium_bridge_probe.py`](../../computations/standard_model/bbn_primordial_helium_bridge_probe.py) → [`computations/standard_model/bbn-primordial-helium-bridge.witness.json`](../../computations/standard_model/bbn-primordial-helium-bridge.witness.json) (`q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `115`-dps `python-flint` `flint.arb` ball certification + `mpmath` A-stable exponential-integrator 2-ODE Boltzmann solver, `0` float64)

---

## 1. Executive Summary: Simultaneous Zero-Fit Cosmological Stress-Test

Big Bang Nucleosynthesis (BBN) primordial Helium-4 synthesis $Y_p = \frac{2(n/p)_{\mathrm{nuc}}}{1 + (n/p)_{\mathrm{nuc}}}$ provides an unforgiving simultaneous consistency test uniting **four** independent zero-fit QOU breakthroughs merged on `main`:

1. **Two-Sector Pathway A1 Neutron–Proton Mass Splitting (`#18915` / `#18935`):** $\Delta m_{np}^{\mathrm{A1}} = 1.293367883\;\mathrm{MeV}$ (`+35.37 eV`, `+0.00274%` vs CODATA `1.29333251 MeV`; **`487.5×` collapse** vs pre-swarm single-scale `R2` `1.276089 MeV`, `-1.333%`).
2. **Unified Free-Neutron Lifetime (`#18932`):** $\tau_n^{\mathrm{A1}} = 878.2608\;\mathrm{s}$ (`-0.28σ` vs PDG 2024 bottle `878.4 ± 0.5 s`; **`579.3×` collapse** vs pre-swarm `R2` `959.029 s`, `+9.18%`).
3. **Promoted Custodial $\mathrm{SU}(2)_R$ ($\sigma = -1$) Electroweak Scale (`#18946`):** $v_{\mathrm{weak}}^{(\sigma=-1)} = 246.2196436\;\mathrm{GeV}$ (`-0.114σ`), $G_F^{(\sigma=-1)} = 1.166378768 \times 10^{-5}\;\mathrm{GeV}^{-2}$ (`+58.4 ppb`, `+0.114σ` vs CODATA; `78.5×` collapse vs legacy $\sigma = +1$).
4. **Zero-Fit QOU Deuteron Binding Arms & Three Neutrino Generations (`N5` $g \in \{1, 2, 3\} \implies N_\nu = 3$):** `deuteron-triton-coupled-tensor.witness.json` zero-fit arms $B_d = 2.1830\;\mathrm{MeV}$ (`reeb_unimodular_dipole_hbar_q_coester_core`, `-1.87%`) and $B_d = 2.2959\;\mathrm{MeV}$ (`reeb_unimodular_dipole_q9_smooth`, `+3.21%`) bracketing AME2020 `2.22457 MeV`, plus $g_*(3) = 43/4 = 10.75$.

### Headline Result (`583.9×` BBN Error Collapse vs SM Benchmark)
- **Pre-Swarm QOU (`R2` $\Delta m_{np} + \tau_n$):** Double-overshoot reinforcement (both underestimated $\Delta m_{np}$ AND overestimated $\tau_n$ push $Y_p$ upward, proved algebraically in `bbn_pathway_A1_strictly_below_R2_double_overshoot`) produces **`Y_p = 0.254812`** (`+3.27σ` vs PDG 2024 `0.245 ± 0.003`, `+0.010620` above the CODATA/PDG SM benchmark) — **excluded at `> 3σ`**.
- **Post-Swarm QOU (`Pathway A1 + unified τ_n + custodial σ = -1 G_F + N_ν = 3`):**
  - At AME2020 $B_d$: **`Y_p = 0.244174`** (**`-0.275σ`** vs PDG 2024 `0.245 ± 0.003`), matching the CODATA/PDG Standard Model benchmark (`0.244192`) to **`-0.000018` (`-74 ppm`)** — a **`583.9×` error collapse** from pre-swarm `R2`!
  - Across QOU's own zero-fit deuteron binding arms (`Reeb-Coester 2.183 MeV` to `Reeb-[9]_q 2.296 MeV`): **`Y_p ∈ [0.24103, 0.24926]`** (`-1.32σ` to `+1.42σ`, midpoint **`0.24514`**, **`+0.05σ`**), strictly enclosing PDG 2024's central value `0.245` with zero fitted parameters!
- **Light Neutrino Generation Discrimination (`N5`):** At AME $B_d$, $N_\nu = 2$ gives `Y_p = 0.22963` (`-5.12σ`, excluded) and $N_\nu = 4$ gives `Y_p = 0.25678` (`+3.93σ`, excluded), cleanly isolating QOU's derived $N_\nu = 3$.

---

## 2. Explicit External Boundary Inputs & Honest Scope

No scored `ACCURACY.md` row or paper conjecture is altered by this audit, and every non-QOU-derived cosmological boundary input is declared transparently:

1. **External Cosmological / Gravitational Inputs (NOT derived in QOU):**
   - Planck mass $M_{\mathrm{Pl}} = G_N^{-1/2} = 1.220890 \times 10^{19}\;\mathrm{GeV}$ (CODATA 2022; QOU's gravitational coupling $\kappa$ remains open per `conj:gravitational-coupling-fefferman`).
   - Baryon-to-photon ratio $\eta_B = 6.143 \times 10^{-10}$ (Planck 2018 / PDG 2024 $\Omega_b h^2 = 0.02237$).
   - Zero-energy astrophysical $S$-factor $S_{dd}(0) = 0.110\;\mathrm{MeV\cdot b}$ for $d + d \to ({}^3\mathrm{He}+n,\;{}^3\mathrm{H}+p)$ (NACRE / PDG).
2. **Post-Derivation Comparison Target Only:** PDG 2024 observational primordial Helium-4 mass fraction **`Y_p = 0.245 ± 0.003`** (and Pitrou et al. 2018 full-network SM reference `0.24709 ± 0.00017`, which sits `+0.0029` above our minimal 2-ODE $d+d$ NSE burn model due to finite $d + p \to {}^3\mathrm{He} + \gamma$ and sub-leading weak/QED thermal-plasma corrections).
3. **ODE Numerical Precision:** Grid doubling (`n1 = 120 → 240`, `n2 = 300 → 600`) shifts $Y_p$ by only **`2.93 × 10⁻⁵`** (`100×` smaller than PDG's `0.003` uncertainty); all `115`-dps `python-flint` (`flint.arb`) algebraic & sextic freeze-out ball residuals satisfy **`< 1.25 × 10⁻⁸⁵`**.

---

## 3. Certified Multi-Arm BBN Results & Exact Sensitivity Derivatives (`selected = "none"`)

### 3.1 Multi-Arm Primordial Helium-4 Mass Fraction $Y_p$

| Arm (`fitted_parameters = 0`, `selected = "none"`) | $N_\nu$ | $\Delta m_{np}$ (MeV) | $\tau_n$ (s) | $B_d$ (MeV) | $T_{\mathrm{burn}}$ (MeV) | $t_{\mathrm{burn}}$ (s) | **$Y_p$** | Pull vs PDG `0.245(3)` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| **Post-Swarm QOU (`A1 + σ=-1 + AME B_d`)** | `3` | `1.293368` | `878.261` | `2.2246` | `0.07173` | `252.7` | **`0.244174`** | **`-0.28σ`** (`-74 ppm` vs SM) |
| **Post-Swarm QOU (`A1 + σ=-1 + Reeb-Coester B_d`)** | `3` | `1.293368` | `878.261` | `2.1830` | `0.07025` | `264.2` | **`0.241026`** | **`-1.32σ`** |
| **Post-Swarm QOU (`A1 + σ=-1 + Reeb-[9]_q B_d`)** | `3` | `1.293368` | `878.261` | `2.2959` | `0.07434` | `233.9` | **`0.249257`** | **`+1.42σ`** |
| **Post-Swarm QOU (`A1 + σ=-1 + Bare-[9]_q Coester B_d`)** | `3` | `1.293368` | `878.261` | `2.2971` | `0.07434` | `233.9` | **`0.249339`** | **`+1.45σ`** |
| **Pre-Swarm QOU (`R2 + AME B_d`)** | `3` | `1.276089` | `959.029` | `2.2246` | `0.07195` | `251.1` | **`0.254812`** | **`+3.27σ`** (`584×` worse vs SM!) |
| Pre-Swarm QOU (`R2 + Reeb-Coester B_d`) | `3` | `1.276089` | `959.029` | `2.1830` | `0.07025` | `264.2` | `0.251805` | `+2.27σ` |
| Neutrino Ablation (`A1 + AME B_d`, $N_\nu = 2$) | `2` | `1.293368` | `878.261` | `2.2246` | `0.07152` | `274.3` | `0.229634` | `-5.12σ` (**excluded**) |
| Neutrino Ablation (`A1 + AME B_d`, $N_\nu = 4$) | `4` | `1.293368` | `878.261` | `2.2246` | `0.07173` | `236.6` | `0.256775` | `+3.93σ` (**excluded**) |
| CODATA / PDG SM Benchmark | `3` | `1.293333` | `878.400` | `2.2246` | `0.07173` | `252.7` | `0.244192` | `-0.27σ` |

### 3.2 Exact Centered Sensitivity Derivatives Around Post-Swarm QOU (`A1 + σ=-1`)

| Derivative | Certified Value | Physical Sign & Literature Benchmark (Pitrou et al. 2018 / PDG 2024) |
|---|---:|---|
| $\partial Y_p / \partial \Delta m_{np}$ | **`-0.2759 MeV⁻¹`** | Negative: larger $\Delta m_{np}$ suppresses $(n/p)_f = e^{-\Delta m_{np}/T_f}$ |
| $\partial Y_p / \partial \tau_n$ | **`+2.052 × 10⁻⁴ s⁻¹`** | Positive: longer $\tau_n$ both slows weak freeze-out and reduces free decay (Pitrou/PDG: `+2.1 × 10⁻⁴ s⁻¹`) |
| $\partial Y_p / \partial \ln G_F$ | **`-0.3604`** | Negative: stronger $G_F$ lowers $T_f \propto G_F^{-2/3}$ AND shortens $\tau_n \propto G_F^{-2}$ (custodial $\sigma = -1$ vs $+1$ shift: `-1.675 × 10⁻⁶`) |
| $\partial Y_p / \partial N_\nu$ | **`+0.01348`** | Positive: extra neutrino species increases $g_*(N_\nu)$ and raises $T_f$ (Pitrou/PDG: `+0.013`) |
| $\partial Y_p / \partial B_d$ | **`+0.07403 MeV⁻¹`** | Positive: tighter deuteron binding breaks the bottleneck earlier (smaller $t_{\mathrm{burn}}$) |
| $\partial Y_p / \partial \ln \eta_B$ | **`+0.00815`** | Positive: higher baryon density shifts Saha $n_d^{\mathrm{NSE}}$ upward (Pitrou/PDG: `+0.009`) |

---

## 4. Stage-T2 Lean 4.24.0 Formalization Summary

[`QOU/StandardModel/BBNPrimordialHeliumBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BBNPrimordialHeliumBridge.lean) proves `18` pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` theorems (0 `sorry`, 0 custom axioms, `0/0/0` lint, `0` half-power hits):

- **§1 ($g_*(N_\nu)$ & $e^\pm$ Reheating):** `bbn_gStar_at_three` ($4 g_*(3) = 43$), `bbn_gStar_fermi_boson_decomp`, `bbn_gStar_step_per_neutrino`, `bbn_gStar_strict_mono`, `bbn_gStar_pos`, `bbn_epem_entropy_reheating_cube_ratio`, `bbn_epem_entropy_reheating_strict_gt_one` ($4(T_\gamma/T_\nu)^3 = 11 \implies T_\gamma > T_\nu$).
- **§2 (Cleared Sextic Freeze-Out Scaling Law $4 c_W^2 G_F^4 M_{\mathrm{Pl}}^2 T_f^6 = c_H (22 + 7 N_\nu)$):** `bbn_freezeout_from_rate_balance`, `pow_six_strict_mono_pos`, `bbn_freezeout_Tf_strict_mono_in_Nnu`, `bbn_freezeout_Tf_strict_antitone_in_GF`, `bbn_freezeout_Tf_strict_antitone_in_MPl`, `bbn_freezeout_Tf_strict_mono_in_tau_n`, `bbn_custodial_vev_forces_larger_GF`.
- **§3 ($Y_p(r) = 2r/(1+r)$ Monotonicity & Sensitivities):** `bbn_Yp_difference_factorization`, `bbn_Yp_strict_mono`, `bbn_Yp_eq_two_Xn`, `bbn_Yp_canonical_landmarks` ($r = 1/7 \iff Y_p = 1/4$, $r = 1/6 \iff Y_p = 2/7$), `bbn_Yp_exact_log_sensitivity_identity` ($(1+r)^2 Y_p(2-Y_p) = 4r$), `bbn_Yp_unit_interval_bounds`, `bbn_free_neutron_decay_strict_reduces_Yp`.
- **§4 (Pathway A1 vs R2 Double-Overshoot & PDG `1σ` Bracket):** `bbn_pathway_A1_strictly_below_R2_double_overshoot`, `bbn_Yp_pdg_one_sigma_bracket` ($138/1000 < r < 1415/10000 \implies 0.242 < Y_p < 0.248$), `bbn_Yp_exceeds_pdg_two_sigma_upper`, `bbn_nonvacuity_int_witness`.

---

## 5. Literature & Prior Art

1. **R. A. Alpher, H. Bethe, & G. Gamow (1948),** *The Origin of Chemical Elements*, Phys. Rev. **73**, 803; **C. Hayashi (1950),** *Proton-Neutron Concentration Ratio in the Expanding Universe at the Stages Preceding the Formation of the Elements*, Prog. Theor. Phys. **5**, 224.
2. **R. V. Wagoner, W. A. Fowler, & F. Hoyle (1967),** *On the Synthesis of Elements at Very High Temperatures*, Astrophys. J. **148**, 3.
3. **J. Bernstein, L. S. Brown, & G. Feinberg (1989),** *Cosmological helium production simplified*, Rev. Mod. Phys. **61**, 25–39.
4. **E. W. Kolb & M. S. Turner (1990),** *The Early Universe*, Addison-Wesley, Ch. 4.
5. **R. Esmailzadeh, G. D. Starkman, & S. Dimopoulos (1991),** *Primordial nucleosynthesis without a computer*, Astrophys. J. **378**, 504–518.
6. **V. Mukhanov (2004),** *Nucleosynthesis without a computer*, Int. J. Theor. Phys. **43**, 669–693 (`astro-ph/0303073`).
7. **S. Weinberg (2008),** *Cosmology*, Oxford University Press, §3.2.
8. **C. Pitrou, A. Coc, J.-P. Uzan, & E. Vangioni (2018),** *Precision big bang nucleosynthesis with improved Helium-4 predictions*, Phys. Rep. **754**, 1–66 (`arXiv:1801.08023`).
9. **Particle Data Group (S. Navas et al., 2024),** *Big-Bang Nucleosynthesis* (B. D. Fields, P. Molaro, & S. Sarkar), Phys. Rev. D **110**, 030001 ($Y_p = 0.245 \pm 0.003$, $\eta_{10} = 6.143 \pm 0.019$).
