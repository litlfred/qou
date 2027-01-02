# Preregistration — Photon-Twisted Koszul Complex on $H_3(q)$ & $V \oplus W^*$ (`qou-d0g2`, `qou-d0g3`) + Bar-Parity Selection (`K3` vs `K4`) & Generic Spin-$j$ Pullback (`qou-d0g1`)

- **Date:** 2026-12-30
- **Status:** PREREGISTERED (committed prior to probe execution and witness generation)
- **Workitems addressed:** `qou-d0g1` (`F41`), `qou-d0g2` (`F42`), `qou-d0g3` (`F43`)
- **Anti-fit & Honesty Protocol:** `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `q0Anchor = "proton"`, dual-engine certification (`python-flint` `arb` + `mpmath` at `110` working dps, `85` output dps, agreement `< 1e-80`), `0` raw `float` literals, `0` SymPy defects.

## 1. Upstream Inputs (Frozen, Zero New Fitting)
All inputs are drawn strictly from existing committed QOU witnesses (zero external PDG/lattice values enter any prediction; experimental/lattice values live strictly inside `comparison_boundary`):
1. `q0_proton`, `alpha_em_qou`, `m_p_GeV`, `alpha_s_2loop_at_mp`, `Delta_R_V` sharp-$m_p$ Sector-5 baseline (`0.02397644...`) from `computations/probes/low-q2-f3-chiral-vmd-probe.witness.json` and `computations/probes/beta-symbolic-f-and-finite-rg-probe.witness.json`.
2. `f_sym_cottingham_A1`, `delta_rec_wm`, and `g_A_covariant_shared = (5/3) * [3]_q / [2]_q^2` from `computations/probes/beta-symbolic-f-and-finite-rg-probe.witness.json`.
3. Pure-Tier-1 `K3 = [2]_q / ([2]_q + [3]_q^2)` and `K4 = p / (1 + [2]_q^2)` definitions (algebraic functions of `q0_proton` alone).

## 2. Preregistered Exact Stage-T2 Lean Theorems (`[CommRing R]`, `0 sorry`, `0` custom axioms)
In `folio/quantum-observable-universe/lean/QOU/StandardModel/PhotonTwistedKoszulGammaWBoxAndSpinJBarParityBridge.lean`:
1. **Generic Spin-$j$ ($n = 2j$) Pullback (`qou-d0g1`):**
   - Bar-even quantum integers `qInt q p n` (`qInt p q n = qInt q p n`), shift identities `q * [n+1]_q = q^(n+1) + [n]_q` and `p * [n+1]_q = p^(n+1) + [n]_q`.
   - Exact CG norm sum `q^(n+1) + p * [n+1]_q = [n+2]_q` on `0 → V_{j-1/2} → V_{1/2} ⊗ V_j → V_{j+1/2} → 0`.
   - Exact coproduct-invariant covariant axial flip `-[n]_q / [n+2]_q` (cleared numerator/denominator over `[CommRing R]`, specializing to `0` at $n=0$ and `-1/[3]_q` at $n=1$).
   - Exact generic quenching law `[n+2]_q * Q_A + [2]_q * [n+1]_q * P_L = [n+2]_q`, scalar-axial sum rule `[2]_q * [n+1]_q * (1 - g_S) = 2 * [n+2]_q * (1 - Q_A)`, and strict hierarchy `g_S < Q_A < 1` for all `n : ℕ`, `1 < q`, `0 < P_L`.
2. **Exact Bar-Parity Selection Dichotomy (`K3` vs `K4`, `qou-d0g1`):**
   - `K3 = [2]_q / ([2]_q + [3]_q^2)` is strictly bar-even (`K3(p, q) = K3(q, p)`).
   - `K4 = p / (1 + [2]_q^2)` is strictly bar-asymmetric with cleared bar defect `(1 + [2]_q^2) * (K4_bar - K4) = q - p = h_q > 0`, forcing `K4 < K4_bar` strictly for all `1 < q`.
3. **Photon-Twisted Koszul Complex on $H_3(q)$ & Unimodular Charge Unification (`qou-d0g2` & `qou-d0g3`):**
   - Exact 2×2 realization (4-tuple over `[CommRing R]`, zero `Matrix` imports) of `σ₀, σ₁, V_γ = σ₀ σ₁⁻¹` on the `(2,1)` hook block of $H_3(q)$ satisfying braid relation, Hecke quadratics, `V_γ² + (1 + h²) V_γ + I = 0`, and cubic `(V_γ - 1)(V_γ² + (1 + h²) V_γ + 1) = 0` across `(3)`, `(1,1,1)`, `(2,1)`.
   - Exact photon-twisted Koszul determinant shift: `det_{(2,1)}(1 - t V_γ) - (1 - t)^2 = [3]_q * t` for all `t : R` (linear in `t`, bar-even, `= [3]_q` at `t = 1` vs `0` on neutral `(3)`/`(1,1,1)` blocks).
   - Exact Borromean proton-core factorization: `I + V_γ + V_γ² = -h² V_γ`, `I - V_γ³ = -h² V_γ (I - V_γ)`, and `det_{(2,1)}(I - V_γ³) = h⁴ [3]_q`.
   - Unimodular `Λ⁵(V ⊕ W*) ≅ 1` charge unification (`18×`-cleared): proton pairwise Coulomb `= 0`, neutron pairwise Coulomb `= -1/3`, `Δ_{np}(∑ Q_i²) = Δ_{np}(∑_{i<j} Q_i Q_j) = -(Q_u + Q_d) = -2 Q^{(0)} = -1/3`, and `Δ_{np}(Q_N²) = -6 Q^{(0)} = -c_{ax} = -1`.
4. **Discrete $q_0$-Filtration Rung Algebra & Honest `fake_retirements = 0` Premises:**
   - Linear rung additivity, strict monotonicity in `K_IR`, multiplicative vs linear finite-product excess (`∏ (1 + δ_k) - 1 ≥ ∑ δ_k`), and three zero-global-instance conditional premises (`SpinJBarParityAxialPremise`, `DiscreteGammaWBoxFiltrationPremise`, `PhotonTwistedKoszulEMSelfEnergyPremise`).

## 3. Preregistered Numerical Probe Arms (`selected = "none"`)
1. **Part 1 (`qou-d0g1`):** Evaluate `K3`, `K4`, `K4_bar` (`P_L`, `Q_A`, `g_A`, pulls vs FLAG 2024 `1.263 ± 0.010` & PDG 2024 `1.2754 ± 0.0013`) and generic spin-$j$ table for `n = 1..6`.
2. **Part 2 (`qou-d0g2`):** Starting from the sharp-$m_p$ Sector-5 baseline `Delta_R^V(0)` with prefactor `pref = (alpha / (4*pi)) * (1 - alpha_s(m_p)/pi)`, evaluate:
   - `arm_d0_sharp_mp`: `I = 0` (baseline);
   - `arm_d1_koszul_det_ln_q3`: `I = ln(det_{(2,1)}(1 - V_γ)) = ln([3]_{q_0})`;
   - `arm_d2_discrete_k3_rungs`: `K_IR = 3` rungs (`I = 6 ln q_0`, additive & multiplicative);
   - `arm_d3_discrete_k4_rungs`: `K_IR = 4` rungs (`I = 8 ln q_0`, additive & multiplicative);
   - `arm_d4_discrete_k5_rank5_rungs`: `K_IR = 5 = rank(V ⊕ W*)` rungs (`I = 10 ln q_0`, additive & multiplicative);
   - `arm_d5_discrete_k6_dimH3_rungs`: `K_IR = 6 = dim(H_3)` rungs (`I = 12 ln q_0`, additive & multiplicative);
   - Comparison-only continuum VMD/Reeb reference arms (`ln 3`, `2 ln q_0 + 1` from `#18907`) and pulls vs Seng et al. (2018) `0.02467 ± 0.00022`, Cirigliano et al. (2023) `0.02426 ± 0.00032`, Ma et al. (2024 Lattice) `0.02439 ± 0.00019`.
