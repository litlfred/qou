# Eightfold Way Derivation-Gap Drain: 2D State-Sum `=` Lattice Gauge Theory, Partition-Function Unification, & Bring's `60` Weierstrass Points (`qou-1puy`, `qou-3ffh`, `qou-ak28`)

**Date:** `2026-12-16`  
**Epic:** `qou-8lxd` (*Eightfold Way / SM derived from QOU*)  
**Beans addressed:** `qou-1puy`, `qou-3ffh`, `qou-ak28`  
**Tracking issue:** `#15233`  
**Anti-fit & local-patch discipline:** `NO FITTING, EXCEPT CAL-1/2/3` (`fitted_parameters = 0`, `selected = "none"`). Across the framework $q(x) > 1$ varies locally across spacetime patches; $q_0 = q_{\mathrm{at}}(95)$ enters strictly in the companion 85-dps witness as our local proton-pinned ambient patch benchmark (`q0Anchor = "proton"`).

---

## 1. Deliverables & Pre-Transcription Stage-`T2` Footprint

This tranche adds **four net-new files** (`0` edits to existing tracked files, `0` conflicts with sibling branches or open PR `#14678`):

1. **Stage-`T2` Lean 4 proof module:**
   `folio/quantum-observable-universe/lean/QOU/EightfoldWay/StateSumLatticeGaugeFrobeniusAndBringWeierstrass.lean`
   - **Pre-transcription stage:** `Stage T2` (`t4_hits = 0`, `t3_hits = 0`).
   - **Base ring:** `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`.
   - **Axiom & strangler audit:** `0` `sorryAx`, `0` custom axioms, `0` `Matrix`, `0` post-transcription `Module`/`LinearMap`/`Algebra`, `0` `[Field]`, `0` `Classical`, `0` `noncomputable`, `0` `ℝ`/`ℂ`, `0` empirical literals, `0` global instances on provenance structures (Rule 13a).
2. **85-dps proton-pinned zero-fit verification probe:**
   `computations/eightfold_way/eightfold_lattice_statmech_bring_weierstrass_probe.py`
   - `WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `selected = "none"`, `0` `float64` literals.
3. **Committed 85-dps witness (`0` `SELF-stale` via two-commit stamp):**
   `computations/eightfold_way/eightfold-lattice-statmech-bring-weierstrass.witness.json`
4. **Audit report:**
   `docs/audits/2026-12-16-eightfold-lattice-statmech-bring-weierstrass.md`

---

## 2. Theorem-by-Theorem Summary & 85-dps Local Patch Benchmark Verification

### Section 1 — `qou-1puy`: 2D State-Sum Pachner Invariance `=` 2D Discrete Lattice Gauge Theory & $q \to 1$ Shadow

Bean `qou-1puy` requires a proved Lean bridge showing that a triangulation-invariant 2D surface state sum (Fukuma–Hosono–Kawai / Turaev–Viro 2D shadow) is algebraically a 2D discrete lattice gauge theory (Migdal–Rusakov character expansion), with classical lattice Yang–Mills recovered as the $q \to 1$ shadow:

- **`fhk_pachner_22_flip_invariance` (`[CommRing R]`, `0 Matrix`):** Formalises a non-diagonal cyclic Frobenius 2D state-sum datum $(C_{ijk}, g^{ab})$ and proves exact invariance of the glued 4-gon state sum under `2-2` Pachner bistellar diagonal flip:
  $$\sum_{a,a'} C(i, j, a)\, g(a, a')\, C(a', k, l) = \sum_{b,b'} C(j, k, b)\, g(b, b')\, C(b', l, i).$$
- **`fhk_pachner_13_subdivision_special_frobenius` (`[CommRing R]`):** In the orthogonal character-idempotent basis ($d_r \cdot d_{\mathrm{inv}, r} = 1$), proves local `2-2` flip invariance ($d_r d_{\mathrm{inv}, r} d_r = d_r$) and `1-3` stellar subdivision invariance ($\Delta V = +1, \Delta E = +3, \Delta F = +2 \implies d_r^3 d_{\mathrm{inv}, r}^3 d_r^1 = d_r$), preserving multiplicative plaquette area fusion $w_1 w_2 w_3$.
- **`stateSum2D_eq_migdalRusakov2D_and_bring_invariance` (`[CommRing R]`):** Proves that for *every* cellular decomposition $(V, E, F)$ of a closed orientable genus-$g \ge 1$ surface satisfying $E = V + F + (2g - 2)$ ($V - E + F = 2 - 2g$),
  $$Z_{\mathrm{cell}}(V, E, F) = \sum_{r} d_r^V\, d_{\mathrm{inv}, r}^E\, d_r^F\, w_r = \sum_r d_{\mathrm{inv}, r}^{2g - 2}\, w_r = Z_{\mathrm{MR}}(g).$$
  In particular, on Bring's genus-$4$ surface ($\chi = -6, 2g - 2 = 6$), the $\{5, 4\}$ regular map $(30, 60, 24)$, dual $\{4, 5\}$ map $(24, 60, 30)$, $4$-vertex triangulation $(4, 30, 20)$, and $1$-face fundamental $16$-gon $(1, 8, 1)$ evaluate to the **identical** partition sum (`95-dps residual = 1.20e-94`).
- **`balancedQDim_at_one` (`[CommRing R]`):** Proves `[n]_{q=1} = n` for all $n \in \mathbb{N}$, recovering the classical 2D $\mathrm{SU}(2)$ Migdal–Rusakov zero-area limit $\sum_{n=1}^\infty n^{-6} = \zeta(6) = \pi^6 / 945 = 1.01734306\dots$ as the $q \to 1^+$ shadow of the exact infinite-spin sum $Z_{\mathrm{MR}}(g=4; q_0, w=1) = 1.0166617205785\dots$ (enclosed to all 85 decimal places by the proved geometric remainder bound $q_0^{-6 \cdot 330}/(1 - q_0^{-6}) = 4.07 \times 10^{-90}$).

---

### Section 2 — `qou-3ffh`: Three-Way Partition-Function Unification ($Z_{\mathrm{vertex}} = \sum_{\lambda \vdash n} W_\lambda \chi^\lambda = \mathrm{tr}_M$) & $\beta = \ln q$ Boltzmann Law

Complementing open PR `#14678` (`BraidKnotOctonion/StateSumMarkovTrace.lean`, which treats the matrix-level $\mathfrak{sl}_2$ closure), Section 2 proves over `[CommRing R]` with **`0 Matrix` and `0 [Field]`** all three legs (`R1`, `R2`, `R3`) of `qou-3ffh`:

