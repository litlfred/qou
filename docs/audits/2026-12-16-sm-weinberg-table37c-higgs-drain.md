# Standard Model & Electroweak Wave-2 Derivation-Gap Drain: Table 3.7c Projective GQW `3/8` Weld, `3 + 1` Goldstone–Photon Orbit Split, and `85-dps` `(3,2,1)` Weinberg Replacement Audit

- **Date:** `2026-12-16`
- **Epics:** `qou-20sx` (*Weak-isospin grading*), `qou-8lxd` (*Eightfold Way / SM derived from QOU*)
- **Beans addressed:**
  - `qou-d69e` (*`ACCURACY.md` Table 3.7c $\sin^2\theta_W$: weld $\sin^2\theta_W(0) = 3/8$ UV anchor to projective Georgi–Quinn–Weinberg RG running at $M_Z$*)
  - `qou-ukqh` (*Categorical Higgs mechanism: Goldstone-eating rank-3 broken orbit vs unbroken photon kernel*)
  - `qou-ghwy` (*`85-dps` exact replacement audit for float64 `close_321_weinberg_gap.py`*)
- **Tracking issue:** `#15172`
- **Deliverables:**
  - `folio/quantum-observable-universe/lean/QOU/StandardModel/WeinbergTable37cRgAndGoldstoneOrbit.lean` (Stage `T2`, `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0 Matrix`, `0 Classical`, `0 [Field]`, `0 ℝ/ℂ`, `0` measured literals, `lean-best-practices-lint` `critical=0, major=0, minor=0`)
  - `computations/standard_model/weinberg_table37c_rg_and_321_audit_probe.py` (`95`-dps working / `85`-dps serialized `mpmath` with `140`-dps Sturm guard on `(3,2,1)`, proton-pinned $q_0 = \text{q\_at}(95)$, `0` float64, `0` non-exact compute hits, `selected = "none"`, `11/11` assertions in `439 ms`)
  - `computations/standard_model/weinberg_table37c_rg_and_321_audit_probe.witness.json`

---

## 1. Stage-`T2` Lean 4 Theorem Map (`WeinbergTable37cRgAndGoldstoneOrbit.lean`)

