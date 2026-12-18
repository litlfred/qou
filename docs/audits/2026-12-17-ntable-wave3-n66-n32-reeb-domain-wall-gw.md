# N-Table Wave-3 Attack A Audit: `N66` + `N32` `(4+1)D` Reeb Domain-Wall Chiral Fermion & Non-Commutative Ginsparg–Wilson Overlap

- **Date:** 2026-12-17
- **Tracking Issue:** `#15378`
- **Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/ReebDomainWallGinspargWilsonChiralN66N32.lean`
- **85-dps Probe:** `computations/standard_model/ntable_wave3_n66_n32_reeb_domain_wall_gw_probe.py`
- **Stamped Witness:** `computations/standard_model/ntable-wave3-n66-n32-reeb-domain-wall-gw.witness.json`
- **Calibration Discipline:** Zero fitted parameters beyond `$(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$` (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`). The substrate deformation parameter $q(x) > 1$ varies locally across cosmic and gravitational patches (increasing in gravitational cusps and approaching $1^+$ near conformal and horizon boundaries); $q_0$ serves solely as our local ambient patch benchmark.

---

## 1. Scope & Named-Choice Target (`N66` and `N32` Shared Chiral Root Orientation)

Named Choice `N66` concerns the lattice realization of single-species chiral Weyl fermions on the discrete substrate without Nielsen–Ninomiya fermion doubling, while Named Choice `N32` identifies the Galois root swap $q \leftrightarrow q^{-1}$ of $X^2 - [2]_q X + 1 = (X - q)(X - q^{-1})$ with antiparticle / mirror chirality reversal. Three structural obligations separated `N66` and `N32` from a unified ring-first formalization:

1. **Division-Free, Complex-Free Bessho–Sato Point-Gap & `N32` Winding Reversal:** Prove purely over `[CommRing R]` and `[IsStrictOrderedRing R]` (with `0` complex-number or analytic imports) that the root-weighted $q$-hopping symbol $-i(q z - q^{-1} z^{-1})$ maintains a strictly positive point-gap squared modulus $\ge (q - q^{-1})^2 > 0$ everywhere on the algebraic Brillouin circle $c^2 + s^2 = 1$ whenever $q > 1$, and flips its discrete Brillouin winding determinant under the `N32` root swap $(q, q^{-1}) \leftrightarrow (q^{-1}, q)$.
2. **`(4+1)D` Reeb-Fibre Kaplan Domain-Wall Single-Species Localization (`1` Origin vs `15` Doublers):** Prove over `[CommRing R]` / `[IsStrictOrderedRing R]` that along the 5th (Reeb modular) coordinate $s \in \mathbb{N}$ with natural aether domain-wall mass height $m_0 = 1 - q^{-1}$, the 4D Wilson Laplacian curvature $W_4(z) = \sum_{\mu=1}^4 (2 - 2 z_\mu) = 4m$ across all $2^4 = 16$ Brillouin-torus corners ($[1, 4, 6, 4, 1]$ for $m \in \{0, 1, 2, 3, 4\}$) traps a unique normalizable decaying chiral mode $\psi_L(s) = q^{-s}$ ($\rho(0) = q^{-1} \in (0, 1)$) at the physical origin $m = 0$ with Bernoulli-bounded finite-$L_s$ inter-wall residual overlap $q^{-2 L_s}$, while expelling all $15$ doubler corners ($m \ge 1$) via strictly growing transfer ratios $q^{-1} + 2m \ge 2 + q^{-1} > 2 > 1$ — and show that `N32` $(q, q^{-1}) \leftrightarrow (q^{-1}, q)$ swaps the $s = 0$ left-handed wall mode ($q^{-1} < 1$) and $s = L_s$ right-handed mirror mode ($q > 1$).
3. **Non-Commutative Associative-Ring Neuberger Overlap & Ginsparg–Wilson Evasion:** Prove over **any** non-commutative associative `[Ring A]` (with `0` fractions and `0` commutativity assumption on $[\Gamma, H]$) that for arbitrary involutions $\Gamma^2 = 1$ and $H^2 = 1$, the cleared Neuberger overlap operator $D_{\mathrm{ov}} = 1 + \Gamma H$ satisfies the exact Ginsparg–Wilson relation $D_{\mathrm{ov}}\Gamma + \Gamma D_{\mathrm{ov}} = D_{\mathrm{ov}}\Gamma D_{\mathrm{ov}}$ and exact Lüscher modified chiral anticommutativity $D_{\mathrm{ov}}\hat{\Gamma} + \Gamma D_{\mathrm{ov}} = 0$ for $\hat{\Gamma} = \Gamma(1 - D_{\mathrm{ov}}) = -H$ ($\hat{\Gamma}^2 = 1$), yielding an exact massless chiral zero-mode ($D_{\mathrm{ov}} = 0$, $\Gamma + \hat{\Gamma} = 2\Gamma$) at the physical origin $H = -\Gamma$ and cutoff-gapped modes ($D_{\mathrm{ov}} = 2$, $\Gamma + \hat{\Gamma} = 0$) across all $15$ doubler corners $H = +\Gamma$.