1. **`partition_unification_H2_three_way` ($n = 2$, `H₂(q)`):** On every $x = c_0 + c_1 \sigma \in H_2(q)$, the $4$-state $U_q(\mathfrak{sl}_2)$ 6-vertex transfer-matrix sum, the Frobenius Young-diagram character sum $[3]_q \chi^{(2)}(x) + [1]_q \chi^{(1,1)}(x)$, and the $[2]_q^2$-cleared convention-D Markov trace $d^2 \mathrm{tr}_{M, z_D}(x)$ ($z_D = q^2 / d = q^3/(q^2+1)$) agree identically (`95-dps residual = 0.0`).
2. **`ocneanu_frobenius_markov_H3_universal` ($n = 3$, general Markov parameter $z$):** For *every* $z \in R$ and *every* 6-basis normal-form element $x \in H_3(h)$,
   $$[2]_q [3]_q\, \mathrm{tr}_{M, z}(x) = \widetilde{W}_{(3)} \chi^{(3)}(x) + \widetilde{W}_{(2,1)} \chi^{(2,1)}(x) + \widetilde{W}_{(1,1,1)} \chi^{(1,1,1)}(x)$$
   with $\widetilde{W}_{(3)} = (q_i + z)(q_i^2 + d z)$, $\widetilde{W}_{(2,1)} = d(1 + h z - z^2)$, $\widetilde{W}_{(1,1,1)} = (q - z)(q^2 - d z)$.