3. **Part 3 (`qou-d0g3`):** Evaluate four zero-parameter photon-twisted Koszul `Δm_{np}^{EM}` arms (`selected = "none"`):
   - `arm_em1_bare_1loop`: `-(alpha / (2*pi)) * m_p`;
   - `arm_em2_koszul_p0_shift`: `-p_0 * (alpha / (2*pi)) * m_p`;
   - `arm_em3_koszul_weisskopf_valence`: `-(alpha / (4*pi)) * m_p * (ln([3]_{q_0}) + 1/2)`;
   - `arm_em4_borromean_algebraic_zero_pi`: `-alpha * m_p * h_0^2 * [3]_{q_0}` (explicitly flagging its `O(h^2) → 0` classical limit as `q → 1`);
   and compare against Borsanyi et al. (2015 BMW) `-1.00 ± 0.16 MeV`, Gasser & Leutwyler (1982) `-0.76 ± 0.30 MeV`, and Walker-Loud et al. (2012) `-1.30 ± 0.47 MeV`.

## 4. Falsification & Non-Retirement Criteria
- Dual-engine (`python-flint` vs `mpmath`) discrepancy must be `< 1e-80` across all reported quantities.
- All SymPy algebraic defect checks must equal `0`.
- `qou-d0g1`, `qou-d0g2`, and `qou-d0g3` remain **OPEN** (`fake_retirements = 0`) pending microscopic dynamical derivation of the homological matching weights from QOU's scattering/self-energy amplitudes.
