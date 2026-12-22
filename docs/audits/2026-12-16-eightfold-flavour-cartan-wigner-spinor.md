# Wave-11B Eightfold Way Derivation-Gap Drain Audit: Extended Flavour Cartan Hypercharge (`qou-yw3v`, `qou-n6ls`), Wigner Row-Cap Coefficient Identities (`qou-wg3c`), and `D10` `SU(2) → SO(3)` vs `D11` Independence (`qou-x0th`)

- **Date:** 2026-12-16
- **Tracking Issue:** `#15259`
- **Beans Addressed:**
  - `qou-yw3v` (*extend Gell-Mann–Nishijima to flavour hypercharge $Y_f = B + S + C$ across flavour $SU(3)/SU(4)$*)
  - `qou-n6ls` (*orthogonal third knot grading separating $(S, C)$ beyond strand count $n$ and weak/flavour isospin $T_3 / I_3$*)
  - `qou-wg3c` (*three inconsistent Wigner coefficient definitions and the $[5]_q!$ conflict with the two-row $k = 5$ self-conjugate cap*)
  - `qou-x0th` (*the $SU(2) \to SO(3)$ architectural spinor gap `D10`, why the `WignerSU4` `D11` files cannot carry it, and machine-checked derivation of the `SO(3) → D₃` and `2I = SL(2, 𝔽₅)` results*)
- **Stage-`T2` Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/EightfoldWay/FlavourCartanWignerRowCapAndSpinorDoubleCover.lean` (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `stage = 2`, `t4_hits = 0`, `t3_hits = 0`, `0 sorryAx`, `0` custom axioms, `0` array/grid or linear-space imports, `0` choice/field/analytic imports, `0` empirical literals)
- **95/85-dps Exact Probe & Witness:**
  - `computations/eightfold_way/eightfold_flavour_cartan_wigner_spinor_probe.py` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`)
  - `computations/eightfold_way/eightfold-flavour-cartan-wigner-spinor.witness.json`

---

## 1. Executive Summary & Algebraic Results

Note on substrate variation: $q(x) > 1$ is a **locally varying substrate deformation field** across cosmic patches (increasing in gravitational cusps $q(x) > q_0$ and approaching $1^+$ near horizon/conformal boundaries); $q_0 = 1.109978582751380807591669\ldots$ is solely our local solar/galactic ambient patch benchmark (`q0Anchor = "proton"`).

### 1.1 `qou-yw3v` + `qou-n6ls` — Extended Flavour Hypercharge GMN Across `36` States and Third-Grading Orthogonality

1. **Cleared-Integer `FlavourCartanState` & `36`-State Exactness (`flavour_cartan_gmn_linearity_and_conjugation`, `thirty_six_flavour_benchmark_states_gmn_exact`):**
   With cleared integer coordinates `(twoI3, threeB, strangeness, charm)` $= (2 I_3, 3 B, S, C)$, flavour hypercharge `threeYf = threeB + 3 S + 3 C` ($3 Y_f = 3(B + S + C)$) and cleared electric charge `sixQ = 3 * twoI3 + threeYf` ($Q = I_3 + Y_f / 2$) are additive under composite tensor products and odd under antiparticle conjugation, hold across all `36` benchmark states (`4` quarks $u, d, s, c$; `8` baryon octet; `10` baryon decuplet; `8` pseudoscalar meson octet; `6` charmed baryons $\Lambda_c^+, \Sigma_c^{++}, \Sigma_c^+, \Sigma_c^0, \Xi_{cc}^{++}, \Omega_c^0$), and satisfy `sixQ % 6 = 0` (exact integer electric charge) across all `32` colour-singlet hadrons.
