# `F4 + F6 + F18` Non-Circular Electroweak Vacuum Stability, Top-Yukawa Near-Criticality & `H_2` (`1.693 TeV`) Portal Stabilization Audit

**Date:** 2026-12-26
**Rows:** `F4` (Plancherel quartic $\lambda_{\mathrm{Pl}} = [3]_q^2 / 72$), `F6` (UV ladder $M_{4C}^{(7)}, M_R^{(14)}, M_U^{(20)}$), `F18` (heavy $(2,1)$-hook doublet $H_2$ at $M_{H_2}^{(2)} \approx 1.693\;\mathrm{TeV}$).
**Formal Artifacts:**
- Stage-`T2` Lean 4: [`QOU.StandardModel.ElectroweakVacuumStabilityAndH2PortalBridge`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/ElectroweakVacuumStabilityAndH2PortalBridge.lean) (registered in `QOU.lean`; **8** constructive theorems, `0 sorry`, `0` custom axioms, `0 Matrix`, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Classical`, `0 by_contra`, `0 grind`, `0` global instances, `0/0/0` lint).
- Dual 400-bit FLINT / 115-dps `mpmath` + exact `SymPy` probe & witness:
  [`ew_vacuum_stability_h2_portal_probe.py`](../../computations/standard_model/ew_vacuum_stability_h2_portal_probe.py),
  [`ew-vacuum-stability-h2-portal.witness.json`](../../computations/standard_model/ew-vacuum-stability-h2-portal.witness.json) (`6/6` pure algebraic assertions, `9/9` SymPy zero defects, `< 1e-110` FLINT-vs-`mpmath`, `0` measurement-based pass/fail gates, `0` measured literals in model expressions, `0` new `F22–F30` tags, `fitted_parameters = 0`, `selected = "none"`).

---

## 1. Exact Cleared 1-Loop `β_λ` Top Instability & Two-Doublet BFB Stability (Theorems 1–2)

1. **Top-Yukawa `-6 y_t^4` Dominance (Theorem 1):**
   Using the exact 8-cleared 1-loop SM quartic beta function (SM hypercharge $g_1 = g'$):
   $$8\,(16\pi^2 \beta_\lambda^{\mathrm{SM}}) = 192\lambda^2 + 96\lambda y_t^2 - 48 y_t^4 - 24\lambda(3 g_2^2 + g_1^2) + 3\bigl(2 g_2^4 + (g_2^2 + g_1^2)^2\bigr),$$
   Theorem 1 proves constructively over every strictly ordered commutative ring `R` that across the entire QOU electroweak box $0 < \lambda \le 1/7$, $9/10 \le y_t$, $0 < g_2^2 \le 1/2$, $0 < g_1^2 \le 1/5$, $\beta_\lambda^{\mathrm{SM}} < 0$ strictly.
2. **Square-Root-Free Two-Doublet `(H_1, H_2)` BFB Necessity & Sufficiency (Theorem 2):**
   With cleared root witness $s_{12} > 0$ ($s_{12}^2 = \lambda_1 \lambda_2$), the exact identity
   $$\lambda_1\,(2 V_4) = (\lambda_1 x - s_{12} y)^2 + 2\lambda_1(\lambda_{\mathrm{eff}} + s_{12}) x y$$
   proves **both sufficiency and necessity** of the full Deshpande–Ma BFB criteria ($\lambda_1 > 0$, $\lambda_2 > 0$, $\lambda_3 + s_{12} > 0$, $\lambda_3 + \lambda_4 - \lvert\lambda_5\rvert + s_{12} > 0$) without invoking square roots or `ℝ`.

---

## 2. `H_2` (`1.693 TeV`) Portal SOS Lift, `F4` Plancherel Bracket & Perturbative Desert (Theorems 3–5)

1. **Positive-Definite `H_2` Portal SOS Lift & Landau-Pole Ceiling (Theorem 3):**
   Above $M_{H_2}^{(2)}$, the heavy $(2,1)$-hook doublet contributes the exact SOS beta lift
   $$\Delta(16\pi^2 \beta_\lambda)^{H_2} = 2\lambda_3^2 + 2\lambda_3\lambda_4 + \lambda_4^2 + \lambda_5^2 = \lambda_3^2 + (\lambda_3 + \lambda_4)^2 + \lambda_5^2 \ge 0$$
   (strictly $> 0$ iff $(\lambda_3, \lambda_4, \lambda_5) \neq (0,0,0)$), while 1-loop custodial running avoids any Landau pole below $M_U$ and stays strictly perturbative ($\lambda_3(M_U) < 4\pi$) whenever $(\pi + t_{\mathrm{desert}})\lambda_3 < 4\pi^2$ ($\lambda_3 < 1.34117$ across QOU's 18-rung desert $t_{\mathrm{desert}} = 18\ln(s_0^{-1}) \approx 26.2943$).
2. **`F4` Plancherel Bracket & 18-Rung UV Desert (Theorem 4):**
   On $1109/1000 < q_0 < 1110/1000$, QOU's `F4` quartic satisfies $1/8 < \lambda_{\mathrm{Pl}} = [3]_{q_0}^2 / 72 < 1/7$ (`0.12866872...`), sitting strictly inside Theorem 1's instability-driver box, while $4^{18} M_{H_2}^{(2)} < M_U^{(20)}$ across $M_Z < M_{H_2} < M_{4C} < M_R < M_U$.
3. **Symmetric Branch Comparison (`selected = "none"`, Theorem 5 + Dual FLINT/mpmath RK4, max rel diff `6.25e-115`):**
   - **Pure-SM Branch ($\lambda_3 = 0$):** top-Yukawa dominance drives $\lambda(\mu)$ below zero prior to $M_U$ ($\lambda(M_U) \approx -0.0810748$; metastable regime, matching Buttazzo et al. 2013 qualitatively).
   - **`H_2`-Portal Custodial Branches ($\lambda_3 \in \{0.5, 0.75\}$):** strictly positive $\lambda(\mu) > 0$ across the entire desert $M_{H_2} \to M_{4C} \to M_R \to M_U$ ($\lambda_3 = 0.5$: $\lambda_{\min} \approx 0.0055290$, $\lambda(M_U) \approx 0.0887939$; $\lambda_3 = 0.75$: $\lambda_{\min} \approx 0.0459351$, $\lambda(M_U) \approx 1.33943$) with $\lambda_3(M_U) \ll 4\pi$ (absolute stability without Landau pole).

---

## 3. Honest Residual Boundary (`fake_retirements = 0`, `selected = "none"`)

No edits are made to `scripts/named-choices-baseline.json` or `intro-named-choices.md`. Theorem 6 certifies that distinct portal couplings $0 < \lambda_3^{(a)} < \lambda_3^{(b)}$ produce strictly distinct beta lifts, leaving the microscopic derivation of $(\lambda_3, \lambda_4, \lambda_5)$ honestly open inside `EwVacuumStabilityH2PortalPremise` (zero global instances).
