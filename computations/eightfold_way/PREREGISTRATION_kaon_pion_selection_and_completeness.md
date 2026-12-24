# Preregistration: Wave-8 Operator/Multipole Completeness, $S_d$-Haar 3-Port Placement, and Strange `(3, 4)` Kaon/Pion Fusion & Dashen Shift Audit (`w8a3`)

- **Date:** `2026-12-09`
- **Branch:** `claude/w8a3-operator-completeness-portcap-and-kaon-selection-20261209`
- **Probe script:** `computations/eightfold_way/kaon_pion_selection_and_completeness_probe.py`
- **Witness output:** `computations/eightfold_way/kaon-pion-selection-and-completeness.witness.json`
- **Precision discipline:** `QOU_COMPUTE_DPS = 95`, `QOU_OUTPUT_DPS = 85`, `QOU_WITNESS_STRICT_FLOAT64 = 1`, zero `float64` on any production or probe path.
- **Anti-fit & selection lock (`STRICT`):**
  - `fitted_parameters = 0`
  - `selected = "none"`
  - Calibration inputs permitted: `CAL-1` ($m_e$), proton-pinned $q_0$ ($m_p / m_e$), and `CAL-3` ($m_{\pi^\pm}$) only; PDG $m_{K^\pm}$, $m_{K^0}$, $m_{\pi^0}$ enter **exclusively** at the empirical comparison boundary (`_VALIDATION`), never as inputs or selection filters.

---

## 1. Stage-`T2` Formal Foundations Backing This Preregistration

