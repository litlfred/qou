# Wave-3 Narrowing of Open Free Factors `F6` (Custodial Two-Stage LR Threshold Running) & `F7` (Form C Bloch `B_3` Defect) (2026-12-24)

**Status:** Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` Lean theorem module (`QOU/StandardModel/ElectroweakF6F7RunningBridge.lean`, imported in `QOU.lean`) + 85-dps certified `python-flint` (`arb`) & SymPy witness. **Zero fitted parameters** (`fitted_parameters = 0`, `selected = "none"`). Continues PR `#18917` (merged on `main`) and PR `#18929`.

---

## 1. `F6` — Custodial Minimal Higgs (`N_H = 1, N_Φ = 1`) Two-Stage Left-Right Running

### 1.1 Algebraic Narrowing (`f6_custodial_nh1_decouples_tIR`, `f6_two_stage_cleared_scale_solve`, `f6_physical_hierarchy_window_iff`, `f6_sin2_cleared_exact_formula`)
Under Left-Right $\mathrm{SU}(2)_L \times \mathrm{SU}(2)_R \times \mathrm{U}(1)_{B-L}$ hypercharge embedding (Pati–Salam 1974; Mohapatra–Senjanović 1975/1980; Machacek–Vaughn 1983; Chang–Mohapatra–Parida 1984; Amaldi–de Boer–Fürstenau 1991), the 4D custodial Higgs bidoublet $\Phi = V_L \otimes V_R$ (Furey–Hughes 2022, arXiv:2210.10126 §3; PRs `#18917`, `#18929`) fixes the minimal scalar counts to **$N_H = 1$ below $M_R$** and **$N_\Phi = 1$ above $M_R$**. Over any `[CommRing R]`:
1. **Exact `t_IR` decoupling:** In the minimal-SM coupling triangle $\mathcal{T}_{\mathrm{SM1}} = 115 u_1 - 333 u_2 + 218 u_3 = -(13860 + 2640 N_\Phi + 630 N_\chi + 1140 N_\Delta) t_{\mathrm{UV}} - 1320 (N_H - 1) t_{\mathrm{IR}}$, setting $N_H = 1, N_\Phi = 1$ annihilates the $t_{\mathrm{IR}}$ term identically, fixing $(16500 + 630 N_\chi + 1140 N_\Delta) t_{\mathrm{UV}} = -\mathcal{T}_{\mathrm{SM1}}$ independently of $u_U$ and $t_{\mathrm{IR}}$.
2. **Zero free log-lengths `(L_UV, L_IR)`:** All four minimal custodial cells have strictly positive determinant gap $\Delta_{\mathrm{det}} = C_{\mathrm{IR}} - C_{\mathrm{UV}} = 30(22 + N_H - 2 N_\Phi - 2 N_\chi - 10 N_\Delta) \in \{630, 570, 330, 360\}$, uniquely determining $(t_{\mathrm{UV}}, t_{\mathrm{IR}})$ and eliminating both log-lengths from $\sin^2\theta_W(M_Z)$ (`f6_sin2_cleared_exact_formula`).
3. **Exact physical hierarchy window (`M_Z < M_R < M_U`):** For $\Delta_{\mathrm{det}} > 0$, $t_{\mathrm{UV}} > 0 \wedge t_{\mathrm{IR}} > 0$ holds iff
   $$630 A_{\mathrm{em}} + C_{\mathrm{IR}} u_3 < (1680 + C_{\mathrm{IR}}) u_U \quad\wedge\quad (1680 + C_{\mathrm{UV}}) u_U < 630 A_{\mathrm{em}} + C_{\mathrm{UV}} u_3.$$
   At custodial $N_H = 1$ ($C_{\mathrm{IR}} = 330$): $2010\,u_U > 630 A_{\mathrm{em}} + 330 u_3 \iff u_U > \mathbf{41.4954}$.

### 1.2 Exact 85-dps `flint.arb` Comparison Across Custodial Cells (`N_g = 3`, PDG 2024 Benchmarks)

| Scalar Cell `(N_H, N_Φ, N_χ, N_Δ)` | `Δ_det` | Exact Unif. $\alpha_U^{-1}$ | $\log_{10}(M_R/\mathrm{GeV})$ | $\log_{10}(M_U/\mathrm{GeV})$ | $\sin^2\theta_W$ at Kashaev `42.276` |
|---|---:|---:|---:|---:|---:|
| Custodial bidoublet only `(1,1,0,0)` | `630` | `46.350` | `10.687` | `16.725` | `0.21136` |
| **Custodial + doublet `(1,1,1,0)`** | **`570`** | **`45.726`** | **`10.666`** | **`16.482`** (proton-decay safe!) | `0.21192` |
| **Custodial + triplet `(1,1,0,1)`** | **`330`** | **`43.874`** | **`10.112`** | **`15.759`** (Type-II seesaw) | `0.21532` |
| Type-B 2H + triplet `(2,1,0,1)` | `360` | `43.277` | `10.519` | `15.527` | `0.22253` |

