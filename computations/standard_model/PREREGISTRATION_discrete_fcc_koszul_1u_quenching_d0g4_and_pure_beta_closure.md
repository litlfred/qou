# Preregistration — Pure-QOU Discrete FCC-Bond & Coupled-Koszul In-Medium Axial Quenching (`qou-d0g4`) + Bag-Free, VMD-Free, Cloudy-Bag-Free End-to-End Beta Closure

- **Date:** 2026-12-30
- **Status:** PREREGISTERED (committed prior to probe execution and witness generation)
- **Workitems addressed:** `qou-d0g4` (`F44`, OPEN) + unified closure across `qou-d0g1`–`qou-d0g4` (`F41`–`F44`, ALL OPEN, `fake_retirements = 0`)
- **Anti-fit & Honesty Protocol:** `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `q0Anchor = "proton"`, dual-engine certification (`python-flint` `arb` `120` dps + `mpmath` `110` dps, `85` output dps, agreement `< 1e-80`), `0` raw `float` literals, `0` SymPy defects.

## 1. Upstream Inputs (Frozen, Zero New Fitting)
All inputs are drawn strictly from existing committed QOU witnesses and exact algebraic expressions in `q0_proton` (zero external PDG/lattice/ENSDF numbers enter any QOU prediction; literature benchmarks live strictly inside `comparison_boundary`):
1. `q0_proton`, `m_p_GeV`, `alpha_over_4pi`, `one_minus_alpha_s_over_pi`, `alpha_s_2loop_at_mp`, and `arm0_baseline_sharp_mp_sector5` from `computations/probes/low-q2-f3-chiral-vmd-probe.witness.json`.
2. `K_beta_s`, `V_ud_star_3x3_skew_cayley`, `delta_out_sirlin_model`, `g_A_shared_g_qCG`, `lambda_star_qCG_born_dressed`, `f_sym_total` (`cottingham_A1_bare_qou_alpha`, `bare_endpoint_qou_alpha`), and `wilkinson1982_recoil_wm_shift` from `computations/probes/beta-symbolic-f-and-finite-rg-probe.witness.json`.
3. Benchmark 6-emitter composite half-lives (`3H, 14C, 60Co, 90Sr, 137Cs, 210Bi`) from `computations/probes/fcc-gamow-teller-halflife-selection-probe.witness.json`.
4. Exact tetrahedral Wigner-$9j$ bare single-particle `1u` log-residuals (`137Cs`, `90Sr`, `90Y`, `89Sr`: median `1.254 dex`, PR `#21754`) for side-by-side comparison against discrete FCC/Koszul quenching vs imported Landau–Migdal RPA (`qou-d0g4`).
5. Frozen downstream Tier-1/Tier-2 inputs from peer PRs (`#21750` Unimodular-Cup $|V_{ud}| = 0.974347$, `#21770` `m_d - m_u = 2.5902 / 2.5752 MeV`) explicitly tagged by provenance and quarantine tier.

## 2. Preregistered Exact Stage-T2 Lean Theorems (`[CommRing R]`, `0 sorry`, `0` custom axioms)
In `folio/quantum-observable-universe/lean/QOU/StandardModel/DiscreteFCCKoszul1uQuenchingAndPureBetaClosureBridge.lean`:
1. **Triple-Identity Pure-QOU Discrete In-Medium Axial Quenching (`qou-d0g4` / `F44`):**
   - Over any `[CommRing R]` with `q * p = 1` and bulk FCC/`N44` edge-share `s_4` (`[2]_q * s_4 = 1`), proves that three independent discrete QOU constructions of the in-medium axial quenching factor are identically equal to `q_GT = [3]_q / [2]_q^2`:
     1. Bulk FCC pair-bond subtraction `1 - s_4^2`,
     2. Discrete 1-step FCC axial-bond screening `(1 + s_4 * [2]_q / [3]_q)⁻¹ = (1 + 1/[3]_q)⁻¹`,
     3. Two-strand Jones–Wenzl projector Markov trace `tr(f_2) = [3]_q / [2]_q^2` (reciprocal of `U_q(sl_2)` axial quenching slope `[2]_q^2 / [3]_q`).
   - Proves exact skein excess above classical `3/4`: `4 * [3]_q - 3 * [2]_q^2 = h^2 > 0`, forcing **`3/4 < q_GT < 1`** strictly for all `1 < q`.
   - Proves exact strict hierarchy between `Q1 = [3]_q / [2]_q^2` and iterated `U_q(sl_2)` Koszul quenching `Q2 = Q_A(K_3) = 1 - ([2]_q^2 / [3]_q) * ([2]_q / ([2]_q + [3]_q^2))`: **`3/4 < Q1 < Q2 < 1`** strictly for all `1 < q`.
   - Proves exact iterated two-channel (`1u` spin-dipole $\mathbf{r} \otimes \boldsymbol{\sigma}$) quenching ordering `0 < q_GT^2 < q_GT < 1` and exact half-life amplification law `t_quenched * q_med^2 = t_bare` (`t_bare < t_GT_quenched < t_1u_quenched`).
   - Proves exact discrete FCC coordination-$k$ screening law `(1 + k * s_4) * q_k = 1` (`([2]_q + k) * q_k = [2]_q`) and strict monotonicity `q_{k+1} < q_k < 1` for all `k : ℕ`, `0 < q`.
