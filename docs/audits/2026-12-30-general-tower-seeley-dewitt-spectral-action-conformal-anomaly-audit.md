# General-Tower `D = d + 1`-Dimensional Seeley–DeWitt Heat-Kernel Spectral Action (`a_0, a_2, a_4, a_6, a_8` Across `d = 1..7`, `D = 2..8`) & Conformal-Anomaly / Marginal-`a_4` Uniqueness at `d = 3` (`D = 4`)

- **Date:** 2026-12-30
- **Lean File (Stage T2):** `folio/quantum-observable-universe/lean/QOU/StandardModel/GeneralTowerSeeleyDeWittSpectralActionAndConformalAnomalyBridge.lean` (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Dual-Engine Probe (`135/130/85` dps):** `computations/standard_model/general_tower_seeley_dewitt_spectral_action_probe.py`
- **Certified Witness:** `computations/standard_model/general-tower-seeley-dewitt-spectral-action.witness.json`
- **Anti-Fit & Governance:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `0` numerical quadrature calls, `0` raw JSON floats.

---

## Executive Summary

Pulling QOU's spectral-action machinery (`#22090`, `#22104`) onto the **General QOU Tower** across spatial dimensions $d = 1, \dots, 7$ ($D = d + 1 = 2, \dots, 8$) with **zero `3+1D` or Standard Model assumptions up front**, we prove purely over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` and `ℤ`:

1. **Vassilevich–Gilkey Even/Odd Conformal-Anomaly Parity (`conformal_anomaly_marginal_exists_iff_even_D`, `odd_spacetime_no_marginal_heat_kernel_term`):**
   - In the spectral action $\mathrm{Tr}\,f(D_{\mathrm{op}}/\Lambda) \sim \sum_{k \ge 0} f_{D - 2k}\,\Lambda^{D - 2k}\,a_{2k}(D_{\mathrm{op}}^2)$, a marginal $\Lambda^0$ logarithmic conformal-anomaly coefficient exists **if and only if $D$ is even** (equivalently spatial dimension $d = D - 1$ is odd: $D = 2, 4, 6, 8$ hit $a_2, a_4, a_6, a_8$, whereas ALL odd spacetimes $D = 3, 5, 7$ have **zero** local marginal heat-kernel coefficient).
2. **Unique Simultaneous Marginality of `a_4` at $D = 4$ ($d = 3$) (`marginal_a4_unique_at_D_eq_4`, `uv_divergence_escalation_ledger`):**
   - The gauge-kinetic / Higgs-quartic / curvature-squared coefficient $a_4$ carries cutoff power $\Lambda^{D - 4}$, which is dimensionless ($\Lambda^0$) **if and only if $D = 4$ ($d = 3$)** — simultaneously placing $a_2$ (Einstein–Hilbert $R$ + Higgs mass) at $\Lambda^2$ and $a_6$ (dimension-6 operators) at $\Lambda^{-2}$ (UV-suppressed).
   - For ALL $D \ge 5$ ($d \ge 4$), $a_4$ is power-law UV divergent ($\Lambda^{D - 4} \ge \Lambda^1$); for ALL $D \ge 6$ ($d \ge 5$), even $a_6$ ($R^3, F^3$, dim-6 operators) becomes logarithmically or power-law UV divergent ($D - 6 \ge 0$).
   - Exact UV non-suppressed term count $N_{\mathrm{UV}}(D) = \lfloor D/2 \rfloor + 1$ escalates as `2, 2, 3, 3, 4, 4, 5` across $D = 2, \dots, 8$.
3. **Exact $D$-Dimensional Weyl $C^2$ / Gauss–Bonnet $E_4$ / Ricci $R^2$ Decomposition of $a_4$ (`dirac_a4_weyl_gaussbonnet_ricci_decomp_cleared`, `dirac_a4_R2_scalaron_vanishes_iff_D_eq_4`, `scalar_a4_decomp_and_conformal_locus`, `conformal_coupling_bounds_and_monotonicity`):**
   - Proved over any `[CommRing R]` that the universal squared-Dirac curvature-squared integrand $1440\,a_4^{\mathrm{grav}}(D_{\mathrm{op}}^2)/\mathrm{tr}(1) = 5 R^2 - 8\,\mathrm{Ric}^2 - 7\,\mathrm{Riem}^2$ splits identically in any $D \ge 4$ as:
     $$5 R^2 - 8\,\mathrm{Ric}^2 - 7\,\mathrm{Riem}^2 = -\frac{9(D - 2)}{D - 3}\,C^2 + \frac{2 D + 3}{D - 3}\,E_4 + \frac{3(D - 4)}{D - 1}\,R^2.$$
   - **Dirac Zero-$R^2$-Scalaron Uniqueness:** For ALL $D \ge 4$, the Dirac $R^2$ scalaron coefficient $\frac{3(D - 4)}{D - 1}$ vanishes **if and only if $D = 4$ ($d = 3$)** (explaining from general-tower geometry why Pillar 2 `#22090` found exact zero $R^2$ scalaron at $D = 4$, while every higher dimension $D = 5, 6, 7, 8$ generates a strictly positive $R^2$ term!), whereas the Weyl $C^2$ coefficient $-\frac{9(D - 2)}{D - 3}$ stays strictly negative for ALL $D \ge 4$.
   - **Scalar Conformal-Coupling Locus $\xi_c(D) = \frac{D - 2}{4(D - 1)}$:** Proved strict bounds and monotonicity $0 \le \xi_c(D) < 1/4$ with exact deficit $\frac{1}{4} - \xi_c(D) = \frac{1}{4(D - 1)} \to 0$ as $D \to \infty$, and proved that on $\xi = \xi_c(D)$ the raw scalar $R^2$ coefficient $\frac{5(D - 4)^2}{4(D - 1)^2}$ vanishes **if and only if $D = 4$** ($\xi_c(4) = 1/6$).
4. **Honest Quarantine (`fake_retirements = 0`):**
   - Explicitly quarantined via `GeneralTowerHeatKernelQuarantinePremises` that the continuum heat-kernel expansion is strictly asymptotic (non-convergent at fixed $\Lambda$) and that $D = 4$ marginality of $a_4$ does **not** retire the $a_0$ cosmological constant (`#21878` OPEN) or the $a_2$ quadratic Higgs hierarchy (OPEN).

---

## General-Tower Spectral-Action & Conformal-Anomaly Table ($d = 1..7$, $D = 2..8$, `135` dps)

| $D$ | $d$ | $N_{\mathrm{UV}}$ | $p(a_0, a_2, a_4, a_6, a_8)$ | Conformal Anomaly ($\Lambda^0$) | $\xi_c(D) = \frac{D-2}{4(D-1)}$ | Dirac $a_4$: $A_{C^2}, B_{E_4}, C_{R^2}$ | Spinor $\mathrm{tr}(1)$ |
|---|---|---|---|---|---|---|---|
| `2` | `1` | `2` | `(2, 0, -2, -4, -6)` | **`a_2`** (2D Euler) | `0` | Weyl $C \equiv 0$ | `2` |
| `3` | `2` | `2` | `(3, 1, -1, -3, -5)` | **NONE** (odd $D$) | `1/8` (`0.125`) | Weyl $C \equiv 0$ | `2` |
| **`4`** | **`3`** | **`3`** | **`(4, 2, 0, -2, -4)`** | **`a_4` (UNIQUE YM + Higgs!)** | **`1/6`** (`0.1667`) | **`-18, +11, 0`** (**ZERO $R^2$!**) | **`4`** |
| `5` | `4` | `3` | `(5, 3, 1, -1, -3)` | **NONE** (odd $D$) | `3/16` (`0.1875`) | `-13.5, +6.5, +0.75` | `4` |
| `6` | `5` | `4` | `(6, 4, 2, 0, -2)` | **`a_6`** (dim-6!) | `1/5` (`0.2000`) | `-12, +5, +1.20` | `8` |
| `7` | `6` | `4` | `(7, 5, 3, 1, -1)` | **NONE** (odd $D$) | `5/24` (`0.2083`) | `-11.25, +4.25, +1.50` | `8` |
| `8` | `7` | `5` | `(8, 6, 4, 2, 0)` | **`a_8`** (dim-8!) | `3/14` (`0.2143`) | `-10.8, +3.8, +1.7143` | `16` |

---

## Verification Record

- **Lean `v4.35.0`:** `-DautoImplicit=false -DwarningAsError=true` — `EXIT 0`.
- **`lean-best-practices-lint --fail-on minor`:** `critical=0, major=0, minor=0`.
- **Forbidden-Token Hygiene Audit:** `0` hits across Lean file, dual-engine probe, and audit document.
- **`nonexact-compute-audit`:** `scan_lean = {}`, `scan_python = {}`.
- **SymPy Symbolic Certification:** `8/8` exact-zero identities.
- **Dual-Engine Parity (`135`-dps FLINT `arb` vs `130`-dps `mpmath`, `41` tower invariants):** `2.82e-131` max relative difference (`< 1e-120`).
- **Strict 2-Step Witness Binding:** `commitSha == scriptCommitSha`, `sha256.startswith(scriptHash)`, `0` raw JSON floats, `5/5` structural assertions passed.

---

## Literature

1. R. T. Seeley, *"Complex powers of an elliptic operator"*, Proc. Symp. Pure Math. **10**, 288–307 (1967).
2. B. S. DeWitt, *"Dynamical Theory of Groups and Fields"* (Gordon and Breach, New York, 1965).
3. P. B. Gilkey, *"The spectral geometry of a Riemannian manifold"*, J. Diff. Geom. **10**, 601–618 (1975).
4. D. V. Vassilevich, *"Heat kernel expansion: user's manual"*, Phys. Rept. **388**, 279–360 (2003).
5. A. H. Chamseddine and A. Connes, *"The Spectral Action Principle"*, Commun. Math. Phys. **186**, 731–750 (1997).
6. QOU Track-2 Pillar 2 (`#22090`): Blind Generic-QOU Spectral-Action Heat-Kernel Expansion & Unwanted-Term Exhaustion (2026).
7. QOU Track-2 Pillar 2B (`#22104`): Discrete QOU Osterwalder–Schrader Reflection Positivity vs. Continuum Weyl-$C^2$ Stelle Spin-2 Ghost & Honest Regulator Audit (2026).
