# Audit Note: Exact Two-Loop Machacek–Vaughn Three-Stage Left–Right Weinberg Running, `#20190` Re-Matching & `D`-Parity Audit, and `F8 ↔ F40` Strand-Weight Reduction

- **Date:** 2026-12-30
- **Anchor:** Proton pin $q_0 = 1.10997858275138\ldots$ (`q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`).
- **Companion Lean 4 Module (Stage `T2`, `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms):**
  `folio/quantum-observable-universe/lean/QOU/StandardModel/WeinbergThreeStageTwoLoopAndF8S5Closure.lean`
- **Dual-Engine 115/85-dps Witness (`FLINT arb` + `mpmath` + `SymPy`, `0` raw `float64`):**
  `computations/standard_model/weinberg_three_stage_two_loop_and_f8_s5_closure_probe.py` $\to$
  `computations/standard_model/weinberg-three-stage-two-loop-and-f8-s5-closure.witness.json`
  (`allPassed = true`, `max |FLINT - mpmath| = 5.28e-115`, `max |(5/3)u_1 + u_2 - u_EM| = 0` at 115 dps).

---

## Literature

1. **Georgi, H., Quinn, H. R. & Weinberg, S. (1974).** *Hierarchy of Interactions in Unified Gauge Theories.* Phys. Rev. Lett. **33**, 451–454. (One-loop projective Weinberg running and threshold matching.)
2. **Machacek, M. E. & Vaughn, M. T. (1983).** *Two-loop renormalization group equations in a general quantum field theory. I. Wave function renormalization.* Nucl. Phys. B **222**, 83–103. (General two-loop gauge beta matrix $b_{ij}$ and Yukawa contribution $c_i y_t^2$ for arbitrary Weyl fermion and complex scalar representations, Eq. (3.1)–(3.3).)
3. **Amaldi, U., de Boer, W. & Fürstenau, H. (1991).** *Comparison of grand unified theories with electroweak and strong coupling constants measured at LEP.* Phys. Lett. B **260**, 447–455. (Closed-form analytical two-loop leading-log gauge solution, Eq. (6).)
4. **Mohapatra, R. N. & Senjanović, G. (1980).** *Neutrino Mass and Spontaneous Parity Nonconservation.* Phys. Rev. Lett. **44**, 912–915; **Senjanović, G. & Mohapatra, R. N. (1975).** *Exact Left–Right Symmetry and Spontaneous Violation of Parity.* Phys. Rev. D **12**, 1502–1505. (Minimal doublet and triplet-seesaw $D$-parity Left–Right gauge models.)
5. **Rothstein, I. Z. (1991).** *Renormalization group analysis of the minimal left–right symmetric model.* Nucl. Phys. B **358**, 181–194; **Chakrabortty, J. & Raychaudhuri, A. (2010).** *Dimension-five operators and the unification condition in $SO(10)$ and $E_6$.* Phys. Lett. B **673**, 57–62. (Exact two-loop Machacek–Vaughn gauge beta coefficients for $SU(3)_c \times SU(2)_L \times SU(2)_R \times U(1)_{B-L}$ with bidoublet $\Phi(1,2,2,0)$, doublets $\chi_{L,R}$, and triplets $\Delta_{L,R}$.)
6. **Particle Data Group — Navas, S. et al. (2024).** *Review of Particle Physics.* Phys. Rev. D **110**, 030001. (Comparison boundary only: $\sin^2\theta_W^{\overline{\mathrm{MS}}}(M_Z) = 0.23129(4)$ [PDG 2022 reference: $0.23122(4)$], $\alpha_{\mathrm{EM}}^{-1,\overline{\mathrm{MS}}}(M_Z) = 127.951(9)$, $\alpha_s(M_Z) = 0.1180(9)$.)
7. **QOU Internal Context:** `#20190` (`TwoStageWeinbergThreeStageRG.lean`, `weinberg_two_stage_chiral_threshold_probe.py`), `#20164`/`#20208` (`WeakMixingBidoublet.lean`), `#21053` (`sin²θ_W = 3/8` conditional status), `#21578` (three SM axioms `S0`–`S2`), `#21579` (quantum volume form $\Lambda_q^n \cong \mathbf{1}$), `LeftRightOneCoupling.lean`, `WeinbergQTraceNoGo.lean`, and `JointVolumeCartanF8Bridge.lean`.

---

## Executive Summary

This audit resolves two coupled questions in QOU's charge / Weinberg-mixing sector without introducing any fitted parameters or retiring any open gate prematurely (`selected = "none"`, `fake_retirements = 0`):

1. **Pillar A — Exact Two-Loop Three-Stage Left–Right Running (`M_U → M_{W_R} → M_{H_2} → M_Z`):**
   - **Two bugs found and proved in `#20190`'s two-loop evaluation:**
     1. *Unre-matched Route B (`+0.00075` to `+0.00130`, `+19σ` to `+33σ` upward bias):* `#20190` fixes $\alpha_U^{-1}$ at one loop and evaluates the two-loop step without re-matching $\frac{5}{3} u_1(M_Z) + u_2(M_Z) = u_{\mathrm{EM}}(M_Z)$, leaving $\Delta u_{\mathrm{EM}} \approx +0.9$ to $+1.4$. Lean theorem `two_loop_unrematched_strictly_biases_sin2_upward` proves over any `[IsStrictOrderedRing R]` that $(2 w_W + 6 w_V)(u_{2,\mathrm{un}} u_{\mathrm{EM}} - u_{2,\mathrm{sc}} u_{\mathrm{EM},\mathrm{un}}) = \Delta u_{\mathrm{EM}}(3 w_V u_{\mathrm{EM},\mathrm{un}} - (2 w_W + 6 w_V) u_{2,\mathrm{un}}) > 0$, strictly inflating unre-matched $\sin^2\theta_W(M_Z)$.
     2. *Half-counted $D$-parity $U(1)_{B-L}$ two-loop betas (`-0.00021` to `-0.00036`, `-5σ` to `-9σ` on `Triplet(1,0,1)`):* First-principles Machacek–Vaughn reduction for $SU(3)_c \times SU(2)_L \times SU(2)_R \times U(1)_{B-L}$ under $D$-parity ($u_{2L} = u_{2R}$) gives $b_{BL,BL} = \frac{7}{2} + \frac{9}{4} N_\chi + 54 N_\Delta$ (vs `#20190`: $\frac{7}{2} + \frac{9}{8} N_\chi + 27 N_\Delta$), $b_{BL,2} = 9 + \frac{9}{2} N_\chi + 72 N_\Delta$ (vs `#20190`: $\frac{9}{2} + \frac{9}{4} N_\chi + 36 N_\Delta$), and $b_{2L,BL} = \frac{3}{2} + \frac{3}{4} N_\chi + 12 N_\Delta$ (vs `#20190`: $9 N_\Delta$), certified in `lr_mv_two_loop_vs_legacy_20190`, together with running directly on $[u_{BL}, u_2, u_3]$ and matching $u_1(M_R) = \frac{2}{5} u_{BL}(M_R) + \frac{3}{5} u_2(M_R)$ at $M_R$.
   - **Closure windows & honest status (`selected = "none"`):**
     - On QOU's internal $u_{\mathrm{EM}}(M_Z) = 128.505175$ with equal UV weights (`3/8`, `F40`), the sharpest simultaneous $(\sin^2\theta_W, \alpha_s)$ candidate is **`LR_Triplet_Seesaw_DParity (1,0,1)` at `M_R = M_Z u_0^{-14}` ($6.936\times 10^{10}$ GeV) $\to$ `M_U = M_Z u_0^{-21}` ($1.914\times 10^{15}$ GeV), `k_H = 1` ($M_{H_2} = 392.4$ GeV)**:
       - Gauge-only self-consistent 2-loop: **$\sin^2\theta_W(M_Z) = 0.231220$** (`-0.01σ` vs `0.23122(4)`, `-1.76σ` vs PDG `0.23129(4)`), **$\alpha_s(M_Z) = 0.12021$** (`+2.45σ` vs PDG `0.1180(9)`).
       - With QOU tree top Yukawa ($y_t = 1$): **$\sin^2\theta_W(M_Z) = 0.231240$** (`+0.49σ` vs `0.23122(4)`, `-1.26σ` vs PDG `0.23129(4)`), **$\alpha_s(M_Z) = 0.12030$** (`+2.56σ`).
     - Additional `< 1σ` $\sin^2\theta_W(M_Z)$ hits exist (`Triplet k15→k20 k_H=6`: `0.231252` [`-0.94σ`/`+0.81σ`], `Bidoublet k15→Seesaw_k12 k_H=12`: `0.231279` [`-0.29σ`], and under PDG $u_{\mathrm{EM}} = 127.951$, `Bidoublet k15→Seesaw_k12 k_H=4–5`: `0.231298` [`+0.20σ`] / `0.231218` [`-0.05σ`]), but all of them undershoot $\alpha_s(M_Z)$ (`0.1014–0.1122`, `-6.5σ` to `-18.4σ`).
     - **Categorical quantum-trace UV boundary** ($\rho_q = 2[3]_{q_0}/(3[2]_{q_0}) = 1.00907088\ldots$, $\sin^2\theta_W^{(q)}(q_0) = 0.374151529$) shifts $\sin^2\theta_W(M_Z)$ down universally by **`-0.000759` to `-0.000796` (`-19.0σ` to `-19.9σ`)** and $\alpha_s(M_Z)$ down by **`-0.0030` to `-0.0044`**. On the $\alpha_s$-viable `Triplet k14→k21 k_H=1` point, it gives `0.230461` (`-20.7σ`, $\alpha_s = 0.11599$).
     - **PDG $u_{\mathrm{EM}} = 127.951$ sensitivity:** Replacing QOU's internal 1-loop hadronic VP $u_{\mathrm{EM}} = 128.505$ by PDG $127.951$ (`-0.554`, `-0.43%`) shifts every row down by **`-0.00062` (`-15.5σ`)** and lifts $\alpha_s$ by `+0.0033`. Closing both $\sin^2\theta_W(M_Z)$ and $\alpha_s(M_Z)$ simultaneously to `< 1σ` therefore remains contingent on closing QOU's `+0.43%` hadronic VP offset in $u_{\mathrm{EM}}(M_Z)$ and pinning $M_{W_R}$.
     - **Threshold sensitivity slopes (`Triplet k14→k21`):** $M_{W_R}$ is **`48.49×`** steeper than $M_{H_2}$:
       - $\Delta\sin^2\theta_W / \Delta k_H = -7.907\times 10^{-5}$ (`-1.98σ` per Sweedler step $\times 4.3094$; `-0.0001246` / `-3.12σ` per decade; $\Delta\alpha_s = -0.000434$ per step).
       - $\Delta\sin^2\theta_W / \Delta k_R = -0.003834$ (`-95.9σ` per Sweedler step; `-0.006044` / `-151.1σ` per decade; $\Delta\alpha_s = +0.005117$ per step).
     - **Closed-form ADF vs continuous RK4 ODE:** Across the entire benchmark grid, closed-form Amaldi–de Boer–Fürstenau leading-log agrees with 32-step RK4 ODE integration to $1\text{–}4 \times 10^{-6}$ (`0.025–0.10σ`).

2. **Pillar B — Obstruction of `#21578`+`#21579` and Exact `F8 ↔ F40` Reduction (Lean `[CommRing R]`):**
   - **Exact 3-coupling UV sum rule for arbitrary strand weights `(w_W, w_V)` (`diagStrand_three_coupling_uv_sum_rule`):** On `Fin 5 → R` (`5 = W ⊕ V`), the diagonal weighted-strand form `diagStrand wW wV` satisfies `B Hyp6 Hyp6 = 6 * B Col2 Col2 + 9 * B TL2 TL2` ($5 u_1^{\mathrm{UV}} = 2 u_3^{\mathrm{UV}} + 3 u_2^{\mathrm{UV}}$), `D`-parity (`B TL2 TL2 = B TR2 TR2`), and Pati–Salam $SU(4)_C$ (`2 B X3 X3 = 3 B Col2 Col2`, i.e., $u_{BL}^{\mathrm{UV}} = u_3^{\mathrm{UV}}$) identically for **every** $(w_W, w_V)$ — including the categorical quantum trace $([3]_q/3, [2]_q/2)$.
   - **Exact Obstruction (`sm_axioms_and_volume_forms_leave_weinberg_free`):** Because `diagStrand wW wV` satisfies full left–right `Gauge` invariance (`S_3 × S_2` + `rho`), preserves separate ($\Lambda^3 W, \Lambda^2 V \cong \mathbf{1}$) and joint ($\Lambda^5(W \oplus V) \cong \mathbf{1}$) volume-form neutrality (`volume_form_neutrality_vectors`), and enforces all gauge orthogonalities (`Col2 ⊥ Hyp6`, `TL2 ⊥ Hyp6`, `TR2 ⊥ X3`) while yielding Weinberg defect `8 * (9 * B TL2 TL2) - 3 * B Q6 Q6 = 36 * (wV - wW)`, **the three SM axioms (`#21578`) plus separate and joint quantum volume forms (`#21579`) CANNOT fix $w_W = w_V$ or $\sin^2\theta_W = 3/8$**.
   - **Exact `F8 ↔ F40` Reduction (`gauge_plus_single_s5_mix_forces_f8`, `diagStrand_s5_invariant_iff_equal_weights`):** Conversely, imposing **any single** $S_5$ Bring–Weyl (`F40`) permutation swapping a colour strand `c < 3` to a weak strand `¬ g c < 3` collapses any `Gauge` form (with `2` regular) to a single coupling constant (`g_3 = g_{2L} = g_{2R} = g_{BL}`, `g'^2/g^2 = 3/5`, `sin²θ_W = 3/8`); on `diagStrand wW wV`, full $S_5$ invariance is **logically equivalent** to $w_W = w_V$. Thus `F8` reduces completely to `F40` (and cannot be bypassed by `#21578`+`#21579` alone).

---

## Quantitative Benchmark Table (115/85-dps Self-Consistent 2-Loop vs Legacy `#20190`)

Comparison targets (isolated in `comparison_boundary_experimental`): PDG 2024 $\sin^2\theta_W^{\overline{\mathrm{MS}}}(M_Z) = 0.23129(4)$ [PDG 2022 ref: $0.23122(4)$], $\alpha_s(M_Z) = 0.1180(9)$.

| LR Model & Scales | $k_H$ ($M_{H_2}$) | $u_{\mathrm{EM}}$ | 2L SC `3/8` $\sin^2\theta_W$ ($\sigma_{29}$ / $\sigma_{22}$) | +$y_t=1$ | 2L SC `3/8` $\alpha_s$ | Legacy `#20190` $\sin^2\theta_W$ (total corr.) | 2L SC `qTr` $\sin^2\theta_W$ ($\sigma_{29}$) | 2L SC `qTr` $\alpha_s$ |
|---|---:|---|---:|---:|---:|---:|---:|---:|
| `Triplet(1,0,1)` `k14→k21` | `1` (`392.4 GeV`) | QOU `128.505` | **`0.231220`** (`-1.76σ` / **`-0.01σ`**) | **`0.231240`** | `0.12021` (`+2.45σ`) | `0.232692` (`-0.001472`) | `0.230461` (`-20.7σ`) | `0.11599` |
| `Triplet(1,0,1)` `k14→k21` | `2` (`1.691 TeV`) | QOU `128.505` | `0.231141` (`-3.73σ` / `-1.98σ`) | `0.231161` | `0.11977` (`+1.97σ`) | `0.232610` (`-0.001470`) | `0.230381` (`-22.7σ`) | `0.11558` |
| `Triplet(1,0,1)` `k14→k21` | `14` (`M_R`) | QOU `128.505` | `0.230192` (`-27.5σ` / `-25.7σ`) | `0.230212` | `0.11460` (`-3.77σ`) | `0.231623` (`-0.001431`) | `0.229426` (`-46.6σ`) | `0.11074` |
| `Triplet(1,0,1)` `k14→Λ_EWB` | `1` (`392.4 GeV`) | QOU `128.505` | `0.230889` (`-10.0σ` / `-8.27σ`) | `0.230909` | `0.12218` (`+4.65σ`) | `0.232378` (`-0.001488`) | `0.230130` (`-29.0σ`) | `0.11782` |
| `Triplet(1,0,1)` `k15→k20` | `6` (`583.2 TeV`) | QOU `128.505` | **`0.231252`** (**`-0.94σ`** / **`+0.81σ`**) | `0.231274` | `0.10141` (`-18.4σ`) | `0.232451` (`-0.001198`) | `0.230496` (`-19.8σ`) | `0.09843` |
| `Triplet(1,0,1)` `k14→k21` | `1` (`392.4 GeV`) | PDG `127.951` | `0.230599` (`-17.3σ` / `-15.5σ`) | `0.230619` | `0.12343` (`+6.03σ`) | `0.232093` (`-0.001494`) | `0.229840` (`-36.3σ`) | `0.11900` |
| `Doublet(1,1,0)` `k15→Λ_EWB` | `12` (`3.73e9 GeV`) | QOU `128.505` | `0.232110` (`+20.5σ` / `+22.3σ`) | `0.232131` | `0.10218` (`-17.6σ`) | `0.232888` (`-0.000778`) | **`0.231324`** (**`+0.84σ`**) | `0.09903` |
| `Doublet(1,1,0)` `k15→Seesaw` | `1` (`392.4 GeV`) | QOU `128.505` | `0.231138` (`-3.81σ` / `-2.06σ`) | `0.231159` | `0.11593` (`-2.30σ`) | `0.231999` (`-0.000861`) | `0.230355` (`-23.4σ`) | `0.11189` |
| `Bidoublet(1,0,0)` `k15→Seesaw` | `2` (`1.691 TeV`) | QOU `128.505` | `0.232073` (`+19.6σ` / `+21.3σ`) | `0.232094` | `0.11029` (`-8.57σ`) | `0.232871` (`-0.000798`) | **`0.231282`** (**`-0.19σ`**) | `0.10660` |
| `Bidoublet(1,0,0)` `k15→Seesaw` | `12` (`3.73e9 GeV`) | QOU `128.505` | **`0.231279`** (**`-0.29σ`** / `+1.46σ`) | `0.231300` | `0.10663` (`-12.6σ`) | `0.232047` (`-0.000769`) | `0.230483` (`-20.2σ`) | `0.10316` |
| `Bidoublet(1,0,0)` `k15→Seesaw` | `4` (`31.40 TeV`) | PDG `127.951` | **`0.231298`** (**`+0.20σ`** / `+1.95σ`) | `0.231319` | `0.11219` (`-6.45σ`) | `0.232104` (`-0.000806`) | `0.230506` (`-19.6σ`) | `0.10839` |
| `Bidoublet(1,0,0)` `k15→Seesaw` | `5` (`135.3 TeV`) | PDG `127.951` | **`0.231218`** (`-1.80σ` / **`-0.05σ`**) | `0.231239` | `0.11180` (`-6.89σ`) | `0.232021` (`-0.000803`) | `0.230426` (`-21.6σ`) | `0.10802` |

---

## Honest Scope & Open Gates

- **`F8` is NOT retired unconditionally:** `F8` is now rigorously reduced to `F40` (a single $S_5$ Bring–Weyl colour–weak swap), and `#21578`+`#21579` are proved insufficient to bypass `F40`.
- **Three-stage Weinberg closure is NOT retired unconditionally (`selected = "none"`):** While `Triplet(1,0,1) k14→k21 k_H=1` reaches `0.231220` (`-0.01σ` vs `0.23122`) / `0.231240` (`+y_t=1`, `-1.26σ` vs `0.23129`) at QOU's internal $u_{\mathrm{EM}} = 128.505$, closing **both** $\sin^2\theta_W(M_Z)$ and $\alpha_s(M_Z)$ to `< 1σ` at the true $\overline{\mathrm{MS}}$ $u_{\mathrm{EM}}(M_Z) = 127.951$ still requires (1) deriving the missing `-0.554` hadronic VP / threshold piece in QOU's $u_{\mathrm{EM}}(M_Z)$ and (2) an independent derivation selecting $(M_{W_R}, M_U)$ (since $M_{W_R}$ carries `-151σ`/decade sensitivity).
