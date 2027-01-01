# Preregistration — Native Pion-Cloud & $a_1$-Meson Axial Dressing of `K3`, MuCap $g_P$ / $\Lambda_S$, and Superallowed $\delta_{\mathrm{NS}}$ / Cabibbo-Angle-Anomaly Audit

- **Date:** 2026-12-30
- **Status:** PREREGISTERED (committed prior to probe execution and witness generation)
- **Workitems addressed:** `qou-d0g1`–`qou-d0g4` (`F41`–`F44`, ALL OPEN, `fake_retirements = 0`)
- **Anti-fit & Honesty Protocol:** `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `q0Anchor = "proton"`, dual-engine certification (`python-flint` `arb` `120` dps + `mpmath` `110` dps, `85` output dps, agreement `< 1e-80`), `0` raw `float` literals, `0` SymPy defects, strict Tier-1 vs Tier-2 quarantine.

## 1. Upstream Inputs (Frozen, Zero New Fitting)
All inputs come strictly from existing committed QOU witnesses and exact algebraic expressions in `q0_proton` (experimental/lattice values live strictly inside `comparison_boundary`):
1. `q0_proton`, `m_p_GeV`, `alpha_over_4pi`, `one_minus_alpha_s_over_pi`, and `arm0_baseline_sharp_mp_sector5` from `computations/probes/low-q2-f3-chiral-vmd-probe.witness.json`.
2. `K_beta_s`, `delta_out_sirlin_model`, `f_sym_total` (`cottingham_A1_bare_qou_alpha`), and `wilkinson1982_recoil_wm_shift` from `computations/probes/beta-symbolic-f-and-finite-rg-probe.witness.json`.
3. `K_self_dual = [2]_q - 2` and `arm4_qdim_plus_mpi2` (`m_rho^Koszul = 775.311 MeV`) from `computations/standard_model/self-dual-meson-koszul-squared-mass.witness.json` (`#21804`).
4. Exact 56-plet `SU(6) × SU(3)` nucleon pion weights `57 = 25 (Nπ) + 32 (Δπ)` from `computations/standard_model/su3-goldstone-cloud-and-f31-unit-weight-bridge.witness.json` (`#21807`).
5. Pure-QOU 13-emitter superallowed $0^+ \to 0^+$ table (`delta_Rp`, `delta_C`, `delta_ns_pauli`, `delta_ns_2b_proton_spec`) from `computations/standard_model/qou-fcc-delta-c-and-nuclear-weak-structure.witness.json`.
6. Frozen peer-PR inputs explicitly quarantined by provenance: `#21750` Unimodular-Cup $|V_{ud}| = 0.974347$, `#21815` bag-free $\phi$-dipole axial radius $r_A = 0.66722\;\mathrm{fm}$, and `#21818` W5 axial-vector partner $m_{a_1,\mathrm{W5}}^2 = m_p^2 + m_\rho^2$.

## 2. Preregistered Exact Stage-T2 Lean Theorems (`[CommRing R]`, `0 sorry`, `0` custom axioms)
In `folio/quantum-observable-universe/lean/QOU/StandardModel/PionAxialDressingMuCapGPAndSuperallowedDNSBridge.lean`:
1. **Native Pion-Cloud & $a_1$-Meson Axial Dressing (`qou-d0g1`):**
   - Exact self-dual Koszul shift `1 + K_{W,W^*} = [2]_q - 1 > 1` for all `1 < q`, and strict geometric ordering `g_A < g_A * (1 + K) < g_A / (1 - K)` for `0 < K < 1`, `0 < g_A`.
   - Exact PCAC $a_1(\text{W5})$–pion ordering `0 < m_π^2 / m_{a_1}^2 < m_π^2 / m_ρ^2 < 1` from `m_{a_1}^2 = m_p^2 + m_ρ^2`.
   - **Exact `SU(6)` Octet-Only Goldstone Sign Obstruction:** `g_A_oct = (1 - P_π) g_A + P_π (-1/9) g_A` satisfies `9 * (g_A - g_A_oct) = 10 * P_π * g_A > 0` (`g_A_oct < g_A` strictly!), proving algebraically that octet-only $N\pi$ loops strictly quench $g_A$ and decuplet $\Delta(1232)$ / $a_1(1260)$ mixing is strictly required to produce a positive lift.
