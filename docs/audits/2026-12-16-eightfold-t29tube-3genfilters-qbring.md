# Audit: Wave-12E Eightfold Way `T(2, 9)` 3-Colour Tube, `4 / 3 / 2` Three-Generation Filter Disagreement, and $q$-Bring Embedding Offset (`qou-k4l2`, `qou-x4qm`, `qou-vhv6`)

- **Date:** `2026-12-16`
- **Branch:** `claude/eightfold-t29-fluxtube-3gen-filters-qbring-offset-2026-12-16`
- **Tracking Issue:** `#15288`
- **Beans Addressed (Epic `qou-8lxd`):**
  - `qou-k4l2` (*`G2-opt2` [flux-tube `qou-qpj9`]: gluon flux tube = explicit filling from the `T(2, 9)` 3-colour-tube structure connecting $\bar{q}, q$*)
  - `qou-x4qm` (*GAP: three-generation structure — why three copies of each fermion; `4 / 3 / 2` three-filter reconciliation*)
  - `qou-vhv6` (*Research [well-posed]: torus-knot $\to$ $q$-Bring embedding offset — track discriminant/branch-point roots of $q$-deformed colour curve vs. $q$, angle from $\zeta_5 / \zeta_3$ equivariance*)
- **Deliverables (4 net-new files only, `0` edits to existing files):**
  1. `folio/quantum-observable-universe/lean/QOU/EightfoldWay/T29ColourTubeThreeGenFilterDisagreementAndQBringOffset.lean` — Stage `T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorryAx`, `0` custom axioms, `0` `Matrix`, `0` `Module`, `0` `Classical`, `0` `[Field]`, `0` `ℝ`/`ℂ`, `0` empirical fitting beyond `CAL-1/2/3`, `selected = "none"`).
  2. `computations/eightfold_way/eightfold_t29tube_3genfilters_qbring_probe.py` — `WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `0` float64 literals, `0` numerical root-finders or quadratures (closed-form Cardano + quadratic radicals).
  3. `computations/eightfold_way/eightfold-t29tube-3genfilters-qbring.witness.json` — generated under `QOU_WITNESS_STRICT_FLOAT64=1` in a 2-commit producer-first sequence (`0` `SELF-stale`).
  4. `docs/audits/2026-12-16-eightfold-t29tube-3genfilters-qbring.md` — this report.

---

## 1. Part I (`qou-k4l2`) — `G2-opt2` `T(2, 9)` 3-Colour-Tube Harmonic Decomposition & 3-Route Meson Flux-Tube Comparison

1. **`t29_three_colour_tube_harmonic_and_casimir`:**
   - Over $\mathbb{N}$ and $\mathbb{Z}$, the two-strand torus knot $T(2, 9)$ decomposes harmonically as $\mathrm{cr}(T(2, 9)) = 9 = 3 \times 3$ (`3` parallel colour tubes $\times$ `3` trefoil crossings per tube) and is the unique odd two-strand torus knot saturating the topological genus of Bring's curve $\Sigma_4$ ($g(T(2, n)) = (n - 1)/2 = 4 \leftrightarrow n = 9$).
   - Each fundamental $SU(3)_c$ colour tube carries quadratic Casimir $C_2(\mathbf{3}) = (N_c^2 - 1)/(2 N_c) = 4/3$ (`clearedSixTimesThreeCasimirFund(3) = 3(3^2 - 1) = 24 = 6 \times 4$, cleared $3 C_2(\mathbf{3}) = 4$). Summing three parallel fundamental colour tubes yields cleared $3 \times 4 = 12$ (un-cleared $3 \times (4/3) = 4 = g(T(2, 9)) = g(\Sigma_4)$), strictly exceeding both the colour-singlet channel ($0$) and a single adjoint-octet gluon channel ($3 C_2(\mathbf{8}) = 3 N_c = 9 < 12$).