---

## 2. Exact Mathematical Results Proved in Lean 4

All declarations in `QOU.StandardModel.ReebDomainWallGinspargWilsonChiralN66N32` compile with `-DwarningAsError=true`, `0` unproved goals, `0` custom axioms, `0` `ℝ`/`ℂ` or `Mathlib.Analysis.*` imports, `0` `[Field]` or `field_simp`, and `0` array/grid or linear-space imports:

1. **Pure Ring-First Bessho–Sato Point-Gap Lower Bound & `N32` Winding Swap (`bessho_sato_norm_sq_identity`, `bessho_sato_point_gap_lower_bound`, `bessho_sato_particle_hole_and_winding_sign`):**
   - Defines `reBS q qi s := (q + qi) * s`, `imBS q qi c := -(q - qi) * c`, and `windingDetBS q qi := reBS q qi 1 * imBS q qi 1 - reBS q qi 0 * imBS q qi 0`.
   - Proves over `[CommRing R]` the universal polynomial decomposition
     $$(\mathrm{reBS})^2 + (\mathrm{imBS})^2 = (q - q_i)^2 (c^2 + s^2) + 4 (q \cdot q_i) s^2.$$
   - Over `[IsStrictOrderedRing R]` with $q \cdot q_i = 1$, $1 < q$, and $c^2 + s^2 = 1$, proves $(\mathrm{reBS})^2 + (\mathrm{imBS})^2 = (q - q_i)^2 + 4 s^2 \ge (q - q_i)^2 > 0$.
   - Proves `N32` particle–hole root-swap symmetry $\mathrm{reBS}(q_i, q, -s) = -\mathrm{reBS}(q, q_i, s)$, $\mathrm{imBS}(q_i, q, c) = -\mathrm{imBS}(q, q_i, c)$, and opposite winding determinants $\mathrm{windingDetBS}(q, q_i) = -(q^2 - q_i^2) < 0$ vs $\mathrm{windingDetBS}(q_i, q) = +(q^2 - q_i^2) > 0$.
2. **4D Brillouin-Zone Corner Wilson Curvature Separation (`wilson_corner_curvature_origin_vs_fifteen_doublers`):**
   - Enumerates all $16$ distinct Boolean corners `all16Corners4D` with exact binomial flipped-axis histogram `[1, 4, 6, 4, 1]` ($1$ origin + $15$ doublers).
   - Proves over `[CommRing R]` that `evalWilsonCorner c = 4 * (cornerFlippedCount c : R)` for every corner $c$, and over `[IsStrictOrderedRing R]` that `evalWilsonCorner c = 0 ↔ c = (true, true, true, true)` while every doubler corner satisfies $4 \le \mathrm{evalWilsonCorner}(c)$.