2. **Rank-4 Linear Independence & Non-Determination of $(S, C)$ by $(n, 2 I_3)$ (`flavour_cartan_rank_four_and_third_grading_necessity`):**
   The four fundamental quark Cartan vectors have determinant $-2 \neq 0$ (rank $4$ over any `[IsStrictOrderedRing R]`). Meanwhile, $s = (0, 1, -1, 0)$ and $c = (0, 1, 0, +1)$ share $(3B = 1, 2I_3 = 0)$, and at the neutral colour-singlet hadron level $\Sigma^0 = uds$ and $\Omega_c^0 = ssc$ share identical $(3B = 3, 2I_3 = 0, 3Y_f = 0, 6Q = 0)$ while carrying distinct $(S, C) = (-1, 0)$ vs $(-2, +1)$. Together with `BraidAbelianGradings.hom_eq_zpow_writhe` (proving every additive homomorphism on the full braid group $B_n$ factors through writhe), any knot-charge map supplying $(S, C)$ must live on a pure-braid pairwise-linking or non-additive invariant, isolated in `ThirdKnotFlavourGradingPremise` (`selected = "none"`).

### 1.2 `qou-wg3c` — Two-Row Self-Conjugate `k ≥ 5` Exclusion, `[3, 2, 1]` `SU(N)_q` Vanishing/Survival, and Cleared Wigner Polynomial Ratios

1. **Cell-by-Cell Classification of `≤ 2`-Row Self-Conjugate Young Diagrams (`two_row_self_conjugate_iff_and_ge_five_exclusion`):**
   A non-empty Young diagram $(r_1, r_2)$ with row cap $\ell(\lambda) \le 2$ satisfies $\lambda = \lambda'$ **if and only if** $(r_1, r_2) \in \{(1, 0), (2, 1), (2, 2)\}$ ($k \in \{1, 3, 4\}$). Consequently, for **every $k \ge 5$** (and in particular at $k = 5$), Convention-D $SU(2)_q$ admits **zero** self-conjugate Wigner channel.
2. **`k = 6` Self-Conjugate Staircase `[3, 2, 1]` Across $SU(N)_q$ (`staircase_321_suN_qdim_vanishes_at_N2_survives_N3_N4`):**
   Because $\ell([3, 2, 1]) = 3 > 2$, the cell $(2, 0)$ has shifted content $N + 0 - 2 = 0$ at $N = 2$, forcing $\dim_q^{SU(2)}([3, 2, 1]) = 0$ identically over `[CommRing R]`. Under $SU(3)_q$ ($N = 3$) it cancels the hook product $[5]_q [3]_q^2$ to yield the octet $[2]_q [4]_q$ ($= 8$ at $q = 1$, $8.26414748385942023436\ldots$ at local patch $q_0$); under $SU(4)_q$ ($N = 4$) it satisfies $[3]_q \dim_q^{SU(4)}([3, 2, 1]) = [2]_q [4]_q^2 [6]_q$ ($= 64$ at $q = 1$, $71.28109869359541073723\ldots$ at $q_0$).
3. **Exact Cleared Ratios Among the `(2, 2)` and `[5]_q!` Dimensionless Expressions (`wigner_22_and_k5_cleared_polynomial_identities`, `0` fitted MeV values, `selected = "none"`):**
   With $\dim_q(2, 2) = q^2 + q^{-2}$ and hook product $H_q(2, 2) = [3]_q [2]_q^2$:
   $$\dim_q(2, 2)\, H_q(2, 2) = [4]_q!, \qquad [5]_q! = \bigl([5]_q\, \dim_q(2, 2)\bigr)\, H_q(2, 2), \qquad w_{(2, 2)} = \frac{\dim_q(2, 2)^2}{[4]_q!} = \frac{\dim_q(2, 2)}{H_q(2, 2)}.$$
   At local ambient patch $q_0$: $\dim_q(2, 2) = 2.04370620853252198940\ldots$, $H_q(2, 2) = 12.30785369239194222376\ldots$, $[5]_{q_0}! = 131.31308484471597692590\ldots$, exact ratio $[5]_{q_0}! / H_q(2, 2) = [5]_{q_0}\dim_q(2, 2) = 10.66904824566501894610\ldots$ ($= 10$ at $q = 1$), Plancherel weight $w_{(2, 2)}(q_0) = 0.16604895212524601351\ldots$ ($= 1/6$ at $q = 1$), and self-conjugate trace weight $C_{(2, 2)}(q_0) = w_{(2, 2)} h_{q_0} / 2 = 0.01735712177300336975\ldots$ ($= 0$ at $q = 1$, singular ratio $H_q(2, 2) / C_{(2, 2)} = 709.09531276868300783301\ldots$ at $q_0$, diverging as $(q - q^{-1})^{-1}$ as $q \to 1$).

