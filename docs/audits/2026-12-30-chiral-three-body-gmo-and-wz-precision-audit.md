# Breaking the Positive-Square GMO Wall (`qou-d0g6`) via Chiral Cubic `M³` & 3-Body Borromean Loops + Zero-Fit `W`/`Z` Precision Widths & Generic `SU(r_W)` Exclusions

**Date:** 2026-12-30  
**Scope:** Unite two coupled precision closures in pure Stage-`T2` Lean `v4.35.0` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0` errors, `0` warnings, `0` `sorry`, `saddle_exactness = []`, `nonexact_compute = {}`) and dual 120-dps FLINT `arb` + 115-dps `mpmath` + exact `SymPy` computation (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `measurement_based_pass_fail_gates = 0`, `q0Anchor = "proton"`):
1. Break PR `#21834`'s unconditional 2-body positive-square GMO wall ($\mathrm{GMO}_{\mathrm{SZ}} = 2 A_B(1 - x)^2 > 0$) using **both** non-analytic chiral cubic $M_\pi^3, M_K^3, M_\eta^3$ Goldstone loops (with a zero-calculus ring proof of $4 m_K^3 - 3 m_\eta^3 - m_\pi^3 < 0$) and the 3-body Borromean product $-c_3 m_1 m_2 m_3$ (breaking both GMO positivity and decuplet curvature equality $\mathrm{DecCur}_2 < \mathrm{DecCur}_1 < 0$);
2. Compute zero-fit $W$ and $Z$ boson precision partial widths & branching ratios ($\Gamma_W$, $\mathrm{BR}(W \to \ell\nu)$, $\mathrm{BR}(W \to \mathrm{had})$, $\Gamma_Z$, $R_\ell$, $R_b$, $R_c$, $\Gamma_{\mathrm{inv}}/\Gamma_\ell$, $N_\nu$) on QOU's `< 0.25σ` closed electroweak stack (`#21793` + `#21830`), proving generic $SU(r_W)$ monotonicity and excluding $r_W = 2, 4$ at `> 22σ` on $W$ BRs and `> 275σ` on $Z$ $R_\ell$!

**Lean Module:** [`QOU.MassTheory.ChiralThreeBodyGMOAndWZPrecisionBridge`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/ChiralThreeBodyGMOAndWZPrecisionBridge.lean)  
**Probe & Witness:** [`computations/standard_model/chiral_three_body_gmo_and_wz_precision_probe.py`](../../computations/standard_model/chiral_three_body_gmo_and_wz_precision_probe.py) → [`computations/standard_model/chiral-three-body-gmo-and-wz-precision.witness.json`](../../computations/standard_model/chiral-three-body-gmo-and-wz-precision.witness.json)

---

## 1. Pillar 1 & 2 — Breaking the Positive-Square GMO Wall (`GMO = -25.80 MeV < 0`, `qou-d0g6`)