2. **`t29_continuant_harmonic_factorization_and_bezout_coprimality`:**
   - Over arbitrary `[CommRing R]`, the cleared 2-strand Hecke continuants $[n]_{q^2} = \sum_{k=0}^{n-1} q^{2k}$ satisfy the exact 3-fold harmonic factorization
     $$[9]_{q^2} = [3]_{q^2}\,\bigl(q^{12} + q^6 + 1\bigr),$$
     whereas $[5]_{q^2}$ and $[7]_{q^2}$ satisfy exact Bézout unit coprimality identities in $R[q]$:
     $$(q^6 + 1)\,[3]_{q^2} - q^2\,[5]_{q^2} = 1, \qquad [7]_{q^2} - (q^8 + q^2)\,[3]_{q^2} = 1.$$
   - Across locally varying substrate patches $q(x) > 1$ (where $q_0 \approx 1.10997858275\dots$ is solely our local solar/galactic ambient patch benchmark), the harmonic ratio $[9]_{q(x)^2}/[3]_{q(x)^2} = q(x)^{12} + q(x)^6 + 1$ increases strictly with $q(x)$, taking the 85-dps value `6.367838686005365367...` at our local ambient patch $q_0$.
3. **`meson_flux_tube_three_route_comparison` & `T29HyperbolicFluxTubeFillingPremise` (`0` instances, `selected = "none"`):**
   - Compares the three `qou-qpj9` meson flux-tube architectures:
     - **`G2-opt2` (`T(2, 9)` 2-strand closure, this bean):** single-generator braid powers in $B_2$ commute ($x^a x^b = x^b x^a$), and $S^3 \setminus T(2, 9)$ is Seifert-fibred with $\mathrm{Vol}_{\mathrm{hyp}}(S^3 \setminus T(2, 9)) = 0$;
     - **`G2-opt1` (`#15234`, 3-strand gluon clasp $\beta_{\mathrm{clasp}}(n_1, n_2) = \sigma_1^{n_1} \sigma_2^{-n_2} \sigma_1 \sigma_2^{-1} \in B_3$):** achieves strictly hyperbolic pseudo-Anosov $SL_2(\mathbb{Z})$ trace $2 n_1 n_2 + n_1 + n_2 + 3 > 2$ for all $n_1, n_2 \ge 1$ (`27 > 2` at $(3, 3)$);
     - **`G2-opt3` (`#15251`, 4-strand gluon-retaining Y-junction in $H_4(R, q)$):** retains non-abelian commutator structure ($[T_1, T_2] \neq 0$) without collapsing 3 colour strands to 2.
   - Isolates `T29HyperbolicFluxTubeFillingPremise` (`0` global instances, `selected = "none"`): turning $T(2, 9)$ into a positive-volume hyperbolic flux tube would require an additional parameter-free Dehn-surgery or punctured-Bring-surface filling map not yet derived in the corpus.

---

## 2. Part II (`qou-x4qm`) — Exact `4 / 3 / 2` Three-Filter Disagreement & Branch-Orbit Pigeonhole

1. **`odd_torus_seifert_genus_le_four_iff` & `three_generation_filters_strict_4_3_2_disagreement`:**
   - Over all $n \in \mathbb{N}$ (unbounded), an odd two-strand torus knot $T(2, n)$ ($n \ge 3$) satisfies $g(T(2, n)) \le 4$ iff $n \in \{3, 5, 7, 9\}$.
   - Evaluating the three odd-knot generation filters present in the corpus yields strictly nested, pairwise unequal sets of pairwise distinct cardinalities **`4 ≠ 3 ≠ 2`**:
     | Filter | Mathematical Criterion | Admitted Set | Count |
     |---|---|---|---:|
     | **Filter 1** | Bring Seifert-genus bound $(n - 1)/2 \le g(\Sigma_4) = 4$ | $\{3, 5, 7, 9\}$ | **`4`** |
     | **Filter 2** | Genus $\le 4$ + continuant primitivity ($\neg \exists d,\; 1 < d < n \wedge [d]_{q^2} \mid [n]_{q^2}$) | $\{3, 5, 7\}$ | **`3`** |
     | **Filter 3** | $S_5$-equivariant embedding on $\Sigma_4$ ($n \mid |\mathrm{Aut}(\Sigma_4)| = |S_5| = 120$) | $\{3, 5\}$ | **`2`** |
   - Notably, Filters 1 and 3 are two intrinsic invariants of the **same** curve $\Sigma_4$ ($g(\Sigma_4) = 4$ vs. $|\mathrm{Aut}(\Sigma_4)| = 120$ with $7 \nmid 120$ and $9 \nmid 120$), and neither produces `3` on odd torus knots; by contrast, on the even lepton link ladder $T(2, 2k)$ ($2k \in \{2, 4, 6, 8, 10\}$), the $S_5$ cycle-element-order filter ($\mathrm{ord}(\sigma) \in \{1, 2, 3, 4, 5, 6\}$) selects $\{2, 4, 6\}$ (count **`3`**, excluding $2k = 8$ even though $8 \mid 120$).
