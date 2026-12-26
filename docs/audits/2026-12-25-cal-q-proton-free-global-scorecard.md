# End-to-End Zero-Proton-Input Standard Model Mass-Ladder Closure & `Cal_q` Decision Table

**Date:** 2026-12-25  
**Scope:** Global cross-pin consistency audit unifying four complementary zero-proton-input Standard Model derivations — PR `#19255` (Route A5 Frobenius & Route B Stage-4 QCD RG), PR `#19251` (Kuperberg $A_2$ $\theta_{A_2}(q) = -[2]_q[3]_q$), PR `#19236` (W7 2-loop SM RGE $y_\tau(M_U^{(20)}) = \hbar_q^2 \to y_e, m_p/m_e$), and PR `#19247` (W2 Dedekind $\eta \cdot I_\Delta$ resurgent muon shift & fermionic Verma $P_{\mathrm{odd}}$) — across **4 independent $q_0$ calibration pins** (`q_p`, `q_alpha`, `q_mu_bare`, `q_mu_resurgent`) at 115/85-dps dual-engine precision (`python-flint` Arb + `mpmath` + exact `SymPy`). Diagnostic only; zero edits to `ACCURACY.md`, `intro-named-choices.md`, `scripts/named-choices-baseline.json`, `docs/audits/external-formula-baseline.json`, or production `q_0` files.  
**Companions:**
- Pure Stage-`T2` Lean 4 module: [`QOU.MassTheory.ProtonFreeEndToEndMassLadderBridge`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/ProtonFreeEndToEndMassLadderBridge.lean) (registered in `QOU.lean`; `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0` `[Field]`/`ℝ`/`ℂ`/`ℚ`/`Matrix`/`Classical`, `0/0/0` lint).
- Certified 115/85-dps dual-engine probe: [`computations/standard_model/proton_free_end_to_end_mass_ladder_probe.py`](../../computations/standard_model/proton_free_end_to_end_mass_ladder_probe.py) (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `10/10` exact SymPy checks, max FLINT vs `mpmath` relative diff `7.39 × 10⁻⁹⁹`).
- Certified witness: [`computations/standard_model/proton-free-end-to-end-mass-ladder.witness.json`](../../computations/standard_model/proton-free-end-to-end-mass-ladder.witness.json) (`6/6` assertions passed, Gold-Standard `qou.comparison_boundary_experimental.v1` citing CODATA 2022, PDG 2024, and Buttazzo et al. 2013 strictly as comparison targets).

---

## 1. Executive Summary & Four-Pillar Synthesis

Switching `Cal_q` from the legacy proton pin `q_p` to the proton-free Form-C fine-structure pin `q_α` shifts $q_0$ by only **`+3.529 × 10⁻¹²` (`+0.003529 ppb`)**. By the Stage-`T2` Lean theorem `cal_q_switch_preservation_bound`, this shifts **every single one of the 10 core algebraic / Bloch / electroweak Standard Model observables by strictly `< 0.08 ppb`** (max `0.0741 ppb` on $m_p/m_e$, `0.0241 ppb` on $1/\alpha$, `< 0.065 ppb` on $m_\mu/m_e, m_\tau/m_e, N_v, v_{\mathrm{weak}}, m_H, M_W$), and shifts all 17 evaluated observables — including quadratic $G_F$ (`0.114 ppb`) and exponentially RG-amplified QCD $m_p/M_Z$ (`1.000 ppb`) — by **`≤ 1.000 ppb`**, while turning $m_p/m_e$ into a zero-proton-input prediction across **four independent mechanisms** simultaneously:

1. **Unified Kuperberg $A_2$ / Frobenius Route A5 (`#19255` + `#19251`, Lean `kuperberg_frobenius_unification` & `routeA5_kuperberg_frob_cleared`):**
   $$m_p / m_e \;=\; 2\!\left(\frac{\mathrm{Vol}(4_1)}{\hbar_q^2}\,\frac{|\theta_{A_2}(q)|}{q^3}\,\mathrm{tr}_M(V^3) + \theta_{A_2}(1)\right), \qquad \theta_{A_2}(q) = -[2]_q[3]_q, \quad 2\theta_{A_2}(1) = -12 = -2\langle C_{\mathrm{Frob}}, \pi(V^3)\rangle_F\big|_{h=0}.$$
   At `q_α` (zero proton input): **`1836.15267329`** (**`-0.0741 ppb`**, **`-0.1572 σ`** combined pin+target pull; `-4.25 σ` fixed-target pull if $\sigma(1/\alpha)$ were ignored).