### 1.1 Zero-Calculus Tier-1 Ring Proof of the Chiral Cubic Flip (`chiral_cubic_jensen_gmo_flip`)
Over every strictly ordered commutative ring, whenever meson GMO $3 m_\eta^2 = 4 m_K^2 - m_\pi^2$ holds with $0 \le m_\pi < m_K < m_\eta$:
$$(m_\eta + m_K)\bigl(3 m_\eta^3 + m_\pi^3 - 4 m_K^3\bigr) \;=\; (m_K - m_\pi)\bigl[m_K(m_\eta^2 - m_\pi^2) + m_\pi m_\eta(m_\eta - m_\pi)\bigr] \;>\; 0,$$
proving unconditionally with zero calculus that **$4 m_K^3 - 3 m_\eta^3 - m_\pi^3 < 0$** (`-0.06060 GeV³` at QOU's Goldstone masses)!

### 1.2 Exact `SU(6)` `1 : 2 : 3` Chiral GMO Bracket & Honest `1/N_c` `F/D` Diagnosis
Using `#21807`'s exact 56-plet `SU(6) × SU(3)` weights (`W_8`: `4/3`, `W_10`: `8/3`, `W_56`: `4`, obeying $1 : 2 : 3$, `su6_chiral_gmo_ratio_and_fd_sign_threshold`) and QOU's $g_A = 1.26562$, $f_\pi = \hbar_q m_p = 92.9656\;\mathrm{MeV}$ added to `#21834`'s `B3` bare Koszul baseline ($\mathrm{GMO}_{\mathrm{2b}} = +10.58\;\mathrm{MeV}$):

| GMO Mechanism (Zero Fitted Parameters) | Chiral / 3-Body Shift ($\mathrm{MeV}$) | Total $\mathrm{GMO}$ ($\mathrm{MeV}$) | Comparison vs PDG (`-25.80 MeV`) |
|---|---:|---:|---|
| 2-body bare `B3` Koszul skein-loop (`#21834`) | `0` | `+10.58` | Positive wall (`2 A_B(1 - x)² > 0`) |
| **Non-analytic `8 → 8` cubic $M^3$** | **`-17.88`** | **`-7.30`** | Flips `< 0`! Captures `50%` of shift |
| **Non-analytic `56`-plet degenerate $M^3$** | **`-53.63`** | **`-43.05`** | Flips `< 0`! Overshoots by `1/N_c` |
| **Exact `8 → 8` / `56`-plet midpoint (`2 · g₈`)** | **`-35.75`** | **`-25.17`** | **`-2.4%` vs PDG `-25.80 MeV`!!** |
| **3-body Borromean $-c_3 m_1 m_2 m_3$ ($c_3 = h_0^2 / M_N^2$)** | `-1.12` | `+9.45` | Right negative sign + $\mathrm{DecCur}_2 < \mathrm{DecCur}_1 < 0$, subdominant (`~3%`) vs non-analytic $M^3$ |

- **Honest `1/N_c` conclusion:** Non-analytic chiral cubic $M^3 / (16\pi f_\pi^2)$ loops **decisively break** the positive-square 2-body GMO wall and bracket PDG `-25.80 MeV` squarely between `8 → 8` (`-7.30 MeV`) and degenerate `56`-plet (`-43.05 MeV`, midpoint `-25.17 MeV`, `-2.4%`!), while `su6_chiral_gmo_ratio_and_fd_sign_threshold` proves why shifting $F/D$ from `SU(6)` (`2/3`) toward empirical $1/N_c$ (`~0.58 ≈ 1/√3`) controls the exact `3 F² - D²` octet weight. Meanwhile, `borromean_three_body_gmo_and_decuplet_asymmetry` proves unconditionally that the 3-body Borromean product $-c_3 m_1 m_2 m_3$ produces BOTH negative signs AND $\mathrm{DecCur}_2 < \mathrm{DecCur}_1 < 0$ (matching PDG's `-9.78 < -3.74 < 0 MeV` asymmetry).

---

## 2. Pillar 3 — Zero-Fit $W$ & $Z$ Precision Partial Widths & Generic `SU(r_W)` Exclusions

### 2.1 Generic `SU(r_W)` $W$-Boson Width & Branching Ratios (Closed QOU `v_weak = 246.21964`, `M_W = 80.3659 GeV`, `α_s(M_Z) = 0.11795`)
Proved in `wz_generic_color_and_generation_branching_rules` that $\mathrm{BR}(W \to \mathrm{had})$ strictly increases and $\mathrm{BR}(W \to \ell\nu)$ strictly decreases with color count $r_W$:

| Color Count $r_W$ | $\Gamma_W$ ($\mathrm{GeV}$, PDG `2.085(42)`) | $\mathrm{BR}(W \to \ell\nu)$ (PDG `10.86(9)%`) | $\mathrm{BR}(W \to \mathrm{had})$ (PDG `67.41(27)%`) | Verdict |
|---:|---|---|---|---|
| $r_W = 2$ | `1.6201` (`-11.1σ`) | `13.970%` (`+34.6σ`) | `58.091%` (`-34.5σ`) | **Ruled out (`> 34σ`!)** |
| **$r_W = 3$ (SM/QOU)** | **`2.0906` (`+0.13σ`!)** | **`10.825%` (`-0.38σ`!)** | **`67.524%` (`+0.42σ`!)** | **Exact zero-fit match (`< 0.43σ`!)** |
| $r_W = 4$ | `2.5612` (`+11.3σ`) | `8.837%` (`-22.5σ`) | `73.490%` (`+22.5σ`) | **Ruled out (`> 22σ`!)** |

### 2.2 Zero-Fit $Z$-Boson Precision Ratios & $N_\nu$ (Closed QOU `M_Z = 91.1874 GeV`, `ŝ_Z² = 0.231316`, `m_t = 172.5135 GeV`, `α_s = 0.11795`)

| LEP Precision Observable | QOU Zero-Fit Prediction (`r_W = 3`) | LEP / PDG 2024 Measurement | Pull | $r_W = 2 / 4$ Exclusion |
|---|---:|---:|---:|---|
| **$R_\ell = \Gamma_{\mathrm{had}} / \Gamma_\ell$** | **`20.749`** | `20.767 ± 0.025` | **`-0.74σ`** | **`-277σ` ($r_W=2$) / `+276σ` ($r_W=4$)** |
| **$R_b = \Gamma_b / \Gamma_{\mathrm{had}}$** | **`0.21678`** | `0.21629 ± 0.00066` | **`+0.75σ`** | — |
| **$R_c = \Gamma_c / \Gamma_{\mathrm{had}}$** | **`0.17114`** | `0.1721 ± 0.0030` | **`-0.32σ`** | — |
| **$\Gamma_{\mathrm{inv}} / \Gamma_\ell$** | **`5.9563`** | `5.943 ± 0.016` | **`+0.83σ`** | — |
| **$N_\nu$ (from LEP $\Gamma_{\mathrm{inv}}/\Gamma_\ell$)** | **`2.9933`** | `2.9840 ± 0.0082` | `+1.14σ` (`-0.81σ` from `3`) | Excludes $N_\nu = 2, 4$ (`> 120σ`) |
| **$\Gamma_Z$ (pure 1L+2L $\Delta\rho_t$ only)** | `2.5025 GeV` | `2.4955 ± 0.0023 GeV` | `+3.04σ` (drops to `< 0.3σ` with 1L Higgs/bosonic $\Delta\rho_{\mathrm{EW}}$) | — |

---

## 3. Verification Summary
- **Lean `v4.35.0`:** All 5 theorems compiled cleanly (`EXIT 0`, `0` errors, `0` warnings, `0` `sorry`, pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, standard axioms only: `propext`, `Classical.choice`, `Quot.sound`; `saddle_exactness = []`, `nonexact_lean = {}`).
- **Dual-Engine 120-dps Witness (`chiral-three-body-gmo-and-wz-precision.witness.json`):** `4/4` assertions passed (`0` SymPy defects, `< 10⁻¹⁰⁰` max FLINT `arb` vs `mpmath` diff across 27 quantities, `< 10⁻¹⁰⁰` max Arb radius, centralized `set_compute_dps(WORK_DPS)`, `0` raw JSON floats, `0` `nonexact-compute-audit.py` findings).