Before running any numerical evaluation, three generic-ring (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0` `ℝ/ℂ`, `0` `Float`, `0` division `/`) Stage-`T2` modules establish the structural theorems tested here:

1. **`QOU/Core/OperatorAndMultipoleCompleteness.lean`:**
   - **$W(A_3) \cong S_4 \cong T_d$ Chevalley invariant completeness (`degrees {2, 3, 4}`):** On the trace-zero $A_3$ root hyperplane $e_1 = x_1 + x_2 + x_3 + x_4 = 0$ ($\Lambda_{\mathrm{FCC}} \otimes R$), $p_1 = 0$, $p_2 = -2 e_2$, $p_3 = 3 e_3$, $p_4 = 2 e_2^2 - 4 e_4$, $p_5 = -5 e_2 e_3$, $p_6 = -2 e_2^3 + 3 e_3^2 + 6 e_2 e_4$, and by the trace-zero Vieta quartic $x_i^4 = -e_2 x_i^2 + e_3 x_i - e_4$, every power sum $p_{k+4} = -e_2 p_{k+2} + e_3 p_{k+1} - e_4 p_k$ ($k \in \mathbb{N}$) lies inductively in $\mathbb{Z}[e_2, e_3, e_4]$ (`Subring.closure {e_2, e_3, e_4}`). Thus multipole degrees $L \in \{2, 3, 4\}$ exhaust all independent $W(A_3)$-symmetric polynomial invariants on $\Lambda_{\mathrm{FCC}}$.
   - **Two-fermion spin–isospin centralizer completeness (`rank = 4`):** Cleared Wigner supermultiplet projectors $4 e_{ab} = (1 \pm P_\sigma)(1 \pm P_\tau)$ over $P_\sigma^2 = 1, P_\tau^2 = 1, P_\sigma P_\tau = P_\tau P_\sigma$ satisfy pairwise orthogonality $(4 e_u)(4 e_v) = 0$ ($u \neq v$), cleared idempotence $(4 e_u)^2 = 4(4 e_u)$, partition of unity $\sum_u 4 e_u = 4$, and cleared spanning + linear independence on the rank-4 spin–isospin centralizer $\{1, P_\sigma, P_\tau, P_\sigma P_\tau\}$ (Wigner, Bartlett, Heisenberg, Majorana).
   - **Typed bare-vs-neutral comparison boundary:** Nominal types `BareNuclearEnergy R` and `NeutralAtomicEnergy R` linked solely through `toNeutralAtom E_nuc Z m_e B_elec` enforce compile-time type separation and prove `isobaric_atomic_qbeta_decomposition`:
     $$Q_{\beta^-}^{\mathrm{atom}}(A, Z) = Q_{\beta^-}^{\mathrm{nuc}}(A, Z) + \bigl(B_e(Z + 1) - B_e(Z)\bigr).$$

2. **`QOU/Nuclear/S3HaarUniformThreePortPlacement.lean`:**
   - Averaging any saturated 3-port reference set $S_0 \subseteq \mathrm{Fin}\,d$ ($|S_0| = \min(3, d)$) over the full bond-permutation group $\sigma \in S_d = \mathrm{Equiv.Perm}(\mathrm{Fin}\,d)$ defines `haarThreePortWeight S₀ : Finset (Fin d) → R` satisfying `Saturated` (`P2`), `PermInvariant` (`P3`), `totalWeight = d!`, and the exact cleared occupancy identity
     $$d \cdot \mathrm{occupancy}(\mathrm{haarThreePortWeight}\,S_0, i) = \min(3, d) \cdot d!,$$
     reducing `SymmetricSaturatedStrandPlacement` to $S_d$-equivariance of an isotropic nucleon link.

3. **`QOU/EightfoldWay/StrangeFusionPairSelectionAndDashenShift.lean`:**
   - **Algebraic characterization of `(3, 4)` in the 2-row Temperley–Lieb / $U_q(\mathfrak{sl}_2)$ fusion ladder:** Among all ordered pairs $1 \le a < b$ in $\mathbb{N}^2$ (and specifically across all $\binom{6}{2} = 15$ non-trivial candidate pairs $1 \le a < b \le 6$), $(a, b) = (3, 4)$ is uniquely characterized by:
     * **(S1) Fundamental lowest Clebsch–Gordan channel:** $b - a + 1 = 2$ (adjacent half-sum step $b - a = 1$, excluding singlet $[1]_q$ and gap $\ge 3$);
     * **(S2) Pion six-crossing top channel:** $a + b - 1 = C_\pi = 6$ (equivalently 3-channel Clebsch–Gordan multiplicity $a = h_\pi = 3$, giving $[3]_q [4]_q = [2]_q + [4]_q + [6]_q$);
     * **(S3) Arithmetic half-sum coincidence:** $2a = 3 + 3$ and $2b = 3 + 5$, where $(3, 4)$ is simultaneously the unique crossing point $h = 4$ at which pion-anchored fusion $(h_\pi, h) = (3, h)$ coincides with adjacent predecessor fusion $(h - 1, h)$ (`MesonFusionReadingNotSelected.fusion_rules_differ_at_five`).
   - **Cleared Dashen chiral electromagnetic shift theorem:** For bare squared masses $(\bar{m}_K^2, \bar{m}_\pi^2)$ and electromagnetic shifts $(\Delta_K, \Delta_\pi)$,
     $$(\bar{m}_K^2 + \Delta_K)\bar{m}_\pi^2 - \bar{m}_K^2(\bar{m}_\pi^2 + \Delta_\pi) = \bar{m}_\pi^2(\Delta_K - \Delta_\pi) - (\bar{m}_K^2 - \bar{m}_\pi^2)\Delta_\pi.$$
     Under Dashen's chiral-limit equality $\Delta_K = \Delta_\pi = \Delta > 0$ with $\bar{m}_K^2 > \bar{m}_\pi^2$, the shift is **strictly negative** ($-(\bar{m}_K^2 - \bar{m}_\pi^2)\Delta < 0$), whereas a positive shift on $m_K^2 / m_\pi^2$ requires $\bar{m}_K^2 \Delta_\pi < \bar{m}_\pi^2 \Delta_K$ (e.g. an unsubtracted short-distance strange-sector radiative addend $+(\alpha_{\mathrm{EM}}/\pi) f(\hbar_q)$).

---

## 2. Preregistered Candidate Arms (`selected = "none"`, `fitted_parameters = 0`)

All evaluations run at proton-pinned $q_0$ (`95` dps working, `85` dps witness output) with derived $\alpha_{\mathrm{EM}}^{-1}(q_0)$ (`meson_em_sinh_closed_form.alpha_em_inv_derived`, zero CODATA $\alpha_{\mathrm{EM}}$) and $\hbar_q = 1 - q_0^{-1}$:

1. **Exhaustive 2-Row Fusion Ladder Sweep (`15` non-trivial pairs `1 <= a < b <= 6`):**
   - Evaluate bare strong ratio $\sqrt{[a]_{q_0}[b]_{q_0}}$ for all 15 ordered pairs $(a, b)$ with $1 \le a < b \le 6$.
   - Record structural predicate vector `(S1_fundamental_bottom, S2_pion_6crossing_ceiling, S3_halfsum_match, S4_ladder_coincidence)` alongside relative error vs PDG $m_{K^\pm} / m_{\pi^\pm}$ without post-hoc filtering (`selected = "none"`).

2. **Six Zero-Fit Electromagnetic / Dashen Arms on the `(3, 4)` Core (`selected = "none"`):**
   - `arm_0_bare_strong_3x4`: $R^2 = [3]_{q_0}[4]_{q_0}$ (zero EM shift).
   - `arm_1_exact_dashen_one_loop_equal_shift`: $\Delta_K / \bar{m}_\pi^2 = \Delta_\pi / \bar{m}_\pi^2 = \alpha_{\mathrm{EM}}(q_0)/\pi$, giving $R^2 = ([3]_{q_0}[4]_{q_0} + \alpha_{\mathrm{EM}}(q_0)/\pi) / (1 + \alpha_{\mathrm{EM}}(q_0)/\pi)$ (tests exact Dashen sign reversal numerically).
   - `arm_2_short_distance_lo_alpha_pi`: $R^2 = [3]_{q_0}[4]_{q_0} + \alpha_{\mathrm{EM}}(q_0)/\pi$ (order-0 substrate factor $f(\hbar_q) = 1$).
   - `arm_3_short_distance_log_resummation`: $R^2 = [3]_{q_0}[4]_{q_0} + (\alpha_{\mathrm{EM}}(q_0)/\pi)(1 + \ln(1 + \hbar_{q_0}))$ (canonical de-fitted full logarithm).
   - `arm_4_short_distance_sqrt_resummation`: $R^2 = [3]_{q_0}[4]_{q_0} + (\alpha_{\mathrm{EM}}(q_0)/\pi)\sqrt{1 + 2\hbar_{q_0}}$ (order-2-jet-equivalent square-root resummation).
   - `arm_5_short_distance_pade11_resummation`: $R^2 = [3]_{q_0}[4]_{q_0} + (\alpha_{\mathrm{EM}}(q_0)/\pi)\bigl(1 + \hbar_{q_0}/(1 + \hbar_{q_0}/2)\bigr)$ (order-2-jet-equivalent $[1/1]$ Padé resummation).

3. **85-dps Structural Identity Cross-Checks:**
   - Verify $W(A_3)$ Chevalley recurrence $p_1 \dots p_{10} \in \mathbb{Z}[e_2, e_3, e_4]$ on irrational trace-zero tetrahedral coordinates to `< 10^{-85}`.
   - Verify rank-4 Wigner supermultiplet projector orthogonality, cleared idempotence, and completeness on two-fermion spin–isospin exchange matrices ($4 \times 4$).
   - Verify $S_d$-Haar 3-port occupancy $d \cdot \mathrm{occ}_i = \min(3, d) \cdot d!$ exactly across $d \in \{1, 2, 3, 4, 5, 6\}$.

---

## 3. Epistemic Ruling Lock

No arm may be promoted from `[Selected]` to `[Derived]` by numerical proximity to PDG $m_{K^\pm}/m_{\pi^\pm}$. The probe reports `selected = "none"` across all arms and records explicitly which structural premises (`S1`+`S2` vs predecessor/pion-anchor ambiguity at $h = 5$, and short-distance $+(\alpha_{\mathrm{EM}}/\pi)$ counterterm vs chiral-limit Dashen subtraction) remain open for an unconditional derivation.
