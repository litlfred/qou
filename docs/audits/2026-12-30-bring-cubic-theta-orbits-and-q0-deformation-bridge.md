# Audit Note: Bring-Curve Cubic Theta-Orbit Field `t³ + 5t - 10 = 0`, Frobenius Quartic Identities, Klein Octahedral `X(4)` `j`-Invariant & `q = 1 → q₀` Deformation Census (`2026-12-30`)

## Scope, Zero-Fit Discipline & Tier Classification

- **Zero-Fit Policy:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`, `fake_retirements = 0`. No parameter, modulus, or Yukawa ratio is fitted.
- **Tier-1 (Algebraically Proved in Pure Stage-T2 `[CommRing R]` Lean `v4.35.0`):**
  [`BringCubicThetaOrbitsAndOctahedralJBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BringCubicThetaOrbitsAndOctahedralJBridge.lean) (registered in `QOU.lean`, `0` errors, `0` warnings, `0` `sorry`, `0` `[Field]`/`ℝ`/`ℂ`/`ℚ`/`Matrix`/`Classical`, `lean-best-practices-lint`: `0/0/0`).
- **Tier-2 (Certified 120/115-dps Dual-Engine `flint.arb`/`acb` + `mpmath` + Exact SymPy Witness, 85-dps Output):**
  [`bring_cubic_theta_orbits_and_q0_deformation_bridge_probe.py`](../../computations/standard_model/bring_cubic_theta_orbits_and_q0_deformation_bridge_probe.py) and [`bring-cubic-theta-orbits-and-q0-deformation-bridge.witness.json`](../../computations/standard_model/bring-cubic-theta-orbits-and-q0-deformation-bridge.witness.json) (`6/6` pure mathematical assertions passed, `0` measurement-based gates, `max |FLINT - mpmath| = 3.72 × 10⁻⁹⁷`, `max Arb rel rad = 1.18 × 10⁻¹¹⁵`, `0` raw JSON floats, `nonexact-compute-audit`: `{}` on both Python and Lean).

---

## Pillar 1 — Complete Closed-Form Algebraic Solution of All 136 Even Genus-4 Bring Riemann Theta Constants in `ℚ(t, √(-2))`

Let $t$ be the unique real root of Bring's **monic Eisenstein cubic** ($\Delta = -3200 = -2 \cdot 40^2$):
$$t^3 + 5t - 10 = 0, \qquad t = \sqrt[3]{5 + \frac{20}{9}\sqrt{6}} + \sqrt[3]{5 - \frac{20}{9}\sqrt{6}} = 1.423318344753072\dots$$

1. **Both 5-Isogenous Conductor-50 Elliptic Factors of `Jac(Bring) ≅ E_{5τ₀}³ × E_{τ₀}` Share the Exact Same 2-Torsion Cubic Field `ℚ(t)` (`bring_weierstrass_e1_jB_exact`, `bring_weierstrass_e1_jA_exact`):**
   - $E_{5\tau_0}$ ($j_B = -25/2$, $u_B = 25/3481$): $e_1 = \dfrac{3t^2 + 10}{118}$.
   - $E_{\tau_0}$ ($j_A = -121945/32$, $u_A = 121945/177241$): $e_1 = \dfrac{87t^2 + 174t + 290}{842}$.
2. **All 7 `S_5`-Orbits of the 136 Even Genus-4 Bring Riemann Theta Constants (`Ω_B = τ_0 M`) Have Exact Closed-Form Polynomial Formulas in `t` (Verified to `3.34 × 10⁻¹¹⁴` Against the 16-Term Hadamard Sum):**
   - `orb_1` (`mult = 1`): $r_{\mathbf{1}}^4 = 1$.
   - `orb_5` (`mult = 5`, purely real): $r_{\mathbf{5}} = \dfrac{t(3 - t)}{10} = 0.224411992375\dots$ (exact minimal cubic $25 r_{\mathbf{5}}^3 - 25 r_{\mathbf{5}}^2 + 40 r_{\mathbf{5}} - 8 = 0$, post-hoc `+0.12σ` vs PDG direct $|V_{us}|$), $r_{\mathbf{5}}^4 = \dfrac{13t^2 - 78t + 85}{125}$.
   - `orb_30` (`mult = 30`, purely imaginary): $|r_{\mathbf{30}}|^2 = \dfrac{-t^2 + 5t + 10}{25}$, $r_{\mathbf{30}}^4 = |r_{\mathbf{30}}|^4 = \dfrac{32\,t}{125}$.
   - `orb_10b` (`mult = 10`, purely real): $r_{\mathbf{10b}}^2 = \dfrac{2t^2 + 5t + 15}{25}$, $r_{\mathbf{10b}}^4 = \dfrac{13t^2 + 18t + 85}{125}$.
   - `orb_60` (`mult = 60`, complex in $\mathbb{Q}(t, \sqrt{-2})$): $r_{\mathbf{60}}^4 = \dfrac{-16t}{125} \pm i\sqrt{2}\dfrac{6t^2 + 18t + 20}{125}$, $|r_{\mathbf{60}}|^4 = \dfrac{8(t^2 - t + 10)}{125}$.
   - `orb_20` (`mult = 20`, complex): $r_{\mathbf{20}}^4 = \dfrac{-13t^2 - 18t + 40}{250} \pm i\sqrt{2}\dfrac{63t^2 - 227t + 210}{2000}$, $|r_{\mathbf{20}}|^4 = \dfrac{3t^2 - 7t + 10}{125}$.
   - `orb_10a` (`mult = 10`, complex): $r_{\mathbf{10a}}^4 = \dfrac{-13t^2 + 78t + 40}{250} \pm i\sqrt{2}\dfrac{351t^2 + 637t + 1170}{2000}$, $|r_{\mathbf{10a}}|^4 = \dfrac{8(3t^2 + 4t + 20)}{125}$.