2. **W7 2-Loop SM RGE Yukawa Closure (`#19236`, Lean `proton_free_ye_rge_mass_ratio_closure`):**
   UV boundary $y_\tau(M_U^{(20)}) = \hbar_q^2$ + Koide $Q = 2/3$ + custodial `F1` $N_v(q)$ gives **zero-`−12`, zero-proton-input** $y_e = \mathbf{2.9524 \times 10^{-6}}$ (**`+0.593%`**) and $m_p/m_e = \sqrt{2}/(N_v y_e) = \mathbf{1825.33}$ (**`-0.590%`**).
3. **W2 Resurgent Muon Shift & Fermionic Verma Tower (`#19247`, Lean `muon_resurgent_shift_cleared` & `proton_free_podd_verma_closure`):**
   $\eta(i\ln q_0 / 2\pi)\cdot I_\Delta(0, 0; q_0^{-1}) = 212.39\text{ ppb}$ collapses the muon anchor gap by **`178.55×`** from `+11.614 ppb` (`+9.49 σ`) to **`-0.0650 ppb` (`-0.0532 σ`)** — landing at $m_\mu/m_e = \mathbf{206.76828244}$ (`-0.056 σ` at `q_α`), while $P_{\mathrm{odd}} = (q_0^{-1}; q_0^{-2})_\infty$ independently gives $y_e$ (`-2.455%`) and $m_p/m_e = 1/P_{\mathrm{odd}}$ (`+2.517%`).
4. **Route B Stage-4 2-Loop QCD RG Strong–Electroweak Hierarchy (`#19255`):**
   With `T_EW/(2π)` + Sweedler `k = 20` 2L QCD running and Split-Levi Branch 2 $4[3]_q(1 - q^{-14/5})$, yields $\alpha_s(M_Z) = 0.11412$ (`-3.29%`) and $m_p/M_Z = \mathbf{0.010098}$ (**`-1.857%`**) with ZERO `−12` and ZERO $\mathrm{Vol}(4_1)$.

---

## 2. Four-Anchor × 16-Observable Global Scorecard (115/85 dps, Zero Fit)

All pulls compare against CODATA 2022 / PDG 2024 targets isolated in `comparison_boundary_experimental`. For `1/α`, `m_p/m_e`, and `m_μ/m_e`, **combined** pulls propagate the pin's own CODATA 2022 uncertainty $\sigma(q_{\mathrm{pin}})/q_{\mathrm{pin}}$ (`0.000830 ppb` for `q_p`, `0.02243 ppb` for `q_α`, `1.223 ppb` for `q_μ`); fixed-target pulls ignoring $\sigma(q_{\mathrm{pin}})$ are also shown where they differ.

