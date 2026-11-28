# Audit: 85-dps Proton-Pinned Resolution of Beans `8we6`, `7gfc`, and `qou-zwz6`

- **Date:** `2026-11-28`
- **Beans Addressed:**
  - `8we6` (Epic `qou-frzo`: $u$-rung holomorphic tie decision & Casoratian $W_2 / W_3$ sign test)
  - `7gfc` (Milestone `qou-5vkl`: genuine $H_{3A}$ per-partition Frobenius-Reciprocity test over Borromean atom words)
  - `qou-zwz6` (Epic `qou-qrrb`: Route-2 $U_q(\mathfrak{su}_2)$ lattice gauge theory on Bring's 4-valent $\{5, 4\}$ graph at real $q_0^{(p)}$)
- **Lean 4 Companions (`0 sorry`, `[CommRing R]` / `[OrderedRing]`, `0` `[Field]` binders):**
  - `folio/quantum-observable-universe/lean/QOU/Nuclear/URungCasoratianAndH4Leakage.lean`
  - `folio/quantum-observable-universe/lean/QOU/Nuclear/TwoRowFrobeniusPullbackWeights.lean`
  - `folio/quantum-observable-universe/lean/QOU/BringsSurface/BringFourValentUqLatticeGauge.lean`
- **85-dps Proton-Pinned Witnesses (`q0Anchor = "proton"`, `0` `float64`):**
  - `computations/probes/u-rung-casoratian-tie-d-probe.witness.json`
  - `computations/probes/h3a-per-partition-fr-borromean-probe.witness.json`
  - `computations/probes/uq-su2-bring54-lattice-gauge-probe.witness.json`

---

## 1. Bean `8we6` — Convention-D $\mathbb{Q}[\sqrt{3}]$ Rungs, Casoratian $W_2 / W_3$ Sign Test & $H_4$ Wall

1. **Exact $\mathbb{Q}[\sqrt{3}]$ Convention-D Rungs & C $\to$ D Gate Explanation:**
   - Under canonical Convention D ($z_D = q^3/(q^2 + 1)$), exact power-series extraction in $\mathbb{Q}(\sqrt{3})[s]/(s^9)$ gives:
     $$c_2^{\mathrm{even}, D} = -\frac{887}{144} - \frac{3\sqrt{3}}{4} = -7.45876032789888\dots, \qquad
       c_3^{\mathrm{even}, D} = \frac{733}{72} + \frac{15997\sqrt{3}}{405} = +78.59442412019588\dots,$$
     and shadow Casoratian $W_2^D = -2 c_2^{\mathrm{even}, D} + c_3^{\mathrm{even}, D} = +93.51194477599364\dots > 0$ (`conventionD_even_rungs_and_w2_pos`), whereas the legacy `-8.00641` figure belonged to excised Convention C.
2. **Parameter-Free Casoratian $W_3$ Sign Inversion (`casoratian_w3_quadrant_refutes_aw_positivity`):**
   - For any shared 3-term recurrence $x_{k+1} = A_k x_k + B_k x_{k-1}$, `rungCasoratian_step_eq_neg_B3_mul` proves $W_3 = -B_3 W_2$, so compact Askey–Wilson positivity ($B_3 < 0, W_2 > 0$) requires $W_3 > 0$.
   - On the $H_3$ $s^8$ scale estimate $c_4^{\mathrm{even, scale}} = -1657.57403579524\dots < 0$ (with $c_3^{\mathrm{even}, D} > 0$, $c_3^{\mathrm{odd}} = -2 < 0$, $c_4^{\mathrm{odd}} \approx -0.97 < 0$), **both** terms in $W_3$ are negative (`W_3 = -3391.38466298707... < 0`, `W_3 / W_2 = -36.26686... < 0`), refuting a shared compact AW $u$-recurrence on the $H_3$ scale estimate while certifying that all $H_4$ baryon sub-routes (Route B branching, Route A 9 framings, and connected-$\sigma_2$ projection) leak at $u^2$ (`h4_routeA_and_connected_sigma2_leakage_nonzero`).

---

## 2. Bean `7gfc` — Genuine $H_{3A}$ Per-Partition FR Pullback Test over Borromean Atom Words

1. **Universal 2-Row FR $(2, 1)$-Fraction Identity (`TwoRowFrobeniusPullbackWeights.lean`):**
   - Unblocks `7gfc` without any Clarabel/Rust fork rebuild using sparse SYT propagation in `hoefsmit_mpmath` at 85 dps across $^2\mathrm{H}$ ($H_6$), $^3\mathrm{H}$ ($H_9$), $^3\mathrm{He}$ ($H_9$), and $^4\mathrm{He}$ ($H_{12}$).
   - Proves over `[CommRing R]` (`twoRow_content_complement_and_fr_weight` & `twoRow_branching_certificates_H6_H9_H12`) that every 2-row Young diagram $(a, b)$ ($a + b = n = 3A$) has $m^{(a, b)}_{(1, 1, 1)} = 0$ and exact normalized $(2, 1)$ branching fraction
     $$\frac{2 m^{(a, b)}_{(2, 1)}}{\dim V^{(a, b)}} = \frac{2 b (a + 1)}{n(n - 1)} \in \Bigl[0,\; 1 - \frac{15}{4 n(n - 1)}\Bigr] \subset [0, 1) \quad (\forall A \ge 2).$$
2. **85-dps $H_{3A}$ Verdict (`scope-(a)` clean negative):**
   - Across all 4 structural $4_1$ Fricke candidates $\times$ 2 modes (`central` vs exact non-central `operator` projection $\mathrm{Tr}_{V^\lambda}(P^\lambda_{H_3}(w_{21})\rho_\lambda(W))$) $\times$ 2 placements (`both`, `atom_only`), single-trace $H_{3A}$ binding remains bounded by the convex-hull theorem (`twoRow_fr_weight_strictly_bounded_for_composite_A`), confirming at genuine $H_{3A}$ level that $O(1)$ per-partition FR weights cannot generate extensive nuclear binding.

---

## 3. Bean `qou-zwz6` — Route-2 $U_q(\mathfrak{su}_2)$ Lattice Gauge Theory on Bring's 4-Valent $\{5, 4\}$ Graph

1. **Scope-(b) Failure of Unregularized Levin–Wen Hypotheses (`BringFourValentUqLatticeGauge.lean`):**
   - Bring's $\{5, 4\}$ tessellation ($V = 30, E = 60, F = 24, \chi = -6, g = 4$) fails both Levin–Wen string-net hypotheses at real $q_0^{(p)} > 1$:
     - **(H1) 4-valent vertex multiplicity:** $\dim \mathrm{Inv}_{U_q(\mathfrak{su}_2)}(V_j^{\otimes 4}) = 2j + 1 > 1$ for all $j \ge 1/2$ (`= 2` at $j = 1/2$, with orthogonal $2\times 2$ Racah–Wigner quantum $6j$ recoupling verified to `< 1e-80`);
     - **(H2) Infinite total quantum dimension:** $\mathcal{D}_N^2(q_0^{(p)}) = \sum_{n=1}^N [n]_{q_0^{(p)}}^2$ diverges exponentially (`1.40417e11` at $N = 100$; `qIntClear_lower_bounds_and_unbounded`).
2. **Global Alekseev–Grosse–Schomerus / Buffenoir–Roche Genus-$4$ Convergence:**
   - Because Bring's surface has $\chi = 2 - 2g = -6 < 0$, Peter–Weyl integration over the $60$ $U_q(SU(2))$ edge holonomies weights spin $n = 2j + 1$ by $[n]_{q_0}^{\chi} = [n]_{q_0}^{-6} \le q_0^{-6(n - 1)}$ (`bring_genus4_partition_term_geometric_dominance`).
   - At $q_0^{(p)}$, the zero-area AGS / Buffenoir–Roche partition sum converges super-exponentially (`1 / (1 - q_0^{-6}) = 2.14916`, `< 1e-80` tail by $N = 350$) to
     $$Z_{\mathrm{AGS/BR}}(\Sigma_4; q_0^{(p)}) = \sum_{n=1}^{\infty} \frac{1}{[n]_{q_0^{(p)}}^6} = 1.01666172057851984887\dots < \zeta(6) = \frac{\pi^6}{945} = 1.017343061984449\dots,$$
     while the local self-adjoint regulated plaquette operator specification is isolated cleanly in the zero-instance §3b carrier `AgsBrBringHamiltonianSpec`.