3. **`partition_unification_H3_sl2_eight_state` ($8$-state $U_q(\mathfrak{sl}_2)$) & `partition_unification_H3_sl3_twentyseven_state` ($27$-state Eightfold Way $U_q(\mathfrak{sl}_3)$):**
   - At $N = 2$ ($z_D = q^2 / d$), $\widetilde{W}_{(1,1,1)} = 0$ identically (two-row cap) and the explicit $8$-state 6-vertex spin sum equals $[4]_q \chi^{(3)}(x) + [2]_q \chi^{(2,1)}(x) = [2]_q^3 \mathrm{tr}_{M, z_D}(x)$ (`residual = 5.99e-95`).
   - At $N = 3$ ($z_{\mathfrak{sl}_3} = q^3 / [3]_q$, colour-triplet weights $(q^{-2}, 1, q^2)$), the explicit **$27$-configuration $U_q(\mathfrak{sl}_3)$ Jimbo vertex state sum** equals the **Eightfold Way $q$-Frobenius sum**
     $$[10]_q\, \chi^{(3)}(x) + [8]_q\, \chi^{(2,1)}(x) + 1 \cdot \chi^{(1,1,1)}(x) = [3]_q^3\, \mathrm{tr}_{M, q^3/[3]_q}(x)$$
     (`residual = 4.79e-94`), where $[10]_q = (h^2 + 2)(h^4 + 5 h^2 + 5)$ ($10.66905\dots$ at $q_0$, $10$ at $q = 1$), $[8]_q = d^2 (h^2 + 2) = [2]_q [4]_q$ ($8.26415\dots$ at $q_0$, $8$ at $q = 1$), $[1]_q = 1$, satisfying $[10]_{q_0} + 2 [8]_{q_0} + 1 = [3]_{q_0}^3 = 28.19734\dots$ ($10 \cdot 1 + 8 \cdot 2 + 1 \cdot 1 = 27$ at $q = 1$).
4. **`boltzmann_lnq_dictionary_ring_law` (`R1`, $\beta = \ln q$):** Proves multiplicative Boltzmann energy composition $q_i^{E_1 + E_2} = q_i^{E_1} q_i^{E_2}$ and strict Gibbs ordering $q_i^{E_2} < q_i^{E_1}$ for $1 < q, E_1 < E_2$. At $\beta_0 = \ln q_0 = 0.10434072\dots$, the normalised Eightfold Way block probabilities $y_\lambda = \dim_q(V_\lambda)/[3]_{q_0}^3$ define effective dimensionless block energies $E_{(3)} = 9.31449\dots < E_{(2,1)} = 11.76244\dots < E_{(1,1,1)} = 32.00311\dots$ with $y_{(3)} + 2 y_{(2,1)} + y_{(1,1,1)} = 1$ (`residual = 1.87e-96`).

---

### Section 3 — `qou-ak28`: Bring's `60` Simple Weierstrass Points, Cubic $t^3 + 2 t^2 + 3 t + 4 = 0$, & $S_5$ Subgroup Orbits

Bean `qou-ak28` investigates the $60$ Weierstrass points of Bring's genus-$4$ curve $\mathcal{B} = \{\sum_{i=1}^5 x_i = \sum x_i^2 = \sum x_i^3 = 0\} \subset \mathbb{P}^4$ (`selected = "none"`), correcting both the hyperelliptic "$10$ fermion slots" numerology ($10 \times 6 = 60$) and a retired draft's impossible "$24 + 36 = 60$" $S_5$-orbit claim ($120 \bmod 36 = 12 \neq 0$):

1. **`bring_transposition_fixed_point_weierstrass_cubic` (`[CommRing R]`):** By Newton's power-sum identities, any $\mathbb{Z}/2$-transposition fixed point $(1, 1, a, b, c)$ on $\mathcal{B}$ satisfies $a + b + c = -2$, $2(ab + bc + ca) = 6$, $6 abc = -24$, so $(a, b, c)$ are the roots of
   $$t^3 + 2 t^2 + 3 t + 4 = 0, \qquad \Delta = -200 = -2^3 \cdot 5^2 \neq 0$$
   (`real root = -1.65062919...`, `complex conjugate pair = -0.17468540... +- 1.54686889... i`), producing $\binom{5}{2} \times 3! = 10 \times 6 = 60$ distinct points in a **single transitive $S_5$-orbit** (stabiliser $\langle (i\ j) \rangle \cong \mathbb{Z}/2$, $120 / 2 = 60$).