2. **End-to-End Pure-QOU Beta Closure Algebra (Bag-Free, VMD-Free, Cloudy-Bag-Free):**
   - Exact cleared superallowed-neutron cancellation law `ln2 * f_R * (1 + 3 * g_A^2) * tau_n = 2 * Ft` (strictly independent of `|V_ud|^2` and `1 + Delta_R^V`).
   - Exact two-sector `Delta m_np = g_S * dm_ud + dm_EM`, `Q_beta = Delta m_np - m_e`, and strict bracketing theorem (`g_S_lo < g_S_req < g_S_hi` forces `Delta m_np(lo) < Delta m_np_exp < Delta m_np(hi)`).
3. **Honest `fake_retirements = 0` Conditional Premises:**
   - `DiscreteFCC1uQuenchingPremise` (`qou-d0g4` OPEN, zero global instances) and `PureQOUBetaClosurePremise` (quarantining Tier-1 pure algebra vs Tier-2 continuum radiative/RG/pion-cloud inputs).

## 3. Preregistered Numerical Probe Arms (`selected = "none"`)
1. **Part 1 (`qou-d0g4` — Discrete FCC & Coupled-Koszul Quenching, ZERO Landau–Migdal RPA):**
   - Evaluate `Q1 = [3]_q / [2]_q^2` (`0.75270`), `Q2 = Q_A(K_3)` (`0.76305`), `Q3 = 1 / (1 + s_4 * Q_A(K_3))` (`0.72492`), two-channel `1u` `Q4_1u = ([3]_q / [2]_q^2)^2` (`0.56656`), and FCC 2-bond `Q5_fcc2 = [2]_q / ([2]_q + 2)` (`0.50136`).
   - Compare `Q1–Q3` against universal GT quenching benchmarks (Gysbers et al. 2019 `0.75 ± 0.03`, Martínez-Pinedo et al. 1996 `0.744 ± 0.015`, Brown & Wildenthal 1985 `0.764 ± 0.013`).
   - Compute quenched half-lives on the 6 benchmark composite emitters (`3H, 14C, 60Co, 90Sr, 137Cs, 210Bi`) and on the exact tetrahedral Wigner-$9j$ `1u` quartet (`137Cs, 90Sr, 90Y, 89Sr`) vs imported Landau–Migdal RPA (`0.591 dex`).
2. **Part 2 (Bag-Free, VMD-Free, Cloudy-Bag-Free End-to-End Beta Closure):**
   - Superallowed $\overline{\mathcal{F}t}$ (`Unimodular-Cup |V_ud|` & `Skew-Cayley |V_ud|` × Koszul `ln([3]_q)` & discrete `K_IR = 5, 4` $\Delta_R^V$) vs Hardy & Towner (2020) `3072.24 ± 1.85 s`.
   - Free-neutron lifetime $\tau_n$ (`K3 bare 1.25909`, `K3 EW-dressed 1.26289`, `qCG Born-dressed 1.27254` × `|V_ud|` × discrete $\Delta_R^V$) vs PDG 2024 bottle (`878.4 ± 0.5 s`) & beam (`888.0 ± 2.0 s`), transparently quantifying the `+1.28%` pion-cloud axial dressing gap.
   - Two-sector $\Delta m_{np}$ and $Q_\beta$ (`Koszul-Weisskopf EM -0.8789 MeV` & `Koszul-p0 EM -0.9817 MeV` × `#21770` `m_d - m_u = 2.5902 / 2.5752 MeV` × bare `g_S(K_3) = 0.64330` and 1-loop QCD RG evolved from discrete $q_0$-rungs $\mu_0 = m_p / q_0^k$, `k = 0, 1, 2, 3`) vs CODATA 2022 (`1.29333236 MeV`, `Q_β = 0.78233341 MeV`) and FLAG 2024 (`g_S = 1.02 ± 0.10`).

## 4. Falsification & Non-Retirement Criteria
- Dual-engine (`python-flint` vs `mpmath`) discrepancy `< 1e-80`; SymPy defects `= 0`.
- `qou-d0g1`, `qou-d0g2`, `qou-d0g3`, and `qou-d0g4` all remain **OPEN** (`fake_retirements = 0`).