3. **`(4+1)D` Reeb Domain-Wall Origin Localization, Finite-`L_s` Bernoulli Suppression, & Doubler Expulsion (`reeb_domain_wall_origin_localization_and_suppression`, `reeb_domain_wall_doubler_expulsion_and_n32_swap`):**
   - With `reebWallMass0 qi := 1 - qi`, `twoOneMinusMeff qi W4 := 2 * qi + W4`, and `cornerTransferRatio qi m := qi + 2 * m`, proves at $m = 0$ that `cornerTransferRatio qi 0 = qi ∈ (0, 1)`, strict exponential profile decay $q_i^{s+1} < q_i^s$, and cleared Bernoulli finite-$L_s$ inter-wall residual suppression
     $$q_i^{2 L_s}\bigl(1 + 2 L_s (q - 1)\bigr) \le 1.$$
   - At every doubler corner $m \ge 1$, proves $2 + q_i \le \mathrm{cornerTransferRatio}(q_i, m)$, $2 < \mathrm{cornerTransferRatio}(q_i, m)$, $(2 + q_i)^s \le (\mathrm{cornerTransferRatio}(q_i, m))^s$, and strict growth $(\mathrm{cornerTransferRatio}(q_i, m))^s < (\mathrm{cornerTransferRatio}(q_i, m))^{s+1}$, expelling all $15$ doublers from the $s = 0$ normalizable spectrum.
   - Proves `cornerTransferRatio qi 0 * cornerTransferRatio q 0 = 1` with `cornerTransferRatio qi 0 < 1 < cornerTransferRatio q 0`, uniting `N32` and `N66` under one $q$-vs-$q^{-1}$ chiral root orientation.
4. **Non-Commutative Associative-Ring Neuberger Overlap & Ginsparg–Wilson Package (`overlap_ginsparg_wilson_noncommutative`, `luscher_chiral_involution_and_anticommutativity`, `overlap_origin_zero_mode_and_doubler_gap`):**
   - Over **any** non-commutative `[Ring A]` with $\Gamma^2 = 1$ and $H^2 = 1$, proves for both `overlapDirac Γ H := 1 + Γ * H` and `overlapDiracMinus Γ H := 1 - Γ * H`:
     $$D_{\mathrm{ov}}\Gamma + \Gamma D_{\mathrm{ov}} = D_{\mathrm{ov}}\Gamma D_{\mathrm{ov}},$$
     identifying the local operator $D_{\mathrm{ov}}\Gamma D_{\mathrm{ov}}$ that evades Nielsen–Ninomiya strict anticommutativity $\{D, \Gamma\} = 0$.
   - For `luscherGammaHat Γ H := Γ * (1 - D_ov)`, proves $\hat{\Gamma} = -H$, $\hat{\Gamma}^2 = 1$, and exact Lüscher chiral anticommutativity $D_{\mathrm{ov}}\hat{\Gamma} + \Gamma D_{\mathrm{ov}} = 0$.
   - At the physical origin $H = -\Gamma$, proves $D_{\mathrm{ov}} = 0$ and $\Gamma + \hat{\Gamma} = 2\Gamma$; at all $15$ doubler corners $H = +\Gamma$, proves $D_{\mathrm{ov}} = 2$ and $\Gamma + \hat{\Gamma} = 0$.
5. **Zero-Instance Premise Class & Constructive `ℤ` Benchmark (`N66ReebChiralGaugeAnomalyPremise`, `n66_reeb_premise_satisfiable_at_11_10_and_q1_gap_collapses`):**
   - Isolates non-abelian chiral gauge link covariance and Lüscher Weyl anomaly cancellation on the finite-$q(x)$ lattice in a zero-instance class (`selected = "none"`), certified satisfiable over $\mathbb{Z}$ at $(a, b) = (11, 10)$ (`clearedBesshoSatoPointGap 11 10 = 441`) and refuted at the classical $q = 1$ limit (`clearedBesshoSatoPointGap 10 10 = 0`).

