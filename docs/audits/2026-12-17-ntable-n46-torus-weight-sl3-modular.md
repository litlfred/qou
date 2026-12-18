# `N46` Complete Formalization Audit (`qou-jenr`): 2-Strand Maximal-Torus Tomographic Weight Completeness, Division-Free $\mathrm{SL}_3(\mathbb{Z}[q, q^{-1}])$ Independence Witness, and Modular KMS / PBW Diagnostics

- **Date:** 2026-12-17
- **Tracking Issue & Bean:** `#15358` | `qou-jenr` (parent `qou-nr46`, related `qou-916b`)
- **Target:** Complete formalization package for `N46` (*Polynomial growth of the fibre / preservation of Frobenius–Perron dimension* in `intro-named-choices.md`):
  1. **Option 4:** 2-strand maximal-torus tomographic weight-completeness theorem (`0` limits, `0` $q$, `0` positive-characteristic loophole);
  2. **Option 1:** Division-free companion bilinear form $E \in \mathrm{SL}_3(\mathbb{Z}[q, q^{-1}])$ independence witness over any `[CommRing R]` with $q \cdot qi = 1$ (`0` quadratic roots adjoined);
  3. **Options 5 & 3:** Modular operator $M_E = E^{-1}E^{\mathsf{T}}$ spectrum, universal character-modular commutation, KMS–Hecke thermal alignment, $q = 1$ Haar non-traciality, and PBW $k = 2$ symmetric-tensor rank identity;
  4. **Deeper Option 4 (`"keep pushing option 4"`):** Intrinsic KMS/Reeb modular clock $U_* = E^{-\mathsf{T}} E$ Cayley–Hamilton symmetrized span & universal degree-5 2-strand collapse (`0` external torus, `0` eigenvalue splitting), joint `[Temperley–Lieb Process × Intrinsic KMS Clock]` CSCO completeness (`1 + n(n+1)/2 ≥ n^2 ⇔ n = 2`) with Krylov–Vandermonde triplet determinant $q^{-4}(q^2 - 1)^3(q^2 + 1) > 0$ and all-strand Gelfand–Tsetlin resolution $\sum_{k=0}^m (k + 1)\dim\mathrm{Mult}_k(m) = 2^m$, and the Reeb spin-statistics neutral-vector obstruction at odd $n = 3$.
- **Lean 4 Module (`[CommRing R]` / `[IsStrictOrderedRing R]` / `[AddCommMonoid W]` / `[AddCommGroup W]` / `ℕ` / `ℤ`):**
  `folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/MaximalTorusWeightCompletenessAndSl3ModularN46.lean` (`0` unproved goals, `0` custom axioms, `0` array/grid or linear-space imports, `0` choice/division-ring/analytic imports, `0` empirical literals)
