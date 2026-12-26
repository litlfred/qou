# Audit Note: Non-Circular Lepton Anomalous Magnetic Moments (`a_e`, `a_μ`, `a_τ`) — Stage-`T2` QED Structure, QOU `α(q_0)` Propagation, & `a_μ^{EW}` / `a_μ^{HVP}` / Sweedler UV Bridge

**Date:** 2026-12-26  
**Scope:** Wave 3 — Non-Circular Lepton Anomalous Magnetic Moments (`a_e`, `a_μ`, `a_τ`)  
**Lean Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/LeptonAnomalousMagneticMomentBridge.lean` (`10` numbered Stage-`T2` theorems, symbolic in `q` and the couplings; `0 sorry`, `0` custom axioms, `0 Matrix`, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Classical`, `0 grind`, `0` global instances)  
**Companion Probe:** `computations/standard_model/lepton_g2_ae_amu_qou_alpha_probe.py` (`115/85-dps` dual `python-flint` `arb` + `mpmath` `with mp.workdps(115):` + `SymPy`; `0` raw float64, `0` root-finders, `0` quadrature, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `0` measurement-based pass/fail assertions)  
**Certified Witness:** `computations/standard_model/lepton-g2-ae-amu-qou-alpha.witness.json`

---

## 1. Executive Summary

Building directly on QOU's proton-pinned Form-C fine-structure constant `α_EM⁻¹(q_0) = 137.03599917369576...` (`-0.024112 ppb` vs CODATA 2022), custodial electroweak VEV `N_v^{cust}(q_0) = 262.4181688...`, `F5` weak mixing angle `sin²θ_W(q_0)`, figure-eight muon mass ratio `R_μ(q_0) = Vol(4_1)/(1 - q_0⁻¹)²`, and Sweedler UV tower (`M_{H_2}^{(2)}`, `M_{4C}^{(7)}`), this bridge establishes four zero-fit, non-circular results over every strictly ordered `[CommRing R]`:

1. **Universal QED Core Cancellation & Sub-Unit `α(q_0) → a_e` Contraction (Theorems 1–3):**
   - Over every `[CommRing R]`, the mass-independent QED core `a_ℓ^{univ}(x) = C_1 x + C_2 x² + C_3 x³ + C_4 x⁴` (`x = α/π`) is identically equal across `(e, μ, τ)` and cancels identically in `a_μ - a_e`, `a_τ - a_μ`, and `a_τ - a_e`.
   - Because the Petermann–Sommerfield 2-loop coefficient `C_2 = 197/144 + π²/12 - (π²/2) ln 2 + (3/4) ζ(3) = -0.328478965579...` is strictly negative and dominates `2 C_3 x + 3 C_4 x²`, Theorem 3 gives `∂(ln a_e)/∂(ln α) < 1` on the whole interval `0 < y ≤ x` whenever `C_3 ≥ 0`, `C_4 ≤ 0` and `C_2 + 2 C_3 x < 0`. The probe evaluates it as `0.99849708...` at `x_0 = α(q_0)/π`.
   - Consequently, QOU's `-0.024112 ppb` offset in `α_EM⁻¹(q_0)` propagates into a strictly contracted electron anomaly shift `δa_e = +2.792 × 10⁻¹⁴` — only **`0.215 σ`** of the Fan et al. (2023) `0.11 ppt` (`1.3 × 10⁻¹³`) Penning-trap uncertainty!

2. **Exact Cleared 1-Loop Electroweak Bridge `a_ℓ^{EW, 1L}(q_0)` & Custodial Minimum (Theorems 4–5):**
   - Eliminating `(G_F, √2)` via `G_F √2 v_EW² = 1` and `(√2)² = 2` turns the textbook 1-loop EW formula `24 π² √2 a_ℓ^{EW,1L} = G_F m_ℓ² [5 + (1 - 4 sin²θ_W)²]` into the square-root-free polynomial identity `48 π² v_EW² a_ℓ^{EW,1L} = m_ℓ² [5 + (1 - 4 sin²θ_W)²]`.
   - The weak-angle factor `ewAngleFactor(s_W²) = 5 + (1 - 4 s_W²)²` achieves its unique global minimum `5` at the custodial angle `sin²θ_W = 1/4` and is strictly bounded in `[5, 6)` across `0 < sin²θ_W < 1/2`.
   - On QOU's 100% dimensionless zero-fit custodial scales (`N_v^{cust}(q_0)`, `R_μ(q_0)`, `R_p(q_0)`, `F5` `sin²θ_W(M_Z; q_0) = 0.23362` from pure 1-loop QED running), Theorem 5 gives `5 m² ≤ 48 π² v² a^{EW} < 6 m²`, with equality on the left exactly at `sin²θ_W = 1/4`. The probe evaluates the term (`194.520 × 10⁻¹¹` at `F5` `sin²θ_W(M_Z; q_0)`; `194.353 × 10⁻¹¹` at the exact custodial minimum `sin²θ_W = 1/4`; matching the WP2020 1-loop SM value `194.8 × 10⁻¹¹` prior to the 2-loop `-41.2 × 10⁻¹¹` shift to `153.6 × 10⁻¹¹`).

3. **Quadratic Mass-Scaling Flavor Hierarchy (`e, μ, τ`) & HVP Budget Law (Theorems 6 & 8):**
   - Proves `N a_e^{HVP} < a_μ^{HVP}` for every `N` with `N m_e² < m_μ²` (evaluated `(m_μ/m_e)² = 42753.1...`), explaining algebraically why `a_e` is a clean `α(q_0)` probe (`a_e^{HVP} ~ 1.87 × 10⁻¹²`) whereas `a_μ` is HVP-dominated (`a_μ^{HVP} ~ 7.07 × 10⁻⁸`), and proves the 3-generation ladder with general factors (`a_τ^{EW,1L}(q_0) = 5.504 × 10⁻⁷`).
   - Also verifies the exact 2-loop mass-dependent vacuum-polarization splitting `Δa_{μe}^{VP, (4)} = 5.904 × 10⁻⁶` at QOU's figure-eight `R_μ(q_0)`.