| Observable | `q_p` (Legacy Proton Pin) | `q_α` (Form-C `1/α`, Proton-Free) | `q_μ^{bare}` (Bare Muon Pin) | `q_μ^{η·I_Δ}` (Resurgent Muon Pin) |
|---|---|---|---|---|
| **$q_0$ (`dq/q_p`)** | `1.109978582751` (`0 ppb`) | `1.109978582755` (**`+0.00353 ppb`**) | `1.109978595643` (`+11.614 ppb`) | `1.109978582679` (**`-0.0650 ppb`**) |
| **Pin unc $\sigma(q)/q$** | `0.000830 ppb` (`1×`) | `0.02243 ppb` (`27.0×`) | `1.223 ppb` (`1474×`) | `1.223 ppb` (`1474×`) |
| **`1/α` (Form C)** | `137.035999174` (`-0.024 ppb`, **`-0.157σ`**) | **PIN** (`137.035999177`) | `137.03601005` (`+79.3 ppb`, `+518σ` fixed) | `137.03599911` (`-0.469 ppb`, `-0.056σ` comb / `-3.06σ` fixed) |
| **`m_p/m_e` (Route A5)** | **PIN** (`1836.152673426`) | **`1836.15267329`** (**`-0.0741 ppb`**, **`-0.157σ` comb** / `-4.25σ` fixed) | `1836.1522257` (`-243.9 ppb`, `-9.49σ` comb) | `1836.1526759` (`+1.366 ppb`, `+0.053σ` comb / `+78.4σ` fixed) |
| **`m_p/m_e` (W7 2L SM `y_e`)** | `1825.328` (`-0.590%`) | **`1825.328`** (**`-0.590%`**) | `1825.327` (`-0.590%`) | `1825.328` (`-0.590%`) |
| **`m_p/m_e` (W2 `P_odd`)** | `1882.369` (`+2.517%`) | `1882.369` (`+2.517%`) | `1882.368` (`+2.517%`) | `1882.369` (`+2.517%`) |
| **`m_μ/m_e` (Bare `4_1`)** | `206.76832637` (`+211.2 ppb`, `+9.49σ`) | `206.76832636` (`+211.1 ppb`, `+9.49σ`) | **PIN** (`206.76828270`) | `206.76832662` (`+212.4 ppb`, `+9.55σ`) |
| **`m_μ/m_e` (`η·I_Δ` Res.)** | `206.76828246` (`-1.18 ppb`, **`-0.053σ`**) | **`206.76828244`** (**`-1.25 ppb`**, **`-0.056σ`**) | `206.76823878` (`-212.4 ppb`, `-9.55σ`) | **PIN** (`206.76828270`) |
| **`m_τ/m_e` (Koide)** | `3477.442` (`+61.6 ppm`, `+0.91σ`) | **`3477.442`** (`+61.6 ppm`, **`+0.91σ`**) | `3477.442` (`+61.4 ppm`, `+0.91σ`) | `3477.442` (`+61.6 ppm`, `+0.91σ`) |
| **`y_e` (W7 2L SM RGE)** | `2.9524e-6` (`+0.593%`) | **`2.9524e-6`** (**`+0.593%`**) | `2.9524e-6` (`+0.593%`) | `2.9524e-6` (`+0.593%`) |
| **`y_e` (W2 `P_odd`)** | `2.8630e-6` (`-2.455%`) | `2.8630e-6` (`-2.455%`) | `2.8630e-6` (`-2.455%`) | `2.8630e-6` (`-2.455%`) |
| **`v_weak` (`F1` Custodial)** | `246.2196436 GeV` (`-29.2 ppb`, `-0.11σ`) | **`246.2196436 GeV`** (`-29.3 ppb`, **`-0.11σ`**) | `246.2195976 GeV` (`-216 ppb`, `-0.84σ`) | `246.2196439 GeV` (`-28.2 ppb`, `-0.11σ`) |
| **`G_F`** | `1.16637877e-5` (`-27.3 ppb`, `-0.053σ`) | **`1.16637877e-5`** (`-27.2 ppb`, **`-0.053σ`**) | `1.16637920e-5` (`+347 ppb`, `+0.67σ`) | `1.16637877e-5` (`-29.4 ppb`, `-0.057σ`) |
| **`m_H` (`F4`)** | `125.1930 GeV` (`-0.006%`, `-0.064σ`) | **`125.1930 GeV`** (`-0.006%`, **`-0.064σ`**) | `125.1930 GeV` (`-0.006%`, `-0.064σ`) | `125.1930 GeV` (`-0.006%`, `-0.064σ`) |
| **`M_W` (Sirlin QOU)** | `80.3481 GeV` (`-263 ppm`, `-1.59σ`) | **`80.3481 GeV`** (`-263 ppm`, **`-1.59σ`**) | `80.3481 GeV` (`-263 ppm`, `-1.59σ`) | `80.3481 GeV` (`-263 ppm`, `-1.59σ`) |
| **`M_W/M_Z` (`N12` Tree)** | `0.881207` (`-0.017%`) | `0.881207` (`-0.017%`) | `0.881207` (`-0.017%`) | `0.881207` (`-0.017%`) |
| **`α_s(M_Z)` (2L `k=20`)** | `0.11412` (`-3.285%`) | `0.11412` (`-3.285%`) | `0.11412` (`-3.285%`) | `0.11412` (`-3.285%`) |
| **`m_p/M_Z` (Route B B2)** | `0.0100984` (`-1.857%`) | **`0.0100984`** (**`-1.857%`**) | `0.0100984` (`-1.857%`) | `0.0100984` (`-1.857%`) |

---

## 3. Exact `Cal_q` Switch Drift Audit (`q_α` vs `q_p`, `δq/q_p = +3.529 × 10⁻¹²`)

Proved symbolically in `ProtonFreeEndToEndMassLadderBridge.cal_q_switch_preservation_bound` (`S_max = 25`, `B_num = 4`, `B_den = 10¹²`, `T_num = 100` ⇒ `< 0.1 ppb` for all core observables):