### 1.3 `qou-x0th` — `D10` Central Spinor Double-Cover Obstruction, Derived `SO(3) → D₃` Branching, `2I = SL(2, 𝔽₅)` Commutator Perfection, and `D10` vs `D11` Logical Independence

1. **`D10` Central Double-Cover Obstruction (`d10_central_spinor_obstruction_on_so3`):**
   The central element $-I \in \ker(SU(2) \to SO(3))$ acts as $(-1)^{2j}$: $+1$ on integer spin ($2j = 2\ell$) and $-1$ on half-integer spin ($2j = 2k + 1$). Any representation factoring through $SO(3)$ must map $-I \mapsto +1$, forcing $(2 : R) = 0$ on half-integer spinors.
2. **Derived `SO(3) → D₃ ≅ S₃` Branching & `SL(2, 𝔽₅)` Single-Commutator Perfection (`so3_to_d3_branching_uniquely_pinned_at_l1_and_l2`, `sl2_mod5_minus_id_is_single_commutator`):**
   Resolves both formalisation weaknesses identified in `qou-x0th` against `S5SO3FiberAction.lean`:
   - Derives $\chi_{\ell=2} = (5, 1, -1)$ on $D_3 = (1A, 3C_2, 2C_3)$ algebraically from $\chi_{\ell=1} = (3, -1, 0)$ via $2(\chi_2(g) + 1) = \chi_1(g)^2 + \chi_1(g^2)$, and proves character equality across all three conjugacy classes **uniquely** pins $(m_{\mathrm{triv}}, m_{\mathrm{sign}}, m_{\mathrm{std}}) = (0, 1, 1)$ at $\ell = 1$ and $(1, 0, 2)$ at $\ell = 2$ (eliminating the dimension-only $[3, 0, 0]$ and $[3, 0, 1]$ ambiguity).
   - Replaces `let 1 ≠ 2` (`spin_Z2_ne_sign_Z2`) with an explicit single-commutator theorem in $2I \cong SL(2, \mathbb{F}_5)$ (`|SL(2, 5)| = |[SL(2, 5), SL(2, 5)]| = 120`): for $A = \mathrm{diag}(2, 3)$ and $B = \bigl(\begin{smallmatrix} 0 & 1 \\ -1 & 0 \end{smallmatrix}\bigr)$, $A B A^{-1} B^{-1} = -I$, forcing $\phi(-I) = +1 \neq -1$ for every multiplicative homomorphism $\phi$ into any commutative ring with $(2 : R) \neq 0$.
3. **Four-Way Logical Independence of `D10` and `D11` (`d10_and_d11_logical_independence_and_nonvacuity`):**
   Exhibits four explicit `SpinorAndSupermultipletModel ℤ` witnesses realizing $(\neg D10 \wedge D11)$, $(D10 \wedge \neg D11)$, $(D10 \wedge D11)$, and $(\neg D10 \wedge \neg D11)$, proving that `D11` (`WignerSU4` row cap $\ell(\lambda) \le 4$ and capacity relation) neither implies nor is implied by `D10` (the central $\mathbb{Z}/2$ spinor lift across $SU(2) \to SO(3)$).

---

## 2. Framed Owner Decision Record (`qou-wg3c` — Canonical Definition of the Wigner Symbol `C_λ`)