2. **`bring_intrinsic_filters_no_bijection_with_three_branch_pairs` & `PhysicalGenerationFilterSelectionPremise` (`0` instances, `selected = "none"`):**
   - Proves over `Finset ℕ` and `Fin 3` that no map $f : \mathbb{N} \to \mathrm{Fin}\,3$ is injective on Filter 1 ($4 > 3$, guaranteed pigeonhole collision) and no map $g : \mathbb{N} \to \mathrm{Fin}\,3$ maps Filter 3 onto $\mathrm{Fin}\,3$ ($2 < 3$, guaranteed omitted branch-point pair), ruling out any bijection between either Bring-intrinsic odd-knot filter and the `3` complex-conjugate branch-point pairs of $\pi : \Sigma_4 \to \mathbb{P}^1$ (Candidate 4).
   - Preserves the 2026-10-10 & 2026-12-04 owner rulings via the zero-instance `PhysicalGenerationFilterSelectionPremise` (`selected = "none"`).

---

## 3. Literature Checked

1. **E. S. Bring (1786 / 1864)**, *Meletemata quaedam mathematica circa transformationem aequationum algebraicarum*, Lund (reprinted Quart. J. Pure Appl. Math. **6** (1864), 45–47), and **F. Klein (1884)**, *Vorlesungen über das Ikosaeder und die Auflösung der Gleichungen vom fünften Grade*, Teubner — complete intersection $\Sigma_4 = \{\sum x_i = \sum x_i^2 = \sum x_i^3 = 0\} \subset \mathbb{P}^4$ of genus $g(\Sigma_4) = 4$ and full automorphism group $\mathrm{Aut}(\Sigma_4) \cong S_5$ of order $120$.
2. **A. Hurwitz (1891)**, *Über Riemann'sche Flächen mit gegebenen Verzweigungspunkten*, Math. Ann. **39**, 1–61 — Riemann–Hurwitz formula $2 g(\Sigma_4) - 2 = d(2 g(\mathbb{P}^1) - 2) + R_{\mathrm{tot}}$ giving total ramification $R_{\mathrm{tot}} = 6 + 8 = 14$ across the $6 = 2 \times 3$ branch points of the degree-$4$ canonical projection $\pi : \Sigma_4 \to \mathbb{P}^1$.
3. **V. F. R. Jones (1987)**, *Hecke algebra representations of braid groups and link polynomials*, Ann. of Math. (2) **126**, 335–388 — two-strand Hecke continuants $[n]_{q^2}$, harmonic divisibility $[d]_{q^2} \mid [n]_{q^2} \iff d \mid n$, and three-/four-strand $H_n(q)$ non-abelian representations.
4. **R. M. Kashaev (1995)** (`[kashaev1995]`), *A link invariant from quantum dilogarithm*, Mod. Phys. Lett. A **10**, 1409–1418 (`arXiv:q-alg/9504020`) — Seifert-fibred torus knots $T(2, n)$ have vanishing hyperbolic volume $\mathrm{Vol}_{\mathrm{hyp}}(S^3 \setminus T(2, n)) = 0$, separating $T(2, 9)$ (`G2-opt2`) from pseudo-Anosov $B_3$ clasps (`G2-opt1`, $|\mathrm{tr}_{SL_2(\mathbb{Z})}| > 2$).
5. **W. P. Thurston (1982)**, *Three-dimensional manifolds, Kleinian groups and hyperbolic geometry*, Bull. Amer. Math. Soc. (N.S.) **6**, 357–381 — torus vs. satellite vs. hyperbolic knot trichotomy and Dehn-filling requirements for obtaining positive hyperbolic volume from torus complements.

