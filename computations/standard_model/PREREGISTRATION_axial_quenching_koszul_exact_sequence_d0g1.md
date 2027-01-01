# Preregistration: Coupled `(V_spinor, W_quark)` Exact Sequence & Pure $U_q(\mathfrak{sl}_2)$ Derivation of Axial Quenching (`qou-d0g1` / `F41`)

- **Date:** 2026-12-30
- **Workitem:** `qou-d0g1` (`F41`) — Derive $g_A$ lower-component quenching $Q_A = 1 - \frac{4}{3}P_L$ and algebraic lower fraction $P_L$ without the imported 3+1D spherical MIT/Borromean cavity boundary condition.
- **Branch:** `antigravity/qou-d0g1-axial-koszul-exact-sequence-2026-12-30`
- **Anchor:** `q0Anchor = "proton"` (`q_0 = q_at(110)`)
- **Anti-fit & epistemic contract:** `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`. Zero 3D spherical MIT bag boundary conditions, zero external PDG/FLAG inputs upstream, zero global Lean instances on any dynamical premise (`AxialKoszulExactSequencePremise` isolates the remaining dynamical weight-selection premise cleanly, keeping `qou-d0g1` / `F41` honestly open until substrate dynamics uniquely selects among the homological $K_0$ weights).
- **Precision contract:** `WORK_DPS = 110`, `OUT_DPS = 85`, dual-engine `python-flint` (`flint.arb`) + `mpmath` (`< 1e-80`), exact `SymPy` (`0` defects), zero raw float64 in witness, zero float literals in probe source.
- **Lean 4.35.0 contract:** Pure Stage-T2 (`{R : Type*} [CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0` global instances, `0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`, `0` `Matrix`, `0` `Module`, `0` `Classical`, `0` `noncomputable`, `0` empirical floats) in `folio/quantum-observable-universe/lean/QOU/StandardModel/AxialQuenchingKoszulExactSequenceBridge.lean`, registered in `QOU.lean`, locally compiled green on Lean `v4.35.0` with `lean-best-practices-lint` `0/0/0`.

---

## Core Mathematical Theorems (Pure Tier-1 / Stage-T2 Algebra)

1. **Pure $U_q(\mathfrak{sl}_2)$ Derivation of the $q$-Deformed Axial Quenching Law (ZERO 3D spherical harmonics):**
   On the canonical $U_q(\mathfrak{sl}_2)$ short exact sequence $0 \to X_{\mathrm{lower}} \to V_{1/2} \otimes V_1 \to V_{3/2} \to 0$, the weight-$m = +\tfrac{1}{2}$ kernel vector $X_{\mathrm{lower}} = \ker(\Delta E : V_{1/2} \otimes V_1 \to V_{3/2})$ has exact squared Clebsch–Gordan weights $w_\uparrow = q^2$ and $w_\downarrow = q^{-1}[2]_q = 1 + q^{-2}$ summing to $w_\uparrow + w_\downarrow = [3]_q$. The covariant axial operator $Z = \mathrm{diag}(q^{-1}, -q)$ (`NucleonCovariantAxial.lean`, $\mathrm{tr}_q(Z) = 0$) has normalized expectation value:
   $$\frac{\langle Z \rangle_{X_{\mathrm{lower}}}}{Z(\uparrow)} = \frac{q^2 q^{-1} + (1 + q^{-2})(-q)}{[3]_q q^{-1}} = -\frac{1}{[3]_q},$$
   identically invariant under the opposite coproduct ($q \leftrightarrow q^{-1}$), reducing to the exact classical Dirac spin-orbit flip $-1/3$ at $q = 1$.
   Therefore, for ANY coupled short exact sequence $0 \to X_{\mathrm{lower}} \to V \otimes X \to X_{\mathrm{upper}} \to 0$ with additive $K_0$ weights $P_U + P_L = 1$:
   $$[3]_q\,Q_A^{(q)} + [2]_q^2\,P_L = [3]_q \qquad\Big(Q_A^{(q)} = 1 - \frac{[2]_q^2}{[3]_q}\,P_L\Big),$$
   and together with the scalar charge $g_S = P_U - P_L = 1 - 2 P_L$:
   $$[2]_q^2\,(1 - g_S) = 2 [3]_q\,(1 - Q_A^{(q)}) = 2 [2]_q^2\,P_L.$$