---

## 3. Literature Checked

1. **Nielsen, H. B. & Ninomiya, M. (1981), *Absence of neutrinos on a lattice (I). Proof by homotopy theory*, Nuclear Physics B 185(1), 20–40 (and Erratum, Nucl. Phys. B 195, 541):** Topological obstruction preventing a local, translationally invariant, Hermitian lattice Dirac operator strictly anticommuting with $\gamma_5$ (`{D, \gamma_5} = 0`) from carrying net chiral charge without equal-and-opposite species doublers across the $2^4 = 16$ corners of the 4D Brillouin torus.
2. **Ginsparg, P. H. & Wilson, K. G. (1982), *A remnant of chiral symmetry on the lattice*, Physical Review D 25(10), 2649–2657:** Replacement of strict continuum anticommutativity $\{D, \gamma_5\} = 0$ under renormalization-group block-spin transformations by the local lattice relation $\{D, \gamma_5\} = a\,D \gamma_5 D$, evading the Nielsen–Ninomiya anticommutativity hypothesis while preserving chiral Ward identities.
3. **Kaplan, D. B. (1992), *A method for simulating chiral fermions on the lattice*, Physics Letters B 288(3–4), 342–347:** `(4+1)D` domain-wall fermion mechanism in which a 5D Dirac mass jump combined with a 4D Wilson curvature term $-r W_4(k)/2$ traps a single normalizable 4D chiral Weyl mode at the physical Brillouin origin $k = 0$ while shifting all $15$ Brillouin-corner doublers out of the normalizable bound-state window.
4. **Shamir, Y. (1993), *Chiral fermions from lattice boundaries*, Nuclear Physics B 406(1–2), 90–106:** Open-boundary finite-$L_s$ domain-wall formulation with left-handed and right-handed chiral modes exponentially localized on opposite 4D boundaries $s = 0$ and $s = L_s - 1$, and exponential suppression $\propto e^{-2 \alpha L_s}$ of residual chiral mixing across finite 5th-dimension extent $L_s$.
5. **Neuberger, H. (1998), *Exactly massless quarks on the lattice*, Physics Letters B 417(1–2), 141–144:** Effective 4D overlap Dirac operator $D_{\mathrm{ov}} = 1 + \gamma_5 H$ ($H = H_W / \sqrt{H_W^2}$, $H_W = \gamma_5 D_W$) arising in the $L_s \to \infty$ limit of `(4+1)D` domain-wall fermions and satisfying $\{D_{\mathrm{ov}}, \gamma_5\} = D_{\mathrm{ov}} \gamma_5 D_{\mathrm{ov}}$ identically.
6. **Lüscher, M. (1998), *Exact chiral symmetry on the lattice and the Ginsparg–Wilson relation*, Physics Letters B 428(3–4), 342–345:** Exact lattice chiral transformation $\delta \psi = \hat{\gamma}_5 \psi$, $\delta \bar{\psi} = \bar{\psi} \gamma_5$ generated by the modified involution $\hat{\gamma}_5 = \gamma_5(1 - a D)$ ($D \hat{\gamma}_5 + \gamma_5 D = 0$), together with the lattice Atiyah–Singer index identity $\mathrm{index}(D) = \frac{1}{2}\mathrm{Tr}(\gamma_5 + \hat{\gamma}_5)$ and the non-abelian chiral gauge anomaly cancellation condition.
7. **Bessho, T. & Sato, M. (2021), *Nielsen–Ninomiya Theorem with Bulk Topology and Non-Hermitian Point-Gap Topology*, Physical Review Letters 127(19), 196804:** Point-gap topological winding number of asymmetric non-Hermitian 1D hopping $-i(q e^{ik} - q^{-1} e^{-ik})$ around the origin in the complex energy plane for $q \neq 1$, protecting single-chirality transport without Hermiticity.

---

## 4. 85-dps Symbolic & Numerical Verification

