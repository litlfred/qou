# Preregistration: Double-Beta Decay Fourth-Power Axial Quenching (`2νββ`) and Zero-Fit `0νββ` Discovery Targets (`LEGEND-1000`, `nEXO`, `CUPID`, `CUORE`)

- **Date:** 2026-12-30
- **Branch:** `antigravity/w4-m8-double-beta-2nubb-0nubb-2026-12-30`
- **Epistemic Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.
- **Open Workitems (Honest Non-Retirement):** `qou-d0g1`–`qou-d0g4` (`F41`–`F44`) remain **OPEN**; this bridge proves exact Stage-`T2` `[CommRing R]` / `[LinearOrderedField F]` fourth-power quenching and `2ν/0ν` cancellation theorems and evaluates zero-fit 85-dps double-beta observables, explicitly quarantining Tier-2 continuum phase-space factors (`G_{2\nu}, G_{0\nu}`) and nuclear matrix elements (`M^{2\nu}, M^{0\nu}`) from Tier-1 QOU algebra.

## 1. Frozen Upstream Witnesses on `origin/main`

| Upstream Witness | Commit SHA | Role |
|---|---|---|
| `discrete-fcc-koszul-1u-quenching-d0g4-and-pure-beta-closure.witness.json` | `6cc1c00924d4` | Pure-QOU `q_0`, `s_4 = 1/[2]_q`, triple-identity bulk FCC/JW quenching `Q_1 = [3]_q/[2]_q^2 = 1 - s_4^2` (`#21821`) |
| `pion-axial-dressing-mucap-gp-and-superallowed-dns.witness.json` | `f970def628d6` | Pure-QOU free-nucleon axial couplings `D0` (`K3`), `D1` (Koszul), `D3` (`a_1(W5)`-PCAC) (`#21826`) |
| `light-top-quark-and-neutrino-mass-bridge.witness.json` | `a6e4940d134f` | Pure-QOU zero-`N40`, zero-`C_5`, zero-cancellation normal-ordering `m_{ββ}` arms (`#21770`) |
| `hodge-dual-pmns-and-baryon-pion-cloud-bridge.witness.json` | `499798ae8bda` | Pure-QOU zero-`C_5` Hodge-Cup PMNS electron-row weights `|U_{ei}|^2` (`#21822`) |
| `double-beta-phase-space-bridge.witness.json` | `ba850b071dc3` | QOU point-charge Dirac–Coulomb `G_{2\nu}^{\mathrm{Dirac}}` & Kotila–Iachello `G_{2\nu}^{\mathrm{KI12}}` for `76Ge, 82Se, 100Mo, 130Te, 136Xe` |
| `qou-fcc-delta-c-and-nuclear-weak-structure.witness.json` | `424ced9b4934` | QOU FCC closure NMEs `M_{0\nu}^{jj}` and `M_{0\nu}^{SU(4)}` for `76Ge, 100Mo, 130Te, 136Xe` |
| `quantum-metrology-and-alpha-recoil-bridge.witness.json` | `d10250aef6b0` | QOU electron mass `m_e` (`#18978`) |

## 2. Exact Mathematical Claims & Lean Stage-`T2` Targets (`DoubleBetaFourthPowerQuenchingAnd0nuDiscoveryBridge.lean`)

1. **`fourth_power_difference_factorization` (`[CommRing R]`):** $b^4 - a^4 = (b - a)(b + a)(b^2 + a^2)$.
2. **`fourth_power_strict_mono_pos` (`[LinearOrderedField F]`):** $0 < a < b \implies 0 < a^4 < b^4$ and $b^{-4} < a^{-4}$.
3. **`q_bulk_fourth_power_triple_identity` (`[CommRing R]`):** Whenever $q_2 s_4 = 1$ and $q_3 + 1 = q_2^2$, $q_2^8 (1 - s_4^2)^4 = q_3^4$, yielding the exact cleared half-life lengthening identity $q_3^4 T_{\mathrm{quenched}} = q_2^8 T_{\mathrm{bare}}$ for $Q_1 = [3]_q / [2]_q^2 = 1 - s_4^2$.
4. **`double_beta_fourth_power_quenching_hierarchy` (`[LinearOrderedField F]`):** For $q_2 > 2$, defining $s_4 = 1/q_2$, $q_{\mathrm{bulk}} = 1 - s_4^2$, $q_{\mathrm{surf}} = 1 - s_4^2/2 = (1 + q_{\mathrm{bulk}})/2$, and $q_{\mathrm{bulk2}} = q_{\mathrm{bulk}}^2$:
   $$\frac{81}{256} < q_{\mathrm{bulk}}^4 < q_{\mathrm{surf}}^4 < 1, \quad q_{\mathrm{bulk2}}^4 < q_{\mathrm{bulk}}^4, \quad \text{and} \quad 1 < q_{\mathrm{surf}}^{-4} < q_{\mathrm{bulk}}^{-4} < \frac{256}{81} < q_{\mathrm{bulk2}}^{-4}.$$