4. **Sharp Zero-Fit Sweedler UV Commitment: No Large BSM `Δa_μ` → Lattice-HVP Alignment (Theorem 7):**
   - From QOU's proton-pinned Sweedler step `s_0 = q_0² - 1 = 0.232052...`, the lowest heavy Higgs / Pati–Salam UV states lie at `M_{H_2}^{(2)} / m_p = 1791.09` (`~1681–1693 GeV`, certified inside `(1676, 1710)` GeV) and `M_{4C}^{(7)} / m_p = 2.662 × 10⁶` (`> 2.44 × 10⁶` GeV).
   - Theorem 7 gives the exact laws `M_Z² Δ_{H_2} = s_0⁴ C m²` and `M_Z² Δ_{4C} = s_0¹⁴ C m²` for every `q > 1`. Hence: `Δa_μ^{4C} = s_0^{10} Δa_μ^{H_2}` (`s_0^{10} = 4.53 × 10⁻⁷ < 10⁻⁶`).
   - Mass-ratio suppression at the input `q_0` (probe, no Lean): `(m_μ / M_{H_2})² < 4 × 10⁻⁹` (`3.953 × 10⁻⁹`) and `(m_μ / M_{4C})² < 2 × 10⁻¹⁵` (`1.790 × 10⁻¹⁵`).
   - For any perturbative loop coupling `≤ 10⁻³` (an assumption, not derived) (gauge-strength `α/(4π) ≈ 5.8 × 10⁻⁴`, or muon Yukawa `y_μ²/(16π²) ~ 10⁻⁹`), the probe evaluates **`|Δa_μ^{H_2}| < 4 × 10⁻¹²`** (`2.29 × 10⁻¹²` gauge envelope; `~10⁻¹⁷` Yukawa) and **`|Δa_μ^{4C}| < 2 × 10⁻¹⁸`** — more than **600× smaller** than the `~2.5 × 10⁻⁹` dispersive `a_μ` discrepancy!
   - **Falsifiable QOU Commitment:** QOU predicts **zero large BSM `Δa_μ`** from its UV spectrum and therefore cleanly aligns with the lattice-QCD (BMW 2021 / Fermilab-HPQCD-MILC / RBC-UKQCD) HVP resolution of `a_μ`. If an established BSM excess `Δa_μ > 10⁻¹⁰` were ever confirmed after lattice-vs-dispersive HVP convergence, QOU's Sweedler UV spectrum would be directly falsified.

---

## 2. Honest `§3b-cond` Boundary Accounting (`fake_retirements = 0`)

All continuum matching assumptions are explicitly isolated inside `LeptonAnomalousMagneticMomentPremise` (zero global instances, zero hidden axioms):

| Component | Algebraic / QOU Status | Isolated Continuum Matching Premise |
| :--- | :--- | :--- |
| Universal QED `a_ℓ^{univ}(x)` | **Certified** (`[CommRing R]` Thms 1–3; exact analytic 1–3L + Laporta 4L at `115/85 dps`, `max_dual_rel = 1.66e-110`) | Continuum QED perturbative matching (`A_1^{(2..10)}`) |
| `α(q_0) → a_e` propagation | **Certified** (Thm 3 for the sign; evaluated `δa_e = +2.79e-14 = 0.215 σ` Fan 2023) | Experimental `a_e` comparison strictly passive in `comparison_boundary_experimental` |
| 1-loop EW `a_ℓ^{EW,1L}(q_0)` | **Certified** (`[CommRing R]` Thms 4–5; evaluated `194.52e-11`) | 2-loop EW (`-41.2 × 10⁻¹¹`) continuum radiative matching |
| Hadronic `a_ℓ^{HVP}`, `a_ℓ^{HLbL}` | **Certified** (mass-squared enhancement & dispersive-vs-lattice budget identity, Thm 6) | Non-perturbative QCD hadronic vacuum polarization & light-by-light inputs |
| Heavy BSM `M_{H_2}^{(2)}`, `M_{4C}^{(7)}` | **Certified** (`[CommRing R]` Thm 7 exact laws; evaluated `|Δa_μ^{H_2}| < 4e-12`, `|Δa_μ^{4C}| < 2e-18`) | Standard heavy-mediator perturbative EFT matching (`C_loop ≤ 10⁻³`) |

---

## 3. Verification Summary

- **Lean 4 (`bash scripts/lean-direct-cone.sh QOU.StandardModel.LeptonAnomalousMagneticMomentBridge`):** `done: ok=1 in 59s` (`10` theorems, `0` warnings, `0 sorry`, `0` custom axioms).
- **Lean Lint (`python3 scripts/lean-best-practices-lint.py`):** `critical=0, major=0, minor=0`.
- **Dual-Engine Probe (`115/85-dps` `flint.arb` + `mpmath` + `SymPy`):** `5/5` pure mathematical assertions passed (`max_dual_rel = 1.66e-110`, `max_cardano_res = 2.99e-106`, `0` raw float64, `0` root-finders, `0` measurement-based pass/fail assertions).
- **Repo Audits:** `producer-witness-refresh-check.py --base origin/main`, `experimental-provenance-audit.py --check`, `external-formula-ratchet.py --check`, `measured-literal-audit.py --check`, and `nonexact-compute-audit.py --check` all clean (`0` findings on new files).