---

## 4. Part III (`qou-vhv6`) — Tier-1 $\zeta_3 / \zeta_5$ Equivariant Phase & Tier-2 Closed-Form Cardano Branch-Point Shift

1. **`tier1_cyclic_stabilizer_equivariant_phase_and_joint_order15`:**
   - Over arbitrary `[CommRing R]` with $\zeta_3^3 = 1$ and $\zeta_5^5 = 1$, the 3-fold colour Lagrange resolvent $R_3(\zeta_3; x_0, x_1, x_2) = x_0 + \zeta_3 x_1 + \zeta_3^2 x_2$ and 5-fold Bring Lagrange resolvent $R_5(\zeta_5; y_0, \dots, y_4) = \sum_{k=0}^4 \zeta_5^k y_k$ scale under cyclic shifts by $\zeta_3^2$ and $\zeta_5^4$ respectively, and **every** $\mathbb{Z}/3$- or $\mathbb{Z}/5$-equivariant circulant intertwiner factors multiplicatively through $R_3$ or $R_5$ without altering its cyclic eigenvalue (`0` fitted phase angle).
   - Their product $\omega = \zeta_3 \zeta_5$ has exact order dividing $15$ ($\omega^{15} = 1$, step $2\pi/15$) and recovers both stabilizer roots via Bézout powers $\omega^6 = \zeta_5$ and $\omega^{10} = \zeta_3$ ($2 \cdot 3 - 1 \cdot 5 = 1$).