Evaluated at `WORK_DPS = 95`, `OUT_DPS = 85`, `QOU_WITNESS_STRICT_FLOAT64=1` at our local ambient patch benchmark (`q0Anchor = "proton"`):
$$q_0 = 1.109978582751380807591669095610768879874499121873578736072814240181798963574483021137\dots$$

### 4.1 Bessho–Sato Point-Gap Lower Bound & `N32` Winding Determinant

- Exact point-gap squared floor at $k = 0, \pi$ (`(c, s) = (\pm 1, 0)`):
  $$(q_0 - q_0^{-1})^2 = 0.043706208532521989402019335677388309768213960713506109035950796855\dots > 0.$$
- Across all $7$ rational Brillouin-circle checkpoints (`(±1, 0)`, `(0, ±1)`, `(3/5, 4/5)`, `(-5/13, 12/13)`, `(8/17, -15/17)`), maximum polynomial identity residual is `0.0` (exact to 95 dps) and maximum `N32` particle–hole symmetry residual is `0.0`.
- Discrete Brillouin winding determinant flips sign cleanly under `N32` $(q_0, q_0^{-1}) \leftrightarrow (q_0^{-1}, q_0)$:
  $$\det_{\mathrm{BS}}(q_0, q_0^{-1}) = -(q_0^2 - q_0^{-2}) = -0.42039869980100587313758969\dots < 0, \qquad \det_{\mathrm{BS}}(q_0^{-1}, q_0) = +0.42039869980100587313758969\dots > 0.$$

### 4.2 `(4+1)D` Reeb Domain-Wall Localization vs 15-Doubler Expulsion

| Corner Class (Flipped Axes $m$) | Count (`∑ = 16`) | 4D Wilson Curvature $W_4 = 4m$ | Reeb Transfer Ratio $1 - M_{\mathrm{eff}} = q_0^{-1} + 2m$ | $s \ge 0$ Mode Behaviour |
|---|---:|---:|---:|---|
| Physical Origin ($m = 0$) | **`1`** | `0` | `0.90091828395574149216082288248... < 1` | Normalizable chiral zero-mode $\psi_L(s) = q_0^{-s}$ |
| Single-Axis Doublers ($m = 1$) | `4` | `4` | `2.90091828395574149216082288248... > 2` | Expelled (grows $\ge (2 + q_0^{-1})^s$) |
| Two-Axis Doublers ($m = 2$) | `6` | `8` | `4.90091828395574149216082288248... > 4` | Expelled (grows $\ge (4 + q_0^{-1})^s$) |
| Three-Axis Doublers ($m = 3$) | `4` | `12` | `6.90091828395574149216082288248... > 6` | Expelled (grows $\ge (6 + q_0^{-1})^s$) |
| Hypercube-Antipode Doubler ($m = 4$) | `1` | `16` | `8.90091828395574149216082288248... > 8` | Expelled (grows $\ge (8 + q_0^{-1})^s$) |

Finite-$L_s$ inter-wall chiral mixing $q_0^{-2 L_s}$ at Reeb wall height $m_0 = 1 - q_0^{-1} = 0.099081716044258507839177\dots$:

| Reeb Extent $L_s$ | Inter-Wall Residual Overlap $q_0^{-2 L_s}$ | Cleared Bernoulli Product $q_0^{-2 L_s}(1 + 2 L_s(q_0 - 1)) \le 1$ |
|---:|---:|---:|
| `16` | `3.54758516128338836219e-2` | `0.16032653584572212545...` |
| `32` | `1.25853604765580846181e-3` | `0.01011690474286925297...` |
| `64` | `1.58391298324910338766e-6` | `2.38810656359528422491e-5` |
| `80` | `5.61906619613862325081e-8` | `1.04495376058141528358e-6` |

### 4.3 Explicit `4 × 4` Non-Commuting Dirac–Clifford Overlap Check