5. **`zeronu_majorana_master_cleared_identity` & Cancellation Laws (`[CommRing R]`):** From cleared $T_{1/2}^{0\nu} G_{0\nu} (g_A^{\mathrm{eff}})^4 M_{0\nu}^2 m_{\beta\beta}^2 = m_e^2$:
   - Exact quenching lengthening: $q^4 T_{1/2}^{0\nu}(q g_A) = T_{1/2}^{0\nu}(g_A)$.
   - Exact universal isotope-ratio cancellation: $T_1 G_1 M_1^2 = T_2 G_2 M_2^2$ (both $(g_A^{\mathrm{eff}})^4$ and $m_{\beta\beta}^2$ cancel).
   - Exact $2\nu/0\nu$ axial-coupling cancellation (for equal $g_A^{\mathrm{eff}}$): $T_{1/2}^{0\nu} G_{0\nu} M_{0\nu}^2 m_{\beta\beta}^2 = T_{1/2}^{2\nu} G_{2\nu} M_{2\nu}^2 m_e^2$, and momentum-transfer mismatch $g_A^{0\nu} = r g_A^{2\nu}$ enters strictly as $r^4$.
   - Exact Majorana/NME envelope monotonicity: $T(M_{\mathrm{hi}}, m_{\mathrm{hi}}) \le T(M, m) \le T(M_{\mathrm{lo}}, m_{\mathrm{lo}})$.
6. **Zero-global-instance honesty premises:** `DoubleBetaQuenchingPremise`, `ZeroNuNMEAndPhaseSpacePremise`.

## 3. Preregistered Arms (`selected = "none"`, ZERO fits) & Quantitative Benchmarks

- **Axial coupling × quenching matrix:** `{D0 K3 bare, D1 Koszul, D3 a1(W5)-PCAC} × {Q0 unquenched (q=1), Q_surf (1 - s_4^2/2 = 0.87635), Q_bulk (Q1 = [3]_q/[2]_q^2 = 0.75270), Q_bulk2 (Q1^2 = 0.56656)}`.
- **Part 2 (`2νββ` 6-isotope benchmark):** `${}^{48}\mathrm{Ca}, {}^{76}\mathrm{Ge}, {}^{82}\mathrm{Se}, {}^{100}\mathrm{Mo}, {}^{130}\mathrm{Te}, {}^{136}\mathrm{Xe}` against Barabash (2020) `Universe 6, 159` experimental $T_{1/2}^{2\nu}$, Kotila–Iachello (2012) `G_{2\nu}^{\mathrm{KI12}}` + QOU Dirac–Coulomb `G_{2\nu}^{\mathrm{Dirac}}`, and Suhonen (2017) `Front. Phys. 5:55` Table 1 empirical shell-model $g_A^{\mathrm{eff}}$ benchmarks.
- **Part 3 (`0νββ` discovery targets):** `${}^{76}\mathrm{Ge}` (`LEGEND-1000`), `${}^{136}\mathrm{Xe}` (`KamLAND-Zen 800` / `nEXO`), `${}^{100}\mathrm{Mo}` (`CUPID`), `${}^{130}\mathrm{Te}` (`CUORE`) using `#21770` zero-cancellation NO arms (`F3_markov_m1_zero`, `F3_markov_m1_over_m2_q3inv2`, `F3_markov_geometric_seesaw_ladder`) × `{Hodge_Cup_A_upper, Hodge_Cup_G_lower}` × QOU FCC closure NMEs (`M_{jj}`, `M_{SU(4)}`) × Kotila–Iachello `G_{0\nu}` (Tier-2 quarantined).

## 4. Preregistered Falsification Assertions (All Must Pass at 85+ dps)

1. `sympy_stage_t2_zero_defects`: All exact polynomial Stage-`T2` defects equal `0`.
2. `dual_engine_flint_mpmath_certified`: Dual `python-flint` (120 dps) vs `mpmath` (110 dps) max abs diff `< 1e-80` and max FLINT ball radius `< 1e-80`.
3. `fourth_power_quenching_hierarchy_exact`: `81/256 < Q1^4 < q_surf^4 < 1` and `1 < q_surf^{-4} < Q1^{-4} < 256/81 < Q1^{-8}` with `Q1^4 = ([3]_q/[2]_q^2)^4` matching `(1 - s_4^2)^4` to `< 1e-100`.
4. `twonu_effective_nme_and_gA_bench`: `D3 × q_surf` matches Wilkinson/Suhonen fundamental nuclear-medium `q_F = 0.88` within `1%` (`q_surf = 0.87635`), `D3 × Q1 = 0.9602` matches full-space `pf`-shell (`48Ca`) & Horoi `A = 130–136` `g_A^{eff}` (`0.94–0.98`) within `3%`, and all 6 isotopes reproduce Barabash (2020) `|M_{2\nu}^{eff}|` under `G_{2\nu}^{KI12}` to `< 2%`.
5. `zeronu_all_NO_windows_clear_current_limits`: Every zero-fit QOU normal-ordering `T_{1/2}^{0\nu}` prediction across all 4 isotopes, all `#21770` NO arms, and all quenching arms strictly exceeds current 90% CL experimental limits (`KamLAND-Zen 800 > 3.8e26 yr`, `GERDA/LEGEND > 1.8e26 yr`, `CUORE > 3.8e25 yr`).
6. `zeronu_exact_isotope_and_2nu_0nu_cancellations`: Isotope-ratio cancellation residual and `2\nu/0\nu` `g_A^4` cancellation residual both `< 1e-100`.
7. `anti_fit_and_honest_non_retirement`: `selected == "none"`, `fitted_parameters == 0`, `fake_retirements == 0`, all `qou-d0g1`–`qou-d0g4` OPEN.