**Decision needed (not taken by this PR):** In bean `qou-wg3c` (*three inconsistent Wigner coefficients and the $k = 5$ row-cap conflict*), the paper's nuclear symmetry-energy blocks currently attach the name "Wigner coefficient" or symbol $C_\lambda$ to three algebraically distinct $q$-expressions:
- `(A)` the quartet $(2, 2)$ hook-product energy $m_e H_q(2, 2) = m_e [3]_q [2]_q^2$ (`prop:wigner-np-pairing`, dimensionless factor $12.30785\ldots$ at $q_0$, $12$ at $q = 1$),
- `(B)` the level-5 quantum-factorial energy $m_e [5]_q!$ (`prop:wigner-coefficient-derivation`, dimensionless factor $131.31308\ldots$ at $q_0$, $120$ at $q = 1$), and
- `(C)` the dimensionless self-conjugate Ocneanu trace weight $C_\lambda = w_\lambda h_q / 2$ (`prop:wigner-2-coefficient` and `prop:mass-coefficient-shadow-price`, evaluating at $(2, 2)$ to $0.01735712\ldots$ at $q_0$ and $0$ at $q = 1$, and intended in `prop:wigner-2-coefficient` for the 3-row staircase $[3, 2, 1]$ at $k = 6$ which vanishes under two-row $SU(2)_q$ and requires $\ge 3$-row $SU(3)_q$ or $SU(4)_q$).

Choosing which symbol and scope the paper's narrative blocks adopt alters mathematical definitions in published prose (`ask-owner-before-changing`), so it belongs to the author.

### Option 1 — Scope `C_λ = w_λ h_q / 2` exclusively as the dimensionless trace weight, rename `m_e H_q(2,2)` as a distinct quartet hook scale, and retire/demote the `k = 5` `[5]_q!` Wigner identification (Recommended — agent judgement)
- **What it means:** Keep $C_\lambda := w_\lambda (q - q^{-1}) / 2$ solely for the dimensionless self-conjugate trace weight (`prop:wigner-2-coefficient`, noting explicitly that $[3, 2, 1]$ lives in $\ge 3$-row $SU(3)_q / SU(4)_q$ and vanishes in two-row $SU(2)_q$), give the quartet hook product $H_q(2, 2) = [3]_q [2]_q^2$ its own distinct symbol so $C_\lambda$ no longer has two incompatible definitions, and mark the $k = 5$ $[5]_q!$ Wigner-term attribution in `prop:wigner-coefficient-derivation` as excluded under the two-row Convention-D self-conjugate cap (`two_row_self_conjugate_iff_and_ge_five_exclusion`).
- **What it costs:** Prose + `.lean` alignment edits across 4 content blocks (`prop:wigner-np-pairing`, `prop:wigner-coefficient-derivation`, `prop:wigner-2-coefficient`, `prop:mass-coefficient-shadow-price`) plus `kg:update` (~30 minutes, zero long compute).
- **What it risks:** Removes the narrative claim that $[5]_q! m_e$ derives the empirical nuclear Wigner symmetry coefficient, leaving the physical Wigner term honestly open until derived from a zero-fit operator. Fully reversible in git.
- **What it commits to:** Enforces one unambiguous definition per symbol ($C_\lambda$ dimensionless $O(h_q)$ vs $H_q(\lambda)$ hook product $O(1)$) and respects the proved $k \ge 5$ two-row self-conjugate exclusion.

