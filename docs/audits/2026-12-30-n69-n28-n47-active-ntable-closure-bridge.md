# Active Counted N-Table Reduction (`N69`, `N28`, `N47`, `N5`, `N18(1)`) in Pure Stage-`T2` `[CommRing R]`

**Date:** 2026-12-30  
**Scope:** Pure Stage-`T2` constructive `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` Lean `v4.35.0` formalization ([`N69N28N47ActiveNTableClosureBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/N69N28N47ActiveNTableClosureBridge.lean), registered in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean)) paired with a dual 120-dps FLINT `arb` + 115-dps `mpmath` + exact SymPy witness ([`n69_n28_n47_active_ntable_closure_bridge_probe.py`](../../computations/standard_model/n69_n28_n47_active_ntable_closure_bridge_probe.py) → [`n69-n28-n47-active-ntable-closure-bridge.witness.json`](../../computations/standard_model/n69-n28-n47-active-ntable-closure-bridge.witness.json)).

- **Anti-Fit / Honesty Policy:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`, `fake_retirements = 0`. Per swarm register-separation discipline, `folio/meqou-foundations/introduction/intro-named-choices.md` and `scripts/named-choices-baseline.json` are intentionally left untouched; every remaining physical choice stays explicitly recorded in `ActiveNTableOpenPremises` with zero global instances.

---

## 1. Exact Active Counted N-Table Definitions Inspected

Following the 2026-12-29 owner split of `N5`, `N18`, `N28`, `N47`, `N64`, and `N69` in [`intro-named-choices.md`](../../folio/meqou-foundations/introduction/intro-named-choices.md):

1. **`N69` (`def:average-over-strands`, [`average-over-strands.md`](../../folio/meqou-foundations/dynamics-of-the-vacuum/average-over-strands.md)):**
   An average over $n$ strands is $E(X) = \sum_i x_i X y_i$ ($x_i, y_i \in H_n$, $\sum_i x_i y_i = 1$) whose values commute with $H_n$. The definition explicitly states: *"An average need not exist, and nothing here says that there is only one."* Existing Lean (`T2ChargePartAverage.lean`) proved existence at $n = 3$ when $[2]_q [3]_q$ is a unit using abstract subalgebra/linear-map machinery, while `N69CentralProjectionNonCircularBridge.lean` analyzed abstract projections $E : H_3 \to H_3$ rather than `def:average-over-strands` tensors $\sum x_i \otimes y_i$.
2. **`N28` (`def:frame-connection`, [`frame-soldering-details.md`](../../folio/meqou-annexes/appendix-standard-model/frame-soldering-details.md)):**
   Chooses the soldering of $\mathrm{tr}(q \cdot R_{\int})$ to the frame curvature (plus the ratio $a : b$ of the two invariant curvature contractions for a connection with torsion) and the real form $SU_q(2)$ (where $\theta$ is timelike) over $SU_q(1,1)$ (where $v = \eta_{11} - \eta_{22}$ is timelike and the 3D spatial slice is anisotropic).
3. **`N47` (`def:nuclear-length-unit`, [`nuclear-length-details.md`](../../folio/meqou-annexes/appendix-standard-model/nuclear-length-details.md)):**
   States (i) a two-strand bond of range $\bar\lambda_\pi$ gives pair range $a = \bar\lambda_\pi / 2$ for a multiplicative strictly decreasing amplitude, and (ii) the close-packed spacing is the 3D pair-density mean $d = 3 a = \tfrac{3}{2} \bar\lambda_\pi$, whereas the mode gives $d = 2 a$.
4. **`N5` ([`lepton-ladder-details.md`](../../folio/meqou-annexes/appendix-standard-model/lepton-ladder-details.md)) & `N18(1)` ([`slot-cost.md`](../../folio/meqou-standard-model/mass-archimedean-realisation/slot-cost.md)):**
   `N5` notes that one volume rule for both rungs would force $m_\tau \le 2 m_\mu$; `N18(1)` assumes $\lambda > 0$ so every non-vacuum word lies below the vacuum.

---

## 2. Proved Stage-`T2` Theorems in Lean `v4.35.0`

All theorems in [`N69N28N47ActiveNTableClosureBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/N69N28N47ActiveNTableClosureBridge.lean) hold over arbitrary `[CommRing R]` (or `[LinearOrder K] [IsStrictOrderedRing K]` where order appears) with `0 sorry`, `0` custom axioms, `0` division-ring binders, `0` abstract linear-map/matrix arrays, `0` `by_contra`, `lean-best-practices-lint --fail-on minor`: **`0/0/0`**, and standard Lean axioms only (`[propext, Quot.sound]` on `N28`/`N47`/`N5`/`N18(1)` and `[propext, Classical.choice, Quot.sound]` via `grind` on `H_3` polynomial reductions).

### §2.1 `N69` (`def:average-over-strands`): Exact Existence, 3-Parameter Non-Uniqueness, Universal Block Lock, & Characteristic-2 Obstruction

| Theorem | Exact Ring-First Statement | Impact on `N69` |
|---|---|---|
| `h2_intertwiner_iff_seed` & `h2_separability_average_exists_iff_and_unique` | On $H_2(R, q)$, every bimodule intertwiner $1 \otimes y_0 + s \otimes y_1$ obeys $y_1 = y_0 s$; a separability average exists **iff** $\mathrm{IsUnit}([2]_q)$, and whenever it exists it is **uniquely the identity** $E(X) = X$. | Certifies uniqueness at $n = 2$ and isolates $n = 3$ as the minimal non-unique strand count. |
| `h3_intertwiner_iff_casimir_seed` | On $H_3(R, q)$, every bimodule intertwiner $\sum_{w \in S_3} T_w \otimes y_w \in (H_3 \otimes H_3^{\mathrm{op}})^{H_3}$ satisfies $y_w = y_0 T_{w^{-1}}$, acting as $E_{y_0}(X) = \mathrm{casimir}(X y_0)$ with unitality $\mathrm{casimir}(y_0) = 1$. | Reduces arbitrary finite sums $\sum_i x_i X y_i$ in `def:average-over-strands` to a single seed $y \in H_3(R, q)$. |
| `n69_h3_separability_average_exists_iff` | $(\exists y \in H_3(R, q),\; \mathrm{casimir}(y) = 1) \iff \mathrm{IsUnit}([2]_q [3]_q)$ — **without** needing $\mathrm{IsUnit}(2)$! Constructive 3-term seed $y_{\mathrm{spec}}$ ($y_2 = y_4 = y_5 = 0$); necessity from $\chi_{(3)}(\mathrm{casimir}(y)) = q^3 [2]_q [3]_q \chi_{(3)}(y)$. | Sharp iff existence theorem (replacing sufficient-only condition). |
| `n69_h3_no_average_at_int_q1` & `n69_h3_no_average_when_qfac_zero` | No average exists over $\mathbb{Z}$ at $q = 1$ ($[2]_1[3]_1 = 6 \notin \mathbb{Z}^\times$) or in any nontrivial ring with $[2]_q = 0$ or $[3]_q = 0$. | Explicit algebraic existence obstructions matching `def:average-over-strands`. |
| `n69_h3_complete_3param_classification` & `n69_h3_strict_nonuniqueness_on_photon_vertex` | Whenever $u [2]_q [3]_q = 1$, all averages form an exact **3-parameter affine space** $y = y_{\mathrm{spec}} - y_2 k_1 - y_4 k_2 + y_5 k_3$ over $\ker(\mathrm{casimir}) = \mathrm{span}\{s - t,\; st - ts,\; sts - s - h st\}$. Already on `N1`'s photon vertex $V = s t^{-1}$, $\mathrm{casimir}(V \cdot (st - ts))$ has $c_3 = [3]_q \in R^\times$, so $E_{y + k_2}(V) \neq E_y(V)$ in **every** nontrivial ring where an average exists! | Proves strict non-uniqueness of `def:average-over-strands` at $n = 3$ unconditionally (`E_spec(V).c0 - E_tr(V).c0 ≈ 0.01916582` at $q_0$). |
| `n69_all_averages_lock_blocks_and_pauli_zero` | For **every** valid average $y$ in the 3-parameter family: (i) **algebra-level** block locks $S \cdot E_y(X) = S \cdot X$ and $N \cdot E_y(X) = N \cdot X$; (ii) exact electron-trace invariance $\tau(e E_{y_1}(X)) = \tau(e E_{y_2}(X))$ for every cocentre trace $\tau$; (iii) exact zero Pauli form factor $\tau(e V) - \tau(e E_y(V)) = 0$. | Resolves the rank-2 $\tau(N) = 0$ mod-$(1,1,1)$ ambiguity at the algebra level across ALL averages simultaneously! |
| `n69_tracial_average_iff_unit_two_and_unique_EZ` & `n69_char2_f8_separation` | An average $E_y$ is tracial ($E_y(XY) = E_y(YX)$) iff $y \in Z(H_3)$, which forces $2 [3]_q \alpha_{(2,1)}(y) = 1$ ($\mathrm{IsUnit}(2) \wedge \mathrm{IsUnit}([2]_q [3]_q)$) and uniquely locks $2 [3]_q E_y(X) = \mathrm{h3ClearedEZ}(X)$ (`N23`'s $E_Z$, with $2 E_y(V) = V + V^{-1}$). Over the constructive finite ring $\mathbb{F}_8 = \mathbb{F}_2[x]/(x^3 + x + 1)$ ($2 = 0$, $q = x$), $[2]_x [3]_x = x^{-1}$ IS a unit so an average **exists**, yet **no tracial (`N23`) average exists**! | Sharp characteristic-2 separation between `def:average-over-strands` (`N69`) and tracial `E_Z` (`N23`). |

### §2.2 `N28` (`def:frame-connection`): Diagonal Star-Involution Classification, Universal `SU_q(1,1)` Null Vector, & Curvature-Contraction Ratio

- **`n28_general_star_gram_diagonal_and_det`:** For EVERY diagonal star-involution $s = (s_0, s_1)$ ($s_0^2 = s_1^2 = 1$, $\varepsilon = s_0 s_1$), the central bimodule Hermitian form ($\beta = -q^4 \alpha$) on $\Gamma_1(u)$ is strictly diagonal on $(\theta', v, \eta_{12}, \eta_{21})$ with exact eigenvalues $(\alpha q^6(q^2 + 1),\, -\alpha q^2(q^2 + 1),\, -\varepsilon \alpha q^4,\, -\varepsilon \alpha q^2)$ and $\varepsilon$-invariant 4D Gram determinant $-\alpha^4 q^{14} (q^2 + 1)^2$.
- **`n28_real_form_spatial_isotropy_dichotomy`:** For every $q > 0, \alpha > 0$:
  - Compact $SU_q(2)$ ($\varepsilon = +1$) makes $\theta'$ timelike and the entire 3D orthogonal complement $\theta'^\perp$ strictly negative-definite (isotropic Euclidean 3-space, zero nontrivial null vectors).
  - Split $SU_q(1,1)$ ($\varepsilon = -1$) makes $v = \eta_{11} - \eta_{22}$ timelike and exhibits the **explicit universal rational null vector** $w_0 = v + \eta_{12} + \eta_{21} \in \theta'^\perp$ satisfying $H_{SU_q(1,1)}(w_0, w_0) = 0$ identically for **every** $q$, whereas $H_{SU_q(2)}(w_0, w_0) = -2 \alpha q^2 (q^2 + 1) < 0$ (`≈ -5.5000114` at $q_0, \alpha = 1$).
- **`n28_contraction_torsion_and_deck_classification`:** Exact Palatini/Holst decomposition $2 C_{a,b} = (a + b) C_{1,1} + (a - b) C_{1,-1}$, torsion-free Holst collapse ($R_+ = R_- \Rightarrow C_{1,-1} = 0$), honest torsionful $(a : b)$ separation obstruction when $R_+ \neq R_-$, and exact `N32` deck-parity lock ($C_{a,b} = C_{b,a}$ for all curvatures iff $a = b$, killing Holst even with torsion).

### §2.3 `N47` (`def:nuclear-length-unit`): `k`-Strand Range, `D`-Dim Pair Density, Regular `D`-Simplex, & FCC Density Ratio

- **`n47_k_strand_multiplicative_range_unique`:** For any multiplicative strictly decreasing amplitude $A$, $k$ strands of range $\bar\lambda_\pi$ force $A(a)^k = A(\bar\lambda_\pi) \iff k a = \bar\lambda_\pi$ ($2 a = \bar\lambda_\pi$ at $k = 2$).
- **`n47_dim_D_pair_density_mode_mean_rms_hierarchy`:** From the radial integration-by-parts recurrence $M_{m+1} = (m + 1) a M_m$ ($D \ge 1, a > 0$), proves exact mean $d_{\mathrm{mean}} = D a$, mode $d_{\mathrm{mode}} = (D - 1) a$, variance $D a^2 > 0$, exact non-coincidence obstruction $d_{\mathrm{mean}} - d_{\mathrm{mode}} = a > 0$, universal cleared square chain $d_{\mathrm{mode}}^2 < d_{\mathrm{mean}}^2 < d_{\mathrm{RMS}}^2$ ($4 < 9 < 12$ at $D = 3$), and master $(D, k)$ law $k d_{\mathrm{mean}} = D \bar\lambda_\pi$ ($2 d_{\mathrm{mean}} = 3 \bar\lambda_\pi$ at $(3, 2)$).
- **`n47_regular_D_simplex_and_fcc_density_separation`:** Proves the regular $D$-simplex law $R_{\mathrm{circ}} = D r_{\mathrm{in}}$ ($3$ at $D = 3$), proving $a / d = r_{\mathrm{in}} / R_{\mathrm{circ}}$ uniquely selects $d = D a$ over mode $(D - 1) a$, and proves the exact FCC close-packing density ratio $8 n_{\mathrm{mode}} = 27 n_{\mathrm{mean}}$ ($n_{\mathrm{mode}} / n_{\mathrm{mean}} = 27/8 = 3.375\times$).

### §2.4 `N5` Sharp Koide `(2 + √3)²` Single-Volume-Rule Obstruction & `N18(1)` Vacuum-Passivity Sign Trichotomy

- **`n5_koide_sharp_single_volume_rule_obstruction`:** Over every strictly ordered commutative ring, every positive Koide triple $0 < s_e < s_\mu < s_\tau$ satisfies $(s_\tau - 2 s_\mu)^2 - 3 s_\mu^2 = s_e(4 s_\tau + 4 s_\mu - s_e) > 0$, forcing $1000 s_\tau > 3732 s_\mu$ and **$10^6 m_\tau > 13{,}927{,}824\, m_\mu$** ($m_\tau / m_\mu > 13.927824$, approaching the sharp infimum $(2 + \sqrt{3})^2 = 7 + 4\sqrt{3} \approx 13.92820323$, which is $> 6.964\times$ above any single-volume-rule ceiling $m_\tau \le 2 m_\mu$).
- **`vermaTruncProd_strict_lt_one` & `n18_clause1_lambda_sign_iff_vacuum_passivity`:** Proves $1 \le P_M(x) < P_M(1)$ for every finite truncation $M \ge 1$ and $0 \le x < 1$, yielding the exact sign trichotomy (`E < 0 ↔ λ > 0`, `E = 0 ↔ λ = 0`, `E > 0 ↔ λ < 0`) and the `N32` link $\lambda = q - q^{-1} > 0 \iff 1 < q$.

---

## 3. Dual-Engine Exact Symbolic Witness Verification

- **Producer:** [`computations/standard_model/n69_n28_n47_active_ntable_closure_bridge_probe.py`](../../computations/standard_model/n69_n28_n47_active_ntable_closure_bridge_probe.py) (`nonexact-compute-audit`: `python -> {}`, `lean -> {}`)
- **Witness:** [`computations/standard_model/n69-n28-n47-active-ntable-closure-bridge.witness.json`](../../computations/standard_model/n69-n28-n47-active-ntable-closure-bridge.witness.json) (`witness-parity.py --run` exit `0`, `commitSha == scriptCommitSha`)
- **Certification Summary:**
  - `8/8` pure mathematical assertions PASSED (`0` measurement-based gates);
  - `9/9` exact SymPy Stage-`T2` identity families certified with **`total_symbolic_defects = 0`**;
  - Dual 120-dps FLINT `arb` vs 115-dps `mpmath` max relative difference across all 18 proton-pinned `q₀` quantities: **`2.72e-114`** (`< 1e-108`);
  - Max 120-dps FLINT `arb` relative interval radius: **`1.86e-119`** (`< 1e-110`).

---

## Literature

- **Broué, M. (2009).** *Higman's criterion revisited.* Michigan Math. J. **58**, 125–179. (Separability idempotents, Casimir/Higman traces, and Schur elements for symmetric algebras over arbitrary commutative rings.)
- **Dipper, R., & James, G. (1986).** *Representations of Hecke algebras of general linear groups.* Proc. London Math. Soc. (3) **52**, 20–52. (Specht module decomposition of $H_n(R, q)$ and the $[n]!$ semisimplicity threshold.)
- **Hales, T., Adams, M., Bauer, G., Dang, T. D., Harrison, J., Hoang, L. T., Kaliszyk, C., Magron, V., McLaughlin, S., Nguyen, T. T., Nguyen, Q. T., Nipkow, T., Obua, S., Pleso, J., Rute, J., Solovyev, A., Ta, T. H. A., Tran, N. T., Trieu, T. D., Urban, J., Vu, K., & Zumkeller, R. (2017).** *A formal proof of the Kepler conjecture.* Forum Math. Pi **5**, e2. (Optimal close-packing density $\eta_{\mathrm{FCC}} = \pi/(3\sqrt{2})$ and $n_{\mathrm{FCC}} = \sqrt{2}/d^3$.)
- **Heckenberger, I., & Schmüdgen, K. (1997).** *Levi-Civita connections on the quantum groups $\mathrm{SL}_q(N)$, $\mathrm{O}_q(N)$ and $\mathrm{Sp}_q(N)$.* Comm. Math. Phys. **185**, 177–196. (Classification of invariant metrics and $*$-calculi on Woronowicz's 4D bicovariant calculus $\Gamma_1(u)$ for $SU_q(2)$ and $SU_q(1,1)$.)
- **Holst, S. (1996).** *Barbero's Hamiltonian derived from a generalized Hilbert–Palatini action.* Phys. Rev. D **53**, 5966–5969. (Rank-2 Palatini vs Holst curvature contractions and torsion-free vanishing of the Holst term.)
- **Koide, Y. (1983).** *New view of quark and lepton mass hierarchy.* Phys. Rev. D **28**, 252–254. (Charged-lepton mass relation $Q = 2/3$ and its sharp $(2 + \sqrt{3})^2$ lower bound on $m_\tau / m_\mu$.)