2. **`colourCubicDisc_palindromic_sos_and_depressed_cubic` & `colourCubicDisc_strictly_neg_for_all_ordered_elements`:**
   - The trefoil colour cubic $C(X; z) = X^3 + (z + 1) X^2 + (z^2 + z + 1) X + (z^3 + z^2 + z + 1)$ has exact discriminant
     $$\Delta_X\bigl(C(X; z)\bigr) = -\bigl(16 z^6 + 24 z^5 + 35 z^4 + 50 z^3 + 35 z^2 + 24 z + 16\bigr) = -\Bigl((4 z^3 + 3 z^2 + 3 z + 4)^2 + 2 (z^2)^2 + 2 z^2\Bigr).$$
   - Consequently, over **every** `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` and for **every** $z \in R$, $\Delta_X(C(X; z)) < 0$: all $6$ branch/saddle points lie strictly off the real axis in `3` complex-conjugate pairs.
   - Under the palindromic substitution $w = z + z^{-1}$ and $u = 2 w + 1$, $2(16 w^3 + 24 w^2 - 13 w + 2) = 4 u^3 - 25 u + 25$ (`u^3 - \frac{25}{4} u + \frac{25}{4} = 0$, Cardano discriminant $\frac{625}{864} = \bigl(\frac{25}{12\sqrt{6}}\bigr)^2 > 0$), yielding all `6` complex branch roots in closed-form radicals at 95/85 dps (`max |P(z*_j)| < 10^{-92}`, `0` numerical root-finders) with three moduli:
     - Inner pair $|z^*_{1,2}| = 0.94309558907175902951...$,
     - Unit-circle pair $|z^*_{3,4}| = 1$,
     - Outer reciprocal pair $|z^*_{5,6}| = 1 / |z^*_{1,2}| = 1.0603379038006625446...$.
3. **`qDeformed_colourCubicDisc_shift_and_radial_offset` & `QBringOffsetToHeckeTransferPremise` (`0` instances, `selected = "none"`):**
   - Under the $q$-integer colour-curve scaling $z \mapsto q(x) z$, $\Delta_X(C(X; q z)) = \Delta_X(C)(q z)$, so each saddle $z^*_j$ shifts radially to $z^*_j / q(x)$ with exact displacement $z_q - z^*_j = -(1 - q(x)^{-1})\, z^*_j = -\hbar_{q(x)}\, z^*_j$, vanishing at the classical horizon boundary $q = 1$ and increasing strictly across $1 < q_1 < q_2$.
   - At our local ambient patch benchmark $q_0$ ($\hbar_{q_0} = 1 - q_0^{-1} = 0.0990817160442585...$), the three radial branch-locus offset magnitudes are `0.09344352935900...`, `0.09908171604425...`, and `0.10506009909534...` (85 dps in witness), while the unproved Tier-3 identification of this geometric offset with a Hecke transfer ratio is isolated in `QBringOffsetToHeckeTransferPremise` (`0` global instances, `selected = "none"`).

---

## 5. Open Design Decision Framed for Owner Review (`AGENTS.md` Six-Part Decision Frame)

No production prediction, content block, or scorecard witness is altered by this Draft PR (`selected = "none"` across all three premise carriers). When reviewing how the Eightfold Way chapter (`folio/quantum-observable-universe/eightfold-way/`) should close the meson flux-tube threading choice (`qou-qpj9` / `qou-k4l2`), the owner decision is whether to retain `G2-opt2` (`T(2, 9)` 3-colour tube) as an active candidate requiring a Dehn-filling derivation or retire `G2-opt2` in favour of the already-landed positive-volume `B_3` gluon-clasp route (`G2-opt1`, `#15234`):

- **Option 1 (Recommended — judgement): Record `T(2, 9)` (`G2-opt2`) in Ch. 10 as a Seifert-fibred (`Vol_hyp = 0`) algebraic 3-colour harmonic identity only, and keep `B_3` gluon clasps (`G2-opt1`, `#15234`) / 4-strand Y-junctions (`G2-opt3`, `#15251`) as the active meson flux-tube routes.**
  - *What it means:* States the exact `[9]_{q^2} = [3]_{q^2}(q^{12} + q^6 + 1)` and $g(T(2, 9)) = 4 = g(\Sigma_4)$ identities as algebraic theorems, explicitly notes that $S^3 \setminus T(2, 9)$ has zero hyperbolic volume without an auxiliary Dehn-surgery choice, and closes `qou-k4l2` as negatively adjudicated for standalone hyperbolic volume while preserving `T29HyperbolicFluxTubeFillingPremise` (`0` instances).
  - *What it costs:* `0` new free parameters; 1 remark/proposition block in `eightfold-way/` in a follow-up content PR (~40 lines).
  - *What it risks:* Zero blast radius on `ACCURACY.md` or existing witnesses (`0` consumers read `T(2, 9)` volume). Reversible if a canonical punctured-Bring Dehn filling is later constructed.
  - *What it commits to:* Does not introduce an extra Dehn-surgery discrete choice (`(p, q)` slope) into the meson mass pipeline.
- **Option 2: Keep `qou-k4l2` open to search for a parameter-free punctured-Bring Dehn filling of `T(2, 9)`.**
  - *What it means:* Leaves `qou-k4l2` in `todo` for a future geometric topology probe testing whether embedding $T(2, 9) \subset \Sigma_4 \times [-1, 1]$ determines a unique surgery slope with positive hyperbolic volume.
  - *What it costs:* 1 follow-up SnapPy / exact algebraic A-polynomial probe (~200 lines Python + Stage-`T2` Lean surgery-slope obstruction audit).
  - *What it risks:* Risk of introducing a discrete surgery-slope choice (`N`-table proliferation) unless the slope is uniquely forced by $\Sigma_4$.
  - *What it commits to:* Keeps `T29HyperbolicFluxTubeFillingPremise` open as an active research target under `qou-8lxd`.
- **Default (no-op if no option is tapped yet):** All three premise carriers (`T29HyperbolicFluxTubeFillingPremise`, `PhysicalGenerationFilterSelectionPremise`, `QBringOffsetToHeckeTransferPremise`) remain at `0` global instances (`selected = "none"`), `ACCURACY.md` is untouched, and no paper prose is changed until approved.
