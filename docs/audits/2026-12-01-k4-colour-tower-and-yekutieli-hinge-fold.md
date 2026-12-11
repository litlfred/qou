# Audit: $K_3 / K_4$ Higher Colour-Tower Slots ($k \ge 2$), Activated Spectral-Current Multipliers $\mathcal{M}_{\mathrm{spec}}(q_0)$ & Non-Abelian Yekutieli Stokes Hinge-Fold (`qou-rmkn`)

- **Date:** 2026-12-01 / 2026-12-02
- **Bean:** `qou-rmkn` (Child Bean G of parent epic `qou-ijm3`, milestone `qou-0uga`, follow-up to `qou-94jv` / `PR #10804`)
- **Pre-registration:** [`computations/probes/k4_colour_tower_slots_k2/PREREGISTRATION.md`](../../computations/probes/k4_colour_tower_slots_k2/PREREGISTRATION.md) (committed prior to numerical evaluation)
- **85-dps Producer & Witness (`0` fitted parameters):**
  - [`computations/probes/k4_colour_tower_slots_k2/k4_colour_tower_slots_k2_probe.py`](../../computations/probes/k4_colour_tower_slots_k2/k4_colour_tower_slots_k2_probe.py) (`scriptCommitSha = 0cba5c416e6fdafb2e4546da46ff54291a7c970f`)
  - [`computations/probes/k4_colour_tower_slots_k2/k4-colour-tower-slots-k2.witness.json`](../../computations/probes/k4_colour_tower_slots_k2/k4-colour-tower-slots-k2.witness.json) (`allPassed: true`, `5/5` assertions passed, `85` working dps + `105`-digit exact fixed-point core)
- **Machine-Checked Lean 4 Formalisations (`0 sorry`, `0` `ℝ`/`ℂ` imports, `0` square roots):**
  - [`folio/quantum-observable-universe/lean/QOU/Nuclear/TetrahedronPlaquetteAndSpectralBindingBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/TetrahedronPlaquetteAndSpectralBindingBridge.lean)
  - [`folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/SpectralLoopCurrentBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/SpectralLoopCurrentBridge.lean)
  - Monograph content blocks: [`thm:tetrahedron-plaquette-hinge-spectral-bridge`](../../folio/quantum-observable-universe/quantum-networks-and-entanglement/tetrahedron-plaquette-hinge-spectral-bridge.md), [`prf:tetrahedron-plaquette-hinge-spectral-bridge`](../../folio/quantum-observable-universe/quantum-networks-and-entanglement/tetrahedron-plaquette-hinge-spectral-bridge-proof.md), [`rem:tetrahedron-loop-routing-numerical-comparison`](../../folio/quantum-observable-universe/quantum-networks-and-entanglement/tetrahedron-loop-routing-numerical-comparison.md)

---

## 1. Executive Summary

Evaluating the parameter-free two-photon Borromean whole-nucleus braid family ($V^3 = (\sigma_0 \sigma_1^{-1})^3$ nucleons joined by strand-transported $V^3$ bonds on $3A$ strands at the proton-determined deformation parameter $q_0 = 1.109978582751380808\dots$, $\hbar_q = 1 - q_0^{-1} = 0.099081716044\dots$) across colour-fidelity tower slots $k \ge 1$, activated spectral-current generating series `S1..S6`, and non-abelian Yekutieli Stokes surface / hinge-fold mechanisms `Y0..Y3e` establishes three exact structural results:

1. **1-Skeleton Higher Colour Slots ($k \ge 2$) Refine $K_3$ to `+0.18%` but Bend 12-Strand $K_4$ Downward (`8.3134x -> 7.6902x`):**
   - On ${}^3\mathrm{H}/{}^3\mathrm{He}$ ($K_3 = \Delta^2$, $\beta_1 = 1$, $9$ strands), adding spin-$1$ colour slot $k = 2$ ($w_2 = [3]_{q_0}/[2]_{q_0}^2 = 0.75270$) shifts the $T_z$-projected ratio from `3.6855` (`+1.22%` vs mirror mean `3.6411`) to `3.8196` (`1.0018x` `AME2020` $B({}^3\mathrm{H})/B({}^2\mathrm{H}) = 3.8128$, **`+0.18%`**).
   - On ${}^4\mathrm{He}$ (12-strand $K_4$, $\beta_1 = 3$), slot $k = 2$ gives `7.6452` (`D+D a over`), lowering the cumulative $K = 2$ ratio from `8.3134` (`0.6536x` `AME2020` `12.7196`, `-34.64%`) to **`7.6902`** (`0.6046x` `AME2020`, **`-39.54%`**; `7.4848` `under`, `7.6079` `3H+p`).
   - At $k = 3$ (spin $3/2$), single-nucleon $\hat R_3(V^3) = 2.1029$ enters the nonlinear saturation regime where $A\,\mathcal{M}_k(V^3) < -f(1) \le \mathcal{M}_k(W_A)$, flipping subtracted whole-nucleus slot energies negative ($B_3({}^2\mathrm{H}) = -0.1073\;\mathrm{MeV}$). Thus **1-skeleton higher colour slots do not supply the missing ${}^4\mathrm{He}$ attraction** (`k2_colour_tower_shape_dichotomy`).

