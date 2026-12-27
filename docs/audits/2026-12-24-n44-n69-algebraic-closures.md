# Pure Stage-`T2` Algebraic Closures of `N44` and `N69` (2026-12-24)

- **Lean 4.24.0 Module (Stage `T2`):** [`folio/quantum-observable-universe/lean/QOU/Nuclear/N44AndN69AlgebraicClosures.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/N44AndN69AlgebraicClosures.lean) (registered in `QOU.lean`, **21** pure `[CommRing R]` / `[IsStrictOrderedRing R]` theorems, `0 sorry`, `0` custom axioms, `0 ℝ/ℂ`, `0 [Field]`, `0 Matrix`, `0 Classical`, `lean-best-practices-lint`: `critical=0, major=0, minor=0`).
- **85-dps Certified Probe & Witness:** [`computations/nuclear/n44_n69_algebraic_closures_probe.py`](../../computations/nuclear/n44_n69_algebraic_closures_probe.py) → `computations/nuclear/n44-n69-algebraic-closures.witness.json` (`WORK_DPS = 95`, `OUT_DPS = 85`, `flint.arb` 115-dps ball enclosures with max residual upper bound `< 6.02 × 10⁻¹¹⁵`, `q0Anchor = "proton"`, `0` raw float64, `0` fitted parameters, `selected = "none"`, `7/7` assertions passed).
- **Retirement Readiness:** Both **`N44`** (`→ merged into N18 + N34`) and **`N69`** (`→ collapsed into N26 + retired N23`) are now backed by complete Stage-`T2` algebraic closure theorems and ready for the owner-authorized N-table closure batch (this PR intentionally leaves `intro-named-choices.md` and `scripts/named-choices-baseline.json` untouched so the proof PR merges cleanly first).

---

## 1. `N44` — $\mathbb{Z}/3$-Triality Colour-Singlet Closure (`N44 → N18 + N34`)

### 1.1 Exact Remaining Choice Before This PR
`T2N44SplitIndependence` and `T2ThermalStepRegister` established that `N18` per-cell gluing plus the open/closed ribbon-trace endpoints ($s_0 = z_2 = q^3/(q^2+1)$, $s_4 = \tau(e) = 1/[2]_q$, thermal step $z_2 = q^2\tau(e)$) determine the balanced share $s_{11} = q/[2]_q$ and all closed-layer $L_n$ class counts for every $n \ge 1$, leaving **one free number**: the split $(w_T, w_O)$ between tetrahedral and octahedral cell factors subject to $w_T^2 w_O^2 q^2 = 1$. Inside the colour-extended sixth-root ribbon ring $\mathbb{Z}[r, r^{-1}]$ ($r^3 = s$, $s^2 = q = r^6$), the rival splits $(r^{-2}, r^{-4})$ and $(r^{-4}, r^{-2})$ require a cube root $r^2 = q^{1/3}$ ("colour twist").

### 1.2 New Stage-`T2` Proof Closing the Last Bit into `N18` + `N34`
Under `N34` ($\Lambda^3 W \cong \mathbf{1}$), the colour fundamental $W$ carries $\mathbb{Z}/3$-triality $1 \pmod 3$, $\overline{W} \cong \Lambda^2 W$ carries triality $2 \pmod 3$, and colour-singlet nuclear bonds carry **triality $0 \pmod 3$**. Modelling the colour-extended ribbon ring explicitly over any `[CommRing R]` as the free rank-3 algebra `ColourExt3 R` ($R[r]/(r^3 - s)$) with order-3 $\mathbb{Z}/3$-triality automorphism $\gamma_\omega(a_0 + a_1 r + a_2 r^2) = a_0 + \omega a_1 r + \omega^2 a_2 r^2$ ($\omega^2 + \omega + 1 = 0$), we prove:

| Theorem (`QOU.Nuclear.N44AndN69AlgebraicClosures`) | Mathematical Statement |
|---|---|
| `trialityAut_mul`, `trialityAut_cube_and_fixes_aether` | $\gamma_\omega$ is an order-3 $R$-algebra automorphism fixing the uncoloured aether ring $R$ (hence $s = r^3$ and $q = s^2$). |
| `trialityTrace_kills_coloured` | $\operatorname{Tr}_{\mathbb{Z}/3}(x) = x + \gamma_\omega(x) + \gamma_\omega^2(x) = 3 a_0$ annihilates both colour-charged sectors identically. |
| `colour_triality_fixed_iff_aether` | Whenever $3$ is regular in $R$, $\gamma_\omega(x) = x \iff a_1 = a_2 = 0$ (colour-singlet fixed ring $=$ uncoloured aether ring). |
| `n44_all_rival_sixth_root_splits_colour_charged` | For EVERY strictly-lowering sixth-root split $a + b = 6$ ($a, b \ge 1$), ALL four unequal rivals $(1,5), (2,4), (4,2), (5,1)$ have $3 \nmid a \land 3 \nmid b$ (non-zero colour triality on every single tetrahedron and octahedron, with $|\gamma_\omega(r_0^{-2}) - r_0^{-2}| = \sqrt{3}\,r_0^{-2} \approx 1.67285$ at proton $q_0$). |
| `n44_colour_singlet_four_way_equivalence` | Over any ordered ring ($1 < r$, $s = r^3$, $q = r^6$, $w_T^2 w_O^2 q^2 = 1$), the four conditions are pairwise equivalent: **(1) `N34` colour-singlet bond ($3 \mid a, b$) $\iff$ (2) aether-ring factors ($w_T, w_O \in \mathbb{Z}[s, s^{-1}]$) $\iff$ (3) link-locality ($w_T = w_O$) $\iff$ (4) equal half-step ($a = b = 3$, $w_T = w_O = s^{-1}$)**. |
| `n44_five_class_half_twist_shares` | Uniquely yields $[2]_q s_k = s^{4-k}$ and $(q^2+1)s_k = s^{6-k}$ for $k \in \{0,1,2,3,4\}$ (verified at $q_0$ to `< 6.02 × 10⁻¹¹⁵` in `flint.arb`). |

**Honest scope boundary:** This closes `N44` into `N18` + `N34` once cell factors are ribbon-ring scalars in $\mathbb{Z}[r^{\pm 1}]$ (`T2N44StructureUnitSplit`) and colour-singlet nuclear bonds are $\mathbb{Z}/3$-triality invariant. Arbitrary continuous positive numbers $w_T \in (q^{-1}, 1)$ outside the ribbon ring remain ruled out only by the ribbon-structure-unit premise.

---

## 2. `N69` — $H_3(R, q)$ Gauge Invariance & Uniqueness of Retired `N23`'s $E_Z$ (`N69 → N26 + N23`)

### 2.1 Exact Remaining Choice Before This PR
`QOU.StandardModel.ElectronVertexChargePart` proved that any element $Y$ commuting with $H_3 = \langle s, t \rangle$ and preserving $\tau$ against $S = q^3 [3]! e_{(3)}$ and $N = q^{-3} [3]! e_{(1,1,1)}$ forces the exact zero second form factor $\tau(e V) - \tau(e Y) = 0$ at every strand count $n \ge 3$. What remained open in `N69` was **why** the charge part must satisfy those two requirements rather than being an independent projection axiom (like $E_{Z(H_4)}$, which gave $\pm 3/5$ at $n = 4$).

### 2.2 New Stage-`T2` Proof Collapsing `N69` into `N26` + Retired `N23`
Constructing the full 6-dimensional three-strand Hecke algebra `H3 R` over any `[CommRing R]` (`q * qi = 1`, basis $1, s, t, st, ts, sts$, 216/216 associativity checks exact), we prove:

| Theorem (`QOU.Nuclear.N44AndN69AlgebraicClosures`) | Mathematical Statement |
|---|---|
| `h3_mem_center_iff` | Exact centre characterization with zero regularity assumptions: $Y \in Z(H_3) \iff (c_1 = c_2 \land c_3 = c_4 \land c_5 = c_1 + (q - q^{-1}) c_3)$. |
| `h3_central_idempotents_algebra`, `h3_center_cleared_spectral_decomp` | Exact orthogonality, idempotence, and partition of unity $q^{-3} S + q^3 N + M = [3]! \cdot 1$ ($M = [2]_q(2 + h(s+t) - (st+ts)) = [3]! e_{(2,1)}$), and exact cleared spectral decomposition $[3]! \cdot Y = \alpha_3(Y) q^{-3} S + \alpha_{111}(Y) q^3 N + \alpha_{21}(Y) M$ for every $Y \in Z(H_3)$. |
| `h3_electron_specht21_trace_zero` | For EVERY trace $\tau$ on $H_3(R, q)$, the `N26` electron word $e = sts$ annihilates the 2D Specht $(2,1)$ block identically: $\tau(e \cdot M) = 0$ and $[3]! \tau(e \cdot Y) = \tau(S Y) - \tau(N Y)$. |
| `h3_n69_plus_trace_uniquely_forces_n23_EZ`, `h3_n69_unique_eq_n23_EZ` | On $H_3(R, q)$, `N69`'s conditions ($Y \in Z(H_3)$, $\tau(SY)=\tau(SX)$, $\tau(NY)=\tau(NX)$) **plus** total trace preservation $\tau(Y)=\tau(X)$ force ALL THREE defining block equations of retired `N23`'s centre conditional expectation $E_Z(X)$, with $\tau(S)\tau(N)\tau(M)[3]! \cdot (Y_1 - Y_2) = 0$. On the rank-2 Jones–Ocneanu $\mathrm{TL}_3$ trace (`h3_rank2_markov_alt_vanishes`), $\tau(N) = 0$ identically and $E_Z(X)$ is unique in $\mathrm{TL}_3 = H_3/(N)$; on the rank-3 colour trace $\tau(N) \approx 0.158723 > 0$, $E_Z(X)$ is unique in $H_3$. |
| `h3_photon_vertex_n23_conjugation_average_exact` | For `N1`'s chiral photon vertex $V = s t^{-1}$, the cleared `N23` **conjugation average** $Z_V = V + V^{-1} = (st + ts) - (q - q^{-1})(s + t)$ ($= 2 E_Z(V)$) is **strictly central in $H_3(R, q)$ over $\mathbb{Z}[q, q^{-1}]$**, has exact block eigenvalues $(2, 2, -(q^2 - 1 + q^{-2}))$ ($\alpha_{21}(E_Z(V)) \approx -0.521853$ at $q_0$), preserves $\tau$ on $1, S, N, M$ for **every** trace $\tau$, and forces the exact zero second form factor $\tau(e \cdot Z_V) = 2 \tau(e \cdot V) = 2 \tau(e)$ with ZERO regularity assumptions! |
| `tower_n23_center_expectation_implies_n69` | At any tower height $n \ge 3$, composing the Markov conditional expectation $E_n : H_n \to H_3$ with retired `N23`'s $E_Z : H_3 \to Z(H_3)$ automatically satisfies both `N69` conditions (whereas projecting to ambient $Z(H_4)$ violates $Z(H_3)$-linearity because $S$ and $N$ are not central in $H_4$). |

**Honest scope boundary:** `N69` adds no independent projection axiom beyond `N26` (the confined electron's algebra is $H_3$) and retired `N23` (observable charts of a confined particle are read through the trace-preserving centre conditional expectation $E_Z$ on the particle's own algebra $H_3$ after tracing out spectators via Markov $E_n$). No anomalous magnetic moment $a_e$ is derived from tree-level $g_0 = 2$.

---

## 3. Literature

1. D. Kazhdan and H. Wenzl, *Reconstructing monoidal categories*, Adv. Soviet Math. **16** (1993) 111–136 — $\mathbb{Z}/N$-twists and braidings on $\mathrm{SU}(N)_k$ fusion categories (`N34` / `N44`).
2. S. Feng, E. C. Rowell, and S. Ming, *Braided $\mathrm{SU}(N)_k$ categories and $\mathbb{Z}/N$-twists* (2022) — classification of the six braidings on $\mathrm{SU}(3)_k$ by $\mathbb{Z}/3$ characters (`N34` / `N44`).
3. V. F. R. Jones, *Hecke algebra representations of braid groups and link polynomials*, Ann. of Math. **126** (1987) 335–388 — Ocneanu–Jones Markov trace and Temperley–Lieb quotient $\mathrm{TL}_3 = H_3/(N)$ (`N44` / `N69`).
4. H. Wenzl, *Hecke algebras of type $A_n$ and subfactors*, Invent. Math. **92** (1988) 349–383 — central idempotents and conditional expectations on the Hecke tower $H_3 \subset H_n$ (`N69`).
5. M. Geck and G. Pfeiffer, *Characters of Finite Coxeter Groups and Iwahori–Hecke Algebras*, Oxford University Press (2000), Ch. 8 — cocentre trace basis of $H_n(q)$ and conjugacy-class central averages (`N69` / `N23`).
6. F. M. Goodman, P. de la Harpe, and V. F. R. Jones, *Coxeter Graphs and Towers of Algebras*, MSRI Publications **14**, Springer (1989) — trace-preserving conditional expectations onto the centre of finite-dimensional multimatrix algebras (`N23` / `N69`).