| Tier | Observable | Exact Sensitivity $S_{\mathcal{O}} = d\ln\mathcal{O}/d\ln q$ | Shift `q_α - q_p` (ppb) | `< 0.1 ppb` Bound? |
|---|---|---:|---:|:---:|
| **Core 10** | `M_W/M_Z` (`N12` tree) | `-2.176` | `-0.00768 ppb` | **PASS** |
| **Core 10** | `N_v` (`F1` custodial) | `+4.893` | `+0.01727 ppb` | **PASS** |
| **Core 10** | `1/α` (Form C) | `+6.833` | `+0.02411 ppb` | **PASS** |
| **Core 10** | `M_W` (Sirlin) | `+7.896` | `+0.02786 ppb` | **PASS** |
| **Core 10** | `m_H` (`F4`) | `-15.783` | `-0.05569 ppb` | **PASS** |
| **Core 10** | `v_weak` (`F1` via derived `m_p(q)`) | `-16.104` | `-0.05682 ppb` | **PASS** |
| **Core 10** | `m_τ/m_e` (Koide) | `-16.593` | `-0.05855 ppb` | **PASS** |
| **Core 10** | `m_μ/m_e` (bare & resurgent) | `-18.185` | `-0.06417 ppb` | **PASS** |
| **Core 10** | `m_p/m_e` (Route A5) | `-20.997` | `-0.07409 ppb` | **PASS** |
| **Higher-Order / RG** | `G_F` (`∝ v^{-2}`) | `+32.207` | `+0.11365 ppb` | `0.00022σ` vs PDG |
| **Higher-Order / RG** | `y_e` / `m_p/m_e` (W7 2L SM) | `+33.776` / `-38.669` | `+0.119` / `-0.136 ppb` | `< 0.14 ppb` |
| **Higher-Order / RG** | `α_s(M_Z)` (2L `k=20`) | `-51.854` | `-0.18297 ppb` | `< 0.19 ppb` |
| **Higher-Order / RG** | `y_e` / `m_p/m_e` (W2 `P_odd`) | `+70.611` / `-75.504` | `+0.249` / `-0.266 ppb` | `< 0.27 ppb` |
| **Higher-Order / RG** | `m_p/M_Z` (Route B 2L QCD RG) | `-283.519` | `-1.00042 ppb` | `1.00 ppb` vs `1.86%` |

---

## 4. Owner `Cal_q` Decision Table (`fake_retirements = 0`)

| Candidate `Cal_q` Pin | Precision $\sigma(q)/q$ | Zero Proton Input? | Headline Wins | Honest Limitations & Open `§3b-cond` Premises |
|---|---|---|---|---|
| **Option A — `q_α` (Form-C `1/α`, Recommended for Proton-Free Program)** | `0.0224 ppb` (`27.0×` wider than `q_p`) | **YES** | Shifts ALL 10 core SM observables by `< 0.08 ppb` (all 17 by `≤ 1.00 ppb`); turns $m_p/m_e$ into a **`-0.0741 ppb` (`-0.157σ` comb)** prediction via Route A5 AND `-0.590%` via W7 `y_e`; matches `η·I_Δ` muon to `-0.056σ`, `G_F` to `-0.053σ`, `m_H` to `-0.064σ`. | Conditional on `F7` Form-C two-loop Bloch-$B_3$ closure AND Route A5 weight-0 boundary coupling `-2` (`2 θ_{A_2}(1) = -12`); dilutes $\sigma(q_0)$ by `27.0×` vs `q_p`. |
| **Option B — `q_p` (Legacy Proton Pin, Status Quo Baseline)** | **`0.000830 ppb` (tightest)** | No (uses $m_p/m_e$) | Tightest experimental pin (`27×` sharper than `q_α`, `1474×` sharper than `q_μ`); predicts Form-C `1/α` to `-0.024 ppb` (`-0.157σ`) with negligible pin uncertainty. | Uses $m_p/m_e$ as calibration input rather than predicting it; still relies on Route A5 weight-0 coupling `-2` for the $q_p$ defining equation. |
| **Option C — `q_μ^{η·I_Δ}` (Resurgent Muon Pin)** | `1.223 ppb` (`1474×` wider than `q_p`) | **YES** | Completely proton-free AND collapses the bare muon tension by `178.5×` to `-0.065 ppb` (`-0.053σ`) from `q_p`, matching `1/α` (`-0.056σ` comb) and `m_p/m_e` (`+0.053σ` comb). | Conditional on microscopic $4_1$ state-integral derivation of $\eta \cdot I_\Delta$ (oscillatory in $\tau$, W2 `#19247` caveat); `1474×` wider pin uncertainty than `q_p`. |
| **Option D — `q_μ^{bare}` (Bare Muon Pin)** | `1.223 ppb` | **YES** | Purest tree-level defining equation $\mathrm{Vol}(4_1)/\hbar_q^2$ (zero `−12`, zero Bloch-$B_3$). | **Ruled out at sub-ppm level:** pulls `1/α` by `+79.3 ppb` (`+518σ` fixed) and `m_p/m_e` by `-243.9 ppb` (`-9.49σ` comb) unless resurgent `η·I_Δ` is included. |

All 5 remaining open microscopic premises are packaged cleanly in `ProtonFreeMassLadderOpenPremises` (`§3b-cond`, zero global instances): (1) Route A5 weight-0 boundary coupling `-2` (`2 θ_{A_2}(1) = -12`), (2) Form-C two-loop Bloch-$B_3$ defect $c_2$ (`F7`), (3) resurgent $4_1$ state-integral derivation of $\eta \cdot I_\Delta$, (4) microscopic UV boundary selection $y_\tau(M_U^{(20)}) = \hbar_q^2$ (SM `+0.59%` vs LR `+3.80%`), and (5) residual `F1` Markov prefactor / `F4` $\delta_1 = h_0^2/(6\pi)$ dynamical origin.