3. **Exact Frobenius / Riemann Quartic `S_5`-Orbit Identities & Genus-4 136-Sum Rule (All Proved in Pure `[CommRing R]` Lean, Verified Directly Across All 136 Characteristics to `4.13 × 10⁻¹¹³`):**
   - $\theta_{\mathbf{10b}}^4 = \theta_{\mathbf{5}}^4 + 3\,\theta_{\mathbf{30}}^4$
   - $\theta_{\mathbf{60}}^4 + \overline{\theta_{\mathbf{60}}}^4 + \theta_{\mathbf{30}}^4 = 0$, $\qquad \theta_{\mathbf{20}}^4 + \overline{\theta_{\mathbf{20}}}^4 + \theta_{\mathbf{10b}}^4 = \theta_{\mathbf{1}}^4$, $\qquad \theta_{\mathbf{10a}}^4 + \overline{\theta_{\mathbf{10a}}}^4 + \theta_{\mathbf{5}}^4 = \theta_{\mathbf{1}}^4$
   - $16|\theta_{\mathbf{20}}|^4 + 9|\theta_{\mathbf{30}}|^4 + 6|\theta_{\mathbf{60}}|^4 = 4|\theta_{\mathbf{10a}}|^4$
   - $\displaystyle\sum_{m \in \mathcal{E}_{136}} \theta_m(0, \Omega_B)^4 = 16\,\theta_{\mathbf{1}}(0, \Omega_B)^4 = 2^4\,\theta_{\mathbf{1}}(0, \Omega_B)^4$.

---

## Pillar 2 — Klein Octahedral `X(4)` `j`-Invariant Map & Zero-Fit 13-Arm `q = 1 → q₀` Bring `E_{50a}` Deformation Census (`selected = "none"`)

1. **Exact Octahedral `X(4)` `j`-Invariant Pullback (`cayley_octahedral_j_invariant_pullback`, `_rhombic_hodge_invariant`):**
   Every rational skew-Cayley step $a$ maps onto Klein's octahedral `X(4)` modular $j$-function:
   $$a^4(1 - a^4)^4\,j(a) = 16\,(1 + 14a^4 + a^8)^3, \qquad j(i a) = j(-a) = j(a).$$
   Evaluated at Bring's $E_{50a}$ vs QOU `#21750`/`#21764` steps:
   - Bring $a_B = 0.106546 \implies j = 124{,}893.39$; Bring $a_A = 0.029774 \implies j = 20{,}360{,}637.06$ (ratio $163.02$).
   - QOU `#21764` $a_e$ (`PMNS_G`) $= 0.103964 \implies j = 137{,}697.17$; `PMNS_A` $a_e = 0.098679 \implies j = 169{,}478.74$; `#21750` $a_d = 0.109532 \implies j = 111{,}901.66$; $a_\nu = a_u = 0.032421 \implies j = 14{,}482{,}885.44$ (ratio $j(a_u)/j(a_d) = 129.42$).
2. **PMNS Sub-`0.55σ` Closure vs Honest Structural CKM Obstruction (All 13 Canonical Arms, `selected = "none"`):**
   - **PMNS closes inside `≤ 0.54σ–0.70σ` (all 3 angles, BOTH octants, zero `C_5` phase, zero fit)** directly from Bring's `E_{50a}` Jacobi-Cayley steps under Worker 6's discrete-chart half-density Jacobian $J(\tau_0) = \sqrt{(1 - q_0^{-1})/\ln q_0} = 0.974473$ (`D03` unimodular `(J a_B, a_A/J)`: **Lower `max|z| = 0.55σ`** with `s13 = 0.021920 (-0.052σ)`, **Upper `max|z| = 0.54σ`** with `s13 = 0.021976 (+0.045σ)`, `s12 = 0.30156 (-0.54σ)`, `s23 = 0.55367 (-0.49σ IC24)`; `D02` uniform: `≤ 0.65σ–0.70σ`) OR isogeny-preserving (`4 t'_A t'_B = 5`) $[2]_{q_0}/2$ modulus scaling (`D06`: `≤ 0.63σ–0.70σ`).
   - **Honest CKM Obstruction:** NO single uniform or isogeny-preserving canonical $q_0$-deformation of Bring's $(t_B, t_A)$ simultaneously closes CKM $(|V_{us}|, |V_{cb}|, |V_{ub}|, \sin 2\beta)$ inside $1\sigma$, because Bring's $q = 1$ step ratio $a_A/a_B = 0.2794$ is $5.6\%$ steeper than QOU's $H_5(q_0)$ Jucys–Murphy ratio $a_u/a_d = 1/(q_0[3]_{q_0}) = 0.2960$ and lacks `#21750`'s unimodular-cup lift $c_u/a_u = q_0/2$.
