# Named-Choices Wave-4 Root Audit: `N26` Constituent-Strand Rule, `N46` Fibre Polynomial Growth, and `N67` Uniform Kuhn Complex Fatness

**Date:** `2026-12-16`  
**Milestone / Epic:** `qou-nt00` (*N-table to zero*), `qou-4iop` (*SM closure*)  
**Beans addressed:** `qou-nr26` (`N26`), `qou-nr46` (`N46`), `qou-nr67` (`N67`)  
**Tracking issue:** `#15188`  
**Deliverables (net-new files only; zero edits to existing files):**
- `folio/quantum-observable-universe/lean/QOU/StandardModel/ConstituentStrandFibreGrowthAndFatComplex.lean` (Stage `T2` over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 sorryAx`, `0` custom axioms, `0 Matrix`, `0 classical`, `0 [Field]`, `0` real/complex imports, `0` half-powers)
- `computations/standard_model/ntable_roots_n26_n46_n67_probe.py` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `selected = "none"`, `0` float64 literals)
- `computations/standard_model/ntable-roots-n26-n46-n67.witness.json` (`6/6` assertions passed, `scriptCommitSha = df9a13b2bd8c8ff5bb2945ef801bcd60d423907b`, `0` `SELF-stale`)

---

## 1. Executive Summary & Algebraic Scope

In `folio/quantum-observable-universe/introduction/intro-named-choices.md` (lines 64–73), every surviving entry of the Named-Choices dependency DAG traces back to three root declarations:
1. **`N26` (*Reading* — `qou-nr26`):** *One strand per constituent*, resting on the photon identification `N1`.
2. **`N46` (*Axiom (F)* — `qou-nr46`):** *Polynomial growth of the Bichon fibre functor* ($\mathrm{rank}\,\tau(V_k) \le C(k+1)^m$).
3. **`N67` (*Axiom (M)* — `qou-nr67`):** *Uniformly fat Cheeger–Müller–Schrader cell complex* ($\theta(\sigma) \ge \theta_0 > 0$ uniformly across refinement).

Prior formalisations of individual sub-claims sat across separate strata with strangler dependencies (`BorromeanUnique.lean` and `LeptonWordsCatMap.lean` used `Matrix` / `!![...]` arrays; `FatGeometricProductLattice.lean` sat in `Transcendental/` over real limits `Filter.Tendsto`; and `FibreRankGrowth.lean` proved `PolyBounded ↔ n = 2` without the single-level `< 2^k` and Kesten co-amenability Catalan equivalences cited in `intro-named-choices.md` row `N46`).

`ConstituentStrandFibreGrowthAndFatComplex.lean` unifies all three root reductions in pure Stage-`T2` division-free commutative-ring and integer arithmetic (`0 Matrix`, `0 classical`, `0 [Field]`, `0` real/complex imports), and `ntable_roots_n26_n46_n67_probe.py` verifies all numerical invariants to `85` decimal places at our **local ambient patch benchmark** $q_0 = 1.10997858275\dots$ (proton pin, while $q(x) > 1$ varies locally across spacetime patches).

---

## 2. Theorem-by-Theorem Findings & 85-dps Witness Evidence

### 2.1 Root `N26` (`qou-nr26`): Pure-Braid Constituent Rule, Chiral Photon Connector, and Universal Length-`≤ 6` Borromean Uniqueness

- **Two-strand pure subgroup & linking parity (`b2Perm_eq_id_iff_even`):**
  On $B_2$, iterated generator winding $\sigma_0^m$ induces the identity permutation on the two constituent slots `Fin 2` (closing into a two-component link rather than a single-component knot) if and only if $m = 2g$ is even, identifying $g \in \mathbb{N}$ as the pairwise linking number ($g = 1$ Hopf/meson, $g = 1, 2, 3$ positive $T(2, 2g)$ ladder).
- **Grid-free `SL(2, R)` cat-map & lepton trace algebra (`SL2Elem`, `sl2_artin_braid_relation`, `n26_photon_connector_order_three_mod_pure`, `n26_sl2_lepton_and_borromean_traces`):**
  Representing $2 \times 2$ endomorphisms via the four-field record `SL2Elem R` over any `[CommRing R]`, we prove the Artin braid relation $\sigma_0 \sigma_1 \sigma_0 = \sigma_1 \sigma_0 \sigma_1$ under the $t = -1$ integral Burau specialization ($\sigma_0 \mapsto \langle 1, 1, 0, 1 \rangle$, $\sigma_1 \mapsto \langle 1, 0, -1, 1 \rangle$). Under this map:
  - The chiral photon connector $L = \sigma_0 \sigma_1^{-1}$ and its square $4_1 = L^2$ traverse the two nontrivial $3$-cycle cosets `[1, 2, 0]` and `[2, 0, 1]` of $B_3 / P_3$, returning to the pure zero-linking subgroup at $L^3 = (\sigma_0 \sigma_1^{-1})^3$.
  - `evalSL2Z` yields Arnold's hyperbolic cat map $\langle 2, 1, 1, 1 \rangle$ ($\mathrm{tr} = 3$) on $L$, $\langle 5, 3, 3, 2 \rangle$ ($\mathrm{tr} = 7$) on $4_1 = L^2$, and $\langle 13, 8, 8, 5 \rangle$ ($\mathrm{tr} = 18$) on Borromean $L^3$, alongside the lepton traces $(0, 6, 10)$ on $(w_e, w_\mu, w_\tau)$ and non-factorisation $w_\tau \neq w_\mu \cdot 4_1$, $w_\tau \neq 4_1 \cdot w_\mu$ in $\mathrm{SL}(2, \mathbb{Z})$.
- **Universal length-`≤ 6` Borromean exhaustion (`no_pure_zero_linking_below_length_six`, `n26_borromean_minimal_pure_zero_linking_exhaustion`):**
  Proving tree completeness (`checkReducedWords3_root_sound`) over all $4 + 12 + 36 + 108 + 324 + 972 = 1{,}456$ freely reduced $3$-strand words of lengths $1 \le L \le 6$:
  - **Lengths $1 \le L \le 5$:** `0` words have pure permutation and zero pairwise linking.
  - **Length $L = 6$:** `16` freely reduced words have pure permutation and zero pairwise linking; exactly `12` are cyclic/inverse/mirror forms of the trivial Artin relator $\sigma_0 \sigma_1 \sigma_0 \sigma_1^{-1} \sigma_0^{-1} \sigma_1^{-1} = 1$ (`evalSL2Z = ⟨1, 0, 0, 1⟩`, $\mathrm{tr} = 2$), leaving **uniquely** the `4` alternating chiral photon-connector cubes $(\sigma_0 \sigma_1^{-1})^3$, $(\sigma_0^{-1} \sigma_1)^3$, $(\sigma_1 \sigma_0^{-1})^3$, $(\sigma_1^{-1} \sigma_0)^3$ (`tr = 18`).
- **85-dps Convention-D normalized Markov traces at local ambient patch benchmark $q_0$:**
  | 3-strand word | `SL(2, Z)` trace | Normalized $\widehat{\omega}_3(w; q_0)$ (first 24 digits of 85-dps witness) |
  | --- | ---: | ---: |
  | $L = \sigma_0 \sigma_1^{-1}$ | `3` | `0.247297886748034598406221` |
  | $4_1 = L^2$ | `7` | `0.280195642272694981433123` |
  | Borromean $L^3$ | `18` | `0.998562163836787265951213` |
  | Electron Hopf $w_e = \sigma_0 \sigma_1 \sigma_0$ | `0` | `0.691166478358444526147720` |
  | Muon $w_\mu = \sigma_0^4 \sigma_1^{-1}$ | `6` | `0.526928735058188102384439` |
  | Tau Whitehead $w_\tau = \sigma_0^2 \sigma_1^{-1} \sigma_0 \sigma_1^{-1}$ | `10` | `0.619565651746156645305080` |
- **Honest Status of `N26`:** Once one identifies a closed strand component with a model constituent (`Reading`, resting on `N1`), all downstream $2$-strand linking parities and the unique minimal $3$-strand zero-linking Borromean baryon closure follow without extra choices. The semantic bridge itself ("one closed strand component represents one constituent") remains an expository/model *Reading*, not a theorem of pure ring theory.

### 2.2 Root `N46` (`qou-nr46`): Bichon Fibre Polynomial Growth, Single-Level `< 2^k` Certificate, and Kesten Co-Amenability Catalan Sandwich

- **Single-level rank certificate (`strict_double_of_three_le`, `two_pow_lt_of_three_le`, `n46_one_level_lt_two_pow_iff_rank_two`):**
  For any non-negative Clebsch–Gordan sequence $d_0 = 1$, $d_1 = n$, $d_{k+2} = n d_{k+1} - d_k$:
  - $n \ge 2$ is forced by non-negativity (`two_le_of_nonneg`).
  - Whenever $n \ge 3$, $2 d_k < d_{k+1}$ strictly for all $k \ge 0$, so $2^k < d_k$ strictly for every $k \ge 1$ (e.g. at $n = 3$, $d_k = F_{2k+2} = 1, 3, 8, 21, 55, \dots, 17{,}711$ at $k = 10$).
  - At $n = 2$, $d_k = k + 1$, so $d_2 = 3 < 4 = 2^2$. Thus for non-negative Clebsch–Gordan ranks:
    $$(\exists k \in \mathbb{N},\; d_k < 2^k) \iff n = 2 \iff \mathrm{PolyBounded}(d).$$
- **Division-free Catalan sandwich & Kesten co-amenability (`catalanNum_sandwich`, `n46_kesten_catalan_iff_rank_two`):**
  Defining $\mathrm{Cat}_k := \binom{2k}{k}/(k+1)$ via `Nat.succ_dvd_centralBinom`, we prove for all $k \in \mathbb{N}$:
  $$\mathrm{Cat}_k \le 4^k \le (2k + 1)(k + 1)\,\mathrm{Cat}_k \le 3(k + 1)^2\,\mathrm{Cat}_k,$$
  and therefore for every fundamental rank $n \ge 2$:
  $$\bigl(\exists C, m \in \mathbb{N},\; \forall k,\; n^{2k} \le C(k+1)^m\,\mathrm{Cat}_k\bigr) \iff n = 2.$$
  At $k = 10$ ($\mathrm{Cat}_{10} = 16{,}796$), $2^{20}/\mathrm{Cat}_{10} = 62.430102405\dots \le 3 \cdot 11^2 = 363$, whereas $3^{20}/\mathrm{Cat}_{10} = 207{,}596.1181829\dots$. At local ambient patch benchmark $q_0$, quantum dimensions $[k+1]_{q_0}$ satisfy the Clebsch–Gordan recurrence with $[2]_{q_0} = q_0 + q_0^{-1}$ to residual $1.498 \times 10^{-95}$ ($[3]_{q_0} = 3.0437062085\dots$, $[11]_{q_0} = 13.5546432000\dots$).
- **Honest Status of `N46`:** Bichon (2003) constructs valid Temperley–Lieb fibre functors at every integer rank $n \ge 2$, so $n = 2$ cannot be deduced from monoidal Temperley–Lieb axioms alone; `ConstituentStrandFibreGrowthAndFatComplex.lean` proves that the three candidate root axioms in `intro-named-choices.md` row `N46` (polynomial growth, single-level $d_k < 2^k$, and Kesten co-amenability) are mathematically equivalent over $\mathbb{Z}$ and $\mathbb{N}$.

### 2.3 Root `N67` (`qou-nr67`): Homothetic Kuhn Simplex Fatness vs Division-Free Geometric-Product Collapse

- **Homothetic refinement invariance & uniform Kuhn floor (`cms_fatness_homothetic_scale_invariant`, `kuhn_simplex_uniform_cms_fatness_over_ring`):**
  Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, scaling a $k$-simplex by $v \mapsto a \cdot v$ ($a \neq 0$) scales cleared Gram volume $G_k = (k!)^2 \mathrm{Vol}_k^2$ by $a^{2k}$ and squared edge diameter $D_{\mathrm{sq}}$ by $a^2$, giving:
  $$d^k (a^{2k} G_k) - (a^2 D_{\mathrm{sq}})^k = a^{2k}(d^k G_k - D_{\mathrm{sq}}^k).$$
  Hence every $d$-dimensional Kuhn $k$-face with positive integer block lengths $\sum_{j=1}^k m_j \le d$ satisfies $\theta^2 \ge 1 / ((k!)^2 d^k)$ across all refinement steps $a$. For $d = 4$:
  - $k = 1$: $\theta^2 \ge 1/4 = 0.25$
  - $k = 2$: $\theta^2 \ge 1/64 = 0.015625$
  - $k = 3$: $\theta^2 \ge 1/2304 = 4.3402777777777777778 \times 10^{-4}$
  - $k = 4$: $\theta^2 \ge 1/147456 = 6.7816840277777777778 \times 10^{-6}$
- **Stage-`T2` division-free geometric-product non-uniformity (`geometric_cell_diam4_sub_q2n_add_two_area2`, `geometric_product_cell_not_uniformly_fat_commRing`):**
  For cell $n$ of the anisotropic product grid $q^{\mathbb{Z}} \times q^{\mathbb{Z}}$ with sides $a_n = q^n(q - 1)$ and $b = q - 1$, we prove over any `[CommRing R]`:
  $$(a_n^2 + b^2)^2 - (q^{2n} + 2)(a_n b)^2 = (q - 1)^4$$
  (verified to relative residual $1.904 \times 10^{-96}$ at local ambient patch benchmark $q_0$). Whenever $1 < q$ admits an Archimedean integer step $k_{\mathrm{step}} (q - 1) \ge 1$ ($k_{\mathrm{step}} = 10$ at $q_0 > 11/10$), Bernoulli's inequality $q^{2n} \ge 1 + 2n(q - 1)$ refutes every proposed uniform inverse-fatness ceiling $M \in \mathbb{N}$ at explicit cell $n = k_{\mathrm{step}} M$ without real numbers or `Filter.Tendsto`. At local patch benchmark $q_0$, the 2D CMS ratio $\theta_n^2 = (a_n b)^2 / (16(a_n^2 + b^2)^2)$ collapses from $1/64 = 0.015625$ ($n = 0$) to $1.8382 \times 10^{-6}$ ($n = 50$), $5.4070 \times 10^{-11}$ ($n = 100$), and $4.6778 \times 10^{-20}$ ($n = 200$).
- **Honest Status of `N67`:** Cheeger–Müller–Schrader Hodge-Laplacian convergence requires uniform simplex fatness as an analytic hypothesis (`Axiom (M)`), which periodic/Kuhn subdivisions satisfy and $q^{\mathbb{Z}} \times q^{\mathbb{Z}}$ violates; `N67` therefore remains a genuine continuum-limit root axiom rather than a consequence of algebraic Temperley–Lieb structure alone.

---

## 3. Literature Checked

1. **Artin, E. (1947).** *Theory of braids*, Annals of Mathematics **48**(1), 101–126 — presentation of $B_n$, pure braid subgroup $P_n = \ker(B_n \to S_n)$, and braid relation $\sigma_0 \sigma_1 \sigma_0 = \sigma_1 \sigma_0 \sigma_1$.
2. **Milnor, J. (1954).** *Link groups*, Annals of Mathematics **59**(2), 177–195 — Borromean rings $\bar{\mu}(123) = \pm 1$ as the minimal three-component link with vanishing pairwise linking numbers.
3. **Arnold, V. I. & Avez, A. (1968).** *Ergodic Problems of Classical Mechanics*, W. A. Benjamin — hyperbolic toral automorphism $\begin{pmatrix} 2 & 1 \\ 1 & 1 \end{pmatrix} \in \mathrm{SL}(2, \mathbb{Z})$ ($\mathrm{tr} = 3$) arising as the $t = -1$ homology image of $\sigma_0 \sigma_1^{-1} \in B_3$.
4. **Bichon, J. (2003).** *The representation category of the quantum group of a non-degenerate bilinear form*, Communications in Algebra **31**(10), 4831–4851 — equivalence of Temperley–Lieb fibre functors with non-degenerate bilinear forms of arbitrary rank $n \ge 2$ and Chebyshev rank growth $U_k(n/2)$.
5. **Kesten, H. (1959).** *Symmetric random walks on groups*, Transactions of the American Mathematical Society **92**(2), 336–354; **Banica, T. (1999)**, *Representations of compact quantum groups and subfactors*, J. Reine Angew. Math. **509**, 167–198 — co-amenability criterion matching planar Catalan return asymptotics $\mathrm{Cat}_k = \frac{1}{k+1}\binom{2k}{k}$.
6. **Freudenthal, H. (1942).** *Simplizialzerlegungen von beschränkter Flachheit*, Annals of Mathematics **43**(3), 580–582; **Kuhn, H. W. (1960)**, *Some combinatorial lemmas in topology*, IBM J. Res. Dev. **4**(5), 518–524 — uniform non-degeneracy of the $d!$ permutation simplices of $[0, 1]^d$ under homothetic refinement.
7. **Cheeger, J., Müller, W. & Schrader, R. (1984).** *On the curvature of piecewise flat spaces*, Communications in Mathematical Physics **92**(3), 405–454 — uniform simplex fatness $\theta(\sigma) \ge \theta_0 > 0$ required for piecewise-flat Whitney/Hodge convergence to continuum operators.

---

## 4. Framed Owner Decision (`intro-named-choices.md` Root Retention vs Axiom Rephrasing)

**Decision:** Whether to keep the three root rows `N26` (*Reading: one strand per constituent*), `N46` (*Axiom (F): polynomial growth of the Bichon fibre*), and `N67` (*Axiom (M): uniformly fat cell complex*) unchanged as the three foundational roots in `folio/quantum-observable-universe/introduction/intro-named-choices.md` while citing `ConstituentStrandFibreGrowthAndFatComplex.lean` as their unified Stage-`T2` (`0 Matrix`, `0` real-limit) certificate, or to rephrase `N46` to its minimal single-level form ($\mathrm{rank}\,\tau(V_2) < 4$) in a follow-up prose PR.

### Option 1 (Recommended — Judgement): Retain `N26` (*Reading*), `N46` (*Axiom (F)*), and `N67` (*Axiom (M)*) as the three roots and link `ConstituentStrandFibreGrowthAndFatComplex.lean`
- **What it means:** Leaves the three root classifications in `intro-named-choices.md` untouched (`N26` Reading, `N46` Axiom (F), `N67` Axiom (M)) and wires `ConstituentStrandFibreGrowthAndFatComplex.lean` into `QOU.lean` + `intro-named-choices.md` once in-flight sibling N-table PRs settle, recording that all three `N46` formulations (polynomial growth, single-level $d_k < 2^k$, and Kesten Catalan co-amenability) and both halves of `N67` (Kuhn fatness and $q^{\mathbb{Z}} \times q^{\mathbb{Z}}$ failure) are now proved in Stage `T2` without `Matrix` or real limits.
- **What it costs:** Zero edits to `intro-named-choices.md` or `QOU.lean` on this branch (zero merge conflict with sibling Wave-3/Wave-4 PRs); a 2-line umbrella import + citation in a follow-up doc sync (~5 minutes).
- **What it risks:** None; zero numerical observables, witnesses, or `ACCURACY.md` rows move.
- **What it commits to:** Preserves honest separation between derived rows (`N2..N68`) and the three irreducible root hypotheses (`1` Reading + `2` Axioms) of the Named-Choices DAG.

### Option 2: Rephrase `N46` in `intro-named-choices.md` from asymptotic polynomial growth to the single-level finite condition $\mathrm{rank}\,\tau(V_2) < 4$
- **What it means:** Updates `intro-named-choices.md` row `N46` in a follow-up prose PR to take the finite spin-1 bound $\mathrm{rank}\,\tau(V_2) < 4$ (`n46_one_level_lt_two_pow_iff_rank_two` at $k = 2$) as the primary statement of Axiom (F) and lists polynomial growth and Kesten co-amenability as derived corollaries.
- **What it costs:** ~10 lines of prose in `intro-named-choices.md` + `KG-UPDATE` sidecar refresh (~10 minutes).
- **What it risks:** Very low (fully reversible prose edit), though readers familiar with Gelfand–Kirillov dimension or Kesten co-amenability may find polynomial growth more conceptual than $\mathrm{rank}\,\tau(V_2) < 4$ in isolation.
- **What it commits to:** Presents Axiom (F) as a single finite algebraic bound at level $k = 2$ rather than an asymptotic growth condition.

- **Default (no action):** `intro-named-choices.md` and `QOU.lean` remain untouched; this branch lands only the four net-new Stage-`T2` Lean, 85-dps probe/witness, and audit files.
- **Blast radius:** Zero consumers in `ACCURACY.md`, `accuracy-dashboard.md`, or existing chapter `.md` blocks read these four new files until explicitly imported.
- **Recommendation (Judgement):** **Option 1** — keep `N26` (*Reading*), `N46` (*Axiom (F)*), and `N67` (*Axiom (M)*) at the root of `intro-named-choices.md` so the framework's three foundational inputs remain transparent, while citing `ConstituentStrandFibreGrowthAndFatComplex.lean` for the Stage-`T2` equivalence and separation proofs.