2. **`z2_parity_gap_lower_bound_and_hurwitz_sixty_saturation` (`ℕ` + 95-dps Wronskian audit):**
   - Under a transposition $\tau = (0\ 1)$ fixing $p \in W_{60}$ and reversing local coordinate $u \mapsto -u$, $H^0(\mathcal{B}, K_{\mathcal{B}}) \cong V_{\mathrm{std}}^*$ splits into **three $\tau$-even** series ($R[[u^2]]$, distinct even orders $2 k_0 < 2 k_1 < 2 k_2 \implies \ge 0, 2, 4$) and **one $\tau$-odd** series ($x_0 - x_1 \in u R[[u^2]]$, odd order $2m + 1 \ge 1$), forcing vanishing-order sum $\ge 0 + 1 + 2 + 4 = 7$ and Weierstrass weight $w(p) \ge 7 - 6 = 1$ at all $60$ points!
   - Since Hurwitz's genus-$4$ total Weierstrass weight is $(4 - 1)\cdot 4 \cdot (4 + 1) = 60$, all $60$ points of $W_{60}$ saturate the bound with **exact simple weight $w = 1$** (gap sequence $(1, 2, 3, 5)$), while **every point outside $W_{60}$ has weight $0$** — confirmed to 95 dps by direct Taylor Wronskian determinants:
     * $24$ $\mathbb{Z}/5$ pentagon centres: $|W_4| = 2 + \sqrt{5} = \varphi^3 \neq 0$, gaps $(1, 2, 3, 4)$, $w = 0$;
     * $30$ $\mathbb{Z}/4$ Bring vertices: $|W_4| = \frac{25}{256} \neq 0$, gaps $(1, 2, 3, 4)$, $w = 0$;
     * $60$ $\mathbb{Z}/2$ transposition fixed points: $|W_4| = 0$ (`0.0` at 95 dps), osculating minor $|\det(\text{cols }0,1,2,4)| = 0.00638379\dots \neq 0$, gaps $(1, 2, 3, 5)$, $w = 1$.
3. **`bring_weierstrass_60_constructive_subgroup_orbits` & `bring_weierstrass_nondivisibility_obstructions` (`decide` + Rule 13a):**
   Constructively computes the exact orbit cardinalities of $W_{60}$ under subgroups of $S_5$:
   - $S_5$ ($120$): **`[60]`** ($1$ transitive orbit, $\mathbb{Z}/2$ stabiliser);
   - $A_5$ ($60$): **`[60]`** ($1$ **simply-transitive / regular** icosahedral orbit);
   - $S_4$ ($24$, 1-coordinate stabiliser): **`[12, 12, 12, 24]`** ($60 = 24 + 3 \times 12$);
   - $S_3 \times S_2$ ($12$, colour–electroweak $3 + 2$ split): **`[6, 6, 6, 6, 12, 12, 12]`** ($60 = 4 \times 6 + 3 \times 12$);
   - $\mathbb{Z}/5$ ($5$, cyclic 5-cycle): **`[5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5]`** ($12$ free orbits of $5$);
   - Mirror pair map $W_{60} \to \binom{[5]}{2}$: **$6 : 1$ $S_5$-equivariant fibration $60 \to 10$**;
   - Arithmetic non-match (`selected = "none"`): $16$ ($\mathrm{SO}(10)$ 1-gen), $45$ (3-gen SM Weyl), and $48$ (3-gen $\mathrm{SO}(10)$ Weyl) do **not** divide $60$ ($60 \bmod 16 = 12$, $60 \bmod 45 = 15$, $60 \bmod 48 = 12$). Any putative fermion-slot dictionary is isolated in the zero-instance `BringWeierstrassFermionOrbitPremise`.

---

## 3. Literature Checked

