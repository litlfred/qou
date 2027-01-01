# Audit Note: Jacobi / `q`-Theta Unitary Flavor Mixing, Bring-Curve Modular & Genus-4 Riemann Theta Spectrum, and `q_0^{-1}` S-Duality Comparison (`2026-12-30`)

## Scope, Anti-Fit Policy & Tier Classification

- **Zero-Fit Discipline:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`, `fake_retirements = 0`. No modular parameter $\tau$, nome $p$, or Yukawa ratio is ever fitted to match any CKM or PMNS angle.
- **Tier-1 (Algebraically Proved in Pure Stage-T2 `[CommRing R]` Lean `v4.35.0`):**
  [`ThetaFunctionFlavorAndBringModularBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/ThetaFunctionFlavorAndBringModularBridge.lean) (registered in `QOU.lean`, `0` errors, `0` warnings, `0` `sorry`, `0` `[Field]`/`ℝ`/`ℂ`/`ℚ`/`Matrix`/`Classical`, `lean-best-practices-lint`: `0/0/0`).
- **Tier-2 (Certified 120/115-dps Dual-Engine `flint.arb`/`acb` + `mpmath` + Exact SymPy Zero-Fit Evaluations, 85-dps Output):**
  [`theta_function_flavor_and_bring_modular_bridge_probe.py`](../../computations/standard_model/theta_function_flavor_and_bring_modular_bridge_probe.py) and [`theta-function-flavor-and-bring-modular-bridge.witness.json`](../../computations/standard_model/theta-function-flavor-and-bring-modular-bridge.witness.json) (`8/8` pure mathematical assertions passed, `0` measurement-based gates, `max |FLINT - mpmath| = 3.72 × 10⁻⁹⁷`, `max Arb rel rad = 6.32 × 10⁻¹¹⁷`, `0` raw JSON floats, `nonexact-compute-audit`: `{}` on both Python and Lean).
- **Conditional Bridge Premise (`§3b-cond`, zero global `instance`):** `ThetaJacobiFlavorPremise` keeps the identification of physical flavor steps with analytic Jacobi/Dedekind functions explicitly conditional.

---

## Pillar 1 — Exact Jacobi / `q`-Theta Pullback of `#21750` (CKM) & `#21764` (PMNS)

For **any** triple $(\vartheta_2, \vartheta_3, \vartheta_4)$ in any commutative ring $R$ (including classical Jacobi theta constants at any nome $p$ and formal $q$-theta series in $R\llbracket p^{1/4}\rrbracket$) satisfying Jacobi's quartic identity $\vartheta_3^4 = \vartheta_2^4 + \vartheta_4^4$:

1. **Exact Jacobi–Cayley Unitary Correspondence (`jacobi_cayley_denom_sum_sq`, `jacobi_cayley_cos_numer`, `jacobi_cayley_unitarity_cleared`):**
   Setting $a = \vartheta_2^2 / (\vartheta_3^2 + \vartheta_4^2)$ (`N = ϑ₂²`, `D = ϑ₃² + ϑ₄²`) cancels $2D$ identically:
   $$D^2 + N^2 = 2\vartheta_3^2 D, \qquad D^2 - N^2 = 2\vartheta_4^2 D, \qquad 2ND = 2\vartheta_2^2 D,$$
   yielding exact unitary mixing $\cos\theta = \vartheta_4^2/\vartheta_3^2$, $\sin\theta = \vartheta_2^2/\vartheta_3^2$, $\sin^2\theta = \vartheta_2^4/\vartheta_3^4 = \lambda(p)$, $\cos^2\theta = \vartheta_4^4/\vartheta_3^4 = 1 - \lambda(p)$.
