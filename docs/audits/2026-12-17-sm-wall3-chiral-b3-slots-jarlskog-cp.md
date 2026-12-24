# SM Wall 3 Attack Audit: Non-Commuting $B_3$ Chiral Quark Slot Words ($\sigma_0$ vs $\sigma_1^{-1}$ / Garside $\Delta_3$) & CKM Jarlskog CP Phase Dichotomy

- **Date:** `2026-12-17`
- **Tracking Issue:** `#15314`
- **Lean 4 Companion (`Stage T2`, `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorryAx`, `0` custom axioms, `0` `Matrix`/`Module`/`Classical`/`[Field]`/`ℝ`/`ℂ`):**
  `folio/quantum-observable-universe/lean/QOU/EightfoldWay/ChiralQuarkB3SlotNoncommutativityAndJarlskogCp.lean`
- **85-dps Probe & Witness (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`):**
  `computations/eightfold_way/sm_wall3_chiral_b3_jarlskog_probe.py`,
  `computations/eightfold_way/sm-wall3-chiral-b3-jarlskog.witness.json`

---

## 1. Summary & Attack Scope

In Wave-13B (`#15307`, `qou-h0zz`), `shared_quark_word_det_product_is_nonneg_square` proved that whenever up-type and down-type quarks share a single 3-generation strand-word mass operator $M_0$ differing only by reciprocal weak-isospin scalar weights $K_u K_d = 1$ ($K = q^{2T_3}$), the sector operators commute ($[M_u, M_d] = 0$, giving $V_{\mathrm{CKM}} = I_3$) and satisfy the determinant-square lock $\det(K_u M_0)\det(K_d M_0) = (\det M_0)^2 \ge 0$.

This Wall 3 investigation separates and proves **two exact Stage-`T2` structural steps** needed to cross from `#15307`'s shared-word obstruction to a unitary 3-generation CKM matrix with non-vanishing Jarlskog CP violation $J_{\mathrm{CP}} \neq 0$ (recognizing throughout that $q(x) > 1$ is a locally varying substrate deformation field across cosmic patches, while $q_0 \approx 1.1099785827513808$ enters solely as our local ambient patch benchmark):

1. **Route 3A (Breaking $[M_u, M_d] = 0$ and $\det^2 \ge 0$ via Distinct $B_3$ Chiral Half-Slots):** Splitting the writhe-zero gluon unit $g = \sigma_0 \sigma_1^{-1} \in B_3$ into its positive-crossing left chiral slot $\sigma_0$ (up-type, writhe $+1$) and negative-crossing right chiral slot $\sigma_1^{-1}$ (down-type, writhe $-1$, exchanged by Garside conjugation $\mathrm{Ad}(\Delta_3)(\sigma_0) = \sigma_1$ where $\Delta_3 = \sigma_0 \sigma_1 \sigma_0$) produces universally non-commuting operators $[\rho(\sigma_0^{n_j}), \rho(\sigma_1^{\pm n_k})] \neq 0$ across all 9 odd generation-winding pairs $(n_j, n_k) \in \{3, 5, 7\}^2$ on the division-free 2D hook Specht module $V_{(2,1)}$ of $H_3(q)$, and breaks the $(\det M_0)^2 \ge 0$ determinant-square lock ($\det M_u \det M_d = -c_u c_d < 0$).
2. **Route 3B (Orthogonal $O(3, R)$ Jarlskog Vanishing vs Bring $\mathbb{Z}[\zeta_5]$ / `CkmSlotGauss R` Plaquette Holonomy):** Even with non-commuting $\sigma_0$ and $\sigma_1^{-1}$, any purely real representation of $H_3(q)$ over an ordered ring $R \subset \mathbb{R}$ generates real CKM mixing $V \in O(3, R)$ with **identically zero** Jarlskog invariant $J_{\mathrm{CP}} = 0$ and $\det_3[H_u, H_d] = 0$. Twisting the $\{3, 5, 7\}$ generation slot-plaquette coupling by Bring's 5-fold cyclic homology character $\zeta_5 \in R[\zeta_5]$ (where $(3, 5, 7) \bmod 5 = (3, 0, 2)$ places Generation 2 at the $\mathbb{Z}_5$ fixed point $\zeta_5^5 = 1$ and Generations 1, 3 at exact conjugates $\zeta_5^3, \zeta_5^2 = \overline{\zeta_5^3}$) breaks $O(3) \to U(3)$ and yields strictly non-zero cleared Jarlskog determinant $\det_3[H_u, H_d] \neq 0$ while keeping $\bar\theta_{\mathrm{tree}} = \arg\det V_{\mathrm{CKM}} = 0$.

---

## 2. Route 3A: Non-Commuting $B_3$ Chiral Half-Slots & Garside $\Delta_3$ Involution on $V_{(2,1)}$

On `End2Specht R` (`0 Matrix`) over any `[CommRing R]` with $q \cdot q^{-1} = 1$, define:
$$\rho(\sigma_0) = \begin{pmatrix} q & 0 \\ 1 & -q^{-1} \end{pmatrix}, \qquad \rho(\sigma_1) = \begin{pmatrix} -q^{-1} & 1 \\ 0 & q \end{pmatrix}, \qquad \rho(\Delta_3) = \begin{pmatrix} 0 & -1 \\ -1 & 0 \end{pmatrix}.$$

Proved in `ChiralQuarkB3SlotNoncommutativityAndJarlskogCp.lean`:
- **`specht21_hecke_quadratic_and_braid_garside`:** $(\rho(\sigma_i) - q I_2)(\rho(\sigma_i) + q^{-1} I_2) = 0$, $\rho(\sigma_0)\rho(\sigma_1)\rho(\sigma_0) = \rho(\sigma_1)\rho(\sigma_0)\rho(\sigma_1) = \rho(\Delta_3)$, $\rho(\Delta_3)^2 = I_2$, and $\rho(\Delta_3)\rho(\sigma_0)\rho(\Delta_3) = \rho(\sigma_1)$, $\rho(\Delta_3)\rho(\sigma_1^{-1})\rho(\Delta_3) = \rho(\sigma_0^{-1})$.
- **`specht21_fundamental_commutator_nonzero`:** $[\rho(\sigma_0), \rho(\sigma_1)] = [\rho(\sigma_0), \rho(\sigma_1^{-1})] = \begin{pmatrix} -1 & q + q^{-1} \\ -(q + q^{-1}) & 1 \end{pmatrix} \neq 0$ over every `[Nontrivial R]`, with $\det_2 [\rho(\sigma_0), \rho(\sigma_1)] = q^2 + 1 + q^{-2} = [3]_q$.
- **`specht21_odd_winding_powers_and_commutator` & `specht21_odd_winding_positivity_and_local_patch_monotonicity`:** With $f_0 = 0$, $f_{n+1} = q^n - q^{-1} f_n$ satisfying $(q + q^{-1}) f_n = q^n - (-q^{-1})^n$, every odd winding $2k+1 \in \{3, 5, 7, \dots\}$ obeys Cayley–Hamilton slot difference $\rho(\sigma_1)^{2k+1} - \rho(\sigma_1^{-1})^{2k+1} = (q^{2k+1} - q^{-(2k+1)}) I_2$ and exact commutator determinant
  $$\det_2 [\rho(\sigma_0^{2j+1}), \rho(\sigma_1^{\pm(2k+1)})] = (q^2 + 1 + q^{-2})\, f_{2j+1}^2 \, f_{2k+1}^2 > 0 \quad (q > 0),$$
  with strict monotonicity $1 < f_3(q_1) \le f_3(q_2)$ across varying patch benchmarks $1 < q_1 \le q_2$ ($f_3(41/37) \approx 1.01053 < f_3(q_0) \approx 1.04371 < f_3(111/100) \approx 1.04406$).
- **`distinct_b3_slots_break_shared_word_det_square_lock`:** For $1 < q$ and $c_u, c_d > 0$, $M_u = \mathrm{diag}(\rho(\sigma_0)^3, c_u)$ and $M_d = \mathrm{diag}(\rho(\sigma_1^{-1})^2, c_d)$ satisfy $[M_u, M_d] \neq 0$ and $\det_3(M_u)\det_3(M_d) = -c_u c_d < 0$.

---

## 3. Literature Checked

1. **C. Jarlskog (1985),** *Commutator of the Quark Mass Matrices in the Standard Electroweak Model and a Measure of Maximal CP Nonconservation*, Phys. Rev. Lett. **55**, 1039–1042 — standard rephasing-invariant identity $\det[H_u, H_d] = 2 i \, \Delta_u \Delta_d \, J_{\mathrm{CP}}$ and quartic plaquette $J_{\mathrm{CP}} = \operatorname{Im}(V_{us} V_{cb} V_{ub}^* V_{cs}^*)$.
2. **M. Kobayashi & T. Maskawa (1973),** *CP-Violation in the Renormalizable Theory of Weak Interaction*, Prog. Theor. Phys. **49**, 652–657 — phase-counting theorem showing $3 \times 3$ orthogonal mixing $O(3)$ carries 3 angles and 0 CP phases, whereas $U(3)$ after quark-field rephasing carries 1 physical CP phase.
3. **F. A. Garside (1969),** *The braid group and other groups*, Quart. J. Math. Oxford **20**, 235–254 — fundamental half-twist $\Delta_3 = \sigma_0 \sigma_1 \sigma_0 = \sigma_1 \sigma_0 \sigma_1 \in B_3$ and its inner involution $\mathrm{Ad}(\Delta_3)(\sigma_0) = \sigma_1$.
4. **H. Wenzl (1988),** *Hecke algebras of type $A_n$ and subfactors*, Invent. Math. **92**, 349–383 — 2D hook representation $V_{(2,1)}$ of $H_3(q)$.
5. **Particle Data Group (S. Navas et al., 2024),** *Review of Particle Physics — CKM Quark-Mixing Matrix*, Phys. Rev. D **110**, 030001 — empirical comparison targets $|V_{us}| = 0.22501 \pm 0.00068$, $|V_{cb}| = 0.04183 \pm 0.00079$, $|V_{ub}| = 0.003732 \pm 0.000090$, $\gamma \approx \delta_{\mathrm{CKM}} = 65.6^\circ \pm 1.5^\circ$, $J_{\mathrm{CP}} = (3.08 \pm 0.15) \times 10^{-5}$.

---

## 4. Route 3B: $O(3, R)$ Jarlskog Reality Vanishing vs Bring $\mathbb{Z}[\zeta_5]$ Plaquette Holonomy

Proved at Stage `T2` over `[CommRing R]` in `ChiralQuarkB3SlotNoncommutativityAndJarlskogCp.lean`:
- **`real_ckm_and_real_symmetric_commutator_zero_jarlskog`:** Every purely real $3 \times 3$ matrix $V$ has $\operatorname{Im}(V_{12} V_{23} V_{13}^* V_{22}^*) = 0$, and every pair of real symmetric $3 \times 3$ mass-squared operators $(H_u, H_d)$ has $\det_3[H_u, H_d] = (0, 0)$. Thus Route 3A over a real ring $R$ generates real CKM angles in $O(3, R)$ but **cannot** by itself generate CP violation.
- **`hermitian_commutator_det_and_coboundary_rephasing_invariance`:** For $H_d = \mathrm{diag}(d_1, d_2, d_3)$ and Hermitian $H_u$ with off-diagonal couplings $(h_{12}, h_{23}, h_{13})$,
  $$\det_3 [H_u, H_d] = \Big(0,\; -2(d_2 - d_1)(d_3 - d_2)(d_3 - d_1)\,\operatorname{Im}(h_{12} h_{23} h_{13}^*)\Big).$$
  Any diagonal quark-field congruence $h_{jk}' = \eta_j a_{jk} \eta_k^*$ ($a_{jk} \in R$) cancels around the 1-2-3 triangle ($\det_3[H_u', H_d] = (0, 0)$), proving that CP violation requires a non-coboundary 1-2-3 plaquette holonomy.