2. **Coupled $(V_{\text{spinor}}, W_{\text{quark}})$ Homological $K_0$ Candidate Weights for $P_L(q_0)$ (`selected = "none"`, ZERO 3D cavity BC):**
   Using ONLY QOU's discrete braid/representation dimensions ($r_V = 2, [2]_q = q + q^{-1}$; $r_W = 3, [3]_q = q^2 + 1 + q^{-2}$; $p = q^{-1}$; and `mirror_fixed_unique` 50/50 diquark equipartition):
   - **Arm K1:** `mirror_fixed_unique` equipartition (`1/2`) $\times$ $0 \to V_{1/2} \to V_{1/2} \otimes V_1 \to V_{3/2} \to 0$ kernel weight ($1/[3]_q$): $P_L^{\mathrm{K1}} = \frac{1}{2[3]_q}$.
   - **Arm K2:** Quantum-traced $V$-strand $\times$ $W$-kernel weight: $P_L^{\mathrm{K2}} = \frac{1}{[2]_q [3]_q}$.
   - **Arm K3:** Coupled $(V, W)$ augmentation kernel weight $\dim_q(V) / (\dim_q(V) + \dim_q(W^{\otimes 2}))$: $P_L^{\mathrm{K3}} = \frac{[2]_q}{[2]_q + [3]_q^2}$.
   - **Arm K4:** Coupled Koszul $p$-graded augmentation ratio ($p = q^{-1}$): $P_L^{\mathrm{K4}} = \frac{p}{1 + [2]_q^2}$.
   - **Arm K5:** Exact $N$-spectral `up` ($J = 1$) channel weight $[3]_q / [2]_q^2$ under the $q$-deformed law: $P_L^{\mathrm{K5}} = \frac{[3]_q}{[2]_q^4}$ ($Q_A^{(q)} = [3]_q/[2]_q^2$).

3. **Exact Strict Ordering & Algebraic Bracket Across All Five $K_0$ Arms:**
   Proved unconditionally over `[LinearOrder R] [IsStrictOrderedRing R]` for all $1 < q$:
   $$P_L^{\mathrm{K2}} < P_L^{\mathrm{K1}} < P_L^{\mathrm{K3}} < P_L^{\mathrm{K5}},$$
   and hence strictly opposite ordering on $g_A^{(q)} = G_{\mathrm{cov}}(q)\,Q_A^{(q)}$.

4. **Honest Homological Boundary (`AxialKoszulExactSequencePremise`, `fake_retirements = 0`):**
   Isolates the selection of which coupled $(V, W)$ exact sequence weight $P_L$ is realized by substrate dynamics in a zero-global-instance Lean structure. Evaluates both $g_A^{(q)}$ vs FLAG 2024 (`1.2630 ± 0.0100`) / PDG (`1.2754 ± 0.0013`) and the implied cavity-free scalar charge $g_S = 1 - 2 P_L$ (2-loop QCD RG evolved to 2 GeV) across all 5 arms.

---

## Preregistered Falsifiable Assertions (8)
1. `stage_t2_sympy_identities_zero_defects`: All 8 exact SymPy algebraic identities matching `AxialQuenchingKoszulExactSequenceBridge.lean` have `0` defects.
2. `dual_engine_flint_vs_mpmath_below_1e80`: Max `flint.arb` radius and max `|flint - mpmath|` `< 1e-80`.
3. `uq_sl2_coproduct_invariance_exact`: Standard and opposite coproduct $X_{\mathrm{lower}}$ covariant axial ratios both equal `-1 / [3]_{q_0}` to `< 1e-100`.
4. `q_deformed_axial_and_scalar_sum_rules_exact`: Cleared residuals of `[3]_q Q_A^{(q)} + [2]_q^2 P_L = [3]_q` and `[2]_q^2 (1 - g_S) = 2 [3]_q (1 - Q_A^{(q)})` `< 1e-100` across all 5 arms.
5. `all_five_k0_arms_collapse_axial_gap_10x_and_bracket_flag_pdg`: All 5 pure-postulate $K_0$ arms collapse the static covariant `+30.65%` axial residual by `> 10×`, strictly obey `P_L^K2 < P_L^K1 < P_L^K3 < P_L^K5`, and bracket BOTH FLAG 2024 (`1.2630`) and PDG (`1.2754`) with zero 3D spherical cavity BC.
6. `coupled_vw_k3_and_k4_within_0p5_sigma_flag2024`: Coupled $(V, W)$ arms `K3` (`[2]/([2]+[3]^2)`) and `K4` (`p/(1+[2]^2)`) both land within `< 0.5σ` of FLAG 2024 `1.2630 ± 0.0100` without any 3D cavity BC.
7. `zero_fake_retirements_and_selected_none`: `fitted_parameters == 0`, `selected == "none"`, `fake_retirements == 0`, `qou_d0g1_status == "open_dynamical_weight_selection_premise"`.
8. `zero_raw_float64_and_proton_anchor`: `q0Anchor == "proton"` and `raw_floats == 0`.