2. **Rhombic Half-Period Hodge Rotation (`jacobi_rhombic_half_period_hodge_rotation`):**
   Under $p \mapsto -p$ (which arises automatically from Bring's rhombic $\operatorname{Re}(\tau) = -1/2$ via $q_\eta(\tau) = e^{2\pi i \tau} = -e^{-2\pi \operatorname{Im}\tau} < 0$), $(\vartheta_2^2, \vartheta_3^2, \vartheta_4^2) \mapsto (i\vartheta_2^2, \vartheta_4^2, \vartheta_3^2)$ preserves Jacobi's quartic identity and the denominator $\vartheta_3^2 + \vartheta_4^2$, rotating the real Cayley step $a(p)$ into the purely imaginary Hodge-dual step $a(-p) = i\,a(p)$.
3. **Exact `q`-Theta Pullback of `#21764` Two-Sector Hodge-Dual PMNS (Zero `C_5` Phase):**
   - **Reactor Modular XOR (`pmns_theta_reactor_modular_xor`):**
     $$\sin^2\theta_{13} = \frac{\vartheta_{2e}^4\vartheta_{4\nu}^4 + \vartheta_{4e}^4\vartheta_{2\nu}^4}{2\,\vartheta_{3e}^4\vartheta_{3\nu}^4} = \frac{1}{2}\bigl(\lambda_e(1-\lambda_\nu) + (1-\lambda_e)\lambda_\nu\bigr).$$
   - **Solar `TM_2`-Floor Breaking (`pmns_theta_solar_tm2_breaking`, `pmns_theta_solar_eta6_bridge`):**
     $$1 - 3|U_{e2}|^2 = 2\,\frac{\vartheta_{2\nu}^2\vartheta_{4\nu}^2}{\vartheta_{3\nu}^4}\,\frac{\vartheta_{4e}^4 - \vartheta_{2e}^4}{\vartheta_{3e}^4} = 2\sqrt{\lambda_\nu(1-\lambda_\nu)}\,(1-2\lambda_e) = 8\,\frac{\eta_\nu^6}{\vartheta_{3\nu}^6}\,\frac{\vartheta_{4e}^4 - \vartheta_{2e}^4}{\vartheta_{3e}^4}.$$
   - **Exact `q`-Theta Jarlskog `a_ν`-Invariance & Dedekind `η⁶` / `Δ = η²⁴` / Elliptic `j`-Invariant Locks (`pmns_theta_jarlskog_an_invariance`, `_eta6_and_discriminant_ordered`, `_j_invariant_lock_ordered`):**
     All neutrino theta constants $(\vartheta_{2\nu}, \vartheta_{3\nu}, \vartheta_{4\nu})$ cancel identically out of $J_{\mathrm{CP}}^{\mathrm{PMNS}}$:
     $$J_{\mathrm{CP}}^{\mathrm{PMNS}} = -\frac{1}{6}\frac{\vartheta_{2e}^2\vartheta_{4e}^2}{\vartheta_{3e}^4} = -\frac{1}{6}\sqrt{\lambda_e(1-\lambda_e)} = -\frac{2}{3}\frac{\eta_e^6}{\vartheta_{3e}^6}, \qquad 81\,\vartheta_{3e}^{24} J_{\mathrm{CP}}^4 = 16\,\Delta_e, \qquad 81\,J_{\mathrm{CP}}^4\,j(\tau_e) = 16\,(1 - 36 J_{\mathrm{CP}}^2)^3.$$
4. **Exact Bring Genus-4 Principal-Polarization Hadamard Factorization (`bring_principal_polarization_hadamard_identity`, `bring_hadamard_phase_orthogonality`):**
   For $M = 5 I_4 - v v^T$ (`spec = {1, 5, 5, 5}`, $\det M = 125$), $4 u^T M u = (Pu)_0^2 + 5((Pu)_1^2 + (Pu)_2^2 + (Pu)_3^2)$ and $(Pu)^T(Pw) = 4 u^T w$, reducing every 4D genus-4 Bring Riemann theta constant $\theta\begin{bmatrix}a\\b\end{bmatrix}(0, \tau_0 M)$ into an exact 16-term sum of products of 1D Jacobi theta constants $\theta(0, 4\tau_0)\,\theta(0, 20\tau_0)^3$.

---

## Pillar 2 — Zero-Fit 115-dps Side-by-Side Comparison vs `#21750` (CKM) & `#21764` (PMNS)

### 2A. PMNS Arms (`selected = "none"`, `fitted_parameters = 0`)

| Arm | Origin | $\sin^2\theta_{13}$ (IC24 pull) | $\sin^2\theta_{12}$ (NuFIT pull) | $\sin^2\theta_{23}$ (IC24 / IC19 / PDG) | $J_{\mathrm{CP}}$ | $\delta_{\mathrm{CP}}$ |
|---|---|---:|---:|---:|---:|---:|
| **`#21764` `Hodge_Cup_A_upper`** | QOU $q_0$ rational Cayley | `0.022383` (`+0.75σ`) | `0.29925` (`-0.73σ`) | `0.56107` (`+0.004σ` / `+5.36σ` / `+0.67σ`) | `-0.03269` | `259.6°` |
| **`#21764` `Hodge_Cup_G_lower`** | QOU $q_0$ Stage 4A steps | `0.021941` (`-0.015σ`) | `0.30055` (`-0.62σ`) | `0.47386` (`-5.81σ` / `+0.23σ` / `-3.48σ`) | `-0.03271` | `260.5°` |
| **`Bring_B1` (1–2 only)** | Bring $E_{50a}$ $|q_\eta|$ (`a_B, a_A`) | `0.023810` (`+3.21σ`) | `0.30451` (`-0.29σ`) | `0.48780` (`-4.88σ` / `+1.05σ` / `-2.82σ`) | `-0.03433` | `262.2°` |
| **`Bring_B2` (upper)** | Bring $E_{50a}$ (`c_e = -a_A`) | `0.025108` (`+5.45σ`) | `0.30395` (`-0.34σ`) | `0.54728` (`-0.91σ` / `+4.55σ` / `+0.01σ`) | `-0.03506` | `262.5°` |
| **`Bring_B3` (lower)** | Bring $E_{50a}$ (`c_e = -a_B^2, c_ν = -a_A/2`) | `0.022942` (`+1.71σ`) | `0.30429` (`-0.31σ`) | `0.48075` (`-5.35σ` / `+0.63σ` / `-3.15σ`) | `-0.03371` | `262.3°` |
| **`Bring_B4` (direct $q_J$)** | Bring rectified $e^{-\pi t}$ (**obstruction**) | `0.27159` (`+430σ`) | `0.51372` (`+17.1σ`) | `0.31357` (`-16.5σ`) | `-0.08239` | `290.6°` |
| **Minimal $A_5$ $Y^{(2)}_{\mathbf{5}}$ at $\tau_B^{\text{fund}}$** | Zero-param Weinberg (**obstruction**) | `0.78965` (excl.) | `0.30897` | `0.46029` (`r = 0.842`, $28\times$ off) | **`0` (`<10⁻¹¹⁰`)** | CP-conserving |

### 2B. CKM & Genus-4 Bring Riemann Theta Spectrum (`selected = "none"`)

- **`#21750` CKM Stage 4A ($q_0$-deformed unimodular cup):** ALL 13 PDG 2024 observables $\le 1.12\sigma$ ($\Sigma\sigma^2 = 2.76$, $|V_{us}| = 0.225020$, $|V_{cb}| = 0.04164$, $\sin 2\beta = 0.7203$).
- **Pure Bring $E_{50a}$ CKM ($q = 1$, `a_d = a_B = 0.10655`, `a_u = a_A = 0.02977`):** $|V_{us}| = 0.21817$ (`-10.1σ` fit / `-7.2σ` dir), $|V_{cb}| = 0.03711$ (`-5.97σ`), $|V_{ub}| = 0.003535$ (`-2.19σ`), $\sin 2\beta = 0.7693$ (`+5.57σ`). Pure $q=1$ Bring modular steps sit within `2.5%–8.2%` of QOU's rational $q_0$ steps, showing quantitatively why $q_0$-deformation is essential for sub-$1\sigma$ CKM/PMNS closure.
- **Complete 136-Characteristic Genus-4 Bring Riemann Theta Spectrum on $\Omega_B = \tau_0 M$:** `136` even characteristics, `0` vanishing theta-nulls (confirming Bring's curve lies on a smooth quadric in $\mathbb{P}^3$), decomposing into exactly **7 $S_5$-orbits** of sizes `1 + 5 + 10 + 10 + 20 + 30 + 60 = 136`:
  - `mult = 5` (unique purely real 5-orbit): $|\theta_{\mathbf{5}}/\theta_{\mathbf{1}}| = \mathbf{0.224411992375\dots}$ (post-hoc vs PDG direct $|V_{us}| = 0.22431(85)$: `+0.12σ`; vs fit `0.22501(68)`: `-0.88σ`).
  - `mult = 20`: `0.470282`, `mult = 30`: `0.776936`, `mult = 60`: `0.907606`, `mult = 1`: `1.0`, `mult = 10`: `1.023098`, `mult = 10`: `1.194131`.
- **Rogers–Ramanujan Icosahedral Hauptmodul:** $|R(\tau_B^{\text{fund}})| = 0.310341903\dots$ (within `+0.43%` of $\cos(2\pi/5)$ and `+0.20σ` of NuFIT $\sin^2\theta_{12}$), $|R(\tau_A^{\text{fund}})| = 0.185874028\dots$.

### 2C. Honest QOU `p_0 = q_0^{-1}` Cusp Obstruction & `#21768` Instanton Stability

- **Cusp / $S$-Duality Obstruction:** Because $p_0 = q_0^{-1} \approx 0.900918$ lies close to the cusp $p \to 1$ ($\ln q_0 \approx 0.10434$), direct Jacobi $\lambda(p_0) = 1 - 1.3309 \times 10^{-40}$ is exponentially pinned to $1$, with $S$-dual nome $\tilde{q}_J = e^{-\pi^2/\ln q_0} = 8.318 \times 10^{-42}$ ($\tilde{p}_\eta = e^{-4\pi^2/\ln q_0} = 4.787 \times 10^{-165}$) and $a_{\text{dual}} = 5.768 \times 10^{-21}$. Across all low integer powers $p_0^k$ ($k = 1, 2, 3, 4, 5$), $1 - \lambda(p_0^k) \le 9.73 \times 10^{-8}$, ruling out naive $\lambda(p_0^k)$ for $O(10^{-2}\text{--}10^{-1})$ mixing angles.
- **Dedekind $\eta(q_0^{-1})$ & `#21768` $E_\hbar(q_0)$ Non-Perturbative Instanton Stability:** Dressing `#21750` CKM and `#21764` PMNS steps multiplicatively by $1 \pm E_\hbar(q_0)$ ($\pm 2.1079 \times 10^{-7}$) or $1 \pm \eta(q_0^{-1})$ ($\pm 1.1046 \times 10^{-6}$) shifts PMNS $\sin^2\theta_{13}$ by at most $4.8 \times 10^{-8}$ (`< 10⁻⁴σ`) and CKM $|V_{us}|$ by at most $2.4 \times 10^{-7}$ (`< 4 × 10⁻⁴σ`), preserving every sub-$1\sigma$ closure intact.