- **95/85-dps Exact Probe & Stamped Witness:**
  - `computations/standard_model/ntable_n46_torus_weight_sl3_modular_probe.py` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`)
  - `computations/standard_model/ntable-n46-torus-weight-sl3-modular.witness.json`

---

## 1. Executive Summary & Proved Results

Substrate deformation note: $q(x) > 1$ is a **locally varying substrate deformation field** across cosmic and gravitational patches (increasing in gravitational cusps $q(x) > q_0$ and approaching $1^+$ near conformal/horizon boundaries); $q_0 = 1.109978582751380807591669\ldots$ is solely our local solar/galactic ambient patch benchmark (`q0Anchor = "proton"`, calibrated purely from $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$ with zero fitted parameters).

### 1.1 Section 1 (`Option 4`): 2-Strand Maximal-Torus Tomographic Weight-Completeness Theorem

1. **Commutative Tensor Weight Bound (`unordered_pair_weight_bound`):**
   For any abelian weight group $W$ (`[AddCommMonoid W]`) and any fundamental weight assignment $w : \mathrm{Fin}\;n \to W$ on $\tau(V_1)$, commutativity $w(a) + w(b) = w(b) + w(a)$ factors $(a, b) \mapsto w(a) + w(b)$ through the $\binom{n+1}{2} = \frac{n(n+1)}{2}$ unordered index pairs $\{(a, b) : a \le b\}$ (`two_mul_card_unorderedPairs`), yielding:
   $$|\mathrm{im}(w \oplus w)| \le \frac{n(n+1)}{2}, \qquad 2\,|\mathrm{im}(w \oplus w)| \le n(n+1).$$
2. **Self-Dual Opposite-Weight Tightening (`opposite_paired_weight_bound`):**
   When maximal-torus characters preserve a bilinear form $U^{\mathsf{T}} E U = E$, fundamental weights pair into opposite characters $(-\chi_j, +\chi_j)$ (plus weight $0$ when $n$ is odd). Weight collisions at zero ($\chi + (-\chi) = 0 + 0 = 0$) tighten the distinct 2-strand weight ceiling to $\lfloor n^2/2 \rfloor + 1$:
   - $n = 2$: $\le 3$ distinct weights (attained as $\{-2, 0, +2\}$ at $\chi = 1 \in \mathbb{Z}$);
   - $n = 3$: $\le 5$ distinct weights (strictly below $\binom{4}{2} = 6$);
   - $n = 4$: $\le 9$ distinct weights (strictly below $\binom{5}{2} = 10$).
3. **2-Strand Tomographic Weight Completeness (`maximal_torus_weight_completeness_iff_rank_two`, `rank_two_all_levels_multiplicity_free`, `rank_three_exponential_dark_multiplicity_all_levels`):**
   Under Clebsch–Gordan $V_1 \otimes V_1 \cong \mathbf{1} \oplus V_2$ and unit rank $\mathrm{rank}\,\tau(\mathbf{1}) = 1$, $\mathrm{rank}\,\tau(V_2) = d_2(n) = n^2 - 1$. Because $2(n^2 - 1) - n(n + 1) = (n - 2)(2n + 1)$ (`two_strand_weight_deficit_factorization`), for every $n \ge 2$:
   $$d_2(n) = n^2 - 1 \le |\mathrm{im}(w \oplus w)| \iff 2(n^2 - 1) \le n(n + 1) \iff n = 2.$$
   - At **$n = 2$**, every level $\tau(V_k)$ has rank $k + 1$ and `rankTwoSimpleWeights k = [k, k - 2, ..., -k]` consists of $k + 1$ pairwise-distinct (`Nodup`) weights of multiplicity $1$ — zero tomographically dark states at any $k \in \mathbb{N}$.
   - At **$n = 3$** ($d_2 = 8$), $\tau(V_2)$ carries at least $8 - 5 = 3$ self-dual tomographically dark states (`≥ 2` without self-duality), and at every level $k \ge 2$ the simple-object rank $d_k(3) = F_{2k+2}$ strictly exceeds the total commutative multiset weight ceiling $\binom{k+2}{2}$ (`8 > 6`, `21 > 10`, `55 > 15`, `144 > 21`, growing exponentially). At **$n = 4$** ($d_2 = 15$), $\tau(V_2)$ carries at least $15 - 9 = 6$ self-dual dark states.

| Fibre Rank $n$ | $d_2(n) = n^2 - 1$ | General Pair Ceiling $\binom{n+1}{2}$ | Self-Dual Ceiling $\lfloor n^2/2 \rfloor + 1$ | Min Dark States (General) | Min Dark States (Self-Dual) | Weight-Complete on $\tau(V_2)$ |
|---:|---:|---:|---:|---:|---:|---|
| $2$ | $3$ | $3$ | $3$ | $0$ | $0$ | **Yes (`n = 2` unique)** |
| $3$ | $8$ | $6$ | $5$ | $2$ | $3$ | No |
| $4$ | $15$ | $10$ | $9$ | $5$ | $6$ | No |
| $5$ | $24$ | $15$ | $13$ | $9$ | $11$ | No |
| $6$ | $35$ | $21$ | $19$ | $14$ | $16$ | No |

### 1.2 Section 2 (`Option 1`): Division-Free Companion Form $E \in \mathrm{SL}_3(\mathbb{Z}[q, q^{-1}])$ Independence Witness

Over **any** `[CommRing R]` with $q \cdot qi = 1$ (and **zero** quadratic root adjoined), the companion bilinear form and its division-free inverse
$$E = \begin{pmatrix} 0 & 1 & 0 \\ 0 & 0 & 1 \\ 1 & 0 & q + qi \end{pmatrix}, \qquad E^{-1} = \begin{pmatrix} 0 & -(q + qi) & 1 \\ 1 & 0 & 0 \\ 0 & 1 & 0 \end{pmatrix}$$
satisfy:
- $\det(E) = 1$, $E E^{-1} = E^{-1} E = I_3$, and $\mathrm{Tr}(E^{-1} E^{\mathsf{T}}) = -(q + qi)$ (`companionE_unimodular_inv_and_loop_trace`);
- Unit surjectivity $\mathrm{ev}_E(r \cdot e_0 \otimes e_1) = r$ and both planar snake identities for $(\mathrm{ev}_E, \mathrm{coev}_E)$ (`companionE_ev_surjective_and_snake_identities`);
- On $(R^3)^{\otimes 2}$ (`9 × 9`), cup–cap scale $e^2 = -(q + qi)e$, braiding invertibility $\beta_E \beta_E^{-1} = \beta_E^{-1}\beta_E = \mathrm{id}$ for $\beta_E = q\,\mathrm{id} + e$ and $\beta_E^{-1} = qi\,\mathrm{id} + e$, quadratic Hecke relation $(\beta_E - q\,\mathrm{id})(\beta_E + qi\,\mathrm{id}) = 0$, and chirality $\beta_E - \beta_E^{-1} = (q - qi)\,\mathrm{id}$ (`companionE_two_strand_tl_hecke_and_chirality`);
- On $(R^3)^{\otimes 3}$ (`27 × 27`), exact Jones–Temperley–Lieb relations $e_1 e_2 e_1 = e_1$, $e_2 e_1 e_2 = e_2$, and the 3-strand Yang–Baxter braid equation $\beta_1 \beta_2 \beta_1 = \beta_2 \beta_1 \beta_2$ (`companionE_three_strand_tl_and_yang_baxter`);
- Simple-object Chebyshev-U / Fibonacci bisection recurrence $d_0 = 1$, $d_1 = 3$, $d_{k+2} = 3 d_{k+1} - d_k = F_{2k+2}$ (`1, 3, 8, 21, 55, 144, ...`, `rank_three_fibonacci_recurrence`), proving directly inside `[CommRing R]` that `N46` is genuinely independent of the braided Temperley–Lieb fibre axioms without extending the base ring $\mathbb{Z}[q, q^{-1}]$.

### 1.3 Section 3 (`Options 5 & 3`): Modular Spectrum of $M_E = E^{-1} E^{\mathsf{T}}$, KMS–Hecke Thermal Alignment, $q = 1$ Haar Non-Traciality, and PBW $k = 2$ Identity

1. **Modular Characteristic Factorization & `+1` Fixed Vector (`companionModularM_spectrum_and_fixed_vector`):**
   $$M_E = E^{-1} E^{\mathsf{T}} = \begin{pmatrix} -(q + qi) & 1 & q + qi \\ 0 & 0 & 1 \\ 1 & 0 & 0 \end{pmatrix}, \qquad \det(x I_3 - M_E) = x^3 + (q + qi)x^2 - (q + qi)x - 1 = (x - 1)\bigl(x^2 + (q + qi + 1)x + 1\bigr),$$
   with $(M_E - I_3)(M_E^2 + (q + qi + 1)M_E + I_3) = 0$ and fixed vector $v_0 = (1, 1, 1)^{\mathsf{T}}$ satisfying $(E - E^{\mathsf{T}})v_0 = 0$ and $M_E v_0 = v_0$, whereas rank-2 $M_{E_2} = \mathrm{diag}(-qi, -q)$ has $\det(x I_2 - M_{E_2}) = (x + q)(x + qi)$ evaluating at $x = 1$ to $2 + q + qi > 0$ (`rank_two_modular_charpoly_excludes_one`).
2. **Universal Character-Modular Commutation & Universal Character Point (`universal_character_modular_commutation_and_point`, `op3_character_commutes_with_modular_unconditional`):**
   For every $n \in \mathbb{N}$ and invertible $E$, $U_* := E^{-\mathsf{T}} E = M_E^{-1}$ satisfies $U_*^{\mathsf{T}} E U_* = E$ identically, and every quantum-automorphism character point satisfying $U^{\mathsf{T}} E U = E$ commutes with the modular operator: $M_E U = U M_E$ (proved unconditionally at $n = 3$ without even assuming $U$ invertible, via division-free Cramer adjugates `det3`/`adj3`).
3. **KMS–Hecke Thermal Alignment (`kms_hecke_alignment_forces_rank_two`, `kms_hecke_alignment_eq_two_of_ne_zero`):**
   If $M + M^{-1} = \delta_{\mathrm{TL}} I_n$ with $\mathrm{Tr}(M) = \mathrm{Tr}(M^{-1}) = \delta_{\mathrm{TL}}$, taking the trace yields $(n - 2)\,\delta_{\mathrm{TL}} = 0$, uniquely selecting $n = 2$ whenever $\delta_{\mathrm{TL}} \neq 0$.
4. **$q = 1$ Haar Non-Traciality & PBW $k = 2$ Rank Identity (`haar_tracial_at_classical_point_iff_rank_two`, `pbw_quad_rank_eq_sym2_iff_rank_two`):**
   - At $q = 1$ ($\delta_{\mathrm{TL}} = -2$), $M_E = \varepsilon I_n$ ($\varepsilon \in \{\pm 1\}$, $\det = \varepsilon^n = 1$, $\mathrm{Tr} = n\varepsilon = -2$) holds in $\mathbb{Z}$ **if and only if $n = 2$ and $\varepsilon = -1$ ($M_{E_2}(1) = -I_2$)**; by contrast $M_E(1)$ at $n = 3$ has non-tracial eigenvalues $\{1, (-3 \pm \sqrt{5})/2\}$.
   - For all $n \ge 2$, the $k = 2$ PBW symmetric-tensor rank match $n^2 - 1 = n(n + 1)/2$ (cleared $2(n^2 - 1) = n(n + 1)$) holds **if and only if $n = 2$**.

### 1.4 Section 4 (`Deeper Option 4`): Intrinsic KMS/Reeb Modular Clock, Joint `[Process × Clock]` CSCO Completeness, Krylov–Vandermonde Triplet Resolution, and Reeb Spin-Statistics Obstruction

1. **No External Torus or Eigenvalue Splitting Needed — Intrinsic KMS/Reeb Clock & Universal Degree-5 Collapse (`cayley_hamilton_sym2_clock_span_bound`, `universal_rank3_kms_clock_cubic_and_degree5_tensor_collapse`):**
   - Every rigid duality $(\mathrm{ev}_E, \mathrm{coev}_E)$ on $\tau(V_1) \cong R^n$ already supplies an **intrinsic** monoidal gauge character $U_* := E^{-\mathsf{T}} E = M_E^{-1} \in \mathrm{GL}_n(R)$ over the original `[CommRing R]` ($U_*^{\mathsf{T}} E U_* = E$ identically).
   - By degree-$n$ Cayley–Hamilton (`op2_cayley_hamilton`, `op3_cayley_hamilton`), every power $U^m$ ($m \ge 0$, even with arbitrary Jordan blocks) lies in $\mathrm{span}_R\{I, U, \dots, U^{n-1}\}$, placing every 2-strand modular tick $(U \otimes U)^m = U^m \otimes U^m$ inside the $R$-span of the $\binom{n+1}{2} = \frac{n(n+1)}{2}$ symmetrized operators $\mathcal{S}_n(U) = \{U^i \otimes U^i\} \cup \{U^i \otimes U^j + U^j \otimes U^i : i < j\}$ (`3` generators at $n = 2$, `6` generators at $n = 3$).
   - Even stronger: for **every** invertible $E \in \mathrm{GL}_3(R)$ over **any** `[CommRing R]` with $\mathrm{Tr}(E^{-1}E^{\mathsf{T}}) = -s$ (not just `companionE`), $\det_3(U_*) = 1$, $\mathrm{adj}_3(U_*) = M_E$, and $U_*^3 + s U_*^2 - s U_* - I_3 = 0$, which collapses $W := U_* \otimes U_*$ onto the **monic degree-5 palindromic relation**
     $$W^5 = (s^2 + s - 1) W^4 + (s^3 + 2 s^2 - 1) W^3 - (s^3 + 2 s^2 - 1) W^2 - (s^2 + s - 1) W + I_9,$$
     confining $R[U_* \otimes U_*]$ to $\le 5$ generators (`5 < 8 = d_2(3)`).
2. **Joint `[Temperley–Lieb Process × Intrinsic KMS Clock]` CSCO Completeness & Krylov–Vandermonde Triplet Determinant (`csco_process_times_clock_complete_iff_rank_two`, `vandermonde_kms_clock_triplet_det`, `gelfand_tsetlin_times_kms_clock_resolves_all_strands`):**
   - On $\tau(V_1^{\otimes 2}) \cong \tau(\mathbf{1}) \oplus \tau(V_2)$ of total rank $n^2$, any CSCO inside $\mathcal{A}_{\mathrm{joint}}^{(2)} = \mathrm{TL}_2(\delta) \cdot R[U_* \otimes U_*]$ has rank at most $1 + \frac{n(n+1)}{2}$, with exact cleared deficit:
     $$2 n^2 - \bigl(2 + n(n + 1)\bigr) = n^2 - n - 2 = (n - 2)(n + 1),$$
     so joint `[Process × Clock]` CSCO completeness holds **if and only if $n = 2$**.
   - At $n = 2$ for $E_{\mathrm{std}} = \begin{pmatrix} 0 & 1 \\ -q^{-1} & 0 \end{pmatrix}$, $U_* = \mathrm{diag}(-q^{-1}, -q)$, $(U_* \otimes U_*)$ scales the triplet basis $\{e_+ \otimes e_+, e_+ \otimes e_- + q e_- \otimes e_+, e_- \otimes e_-\}$ by $(q^{-2}, 1, q^2)$, and the $3 \times 3$ Krylov–Vandermonde determinant of $\{\psi, (U_* \otimes U_*)\psi, (U_* \otimes U_*)^2\psi\}$ equals
     $$\det V_3(q) = q^{-4}(q^2 - 1)^3(q^2 + 1) > 0 \qquad (\forall q > 1),$$
     while across all $m \ge 0$, the Gelfand–Tsetlin $\times$ KMS clock sum $\sum_{k=0}^m (k + 1)\,\dim\mathrm{Mult}_k(m) = 2^m$ resolves $100\%$ of $\tau(V_1^{\otimes m})$.
3. **Reeb Spin-Statistics Neutral-Vector Obstruction at Odd $n = 3$ (`reeb_neutral_vector_on_fundamental_strand`):**
   - At $n = 3$, $U_* v_0 = v_0$ on $v_0 = (1, 1, 1)^{\mathsf{T}}$ (and every $3 \times 3$ skew part $E - E^{\mathsf{T}}$ annihilates its axial vector $(E_{12} - E_{21}, E_{20} - E_{02}, E_{01} - E_{10})^{\mathsf{T}}$), putting a weight-$0$ Reeb-horizontal state inside the fundamental spinor strand $\tau(V_1)$.
   - By contrast, at $n = 2$ ($q > 1$), $\det(U_* - I_2) = (q + 1)^2 q^{-1} > 0$, so $(U_* v = v) \iff v = 0$ — the fundamental spinor strand $\tau(V_1)$ carries **zero** nonzero Reeb-invariant states.

---

## 2. Verification Summary

- **Lean 4 Single-Threaded Compile & Axiom Audit:** `MaximalTorusWeightCompletenessAndSl3ModularN46.lean` compiled cleanly (`0` errors, `0` warnings, `0` `sorryAx`, `0` custom axioms).
- **Best-Practices & Strangler Ratchets:** `lean-best-practices-lint.py --diff` (`0` findings), `strangler-ratchet-diff.py --base origin/main` (`14/14` clean), `kg-update-check.sh --check` (`KG-UPDATE: PASS`).
- **95/85-dps Stamped Witness & Precision Gates:** `ntable_n46_torus_weight_sl3_modular_probe.py` verified all symbolic and multi-patch 85-dps assertions (`allPassed = true`, `0` float64 literals, `0` numerical solver calls, `0` `SELF-stale`).

---

## 3. Literature Checked

1. **J. Bichon (2003)**, *The representation category of the quantum group of a non-degenerate bilinear form*, Comm. Algebra **31**(10), 4831–4851 — classification of monoidal fibre functors on the Temperley–Lieb category $\mathcal{TL}(\delta)$ of arbitrary rank $n \ge 2$ by invertible bilinear forms $E \in \mathrm{GL}_n$ with $\mathrm{Tr}(E^{-1} E^{\mathsf{T}}) = \delta$, together with the universal quantum automorphism group $A_o(E)$ generated by $U^{\mathsf{T}} E U = E$.
2. **S. L. Woronowicz (1987)**, *Compact matrix pseudogroups*, Comm. Math. Phys. **111**, 613–665 — modular matrix $F / M_E$ governing the Haar state failure of traciality $\varphi(xy) = \varphi(y\,\sigma_{-i}(x))$ and contragredient coinverse square $S^2$.
3. **J. Bichon, A. De Rijdt, and S. Vaes (2006)**, *Ergodic coactions with large multiplicity and monoidal equivalence of quantum groups*, Comm. Math. Phys. **262**, 703–728 — non-traciality and exponential multiplicity inflation of higher-rank $A_o(E)$ fibre realizations vs. $SU_q(2)$.
4. **D. Kyed (2008)**, *$L^2$-Betti numbers of coamenable quantum groups*, Münster J. Math. **1**, 143–179; and **S. Neshveyev and L. Tuset (2013)**, *Compact Quantum Groups and Their Representation Categories*, SMF Cours Spécialisés **20**, §2.7 — Kesten co-amenability criterion and preservation of Frobenius–Perron dimension (`FibreCoamenabilityBraided.lean`).
5. **P. Etingof, S. Gelaki, D. Nikshych, and V. Ostrik (2015)**, *Tensor Categories*, AMS Mathematical Surveys and Monographs **205**, §3.3 — Frobenius–Perron dimension and Chebyshev-U fusion ring of $\mathcal{TL}(\delta)$.