- **`bring_zeta5_ring_and_357_plaquette_nonzero_jarlskog` & `bring_pentagon_gauss_phase_nonzero_jarlskog`:** In `BringZeta5 R` ($R[\zeta_5]/(1 + \zeta_5 + \zeta_5^2 + \zeta_5^3 + \zeta_5^4)$), $(\zeta_5^3, \zeta_5^5, \zeta_5^7) = (\zeta_5^3, 1, \zeta_5^2 = \overline{\zeta_5^3})$, every non-trivial Bring flux $k \in \{1, 2, 3, 4\}$ satisfies $\zeta_5^k - \overline{\zeta_5^k} \neq 0$, and for any Bring pentagon phase $(c_5, s_5)$ ($c_5^2 + s_5^2 = 1$, $4 c_5^2 + 2 c_5 - 1 = 0 \implies 16 s_5^4 - 20 s_5^2 + 5 = 0$), twisting the $\{3, 5, 7\}$ Specht couplings $(f_3, f_5, f_7)$ yields strictly non-zero $\operatorname{Im}(\det_3[H_u, H_d]) < 0$.

---

## 5. Zero-Fit 85-dps CKM & Jarlskog Comparison Against PDG 2024 (`selected = "none"`, `0` Fits)

| Arm (`fitted_parameters = 0`) | External Mass Inputs | $|V_{us}|$ (PDG `0.22501`) | $|V_{cb}|$ (PDG `0.04183`) | $|V_{ub}|$ (PDG `0.003732`) | $\delta_{\mathrm{CKM}}$ (PDG `65.6°`) | $J_{\mathrm{CP}}$ (PDG `3.08e-5`) | $|\bar\theta_{\mathrm{tree}}|$ | Honest Assessment |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| `real_b3_slots_no_bring_twist` | `0` | `0.174056` (`-22.6%`) | `0.012696` (`-69.6%`) | `0.002152` (`-42.3%`) | `180.0°` | `0` (`-100%`) | `0` | Structural control: non-zero mixing, $J_{\mathrm{CP}} = 0$ (`FAIL` on CP) |
| `pure_q0_b3_bring_zeta5_k1` ($\zeta_5$, $\pm 72^\circ$) | `0` | `0.207113` (`-7.95%`) | `0.034116` (`-18.4%`) | `0.002924` (`-21.6%`) | `78.35°` | `1.9790e-5` (`-35.7%`) | `0` | Correct $10^{-5}$ $J_{\mathrm{CP}}$ scale & hierarchy from $q_0$ alone; `~8–36%` offset |
| `pure_q0_b3_bring_zeta5_k2` ($\zeta_5^2$, $\pm 144^\circ$) | `0` | `0.251561` (`+11.8%`) | `0.052785` (`+26.2%`) | `0.003860` (`+3.42%`) | `25.02°` | `2.0962e-5` (`-31.9%`) | `0` | Correct $10^{-5}$ $J_{\mathrm{CP}}$ & $3.4\%$ $|V_{ub}|$, but $\delta_{\mathrm{CKM}} = 25^\circ$ (`FAIL` on angle) |
| `pure_q0_raw_specht_f357_foil` (raw $f_3/f_5, f_5/f_7$) | `0` | `0.372410` (`+65.5%`) | `0.360148` (`+761%`) | `0.589180` (`+15687%`) | `82.46°` | `5.6174e-2` (`+182283%`) | `0` | Scope-(a) `FAIL`: $O(1)$ $f_n/f_m$ ratios without $h_0 = q_0 - q_0^{-1}$ skein suppression over-mix by $10^3\times$ |
| `common_2gev_tbm_bring_zeta5_k1` ($2\;\mathrm{GeV}$ + $\zeta_5$) | `6` quark masses | `0.211865` (`-5.84%`) | `0.036436` (`-12.9%`) | `0.003382` (`-9.38%`) | `75.11°` | `2.4645e-5` (`-20.0%`) | `0` | All moduli within `6–13%`, $J_{\mathrm{CP}}$ within `20%` (`75.1°` vs `65.6°`), `0` fits |