At interior 4D Pythagorean momenta $k_A$ (`‖[γ_5, H(k_A)]‖_max = 0.9288384108...`) and $k_B$ (`‖[γ_5, H(k_B)]‖_max = 0.4860820476...`):
- Exact Clifford algebra residual: `0.0`;
- Reflection involution residual `‖H(k)² - I_4‖_max`: `0.0`;
- Ginsparg–Wilson residual `‖D_ov γ_5 + γ_5 D_ov - D_ov γ_5 D_ov‖_max`: `0.0` (`< 10⁻⁸⁵`);
- Lüscher modified chiral anticommutativity residual `‖D_ov γ̂_5 + γ_5 D_ov‖_max`: `3.74534108e-96 < 10⁻⁸⁵`;
- Across all $16$ 4D corners: **`1`** massless chiral zero-mode at $(1, 1, 1, 1)$ ($D_{\mathrm{ov}} = 0$, $\gamma_5 + \hat{\gamma}_5 = 2\gamma_5$) vs **`15`** cutoff-gapped doublers ($D_{\mathrm{ov}} = 2 I_4$, $\gamma_5 + \hat{\gamma}_5 = 0$) with maximum residual `9.36335270e-97`.

---

## 5. Honest Epistemic Register & Remaining Premise Boundary

- **Promoted to Unconditional Ring Theorems:**
  1. Pure `[CommRing R]` / `[IsStrictOrderedRing R]` Bessho–Sato point-gap lower bound $(\mathrm{reBS})^2 + (\mathrm{imBS})^2 \ge (q - q^{-1})^2 > 0$ ($0$ complex numbers) and `N32` particle–hole winding sign reversal;
  2. Exact $16$-corner 4D Brillouin Wilson curvature binomial partition (`1` physical origin at $W_4 = 0$ vs `15` doublers at $W_4 = 4m \ge 4$);
  3. `(4+1)D` Reeb domain-wall origin localization ($\rho(0) = q^{-1} \in (0, 1)$, finite-$L_s$ Bernoulli exponential suppression), doubler expulsion ($q^{-1} + 2m > 2 > 1$ across all $15$ doublers), and `N32`/`N66` shared $q \leftrightarrow q^{-1}$ boundary-chirality swap;
  4. Non-commutative associative `[Ring A]` Ginsparg–Wilson anticommutator theorem $\{D_{\mathrm{ov}}, \Gamma\} = D_{\mathrm{ov}}\Gamma D_{\mathrm{ov}}$, Lüscher modified chiral anticommutativity $D_{\mathrm{ov}}\hat{\Gamma} + \Gamma D_{\mathrm{ov}} = 0$, and $1$-vs-$15$ chiral index separation.
- **Isolated in Zero-Instance Premise Class (`N66ReebChiralGaugeAnomalyPremise`):**
  - Free and kinematic `(4+1)D` Reeb domain-wall / overlap chiral localization and its `N32` root coupling are unconditional ring theorems, while non-abelian chiral gauge link covariance and Lüscher non-abelian Weyl anomaly cancellation on the finite-$q(x)$ lattice remain explicitly isolated (`selected = "none"`, `0` global instances, keeping `N66` honestly counted in the active named-choices register).

---

## 6. QA & Strangler Ratchet Summary

- Single-file Lean 4 verification (`-DwarningAsError=true` + `#print axioms`): `0` `sorry`, `0` warnings, `0` custom axioms.
- `lean-best-practices-lint.py --diff`: `critical=0, major=0, minor=0`.
- `probe-float64-guard.py --diff` & `nonexact-compute-audit.py --check`: `clean` (`0` float64 entry points, `QOU_WITNESS_STRICT_FLOAT64=1`).
- `strangler-ratchet-diff.py --base origin/main`: `14/14` ratchets clean (`0` new strangler crossings).
- `kg-update-check.sh --check`: `KG-UPDATE: PASS` (`4` net-new `A` files only; `QOU.lean`, `ACCURACY.md`, and `.po` files untouched for unified Wave-3 wiring).