- **Obstruction proved:** Single-stage custodial strong running $u_U = \alpha_s^{-1} + 7 t_F = 36.781 < 41.4954$ lies strictly outside the physical hierarchy window ($t_{\mathrm{UV}} < 0$), confirming Amaldi–de Boer–Fürstenau (1991). Kashaev `42.276` and `T_ew = 41.765` pass the threshold (`> 41.4954`), but exact 1-loop unification at `sin²θ_W = 0.23122` requires $\alpha_U^{-1} \in [43.87, 45.73]$ for minimal custodial `N_H = N_Φ = 1`, cleanly isolating the remaining gap in `F6` to the value of $\alpha_U^{-1}$ (or two-loop/threshold shifts) rather than free log-lengths.

---

## 2. `F7` — Two-Loop Form C Bloch `B_3` Defect (`Δ = ζ(3) - Li_3(q⁻²)`)

Complementing `QOU.Core.FormCModeCountAndBringRatio` (`b = 1`, `g = 4`, `r = 1/4`) and `QOU.Core.FormCQDilogBridge` (Faddeev–Kashaev 1994; audit `docs/audits/2026-12-23-two-loop-alpha-independence.md`), we discharge four algebraic theorems over `[CommRing R]` / `[IsStrictOrderedRing R]`:

1. **Pure Integer Bose–Fermi Mode Uniqueness (`f7_termwise_doubling_window`, `f7_fermi_slot_half_to_three_quarters`, `f7_bose_fermi_integer_uniqueness`):**
   For every $0 < \lambda < 1$ and $n \ge 1$, $1 - \lambda^n < 1 - \lambda^{2n} < 2(1 - \lambda^n)$, placing $\Delta(q^2) \in (\Delta(q), 2\Delta(q))$ (at $q_0$: $\Delta(q_0^2)/\Delta(q_0) = 1.718425$) and the Fermi slot $\Delta_F = \Delta(q) - \tfrac{1}{4}\Delta(q^2)$ strictly in $(\tfrac{1}{2}\Delta, \tfrac{3}{4}\Delta)$ (`0.570394 Δ`). Consequently, for ALL $b, f \in \mathbb{N}$,
   $$4 b \Delta_1 + f (4 \Delta_1 - \Delta_2) = 4 \Delta_1 \;\Longleftrightarrow\; b = 1 \wedge f = 0.$$
2. **100% Bar-Odd Positivity (`f7_nth_mode_bar_splitting`, `f7_bar_even_negative_and_bar_odd_pos`):**
   Every mode decomposes identically as $2(1 - q^{-2n}) = -(q^n - q^{-n})^2 + (q^{2n} - q^{-2n})$ (at $n = 1$: $2(1 - q^{-2}) = -h^2 + [2]_q h$, linking directly to `F1`'s bar-odd chiral shift $[2]_q h/4$ and Form B's $-h^2$!). For all $q > 1, n \ge 1$, the bar-even part is strictly negative, proving that $\Delta_{B_3}(q) > 0$ is 100% bar-odd.
3. **Effective-Action Sextic Sign Criterion (`f7_effective_action_sextic_identity`, `f7_effective_action_sextic_sign`):**
   In the zero-mode effective action $S(A) = \tfrac{1}{2}T|A|^2 + \tfrac{1}{4}u|A|^4 + \tfrac{1}{6}v|A|^6$ (`2026-12-23-two-loop-alpha-independence.md`), $8\pi(N+2)(N+4) v = H(\Delta - 8\pi h^2)$, proving $v < 0 \iff \Delta < 8\pi h^2$. At $q_0$, $\Delta_{B_3}(q_0) / (8\pi h_0^2) = 0.251022 < 1$, proving algebraically why the $|A|^6$-truncated action is unbounded below and why Form C's cubic requires the window $T\alpha \le 1$.
4. **Exact 85-dps Form B → Form C Accuracy Collapse (`f7_formC_vs_formB_shift_cleared`):**
   Certified with rigorous `flint.arb` geometric tail bounds on $\mathrm{Li}_3(q_0^{-2})$ (`N = 1300`) and $\mathrm{Li}_3(q_0^{-4})$ (`N = 750`):
   - **Form B (`c_2 = 0`):** $\alpha_{\mathrm{EM}}^{-1} = 137.0359991269509\ldots$ → `-0.3652 ppb` (`-2.383 σ` vs CODATA 2022 `137.035999177(21)`).
   - **Form C (`c_2 = H Δ_{B_3}/(8π) = 8.77819 × 10^{-4}`):** $\alpha_{\mathrm{EM}}^{-1} = 137.0359991736958\ldots$ → **`-0.02411 ppb` (`-0.157 σ`)**, a **`15.15×` error collapse**!

---

## 3. Verification & Reproducibility

- **Lean compile + `#print axioms`:** `ElectroweakF6F7RunningBridge.lean` (`LEAN_NUM_THREADS=1`, 0 errors, 0 warnings, 0 `sorryAx`, standard axioms only).
- **85-dps certified witness:** `python3 -u computations/standard_model/electroweak_f6_f7_running_bridge_probe.py` → `computations/standard_model/electroweak-f6-f7-running-bridge.witness.json` (20/20 assertions `allPassed: true`, `python-flint` `arb` 100-dps compute / 85-dps output + SymPy exact 0 defects).
