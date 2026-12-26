# Audit Note: Non-Circular Strong-CP $\bar\theta_{\mathrm{QCD}} = 0$ Bar-Involution Protection (`N26 + N37` / `n2EDM` Falsifier) & $\alpha_s(M_Z)$ / Quark-Hierarchy Structural Bridge (`N12 + N34`)

- **Date:** 2026-12-26
- **Branch:** `antigravity/fn-strong-cp-theta-qcd-and-alphas-bridge`
- **Lean 4 Module (Stage-T2):** `folio/quantum-observable-universe/lean/QOU/StandardModel/StrongCpBarInvolutionAndAlphaSBridge.lean` (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Dual-Engine Witness Probe (`115/85-dps`):** `computations/standard_model/strong_cp_bar_involution_and_alphas_probe.py`
- **Certified Witness Artifact:** `computations/standard_model/strong-cp-bar-involution-and-alphas.witness.json`
- **Volume III Falsifier Cross-Reference:** `folio/quantum-observable-universe/predictions-and-falsifiers/n2edm-strong-cp-falsifier.md`
- **Anti-Fit / Honesty Status:** `fitted_parameters = 0`, `free_parameters = 0`, `selected = "none"`, `fake_retirements = 0` (`scripts/named-choices-baseline.json` and `intro-named-choices.md` untouched).

---

## 1. Scientific & Algebraic Summary

This audit documents the pure Stage-`T2` (`[CommRing R]` / `[IsStrictOrderedRing R]`) formalization and dual-engine `115/85-dps` certification of two coupled non-circular bridges:

1. **Axion-Free Tree-Level Strong-CP Protection (`N26 + N37`) & `n2EDM` Falsifier:**
   - Proves over every commutative ring `R` (zero `ℂ`, zero `Matrix`) that both general `3 × 3` bar-involution Hermitian quark mass arrays and Bring nearest-neighbor skew-Cayley arrays `D + K` (`k₁₃ = 0`) force $\operatorname{Im}(\det M_u) = \operatorname{Im}(\det M_d) = \operatorname{Im}(\det M_u \det M_d) = 0$ identically, yielding $\theta_Q = \arg\det(M_u M_d) \equiv 0 \pmod{\pi}$ without a Peccei–Quinn axion.
   - Proves over every strictly ordered commutative ring `R` that on QOU's positive diagonal Bring chamber (`0 < d_{u,i}, d_{d,i}`), $\det(D + K) \ge d_1 d_2 d_3 > 0$, forcing $\operatorname{Re}(\det M_u \det M_d) > 0$ strictly and excluding the Dashen phase $\theta_Q = \pi$.
   - Proves bare bar-odd vanishing ($\theta_{\mathrm{QCD}} = -\theta_{\mathrm{QCD}} \implies \theta_{\mathrm{QCD}} = 0$) and the strict Vafa–Witten global vacuum minimum at $\bar\theta = 0$ with exact Dashen barrier $V(\pi) - V(0) = 2\chi_{\mathrm{top}} > 0$.
   - Proves weak-CP / strong-CP coexistence constructively: explicit `3 × 3` nearest-neighbor Bring arrays `(M_u, M_d)` satisfy $\det(M_u) = (10, 0)$, $\det(M_d) = (10, 0)$, $\det(M_u M_d) = (100, 0)$ (exact tree-level $\theta_Q = 0$) while possessing a nonzero relative weak-CP phase plaquette $\operatorname{Im}(k_{u,12} k_{d,12}^*) = -1 \ne 0$.
   - Formalizes the exact Ellis–Gaillard 12-power GIM suppression ceiling:
     $$10^{16}\, |J_{\mathrm{CP}}|\, \Delta_u\, \Delta_d < M_W^{12}$$
     over every strictly ordered commutative ring satisfying the physical quark-hierarchy brackets ($m_t \le 3 M_W$, $50 m_c \le M_W$, $15 m_b \le M_W$, $600 m_s \le M_W$, $25000 |J_{\mathrm{CP}}| \le 1$), together with the `n2EDM` falsifier separation inequality ($1000\, d_{\mathrm{rad}} < d_{\mathrm{obs}} \implies d_{\mathrm{obs}} \ne d_{\mathrm{rad}}$).

2. **Non-Circular `N12 + N34` Colour–Electroweak & $\alpha_s(M_Z)$ Structural Bridge:**
   - Formalizes over `[CommRing R]` with $q \cdot q^{-1} = 1$:
     - `N34` unimodular colour tracelessness ($\dim\operatorname{adj}(SU(3)) = 3^2 - 1 = 8 = b_1(\Sigma_4)$) and `N12` sub-saturating genus sum ($1 + 2 + 3 = 6 = n_f^{\mathrm{tot}}$);
     - Exact cleared 1-loop/2-loop `SU(3)` beta coefficients $(3 b_0, b_1^{\mathrm{cl}}) = (27, 96), (25, 77), (23, 58), (21, 39)$ across $n_f \in \{3, 4, 5, 6\}$;
     - Exact 3-threshold upward log-cascade identity and strict bracketing:
       $$23(L_Z - L_{\mathrm{IR}}) < 27(L_c - L_{\mathrm{IR}}) + 25(L_b - L_c) + 23(L_Z - L_b) < 27(L_Z - L_{\mathrm{IR}});$$
     - Strict $N_c = 3$ vs $N_c \in \{2, 4\}$ ordering at $n_f = 5$: $0 < \alpha_{N_c=4} < \alpha_{N_c=3} < \alpha_{N_c=2} < \alpha_{\mathrm{IR}}$;
     - Exact `N34` colour-junction & Type-B gluon-reflection lift: $[3]_q = 3 + (q - q^{-1})^2 > 3$, $[3]_q + (1 - q^{-2}) = q^2 + 2$, and $0 < \Lambda_0 < \Lambda_{\mathrm{TypeB}}$ strictly whenever $q > 1$ and $m_p > 0$.

---

## 2. Lean 4 Formalization Ledger (Stage-T2)

- **Module:** `QOU.StandardModel.StrongCpBarInvolutionAndAlphaSBridge`
- **Verification:** `bash scripts/lean-direct-cone.sh QOU.StandardModel.StrongCpBarInvolutionAndAlphaSBridge` → `done: ok=1` (0 errors, 0 warnings)
- **Linter:** `python3 scripts/lean-best-practices-lint.py ... --fail-on minor` → `critical=0, major=0, minor=0`
- **Hygiene:** `0 sorry`, `0` custom axioms, `0 Matrix`, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Classical`, `0 by_contra`, `0 grind`, `0 native_decide`, `0 Float`.
- **Declaration Count:** **9 public theorems**, 5 private helper lemmas, 14 public definitions/structures (**23 public declarations**).

| # | Theorem | Algebraic Domain | Result |
|---|---|---|---|
| 1 | `strong_cp_hermitian_det_imaginary_zero` | `[CommRing R]` | $\operatorname{Im}(\det M_u) = \operatorname{Im}(\det M_d) = \operatorname{Im}(\det M_u \det M_d) = 0$ for arbitrary `3×3` Hermitian `M_u, M_d` |
| 2 | `strong_cp_skew_cayley_det_commRing` | `[CommRing R]` | Exact `det(D + K)` real & imaginary parts; `k₁₃ = 0 ⇒ Im = 0` |
| 3 | `strong_cp_skew_cayley_det_and_dashen_exclusion` | `[IsStrictOrderedRing R]` | `Im = 0 ↔ P_nnn = 0`; positive diagonals force `0 < Re(det M_u det M_d)` (excludes $\theta_Q = \pi$) |
| 4 | `strong_cp_bare_theta_bar_involution_and_vafa_witten_min` | `[IsStrictOrderedRing R]` | Bar-odd $\theta = -\theta \implies \theta = 0$; Vafa–Witten minimum $V(0) < V(\theta)$ and barrier $2\chi_{\mathrm{top}}$ |
| 5 | `strong_cp_jarlskog_coexistence_and_explicit_witness` | `[IsStrictOrderedRing R]` | Vandermonde bounds $0 < \Delta_q < m_3^4 m_2^2$, $J_{\mathrm{CP}} \ne 0 \implies 2 J_{\mathrm{CP}} \Delta_u \Delta_d \ne 0$, explicit `3×3` coexistence witness (`det = (100, 0)`, rel-CP `= -1 ≠ 0`) |
| 6 | `strong_cp_ellis_gaillard_12power_bound_and_n2edm_falsifier` | `[IsStrictOrderedRing R]` | Exact 16-decade bound $10^{16} J_{\mathrm{abs}} \Delta_u \Delta_d < M_W^{12}$ + `n2EDM` falsifier separation $1000\, d_{\mathrm{rad}} < d_{\mathrm{obs}}$ |
| 7 | `n12_n34_colour_electroweak_casimir_and_beta_bridge` | `[CommRing R]` | `N12/N34` Casimir, `(27,96)..(21,39)` betas, 3-threshold cascade identity, `[3]_q = 3 + h^2`, Type-B lift identity |
| 8 | `alphas_asymptotic_freedom_and_threshold_bracketing` | `[IsStrictOrderedRing R]` | Strict cascade bracketing `(23, 27)`, strict `N_c ∈ {2,3,4}` ordering, strict `3 < [3]_q` and `0 < Λ_0 < Λ_TypeB` |
| 9 | `strong_cp_and_alphas_conditional_master_and_int_nonvacuity` | `[IsStrictOrderedRing R]` | Concrete `ℤ` non-vacuity of `StrongCpAndAlphaSContinuumBridgePremise` + unified conditional closure |

---

## 3. Dual-Engine `115/85-dps` Witness Results

Computed at `FLINT_DPS = 115` (`flint.arb`), `WORK_DPS = 115` (`with mp.workdps(115):`), `OUT_DPS = 85`, plus exact `SymPy` polynomial certification over $\mathbb{Z}[\dots]$:

- **Exact SymPy Stage-T2 Identities:** All 8 algebraic identities vanish identically (`all_exact_identities_zero = True`).
- **Max Algebraic Identity Residual (115 dps):** `1.62e-114` (`< 1e-108` gate).
- **Max FLINT vs mpmath Discrepancy (115 dps):** `4.97e-108` (`< 1e-105` gate; Ellis–Gaillard pillar diff `1.23e-127`).
- **Strong-CP Tree Protection (`q_0` Bring hierarchy):** `|Im det(M_u M_d)| = 0`, `θ_Q = 0` to `115` digits, `Re det(M_u M_d) > d_u1 d_u2 d_u3 d_d1 d_d2 d_d3 > 0` (Dashen `π` excluded), nonzero relative weak-CP phase coexists cleanly, and perturbed `k₁₃ ≠ 0` matches `-2 P_nnn` to `1e-114`.
- **Ellis–Gaillard 12-Power Radiative Stability:**
  - Pure `q_0`-substrate dimensionless hierarchy gives `GIM_12 = 1.863e-19 < 10^{-16}` and 3-loop `|δθ̄_EG| = 1.153e-28`.
  - Worst-case Theorem 5 algebraic corner gives `GIM_12 ≤ 81 / (25000 · 2500 · 50625 · 360000) = 7.111e-17 < 10^{-16}`, yielding `|δθ̄_EG| ≤ 4.40e-26` (over `2.27 × 10^{13}×` below the `10^{-12}` `n2EDM` sensitivity scale).
- **`N12 + N34` Colour–Electroweak Bridge at proton-pinned `q_0`:**
  - `[3]_{q_0} = 3.043706... > 3`, `Λ_0 / m_p = 0.328547...`, `Λ_TypeB / m_p = 0.348906...`, strict lift `Λ_TypeB / Λ_0 = 1.061966... > 1`.
  - Strict 3-threshold bracketing (`23 ΔL < cascade < 27 ΔL`) and strict `N_c` ordering (`0 < a_4 < a_3 < a_2 < a_IR`) verified in both engines.
  - Both bare `Λ_0` and Type-B `Λ_TypeB` 2-loop benchmark arms are reported symmetrically (`selected = "none"`).

---

## 4. Sharp `n2EDM` Falsification Window & Honest `§3b-cond` Boundary

- **Falsification Criterion:** Any confirmed, reproducible measurement of a nonzero neutron electric dipole moment $|d_n| > 10^{-28}\;e\cdot\mathrm{cm}$ at PSI `n2EDM` (projected reach $\sim 5 \times 10^{-28}\;e\cdot\mathrm{cm}$, Ayres et al. 2021) cleanly falsifies QOU's tree-level axion-free protection, since radiative CKM regeneration sits more than $10^3\times$ lower ($\le 5.4 \times 10^{-31}\;e\cdot\mathrm{cm}$).
- **Honest `§3b-cond` Continuum Boundary (`fake_retirements = 0`):** The continuum identifications—(i) matching discrete bar-odd $\theta_{\mathrm{QCD}} = 0$ to the continuum $SU(3)$ topological vacuum angle $\theta_{\mathrm{QCD}} \equiv 0 \pmod{2\pi}$ and (ii) matching QOU's discrete `N34` colour-junction scale $[3]_q^2 \Lambda_{\mathrm{TypeB}} = (q^2 + 2) m_p$ onto continuum $\overline{\mathrm{MS}}$ 4-loop RG evolution—remain isolated inside the zero-instance structure `StrongCpAndAlphaSContinuumBridgePremise`. No N-table entry is retired (`fake_retirements = 0`).