2. **Exact Relativistic MuCap Singlet & Triplet Amplitudes + PCAC $g_P$:**
   - Exact cleared singlet amplitude `twoGS = 2M*((1 + 3β)g_V + (3 + β)g_A - β g_P) + (2 E_ν (1 + β) - 3 m_μ β) g_M` and triplet `m_F = -1` amplitude `twoGT = 2M*((1 + β)(g_V - g_A) + β g_P) - m_μ β g_M`.
   - Exact non-relativistic limits (`β = 0, E_ν = 0`: `g_V + 3 g_A` vs `g_V - g_A`), strict opposite monotonicity (`∂(twoGS)/∂g_P < 0 < ∂(twoGS)/∂g_A`), and PCAC axial-radius suppression (`g_P < g_P^{pole}`).
3. **Exact Superallowed $\delta_{\mathrm{NS}}$ Sign Dichotomy (`qou-d0g4`):**
   - For `Q_1 = [3]_q/[2]_q^2` (`1 - Q_1 = 1/[2]_q^2 = s_4^2 > 0`), quenching negative 2-body/Pauli `dNS_2b < 0` strictly increases `Ft`, quenching positive free-nucleon hadronic box `Box_had > 0` strictly decreases `Ft` (Gorchtein in-medium shift `-s_4^2 * Box_had < 0`), and the net shift is strictly negative iff `Box_had > -dNS_2b`.
4. **Honest `fake_retirements = 0` Conditional Premises:**
   - `NativePionAxialDressingPremise`, `MuCapWeakCapturePremise`, `SuperallowedDeltaNSQuenchingPremise` (zero global instances).

## 3. Preregistered Numerical Probe Arms (`selected = "none"`)
1. **Part 1 (Native QOU Axial Dressing of Bare `K3`):** `D0` bare `K3`, `D1` pure Tier-1 Koszul `1 + K_{W,W^*} = [2]_q - 1`, `D2` Koszul geometric `1/(1 - K_{W,W^*})`, `D3` PCAC $a_1(\text{W5})$ `1 + m_π^2/m_{a_1,\mathrm{W5}}^2`, `D4` PCAC $a_1(\text{W5})$ geometric, `D5` $a_1(q\text{-WSR})$, plus induced free-neutron $\tau_n$ (paired with Unimodular-Cup $|V_{ud}|$ & Koszul $\ln[3]_q$ $\Delta_R^V$) vs PDG 2024 `g_A = 1.2754(13)` and bottle `878.4(5) s`.
2. **Part 2 (MuCap $g_P$ & $\Lambda_S, \Lambda_T$):** Exact relativistic 85-dps `g_P(Q_0^2)`, `Lambda_S`, and `Lambda_T` across `{K3 bare, D1 Koszul, D3 a_1-PCAC} × {r_A = #21815 φ-dipole 0.66722 fm, r_A = Weinberg √6 ħc/m_ρ}` with QOU $\Delta_R^V = 0.024530$ and CMS $R_{\mathrm{EW}} = 0.0282$, vs MuCap `g_P = 8.06(55)` and `Λ_S = 725.0(17.4) s⁻¹`.
3. **Part 3 (Superallowed $\delta_{\mathrm{NS}}$ & Cabibbo Angle Anomaly):** All 13 pure-QOU FCC emitters under `NS-0` (unquenched), `NS-1` ($Q_1$-quenched $\delta_{\mathrm{NS}}$), `NS-2` ($Q_1$-quenched 2-body only), `NS-3` ($Q_1$ + Gorchtein `-s_4^2 Box_had`), plus direct HT2020 Cabibbo Angle Anomaly shift against QOU's Unimodular-Cup + Koszul `ln[3]_q` target (`3068.38 s`).

## 4. Falsification & Non-Retirement Criteria
- Dual-engine (`python-flint` vs `mpmath`) discrepancy `< 1e-80`; SymPy defects `= 0`.
- All four workitems `qou-d0g1`–`qou-d0g4` remain **OPEN** (`fake_retirements = 0`).
