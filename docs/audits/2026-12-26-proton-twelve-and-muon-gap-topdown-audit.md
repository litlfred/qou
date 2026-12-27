# Top-Down Symbolic Audit of the Proton Functional Equation Offset `12` & the `211 ppb` Muon–Proton Gap (2026-12-26)

- **Lean 4 Module:** [`QOU.MassTheory.ProtonTwelveAndMuonGapTopDownBridge`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/ProtonTwelveAndMuonGapTopDownBridge.lean) (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Certified Probe:** [`computations/standard_model/proton_twelve_and_muon_gap_topdown_probe.py`](../../computations/standard_model/proton_twelve_and_muon_gap_topdown_probe.py)
- **Witness Artifact:** [`computations/standard_model/proton-twelve-and-muon-gap-topdown.witness.json`](../../computations/standard_model/proton-twelve-and-muon-gap-topdown.witness.json)
- **Untouched Protected Files:** `scripts/named-choices-baseline.json`, `intro-named-choices.md`, and `tools/qou-substrate/python/qou_substrate/constants.py` (`fake_retirements = 0`, `fitted_parameters = 0`, `selected = "none"`).

## 1. Key Findings (Owner Directives `#36`–`#44`)

1. **Exact `F5` Probability-Weight Factorization & Palindromic Form of `F_Bor(q)`:**
   - Over every `[CommRing R]` (`q · qi = 1`), `4 + h² - 3 h⁴ - h⁶ = [2]_q² - h⁴ [3]_q`, so the Borromean Markov trace equals `|tr_M(β_Bor, q)| = 1 - h⁴ w_1` (`w_1 = [3]_q / [2]_q²`, the exact `F5` Goldstone-triplet probability weight!).
   - Clearing denominators yields the exact **6-term palindromic polynomial**:
     `F_Bor(q) = (-q^{16} + 2 q^{14} + 5 q^{10} + 5 q^6 + 2 q^2 - 1) / (q^{10} (q^2 + 1))`,
     with `N(1) = 12`, `D(1) = 2`, hence `F_Bor(1) = 6` and `2 · F_Bor(1) = 12`.
   - Unifies five structural readings of `12` (`2 F_Bor(1)`, `2 |S_3| = 2 (-θ_{A_2}(1)) = 2 s_{(1³)}(1) = 2 ⟨C_Frob, V³⟩_F|_{h=0}` with exact pure-braid selection `(12, 0, 0)` on `(V³, V², Δ_3)`, SM gauge dimension `8 + 3 + 1 = 12`, `N47` FCC coordination `12`, and `4 F_e(1) = 12`), while honestly preserving `ProtonConstantNoGo` (`R_p(0; c) = -c` proves no homogeneous function of `Vol(4_1)` alone produces `12`, isolating the additive zero-volume counterterm premise in zero-instance `ProtonTwelveZeroVolumeAndMuonGapPremise`).

2. **Global Strict Monotonicity of `F_Bor(q)` for ALL `q > 1` & Universal Elasticity Amplification (`E_p < E_μ < 0`):**
   - Exact algebraic quotient-rule identity:
     `q (N'(q) D(q) - N(q) D'(q)) = -q^{10} · fBorDerivNegNum(q)`,
     where `fBorDerivNegNum(1) = 72` (exact classical elasticity `E_F(1) = -18 / 6 = -3`, 100% from the `q^{-3}` Schur normalizer!).
   - Under `q = 1 + t`, `fBorDerivNegNum(1 + t)` expands to an exact **19-term all-positive integer polynomial** (`4 t^{18} + 72 t^{17} + ... + 560 t + 72`), certifying `E_F(q) < 0` globally for ALL `q > 1` with `h² ≤ 1` (`1 < q ≤ 3/2`) and forcing **`E_p < E_μ < 0` strictly** (`E_p / E_μ ≈ 1.1545` at `q_0`).

3. **Exact Origin of the `11 ppb` `c^*(α)` Residual vs the `+211.206 ppb` (`9.49σ`) Muon–Proton Gap:**
   - **Alpha-anchor `c^*(q_α)`:** Upstream Form-C `c^*(q_α) = 11.999999864 ± 8.65 × 10^{-7}` lies only **`11.3 ppb` (`0.157σ`)** from exact integer `12` — statistically pure experimental noise from CODATA `α`, completely consistent with exact integer `c = 12`.
   - **Muon-anchor `c^*(q_μ)`:** Because `E_p < E_μ < 0` amplifies any positive muon–proton gap `δ_μ = +211.206 ppb` into `12 - c^*(q_μ) > R_p δ_μ`, evaluating the proton functional equation at `q_μ` yields `c^*(q_μ) = 11.9995522354` — **`37,314 ppb` (`9.49σ`) below `12`**, **`> 3,290×` farther from `12` than `c^*(q_α)`**!
   - **`q`-Deformed Offset Exclusion No-Go:** On `11/10 < q < 12/10`, even the smallest `O(h⁴)` Frobenius regular-trace deformation `4 h⁴ [3]_q` exceeds `0.0156` (`0.02326` at `q_0`, i.e., **`51.9×` larger** than the entire muon-anchor deficit `4.48 × 10^{-4}` and **`> 170,000×` larger** than `12 - c^*(q_α)`), and all `O(h²)` Kuperberg/Schur deformations are even larger. Thus neither exact `12` nor any `q`-deformed counterterm can absorb the `+211.206 ppb` tension — localizing the gap strictly to the figure-eight muon readout.

## 2. Lean 4 Declaration Inventory (`QOU.MassTheory.ProtonTwelveAndMuonGapTopDownBridge`)

11 verified lemmas/theorems (4 constructive ordered-ring helper lemmas + 7 theorems), plus 1 zero-instance `§3b-cond` premise structure (`ProtonTwelveZeroVolumeAndMuonGapPremise`) and 13 algebraic definitions.