1. **A. A. Migdal (1975),** *Recursion equations in gauge field theories*, Sov. Phys. JETP **42**, 413–418; **B. Ye. Rusakov (1990),** *Loop averages and partition functions in $U(N)$ gauge theory on two-dimensional manifolds*, Mod. Phys. Lett. A **5**, 693–703 — exact character expansion $Z(\Sigma_g) = \sum_r (\dim r)^{2 - 2g} e^{-A C_2(r)/2}$ of 2D lattice gauge theory.
2. **V. G. Turaev & O. Ya. Viro (1992),** *State sum invariants of 3-manifolds and quantum $6j$-symbols*, Topology **31**, 865–902; **M. Fukuma, S. Hosono & H. Kawai (1994),** *Lattice topological field theory in two dimensions*, Commun. Math. Phys. **161**, 157–175 — 2D semisimple Frobenius state-sum triangulation invariance under `2-2` flip and `1-3` subdivision.
3. **V. F. R. Jones (1987),** *Hecke algebra representations of braid groups and link polynomials*, Ann. of Math. **126**, 335–388 — Ocneanu Markov trace expansion $\mathrm{tr}_M = \sum_{\lambda \vdash n} W_\lambda(q, z)\, \chi^\lambda$ on Iwahori–Hecke algebras $H_n(q)$.
4. **W. L. Edge (1978),** *Bring's curve*, Math. Ann. **232**, 221–236; **S. Reyes-Carocca (2022),** *Infinitely many Riemann surfaces with a transitive action on the Weierstrass points*, arXiv:2211.08164v2 (Theorem 2); **H. W. Braden & L. Disney-Hogg (2024),** *Bring's curve: old and new*, Lett. Math. Phys. **114**, 40 (arXiv:2208.11666) — uniqueness of Bring's genus-4 curve as having a transitive automorphism action on $g^3 - g = 60$ simple Weierstrass points fixed by transpositions in $S_5$.

---

## 4. Framed Owner Decision (`qou-ak28` Non-Match Disposition & `qou-3ffh` / `#14678` Cross-Link)

**Decision required:** Whether to keep `qou-ak28` recorded strictly as a pure geometric invariant of Bring's curve (`60` simple Weierstrass points = regular $A_5$-orbit, `selected = "none"`, zero fermion-slot claim) and keep `StateSumLatticeGaugeFrobeniusAndBringWeierstrass.lean` standalone during the swarm wave, or to wire a cross-reference to `#14678` (`StateSumMarkovTrace.lean`) and update the Bring chapter prose now.

### Option 1 — Keep standalone Stage-`T2` module + `selected = "none"` geometric non-match on `qou-ak28` (Recommended)
- **What it means:** Land the four net-new files (`StateSumLatticeGaugeFrobeniusAndBringWeierstrass.lean`, 85-dps probe + witness, and this audit doc) with `0` edits to existing `.md`/`.ts`/`QOU.lean` files, recording `W_{60}` honestly as a regular $A_5$-orbit with `0` fabricated `BringWeierstrassFermionOrbitPremise` instances.
- **What it costs:** Zero extra files touched (`0` merge conflicts with `#14678` or active Standard Model / Eightfold Way sibling PRs).
- **What it risks:** Paper prose blocks in `brings-surface/` and `eightfold-way/` do not yet link the new Stage-`T2` theorem names until a post-swarm exposition pass runs.
- **What it commits to:** Upholds `qou-ak28`'s explicit anti-numerology instruction (*"If it doesn't match naturally, document the non-match"*) and `NO FITTING, EXCEPT CAL-1/2/3`.

### Option 2 — Wire `StateSumLatticeGaugeFrobeniusAndBringWeierstrass` into `QOU.lean` and add a cross-bridge to `#14678` once `#14678` merges
- **What it means:** After `#14678` lands on `main`, import both modules in `QOU.lean` and add a remark block connecting the Stage-`T2` `[CommRing R]` $H_2/H_3$ $\mathfrak{sl}_2/\mathfrak{sl}_3$ Frobenius–Markov–vertex theorem here to `#14678`'s arbitrary-strand $\mathfrak{sl}_2$ braid-closure theorem.
- **What it costs:** Touches `QOU.lean` plus 1–2 `.ts`/`.md`/`.lean` triples (~20 minutes post-merge of `#14678`).
- **What it risks:** Blocked until `#14678` merges; causes `QOU.lean` contention if attempted mid-wave.
- **What it commits to:** Unifies the Stage-`T2` ring-first Eightfold Way $\mathbf{27} = \mathbf{10} \oplus 2\cdot\mathbf{8} \oplus \mathbf{1}$ trace identity with the general-strand matrix bridge in the rendered paper.

- **Default (if the author says nothing):** Option 1 holds; all four net-new files remain standalone with `selected = "none"`, zero existing files or paper blocks are altered, and `#14678` merges without conflict.
- **Blast radius:** Zero existing Lean modules, Python scripts, or committed witnesses read these four net-new files (`0` downstream consumers affected).
- **Recommendation (judgement, not finding):** Take **Option 1** now (`0` contention, strict anti-numerology hygiene on `qou-ak28`), and schedule **Option 2** after `#14678` lands on `main`.