| Bean | Declaration | Statement proved over `[CommRing R]` / `[IsStrictOrderedRing R]` |
|---|---|---|
| `qou-d69e` | `lambdaEven5_uv_cartan_and_five_thirds_weld` | Across the 16 states of $\Lambda^{\mathrm{even}}\mathbf{5} = \mathbf{1} \oplus \Lambda^2\mathbf{5} \oplus \bar{\mathbf{5}}$, proves Cartan trace orthogonality $\sum (6 T_3)(6 Y) = 0$, $\sum (6 T_3)^2 = 72$, $\sum (6 Y)^2 = 120$, $\sum (6 Q)^2 = 192$, the GUT hypercharge normalization $3 \sum (6 Y)^2 = 5 \sum (6 T_3)^2$ (`360 = 360`, $g_1^2 = \frac{5}{3} g'^2$), and $8 \sum (6 T_3)^2 = 3 \sum (6 Q)^2$ (`576 = 576`, $\sin^2\theta_W(0) = 3/8$). |
| `qou-d69e` | `projective_gqw_uv_weld_and_drift_law` | Welds `projectiveSin2Num30` ($90 \alpha_2^{-1}$) and `projectiveSin2Den30` ($90 \alpha_{\mathrm{EM}}^{-1} = 5(30 \alpha_1^{-1}) + 3(30 \alpha_2^{-1})$) at $D_1 = D_2 = 0$ directly to $8\,\mathrm{num} = 3\,\mathrm{den}$ and proves exact $\alpha_U^{-1}$ cancellation $8\,\mathrm{num} - 3\,\mathrm{den} = -15 (D_1 - D_2)$ for arbitrary single- or multi-stage RG drifts. |
| `qou-d69e` | `armA_1hdm_slopes_and_gqw_triangle_elimination` | **Arm A (`1HDM` SM, $N_g = 3, N_H = 1$):** `(B_1, B_2, B_3) = (123, -95, -210)`, differences `(218, 115, 333)`, EM–strong eliminator $5 B_1 + 3 B_2 - 8 B_3 = 2010 = 30 \times 67$, and exact $L_{\mathrm{GUT}}$-free coupling triangle $402 \alpha_2^{-1} = 69 \alpha_{\mathrm{EM}}^{-1} + 218 \alpha_3^{-1}$ ($\sin^2\theta_W = \frac{23}{134} + \frac{109}{201}\frac{\alpha_{\mathrm{EM}}}{\alpha_s}$). |
| `qou-d69e` | `armB_2hdm_slopes_and_gqw_triangle_elimination` | **Arm B (`2HDM` Type-B, $N_g = 3, N_H = 2$):** `(B_1, B_2, B_3) = (126, -90, -210)`, differences `(216, 120, 336)`, eliminator $5 B_1 + 3 B_2 - 8 B_3 = 2040 = 30 \times 68$, and exact $L_{\mathrm{GUT}}$-free triangle $17 \alpha_2^{-1} = 3 \alpha_{\mathrm{EM}}^{-1} + 9 \alpha_3^{-1}$ ($\sin^2\theta_W = \frac{3}{17} + \frac{9}{17}\frac{\alpha_{\mathrm{EM}}}{\alpha_s}$). |
| `qou-d69e` | `armC_three_stage_threshold_telescoping_and_lift` | **Arm C (3-stage $M_{H_2} + M_R$ chiral threshold cascade):** proves $8\,\mathrm{num} - 3\,\mathrm{den} = -15(218 L_1 + 216 L_2 + (B_{1,\mathrm{UV}} - B_{2,\mathrm{UV}}) L_3)$ and exact upward shift $+30 L_2 + 15(218 - (B_{1,\mathrm{UV}} - B_{2,\mathrm{UV}})) L_3$ relative to the pure 1HDM desert over $L_{\mathrm{tot}} = L_1 + L_2 + L_3$. |
| `qou-d69e` | `sin2_running_lt_three_eighths` | Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, proves strict downward IR running $8\,\mathrm{num} < 3\,\mathrm{den}$ ($\sin^2\theta_W(\mu) < 3/8$) for every $L > 0$ whenever $B_2 < B_1$ (specifically in 1HDM $218 > 0$ and 2HDM $216 > 0$) and strict monotonicity in $L$. |
| `qou-ukqh` | `cleared2GaugeAction_orthogonal_to_state`, `orbit_ker_eq_photon_line` | On `EWGauge4 R` acting on complexified `Doublet4 R`, proves $\langle \Phi, 2\,\delta_\xi \Phi\rangle = 0$ identically, and at neutral VEV $(0, 0, v_0, 0)$ proves $\mathrm{orbit}_{v_0}(w_1, w_2, w_3, b) = 0 \leftrightarrow w_1 = 0 \land w_2 = 0 \land w_3 = b$ (exact 1D photon kernel $W^3 = B \leftrightarrow Q = T_3 + Y_W / 2$). |
| `qou-ukqh` | `ewGauge4_three_broken_plus_one_photon_split`, `orbit_goldstone_three_independent`, `orbit_radial_higgs_transverse`, `quadraticGaugeMassForm_diagonal_split`, `goldstone_linking_count_three_and_photon_zero` | Proves canonical `3 + 1` gauge decomposition, 3D linear independence of eaten Goldstone modes $(W^1, W^2, Z_{\mathrm{raw}})$, exact radial Higgs transversality `.reZero = 0`, quadratic mass diagonalization $g^2(w_1^2 + w_2^2)v_0^2 + (g w_3 - g' b)^2 v_0^2$, and ring-first discharge of `MassEigenstateCountThree` (`3` broken modes with `lk = 1`, `1` photon kernel mode with `lk = 0`). |

---

## 2. Measured `85-dps` Table 3.7c Projective GQW Arms (`qou-d69e`, `selected = "none"`)

In `computations/obs/collision_and_network_predictions_scorecard.py` (lines 561–567), Table 3.7c previously evaluated only the static UV boundary $\sin^2\theta_W(0) = 3/8 = 0.375$ and subtracted PDG `0.23122` directly. Evaluated at proton-pinned $q_0 = \text{q\_at}(95)$ against PDG 2024 $\sin^2\theta_W(M_Z)_{\overline{\mathrm{MS}}} = 0.23122 \pm 0.00004$:

| Arm / Trajectory | Formula / Thresholds | $\sin^2\theta_W(M_Z)$ (`85-dps` head) | Relative Error vs PDG 2024 | Pull | Epistemic Status |
|---|---|---:|---:|---:|---|
| **Arm A (`1HDM` single desert)** | $402 \alpha_2^{-1} = 69 \alpha_{\mathrm{EM}}^{-1} + 218 \alpha_3^{-1}$ ($L_{\mathrm{GUT}}$ eliminated) | `0.207582118920805894` | `-10.223 %` | `-590.9σ` | **Scope-(a) exclusion** of an unthresholded 1-step 1HDM desert at matched $(\alpha_{\mathrm{EM}}, \alpha_s)$ |
| **Arm B (`2HDM` single desert)** | $17 \alpha_2^{-1} = 3 \alpha_{\mathrm{EM}}^{-1} + 9 \alpha_3^{-1}$ ($L_{\mathrm{GUT}}$ eliminated) | `0.211557503037095446` | `-8.504 %` | `-491.6σ` | **Scope-(a) diagnostic**: 2nd Higgs doublet lifts $\sin^2\theta_W$ by `+0.003975`, insufficient without intermediate chiral threshold |
| **Arm C (3-stage `1HDM -> 2HDM -> LR`)** | Sweedler $k_H = 2$, $k_R = 14$, LR $(N_\Phi=1, N_\Delta=1)$ $(B_1, B_2) = (42, -70)$ | `0.229364020519660205` | `-0.803 %` | `-46.4σ` (1-loop unthresholded top/2-loop; cf. `0.230992` / `0.231142` with 2-loop + Yukawa in `CoupledBeyondSmPredictiveSystem`) | **Conditional** on $(k_H, k_R)$ Sweedler rungs & LR scalar content (`selected = "none"`) |
| **Period: Sweedler 4-hop $(q_0^2-1)^{-4}$** | $L = -\frac{4}{2\pi}\ln(q_0^2 - 1)$ (`1HDM` / `2HDM`) | `0.343392` / `0.343682` | `+48.51 %` | `+2804σ` | **Potential Prediction** (low EW/UV bridge scale, not GUT scale) |
| **Period: Bring genus $g = 4$** | $L = 4$ (`1HDM` / `2HDM`) | `0.226542` / `0.227904` | `-2.023 %` | `-117.0σ` | **Potential Prediction** (open $M_U$ threshold, `selected = "none"`) |
| **Period: Fibre-dressed $[2]_{q_0}^2$** | $L = (q_0 + q_0^{-1})^2$ (`1HDM` / `2HDM`) | `0.224723` / `0.226102` | `-2.810 %` | `-162.4σ` | **Potential Prediction** (open $M_U$ threshold, `selected = "none"`) |
| **Period: Quantum genus $[4]_{q_0}$** | $L = [4]_{q_0}$ (`1HDM` / `2HDM`) | `0.221969` / `0.223373` | `-4.001 %` | `-231.3σ` | **Potential Prediction** (open $M_U$ threshold, `selected = "none"`) |
| **Period: Sweedler $k = 17$** | $L = -\frac{17}{2\pi}\ln(q_0^2 - 1)$ (`1HDM` / `2HDM`) | `0.228519` / `0.229863` | `-1.168 %` | `-67.5σ` | **Potential Prediction** (open $M_U$ threshold, `selected = "none"`) |

---

## 3. `85-dps` Exact Replacement Audit for Float64 `close_321_weinberg_gap.py` (`qou-ghwy`)

`computations/close_321_weinberg_gap.py` evaluated Path A (`11` partitions of $n = 6$ in `6` conjugate-pair groups) and Path B/C (`16` eigenvalues of $\rho_{(3,2,1)}(\beta_{\mathrm{EW}}\Delta_I)$) using `Q_50_DIGIT_STR` cast to IEEE-754 `float64` (`float(M_lam.trace())`, `[float(e) for e in eigs_321_exact]`):

1. **Exact `140`-dps Guard / `85`-dps Output Re-evaluation:**
   - Using rational Young seminormal matrices in pure `mpmath` (`0` square roots in generator entries, `0` `float64`, `0` `np.complex128`) and reducing the verified anti-reciprocal degree-16 characteristic polynomial $\chi_{16}(x)$ ($|c_{16-k} - (-1)^k c_k| \le 10^{-105}$) via $y = x - x^{-1}$ to degree-8 $P_8(y)$ isolated by Sturm's theorem + 480 midpoint halvings:
     - $\max_{1 \le i \le 16} |\chi_{16}(\lambda_i)| = 1.407 \times 10^{-113} \le 10^{-80}$,
     - $|\sum_{i=1}^{16} \lambda_i - \mathrm{tr}\,M_{(3,2,1)}| = 1.498 \times 10^{-125} \le 10^{-80}$.
2. **Quantified IEEE-754 `float64` Cast Drift vs `close-321-weinberg-gap.witness.json`:**
   - Path A `|pos_sum / sc_sum|`: `1.85781209468880988628447618...` (`85-dps`) vs `1.8578120946888097` (`float64`), absolute `float64` drift **`1.8628 × 10⁻¹⁶`** (max per-group `pair_sum` `float64` drift **`2.3343 × 10⁻¹⁶`**).
   - `(3,2,1)` $\lambda_1^+ / \lambda_2^+$ ratio: `1.78315071482378526396754038...` (`85-dps` at proton pin) vs `1.783150714823785` (`float64` witness), absolute `float64` cast drift **`2.6397 × 10⁻¹⁶`**, max single-eigenvalue `float64` cast drift **`3.3605 × 10⁻¹⁶`** (while the `1.7831508101184947` figure quoted in `close_321_weinberg_gap.py`'s docstring header reflects a **`9.5295 × 10⁻⁸` (`53.4 ppb`)** shift from the retired muon pin + predecessor `np.complex128` eigensolver).
   - Corner-hook product $(\lambda_1^+ / \lambda_2^+)\,q_0^{1/5} = 1.82075273848605094162...$ (`-0.1467 %` vs PDG 2024 $\cot\theta_W = 1.82342636...$).
3. **Preserved Carrier Scope Ruling (`qou-wapd`):** Because $l((3,2,1)) = 3 > 2$, its $\mathrm{SU}_q(2)$ fundamental Ocneanu weight vanishes ($y_{(3,2,1)} = 0$); per `sm-params-gauge-couplings.md`, these `(3,2,1)` ratios sit outside the $N = 2$ carrier and are audited strictly for numerical provenance rather than scored in `ACCURACY.md`.

---

## 4. Remaining Open Premises (`qou-ukqh`, `qou-d69e`)

- **`qou-ukqh`:** The algebraic `3 + 1` Goldstone-eating gauge orbit split (`3` linearly independent broken Goldstones + `1` unbroken photon kernel line + `1` transverse radial Higgs mode, discharging the `3` linked + `1` unlinked count of `MassEigenstateCountThree`) is now machine-checked over generic `[CommRing R]`. Only the dynamical crossing-energy conversion factor $E_\times \cdot \mu_0$ in `CategoricalMassFormula` and the 6-strand Hoefsmit projector trace identification in `WeinbergAngleCategorical` remain open.
- **`qou-d69e`:** The algebraic weld from the 16-state $\Lambda^{\mathrm{even}}\mathbf{5}$ UV boundary $\sin^2\theta_W(0) = 3/8$ (`576 = 576`, $3 Y_{\mathrm{UV}} = 5 T_{\mathrm{UV}}$) to projective 1-loop Georgi–Quinn–Weinberg running at $M_Z$ is machine-checked across 1HDM, 2HDM, and multi-stage thresholds; first-principles derivation of the UV unification threshold $M_U / M_Z$ without conditional Sweedler rung assignments remains open (`selected = "none"`).
