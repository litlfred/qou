# Eightfold Way & Hadron Derivation-Gap Drain Audit (`qou-gn6z`, `qou-ibck`, `qou-8p1e`)

- **Date:** 2026-12-16
- **Branch:** `claude/eightfold-baryon-mod3-cocasimir-drain-2026-12-16`
- **Intake Issue:** `#15182`
- **Epics & Beans:** Epics `qou-8lxd`, `qou-dtrs`; Beans `qou-gn6z`, `qou-ibck`, `qou-8p1e`
- **Calibration & Patch Semantics:** `NO FITTING, EXCEPT CAL-1/2/3` (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`). In QOU, $q(x) > 1$ is a **locally varying substrate deformation field** across cosmic patches; $q_0 \approx 1.1099785827514$ is solely the **local ambient benchmark value in our solar/galactic patch**. Zero measured values enter the Lean module.

---

## 1. Deliverables & Stage-`T2` Footprint

| Artifact | Stage / Precision | Key Properties |
|---|---|---|
| `folio/quantum-observable-universe/lean/QOU/EightfoldWay/BaryonTrialitySuperselectionAndN6CoCasimir.lean` | Stage `T2` (`[CommRing R]` / `[IsStrictOrderedRing R]`) | `0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `Module`/`LinearMap`, `0` `[Field]`, `0` `Classical`, `0` `ℝ`/`ℂ` |
| `computations/eightfold_way/eightfold_baryon_triality_n6_cocasimir_probe.py` + `.witness.json` | `WORK_DPS = 95`, `OUT_DPS = 85`, `QOU_WITNESS_STRICT_FLOAT64=1` | 2-commit producer-first `scriptCommitSha`, symbolic + 85-dps verification across locally varying $q(x) > 1$ |

---

## 2. Formalized Results & Honest Scope-(a)/(b) Assessment

### 2.1 Bean `qou-gn6z` — $\mathbb{Z}/3\mathbb{Z}$ Colour-Centre Triality on $\Lambda^p W$ & `conj:baryon-number-superselection` Reduction

1. **Exterior Rank Cutoff & $\mathbb{Z}/3\mathbb{Z}$ Triality Singlet Selection (`extRank3_profile_and_cutoff`, `trialityProjectorSum_selects_mod_three`):**
   On the rank-3 colour exterior algebra $\Lambda^p W$ ($\dim W = 3$, ranks $\binom{3}{p} = [1, 3, 3, 1]$ for $0 \le p \le 3$ and $0$ for $p \ge 4$), any primitive cube-root colour-centre phase $\omega \in R$ ($1 + \omega + \omega^2 = 0 \implies \omega^3 = 1$) gives unnormalized $\mathbb{Z}/3\mathbb{Z}$ projector sum
   $$1 + \omega^p + (\omega^2)^p = \begin{cases} 3, & p \equiv 0 \pmod 3 \;\; (p \in \{0, 3\}), \\ 0, & p \equiv 1, 2 \pmod 3 \;\; (p \in \{1, 2\}). \end{cases}$$
   Thus $\mathbb{Z}/3\mathbb{Z}$ triality invariance selects $p = 0$ ($\Lambda^0 W \cong R$, vacuum/meson singlets $B = 0$) and $p = 3$ ($\Lambda^3 W \cong R$, antisymmetric 3-quark baryon singlets $B = +1$, and $\Lambda^3 W^\vee$ antibaryons $B = -1$), while projecting out open quarks ($p = 1$) and diquarks ($p = 2$).
2. **Additive Conservation & `'t Hooft` $N_g = 3$ Modulo-3 Superselection (`triality_additive_and_thooft_mod3_conservation`):**
   Net quark-minus-antiquark number $q_{\mathrm{net}} = n_q - n_{\bar{q}}$ adds under tensor products, colour-singlet confinement $q_{\mathrm{net}} = 3 B$ forces integer baryon number $B \in \mathbb{Z}$, and arbitrary $N_g = 3$ electroweak `'t Hooft` anomaly jumps $B' = B + 3 k$ preserve $B' \equiv B \pmod 3$.
3. **Minimality of $B = 1$ & Isolated Cluster-Energy Premise (`mod_three_class_one_minimality`, `proton_mod3_stability_from_cluster_floor`):**
   In the residue class $\{B \in \mathbb{Z} \mid B \equiv 1 \pmod 3\} = \{\dots, -5, -2, 1, 4, 7, \dots\}$:
   - $B = 1$ is the unique lowest positive integer ($B > 0 \wedge B \ne 1 \implies B \ge 4$);
   - Every state with $B \equiv 1 \pmod 3$ and $B \ne 1$ satisfies $|B| \ge 2$ ($B \le -2$ or $B \ge 4$).
   - **Honest gap reduction:** `BaryonNumberModSuperselection 3` reduces cleanly from three axioms to one remaining kinematic premise: *every multi-(anti)baryon colour-singlet channel with $|B| \ge 2$ satisfies the rest-energy cluster bound $E_i \ge E_p$* (complementing $B = 1$ single-baryon minimality $E_p < E_n$).

### 2.2 Bean `qou-ibck` — Exact Cleared Frobenius Co-Casimir Trace Across All $p(6) = 11$ Partitions

1. **Division-Free Hook-Length Proof Over `[CommRing R]` (`dimQ6_mul_hookProd_eq_qFact6`):**
   Across all $11$ partitions $\lambda \vdash 6$ (`(6), (5,1), (4,2), (4,1,1), (3,3), (3,2,1), (3,1^3), (2^3), (2^2,1^2), (2,1^4), (1^6)`), every balanced $q$-hook dimension factors over five Laurent polynomials in $R[q, q^{-1}]$:
   $$\Phi_2 = q + q^{-1}, \quad \Phi_3 = q^2 + 1 + q^{-2}, \quad \Phi_4 = q^2 + q^{-2}, \quad \Phi_5 = q^4 + q^2 + 1 + q^{-2} + q^{-4}, \quad \Phi_6 = q^2 - 1 + q^{-2},$$
   and satisfies $\mathrm{dimQ6}(q, q^{-1}, \lambda) \cdot \prod_{h \in \mathrm{hooks6}(\lambda)} [h]_q = [6]_q!$ identically when $q \cdot q^{-1} = 1$ (with Burnside check $\sum_{\lambda \vdash 6} (f^\lambda)^2 = 720 = 6!$ at $q = 1$).
2. **Exact Cleared Rational Pin at $n = 6$ (`cleared_n6_coCasimir_trace_pinned`, `n6_coCasimir_strict_pos_across_local_patches`):**
   With least common denominator $D_6(q) := \Phi_2^3 \Phi_3^2 \Phi_4 \Phi_5 \Phi_6$ and cleared numerator
   $$N_6(q) := 2 D_6(q) + 2 \Phi_2^3 \Phi_3^2 \Phi_4 \Phi_6 + 2 \Phi_2^3 \Phi_4 \Phi_5 + 2 \Phi_2^3 \Phi_3^2 \Phi_6 + 2 \Phi_2^3 \Phi_3^2 \Phi_4 + \Phi_3^2 \Phi_5,$$
   the $n = 6$ co-Casimir trace is uniquely pinned by $D_6(q) \cdot \mathrm{coCasimir}_6 = N_6(q)$ (`2365 / 720 = 473 / 144` at $q = 1$, strictly positive on every local patch $q(x) > 1$).

| Quantity / Patch Regime | Exact / 85-dps Value (first 16 digits shown) | Notes |
|---|---|---|
| Classical $q = 1$ ($n = 6$, $11$ partitions) | $2365 / 720 = 473 / 144 \approx 3.284722222222222$ | $\sum_{\lambda \vdash 6} (f^\lambda)^2 = 720 = 6!$ |
| Underdense patch $q(x) = 41/37$ ($n = 6$) | $3.204664147865894$ | Strictly below $473/144$ |
| **Local ambient patch $q_0$ ($n = 6$, full $11$ partitions)** | **$3.202134001221746$** | $N_6(q_0) / D_6(q_0) = 2686.076025567919 / 838.839356673728$ (`res < 10^{-94}`) |
| Local ambient patch $q_0$ ($n = 6$, 2-row TL $\ell(\lambda) \le 2$, $4$ partitions) | $1.478510633547685$ | `(6), (5,1), (4,2), (3,3)`; remaining $7$ partitions with $\ell \ge 3$ contribute $1.723623367674061$ |
| Steep gravitational cusp $q(x) = 5/4$ ($n = 6$) | $2.961137752577496$ | Monotonically approaches $2^+$ (the two 1D reps `(6), (1^6)`) as $q(x) \to \infty$ |
| Co-Casimir ladder $n = 2, 3, 4, 5, 6$ at local patch $q_0$ | `2`, `2.497290545604916`, `3.146400763219617`, `3.030525285037072`, `3.202134001221746` | Extends `knot-mass-formula-unified.lean` (`n ≤ 5`) to `n = 6` (`^6Li` / 6-strand sector) |

### 2.3 Bean `qou-8p1e` — $S_4$ Marked-Pair Exclusion & Minimal-Premise Independence Table

`a4_no_invariant_projective_line_in_three_space` proves over `[CommRing R]` that any vector $v \in R^3$ scaled into itself by $V_4 \subset A_4$ and the 3-cycle $c_3 \in A_4$ satisfies $2 v_0^2 = 2 v_1^2 = 2 v_2^2 = 0$ ($v = 0$ over `[IsStrictOrderedRing R]`), so faithful $S_4 \subset \mathrm{PGL}_3$ has minimum $\mathbb{P}^2$-orbit size $3$ (`[1:0:0]`, `[1:1:1]` size $4$, `[1:1:0]` size $6$).

| Configuration / Escape Route | `(H1, H2, H3)` Truth Profile | Scope Classification | What Survives & What It Costs |
|---|---|---|---|
| **Joint single-node Bring $\to$ Klein route** | `(True, True, True)` | **Scope-(b) structural exclusion** (`marked_pair_three_premises_inconsistent`) | `H1` supplies $2$ marked preimages of the single node; `H2 + H3` force every $S_4$-orbit on $\mathbb{P}^2$ to have size $\ge 3$. Inconsistent. |
| **Escape 1 — Drop `H3` (`escapeDropH3_hyperelliptic`)** | `(True, True, False)` | **Scope-(a) consistent escape** | Keeps 1-node $g_a = 4 \to g_{\mathrm{norm}} = 3$ and faithful $S_4$ ($y^2 = x^8 + 14 x^4 + 1$, $|\mathrm{Aut}| = 48 \supset S_4$). Target is hyperelliptic, **not** the Klein quartic; octonionic Fano/$G_2 \supset SU(3)$ colour algebra is unaffected (`2026-08-07` Klein dependency audit). |
| **Escape 2 — Drop `H1` (`escapeDropH1_threeNode`)** | `(False, True, True)` | **Scope-(a) consistent escape** | Keeps faithful $S_4$ on a smooth plane quartic in $\mathbb{P}^2$ by allowing $\delta = 3$ nodes ($6$ marked points realized by size-$3$ or size-$6$ $\mathbb{P}^2$-orbits), at the cost of rewriting the $g_a = 4 \to g_g = 3$ single-node genus chain. |
| **Escape 3 — Drop `H2` (`escapeDropH2_quotientS3`)** | `(True, False, True)` | **Scope-(a) consistent escape** | Keeps 1-node $g_a = 4 \to g_{\mathrm{norm}} = 3$ and smooth plane quartic in $\mathbb{P}^2$ via $S_4 \twoheadrightarrow S_4 / V_4 \cong S_3$ (order $6$, fixing $[1:1:1]$), at the cost of dropping faithful $S_4$ survival. |

---

## 3. Literature Checked

1. **G. 't Hooft (1976)**, *"Symmetry Breaking through Bell–Jackiw Anomalies"*, *Phys. Rev. Lett.* **37**, 8–11 (`[thooft1976]`): establishes electroweak instanton transitions with $\Delta B = \Delta L = N_g$, making baryon number conserved modulo $N_g = 3$ rather than strictly over $\mathbb{Z}$.
2. **W. Pusz & S. L. Woronowicz (1978)**, *"Passive States and KMS States for General Quantum Systems"*, *Comm. Math. Phys.* **58**, 273–290 (`[pusz-woronowicz1978]`): passivity and exact zero decay width of the ground state within an isolated superselection sector.
3. **M. Geck & G. Pfeiffer (2000)**, *Characters of Finite Coxeter Groups and Iwahori–Hecke Algebras*, Oxford University Press (`[geck-pfeiffer2000]`): generic degrees, Schur elements, and symmetrizing traces $\tau_0$ on Iwahori–Hecke algebras $H_n(q)$ across partitions $\lambda \vdash n$.
4. **I. G. Macdonald (1995)**, *Symmetric Functions and Hall Polynomials*, 2nd ed., Oxford University Press (`[macdonald1995]`): Young-diagram hook-length product formula and $q$-hook specialization.
5. **I. V. Dolgachev (2012)**, *Classical Algebraic Geometry: A Modern View*, Cambridge University Press, Ch. 6 (`[dolgachev2012]`): automorphism groups of smooth plane quartics vs hyperelliptic genus-3 curves (Klein quartic $|\mathrm{Aut}| = 168$, Fermat quartic $|\mathrm{Aut}| = 96$, hyperelliptic $y^2 = x^8 + 14 x^4 + 1$ with $|\mathrm{Aut}| = 48 \supset S_4$).