### Option 2 — Retain both `(2, 2)` and `[3, 2, 1]` under explicit `SU(4)_q` (`D11` four-row supermultiplet) conditional hypotheses
- **What it means:** Condition the $k = 6$ $[3, 2, 1]$ Wigner-2 channel explicitly on the 4-row Wigner $SU(4)_q$ supermultiplet carrier (`D11`, where $\dim_q^{SU(4)}([3, 2, 1]) = [2]_q [4]_q^2 [6]_q / [3]_q \approx 71.281 > 0$ rather than Convention-D's $0$), while still splitting the symbol $C_\lambda$ from $H_q(\lambda)$ and retiring the ungrounded $k = 5$ $[5]_q!$ Wigner claim (since $k = 5$ has **no** self-conjugate Young diagram of $\le 2$ rows, and its unique self-conjugate diagram $[3, 1, 1]$ has $3$ rows with $H_q(3, 1, 1) \neq 1$, still not giving $[5]_q!$ as a self-conjugate dual price).
- **What it costs:** Edits across the same 4 content blocks plus wiring `conj:wigner-su4-from-spin-isospin` (`D11`) into `prop:wigner-2-coefficient`'s `uses` (~45 minutes, zero long compute; downstream blocks would propagate `conditional` status per `conjecture-propagates`).
- **What it risks:** Makes `prop:wigner-2-coefficient`'s nuclear application explicitly conditional on `conj:wigner-su4-from-spin-isospin` (`D11`, which in turn awaits `D10`).
- **What it commits to:** Treats Wigner nuclear symmetry terms as 4-row spin-isospin $SU(4)_q$ observables rather than single-fibre 2-row $SU(2)_q$ observables.

### Option 3 — Defer prose changes and keep the `2026-10-11` caveat notes as-is (Default if unanswered)
- **What it means:** Leave all four existing paper blocks and their `2026-10-11` caveat `authorNotes` untouched while landing only the net-new Stage-`T2` Lean theorems and 85-dps witness in this PR.
- **What it costs:** Zero additional edits.
- **What it risks:** Reader-facing prose continues to carry two definitions of $C_\lambda$ and the $k = 5$ $[5]_q!$ block alongside caveat notes, keeping `qou-wg3c` open on the work plan.
- **What it commits to:** Nothing foreclosed; safe no-op default.

**Blast radius in paper-and-scorecard terms:** Neither `ACCURACY.md` nor the production zero-fit composite nuclear binding predictors (`w8a1` / `shared_alpha_octupole_and_gm_spin_qbeta_probe.py`) consume `prop:wigner-coefficient-derivation`'s `[5]_q! m_e` formula; only the four expository/derivation blocks named above (`wigner-np-pairing`, `wigner-coefficient-derivation`, `wigner-2-coefficient`, `mass-coefficient-shadow-price`) and `unified-iterative-correction-proof.md` reference these definitions. **Recommendation (judgement):** **Option 1** (or **Option 1 + Option 2** for `[3, 2, 1]`), because `two_row_self_conjugate_iff_and_ge_five_exclusion` and the $q \to 1$ vanishing-order mismatch between $H_q(2, 2) \to 12$ and $C_{(2, 2)} \to 0$ are proved `[CommRing R]` theorems.

---

## 3. Literature Checked

1. **M. Gell-Mann (1962)**, *Symmetries of baryons and mesons*, Phys. Rev. **125**, 1067–1084, **K. Nishijima (1955)**, *Charge independence theory of V particles*, Prog. Theor. Phys. **13**, 285–304, and **S. L. Glashow, J. Iliopoulos, and L. Maiani (1970)**, *Weak interactions with lepton-hadron symmetry*, Phys. Rev. D **2**, 1285–1292 — extended hypercharge $Y_f = B + S + C$ and $Q = I_3 + Y_f / 2$ on $SU(3)_F \subset SU(4)_F$.
2. **V. I. Arnold (1969)**, *The cohomology ring of the colored braid group*, Math. Notes **5**, 138–140 — pure braid group $P_n$ abelianisation generated by $\binom{n}{2}$ pairwise linking numbers (contrasting with $B_n^{\mathrm{ab}} \cong \mathbb{Z}$ generated solely by writhe).
3. **E. Wigner (1937)**, *On the consequences of the symmetry of the nuclear Hamiltonian on the spectroscopy of nuclei*, Phys. Rev. **51**, 106–119 — spin-isospin $SU(4) \supset SU(2)_S \times SU(2)_I$ supermultiplets and 4-row Young diagram admissibility.
4. **V. F. R. Jones (1987)**, *Hecke algebra representations of braid groups and link polynomials*, Ann. of Math. **126**, 335–388 — Ocneanu-trace Markov weights and quantum Schur–Weyl $SU(N)_q$ hook-content polynomials $\prod_{(i,j)\in\lambda} [N + j - i]_q / [h(i,j)]_q$.
5. **J. H. Conway, R. T. Curtis, S. P. Norton, R. A. Parker, and R. A. Wilson (1985)**, *ATLAS of Finite Groups*, Oxford University Press — binary icosahedral double cover $2I \cong SL(2, 5)$ perfection ($[2I, 2I] = 2I$, central involution $-I \in [2I, 2I]$) and dihedral $D_3 \subset SO(3)$ character restrictions.