2. **Simplicial Cohomology ($F/\beta_1 = 4/3$) & Non-Abelian Stokes Hinge-Fold ($\Delta^3 \xrightarrow{e_{12}} \Delta^2$) Account for the Geometric Gap:**
   - $K_3 = \Delta^2$ has $F = 1$ facet and $\beta_1 = 1$ cycle ($F/\beta_1 = 1$), whereas $K_4 = \partial\Delta^3 \cong S^2$ has $F = 4$ facets and $\beta_1 = 3$ cycles ($F/\beta_1 = 4/3$, `k3_vs_k4_facet_cycle_dichotomy`).
   - Folding facet $F_1$ onto $F_2$ across hinge $e_{12}$ merges $K_4$ into the `[1, 2, 2]` triangle whose two-terminal wing conductance jumps by **`4/3x`** (`2c -> 8c/3`, `kron_and_hinge_fold_identities`), raising `8.3134` to **`11.0845`** (`0.8715x` `AME2020`, **`-12.86%`**) — matching Kron apex elimination $r(K_4) + \frac{3}{4} r(K_3) = \mathbf{11.0775}$ (`0.8709x`, **`-12.91%`**) to `0.063%`!
   - Under the exact non-abelian Stokes identity $H_1 = K_L^{-1} K_R^{(v_1)} H_2$ (`yekutieli_hinge_stokes_factorization`, verified to `3.90e-85`), adding the loop-holonomy excess of the two collapsed cheek facets closes the ratio to **`12.4555`** (`0.9792x` `AME2020`, **`-2.08%`**, `Y3b`) using $\Delta_{\mathrm{face}}(K_3) = r(K_3) - 3$, or **`12.6268`** (`0.9927x` `AME2020`, **`-0.73%`**, `Y3c`) using $\Delta_{\mathrm{loop}}(K_4) = (r(K_4) - 6)/3$ (`k4_plaquette_and_hinge_enclosures`).

3. **Activated Cubic Spectral Pole $\mathcal{M}_1(x) = (1+x)/(1-x)^3$ Isolates the `~2.15e3` Deuteron Scale Factor:**
   - Summing quadratic current excitations $\sum_{k \ge 1} k^2 q_0^{-(k-1)} = (1 + q_0^{-1})/\hbar_q^3 = \mathbf{1954.2625}$ (`S1`) and forward-weighted $q_0 \sum_{k \ge 1} k^2 q_0^{-(k-1)} = (1 + q_0)/\hbar_q^3 = \mathbf{2169.1895}$ (`S2`) multiplies $b_1({}^2\mathrm{H}) = 0.00103350\;\mathrm{MeV}$ (in unit $Q_\beta(n)$) to **`2.0197 MeV`** (`0.9079x` `AME2020`, **`-9.21%`**) and **`2.2419 MeV`** (`1.0078x` `AME2020`, **`+0.78%`**) while leaving every multi-port graph ratio strictly invariant (`spectral_current_rerouting_binding`, `spectral_deuteron_scale_enclosures`).

---

## 2. Part A — Whole-Nucleus Colour-Fidelity Tower Slots ($k = 1, 2, 3$)

All dimensionless ratios compare $B(A) / B({}^2\mathrm{H})$ in Cell G ($\hat R_k = [k+1]^n J_k(W^\dagger W)/J_k(W)^2$, stretch form $f(x) = -\mathrm{Li}_2^{q_0}(-x)$) against `AME2020` benchmarks (`3H/2H = 3.812787`, `3He/2H = 3.469459`, mirror mean `3.641123`, `4He/2H = 12.719632`).