---

## 6. Remaining Open Premise & Scope Boundaries (`selected = "none"`)

- **What is closed unconditionally at Stage `T2`:**
  1. Distinct $B_3$ chiral half-slots $\sigma_0$ vs $\sigma_1^{-1}$ inside $g = \sigma_0 \sigma_1^{-1}$ are exchanged by $\mathrm{Ad}(\Delta_3)$, fail to commute on $V_{(2,1)}$ across all odd windings $\{3, 5, 7\}$, and break `#15307`'s shared-word $(\det M_0)^2 \ge 0$ lock.
  2. Purely real $H_3(q)$ representations over $R \subset \mathbb{R}$ cannot generate $J_{\mathrm{CP}} \neq 0$ (`O(3, R)` reality theorem), nor can diagonal $\{3, 5, 7\}$ quark-field coboundary rephasings; a non-coboundary Bring $\mathbb{Z}[\zeta_5]$ plaquette holonomy breaks $O(3) \to U(3)$ with $\det_3[H_u, H_d] \neq 0$ and $\bar\theta_{\mathrm{tree}} = 0$.
- **What remains open (`ChiralB3BringCkmDerivationPremise`, `0` instances, `selected = "none"`):**
  A first-principles action-level map uniquely deriving the four nearest-neighbor skew-Cayley step amplitudes $(w_{12}, w_{23}, z_{12}, z_{23})$ and selecting between the fundamental Bring flux $\zeta_5$ ($k=1$, $\pm 72^\circ$) vs orthogonal complex structure ($90^\circ$, `#15000`) from the coupled $B_3 \times \mathbb{Z}_5$ chiral vertex operator without empirical selection.