| Configuration (Graph, $\beta_1$, Route) | State | Slot $k=1$ Ratio | Slot $k=2$ Ratio | Cumul. $K=2$ (`tau_Pk`) | Benchmark (`AME2020`) | Cumul. $K=2$ `Pred / Meas` | Cumul. $K=2$ `%` Error | Verdict Bucket |
|---|---:|---:|---:|---:|---:|---:|---:|---|
| ${}^3\mathrm{H}$ ($P_3$, $\beta_1=0$, chain) | $T_z$ wt | `2.0756` | `1.8832` | `1.8961` | `3.8128` (`3H/2H`) | `0.4973` | `-50.27%` | Tree control (Kirchhoff sub-additive on Markov `1.9909 < 2`) |
| ${}^3\mathrm{He}$ ($P_3$, $\beta_1=0$, chain) | $T_z$ wt | `1.8810` | `1.8698` | `1.8705` | `3.4695` (`3He/2H`) | `0.5391` | `-46.09%` | Tree control (`< 2`) |
| ${}^3\mathrm{H}$ ($K_3 = \Delta^2$, $\beta_1=1$, `over`) | $T_z$ wt | `3.6855` | `3.8292` | **`3.8196`** | `3.8128` (`3H/2H`) | **`1.0018`** | **`+0.18%`** | **Derived 1-facet match** (`+1.22%` vs mirror mean at $k=1$; `+0.18%` vs `3H` at $K=2$) |
| ${}^3\mathrm{H}$ ($K_3 = \Delta^2$, $\beta_1=1$, `under`) | $T_z$ wt | `3.6587` | `3.7989` | **`3.7895`** | `3.8128` (`3H/2H`) | **`0.9939`** | **`-0.61%`** | **Derived 1-facet match** (`+0.48%` vs mirror mean at $k=1$; `-0.61%` vs `3H` at $K=2`) |
| ${}^3\mathrm{He}$ ($K_3 = \Delta^2$, $\beta_1=1$, `over`) | $T_z$ wt | `3.6855` | `3.8292` | `3.8196` | `3.4695` (`3He/2H`) | `1.1009` | `+10.09%` | Isobaric symmetric prior to $pp$ Coulomb subtraction |
| ${}^3\mathrm{H}/{}^3\mathrm{He}$ ($K_3$, $\beta_1=1$, `over`) | Markov | `3.1573` | `3.1449` | `3.1458` | `3.6411` (mean) | `0.8640` | `-13.60%` | Exceeds pairwise `3`, misses $T_z$ weight enhancement |
| ${}^4\mathrm{He}$ ($P_4$, $\beta_1=0$, `pnpn` chain) | $T_z$ wt | `3.0636` | `2.5324` | `2.5681` | `12.7196` (`4He/2H`) | `0.2019` | `-79.81%` | Tree control (`< 3` at $K=2$; Markov `2.9727 < 3` at $k=1$) |
| ${}^4\mathrm{He}$ ($K_4$, $\beta_1=3$, `D+D a over`) | $T_z$ wt | `8.3134` | `7.6452` | **`7.6902`** | `12.7196` (`4He/2H`) | `0.6046` | `-39.54%` | **Refutes 1-skeleton higher-slot closure** (`7.6902 < 8.3134`) |
| ${}^4\mathrm{He}$ ($K_4$, $\beta_1=3$, `D+D a under`) | $T_z$ wt | `8.2136` | `7.4323` | **`7.4848`** | `12.7196` (`4He/2H`) | `0.5884` | `-41.16%` | **Refutes 1-skeleton higher-slot closure** (`7.4848 < 8.2136`) |
| ${}^4\mathrm{He}$ ($K_4$, $\beta_1=3$, `3H+p over`) | $T_z$ wt | `8.3064` | `7.5576` | **`7.6079`** | `12.7196` (`4He/2H`) | `0.5981` | `-40.19%` | Route-insensitive (`1.07%` spread across `D+D` vs `3H+p`) |
| ${}^4\mathrm{He}$ ($K_4$, $\beta_1=3$, `D+D a over`) | Markov | `6.6355` | `5.9621` | `6.0081` | `12.7196` (`4He/2H`) | `0.4723` | `-52.77%` | Exceeds 6-edge pairwise ceiling (`6.64 > 6` at $k=1$), bends down at $K=2$ |

*Slot $k = 3$ diagnostic:* On ${}^2\mathrm{H}$, $\hat R_3(V^3) = 2.10287$ and $\hat R_3(W_{{}^2\mathrm{H}}) = 6.95770$ give subtracted $B_3({}^2\mathrm{H}) = -0.10731\;\mathrm{MeV} < 0$ (unsubtracted split-union difference $+0.08857\;\mathrm{MeV}$), confirming that whole-nucleus vacuum subtraction saturates after $k = 2$ for multi-nucleon words.

---

## 3. Part B — Activated Spectral-Current Multipliers $\mathcal{M}_{\mathrm{spec}}(q_0)$ (`S1..S6`)

Evaluated against empirical scale gap $B_{\mathrm{AME}}({}^2\mathrm{H}) / b_1({}^2\mathrm{H}) = 2.2245662 / 0.0010334984 = \mathbf{2152.4622}$ ($T_z$ weight, unit $Q_\beta(n)$).

| Candidate ID | Closed-Form Generating Expression | $\mathcal{M}_{\mathrm{spec}}(q_0)$ | $\mathcal{M}_{\mathrm{spec}}\,b_1({}^2\mathrm{H})$ (`MeV`) | `Pred / Meas` vs `AME2020` | `%` Error | Verdict Bucket |
|---|---|---:|---:|---:|---:|---|
| `S1_reeb_casimir_back` | $\sum_{k \ge 1} k^2 q_0^{-(k-1)} = (1 + q_0^{-1})/\hbar_q^3$ | **`1954.2625`** | `2.01973` | **`0.9079`** | **`-9.21%`** | **Viable scale bridge** (within `10%`, zero fits; backward Reeb convention) |
| `S2_reeb_casimir_fwd` | $q_0 \sum_{k \ge 1} k^2 q_0^{-(k-1)} = (1 + q_0)/\hbar_q^3$ | **`2169.1895`** | `2.24185` | **`1.0078`** | **`+0.78%`** | **Closest scale bridge** (`+0.78%`, zero fits; selection vs `S1` open) |
| `S3_twostrand_casimir` | $\sum_{k \ge 1} k^2 q_0^{-2(k-1)} = (1 + q_0^{-2})/(1 - q_0^{-2})^3$ | `271.1467` | `0.28023` (`2.37851` on $K=2$ avg) | `0.1260` (`1.0692` on $K=2$ avg) | `-87.40%` (`+6.92%` on $K=2$ avg) | Fails on $b_1({}^2\mathrm{H})$ alone; `+6.92%` if paired with $K=2$ tower average |
| `S4_qint_casimir_q3` | $\sum_{k \ge 1} [k]_{q_0}^2 q_0^{-3(k-1)}$ | `159.9322` | `0.16529` | `0.0743` | `-92.57%` | **Refuted** (insufficient pole order at $q_0^{-3}$ damping) |
| `S5_su2_casimir_reeb` | $\sum_{k \ge 1} \frac{k(k+2)}{3} q_0^{-(k-1)} = \frac{3 - q_0^{-1}}{3\hbar_q^3}$ | `719.3289` | `0.74343` | `0.3342` | `-66.58%` | **Refuted** on $b_1({}^2\mathrm{H})$ (`1/3` factor undershoots by `3x`) |
| `S6_hecke_jm_content` | $H_{3A}(q_0)$ two-row Jucys–Murphy $\mathcal{C}_2(\text{whole}) / \mathcal{C}_2(\text{free})$ | `3.2544` ($2\mathrm{H}$), `7.6150` ($3\mathrm{H}$), `13.6887` ($4\mathrm{He}$) | — | — | — | Structural multi-nucleon Casimir growth (`13.69 / 3.25 = 4.21x`), not `2152x` scale |

---

## 4. Part C — Non-Abelian Yekutieli Stokes Tetrahedron-to-Facet & Hinge-Fold Candidates (`Y0..Y3e`)

Evaluated against `AME2020` $B({}^4\mathrm{He}) / B({}^2\mathrm{H}) = \mathbf{12.719632}$ (`0` fitted parameters).

| Candidate ID | Geometric / Algebraic Formula | Predicted $B({}^4\mathrm{He})/B({}^2\mathrm{H})$ | `Pred / Meas` (`AME2020`) | `%` Error | Verdict Bucket |
|---|---|---:|---:|---:|---|
| `Y0_baseline_1skeleton_K4` | $r(K_4) = B_1(K_4)/B_1(K_2)$ (1-skeleton, $\beta_1 = 3$) | `8.3134` | `0.6536` | `-34.64%` | **1-skeleton baseline** (beats pairwise `6` by `+38.6%`, misses 4th facet) |
| `Y1a_facet_over_cycle_4_3` | $\frac{F(\Delta^3)}{\beta_1(K_4)}\,r(K_4) = \frac{G_{[1,2,2]}}{G_{K_4}}\,r(K_4) = \frac{4}{3}\,r(K_4)$ | **`11.0845`** | **`0.8715`** | **`-12.86%`** | **Proved 2-complex / `[1,2,2]` wing stiffening** (closes `63%` of gap; misses collapsed cheeks) |
| `Y2a_kron_apex_folded_facet_3_4` | $r(K_4) + \left(\sum_{e \in \partial\Delta^2} \kappa_{K_4}\right) r(K_3) = r(K_4) + \frac{3}{4}\,r(K_3)$ | **`11.0775`** | **`0.8709`** | **`-12.91%`** | **Proved Kron apex-elimination dual** (agrees with `Y1a` to `0.063%`!) |
| `Y1b_fourth_facet_holonomy_add` | $r(K_4) + \frac{1}{3}(r(K_4) - 6)$ (`6` edges + `4` facet excesses) | `9.0845` | `0.7142` | `-28.58%` | Partial closure (credits only pure excess of 4th facet, not `[1,2,2]` wing jump) |
| `Y3a_hinge_4_3_plus_1x_cheek_excess` | $\frac{4}{3}\,r(K_4) + (\frac{1}{2} + \frac{1}{2})\,\Delta_{\mathrm{face}}(K_3)$ | `11.7700` | `0.9253` | `-7.47%` | Half-weighted cheek excess (`-7.5%`) |
| `Y3b_hinge_4_3_plus_2x_cheek_excess_K3` | $\frac{4}{3}\,r(K_4) + 2\bigl(r(K_3) - 3\bigr)$ (`4/3` wing jump + `2` $K_3$ cheeks) | **`12.4555`** | **`0.9792`** | **`-2.08%`** | **2-complex hinge-fold + $K_3$ cheek holonomy** (within `-2.1%`, zero fits) |
| `Y3c_hinge_4_3_plus_2x_cheek_excess_K4` | $\frac{4}{3}\,r(K_4) + \frac{2}{3}\bigl(r(K_4) - 6\bigr)$ (`4/3` wing jump + `2` $K_4$ cheeks) | **`12.6268`** | **`0.9927`** | **`-0.73%`** | **2-complex hinge-fold + $K_4$ cheek holonomy** (within `-0.73%`, zero fits) |
| `Y3d_hinge_12strand_122_word` | Direct concatenated 12-strand `[1,2,2]` braid word (`5` $V^3$ insertions) | `27.5879` | `2.1689` | `+116.89%` | **Refuted series ansatz** (concatenation adds resistances in series instead of parallel conductance) |
| `Y1c_12strand_4kite_surface_word` | Direct concatenated 12-strand $\partial\Delta^3$ 4-plaquette word (`12` $V^3$ insertions) | `39.3747` | `3.0956` | `+209.56%` | **Refuted series ansatz** (double-traverses edges in series) |
| `Y2b_kron_apex_hoefsmit_v21_add` | $r(K_4) + \Delta B_{\mathrm{Kron}}(V_{(2,1)})/b_1({}^2\mathrm{H})$ (un-screened bare $g_i$) | `254.7427` | `20.0275` | `+1902.75%` | **Scale mismatch control** ($O(1)$ bare crossing vs $O(h^4)$-screened $V^3$ bond) |
| `Y3e_hinge_4_3_plus_hoefsmit_v21` | $\frac{4}{3}\,r(K_4) + \Delta B_{\mathrm{hinge}}(V_{(2,1)})/b_1({}^2\mathrm{H})$ (un-screened bare $g_i$) | `269.5473` | `21.1914` | `+2019.14%` | **Scale mismatch control** (same $O(1)$ vs $O(h^4)$ screening mismatch) |

---

## 5. Open Boundary & Next Derivational Step

1. **Operator-level derivation of the 2-complex surface functional on $\partial\Delta^3$:** Both `Y3b` (`12.4555`, `-2.08%`) and `Y3c` (`12.6268`, `-0.73%`) combine two exact proved algebraic ingredients — the $\frac{4}{3}$ `[1, 2, 2]` wing conductance stiffening (`kron_and_hinge_fold_identities`) and the two collapsed cheek holonomies of the non-abelian Stokes factorization $H_1 = K_L^{-1} K_R^{(v_1)} H_2$ (`yekutieli_hinge_stokes_factorization`). Deriving the exact linear combination directly from a single 2-categorical surface partition function on $\partial\Delta^3$ (without choosing between `Y1a`, `Y3b`, and `Y3c` as separate phenomenological readouts) is the clean remaining $A = 4$ step.
2. **Backward (`S1`, `1954.26`) vs forward (`S2`, `2169.19`) Reeb spectral weight:** Deriving whether the internal loop-current operator carries $q_0^{-(k-1)}$ (`-9.21%`) or $q_0 \cdot q_0^{-(k-1)}$ (`+0.78%`) from the modular automorphism of the categorical trace closes the absolute MeV scale on ${}^2\mathrm{H}, {}^3\mathrm{H}, {}^3\mathrm{He}, {}^4\mathrm{He}$ simultaneously.
