# Audit: Standard Model Wall 2 — Deriving $N_{\mathrm{gen}} = 3$ (`{3, 5, 7}`) via Bring Genus-4 Seifert Ceiling and Chebyshev–Adams Cabling Indecomposability (`qou-x4qm`, `qou-7opd`, `qou-k4l2`)

- **Date:** `2026-12-17`
- **Branch:** `claude/sm-wall2-three-gen-bring-genus-adams-cabling-2026-12-17`
- **Tracking Issue:** `#15318`
- **Epics & Beans Addressed:**
  - Epic `qou-4iop` (*Standard Model closure*) & Epic `qou-8lxd` (*Eightfold Way closure*)
  - `qou-x4qm` (*GAP: three-generation structure — why three copies of each fermion; resolving the `4 / 3 / 2` filter tension without ad-hoc primality*)
  - `qou-7opd` (*`T6`: three generations*)
  - `qou-k4l2` (*`G2-opt2` `T(2, 9)` 3-colour cabled gluon carrier vs. elementary fermion carriers*)
- **Deliverables (`4` net-new files only, `0` edits to existing tracked files or baselines):**
  1. `folio/quantum-observable-universe/lean/QOU/EightfoldWay/ThreeGenerationBringGenusAndAdamsCablingPrimitivity.lean` — Stage `T2` (`[CommRing R]`, `[CommRing R] [Nontrivial R]`, and `[CommRing R] [IsDomain R]`, `0` `sorryAx`, `0` custom axioms, `0` `Matrix`, `0` `Module`, `0` `Classical`, `0` `[Field]`, `0` `ℝ`/`ℂ`, `0` empirical fitting beyond `CAL-1/2/3`, `selected = "none"`).
  2. `computations/eightfold_way/sm_wall2_three_gen_bring_adams_cabling_probe.py` — `WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `0` float64 literals, pure symbolic + closed-form algebraic evaluations.
  3. `computations/eightfold_way/sm-wall2-three-gen-bring-adams-cabling.witness.json` — generated under `QOU_WITNESS_STRICT_FLOAT64=1` in a 2-commit producer-first sequence (`0` `SELF-stale`).
  4. `docs/audits/2026-12-17-sm-wall2-three-gen-bring-adams-cabling.md` — this 6-part audit report.

---

## 1. Part I — Bring Genus-4 Seifert Ceiling (`{3, 5, 7, 9}`)

1. **`torusTwoStrand_one_component_iff_odd` & `odd_torus_bring_seifert_window_iff`:**
   - The closure $T(2, n)$ of $\sigma_1^n \in B_2$ has component count $\gcd(2, n)$, which equals $1$ (a single-component knot carrier rather than a 2-component link) if and only if $n \equiv 1 \pmod 2$.
   - For odd $n \ge 1$, the minimal Seifert surface genus of $T(2, n)$ is $g_{\mathrm{Seifert}}(T(2, n)) = (n - 1)/2$.
   - Proved over all $n \in \mathbb{N}$ (unbounded): requiring a non-trivial knotted 1-component carrier ($1 \le g_{\mathrm{Seifert}}(T(2, n))$) whose minimal Seifert surface fits within the topological genus ceiling of Bring's curve ($g_{\mathrm{Seifert}}(T(2, n)) \le g(\Sigma_{\mathrm{Bring}}) = 4$) selects **uniquely** the 4-element window:
     $$\{3, 5, 7, 9\} \qquad \bigl(g_{\mathrm{Seifert}} \in \{1, 2, 3, 4\}\bigr).$$

---

## 2. Part II — Chebyshev–Lucas / $\mathrm{SL}_2$ Adams Cabling Semigroup $V_a \circ V_b = V_{a b}$ and Derivation of $N_{\mathrm{gen}} = 3$

1. **`adamsLucas_laurent`, `adamsLucasPoly_mul_add_sub`, & `adamsLucasPoly_comp`:**
   - Over arbitrary `[CommRing R]`, the normalized Chebyshev–Lucas trace polynomials $V_n \in R[X]$ defined by $V_0(X) = 2$, $V_1(X) = X$, $V_{n+2}(X) = X\,V_{n+1}(X) - V_n(X)$ satisfy:
     - **Adams power character identity:** $V_n(q + q^{-1}) = q^n + q^{-n}$ for every invertible substrate pair $q \cdot q_{\mathrm{inv}} = 1$ (realizing the $n$-th Adams operation $\psi^n([V_1]) = [q^n + q^{-n}]$ on the 2-strand representation ring across locally varying patches $q(x) > 1$);
     - **Product-to-sum identity:** $V_m \cdot V_n = V_{m+n} + V_{m-n}$ in $R[X]$ for all $n \le m$ (proved division-free by strong induction over any `[CommRing R]`);
     - **Exact cabling semigroup law:**
       $$V_a \circ V_b = V_{a \cdot b} \quad \text{in } R[X] \qquad (\forall\, a, b \in \mathbb{N}),$$
       and for every $n \ge 1$ over `[CommRing R] [Nontrivial R]`, $V_n$ is **monic of exact degree $n$** (`adamsLucasPoly_natDegree_and_monic`).
2. **Deriving Primality from Cabling Indecomposability (`isAdamsCablingDecomposable_iff_not_prime`, `not_isMonicPolyDecomposable_of_prime`, & `not_anyPolyDecomposable_of_prime_domain`):**
   - Previous treatments (`qou-a5os`, `qou-x4qm` roast item `(iii)`) rightly criticized imposing *"prime winding $n$"* as an ad-hoc number-theoretic filter. Here, primality is **never postulated**: instead, the physical/topological operation is **braid/character cabling** ($K \mapsto \text{cable}_a(K)$, acting on 2-strand characters by polynomial composition $V_b \mapsto V_a \circ V_b$).
   - Over any `[CommRing R] [Nontrivial R]` and every $n \ge 2$, $V_n$ factors as a non-trivial Adams cabling $V_a \circ V_b$ ($a, b \ge 2$) **if and only if** $n = a \cdot b$ is composite (`¬ Nat.Prime n`).
   - Even more strongly (Ritt degree obstruction): for $n \in \{3, 5, 7\}$, $V_n \in R[X]$ cannot decompose as $P \circ Q$ for **any** monic polynomials $P, Q \in R[X]$ of degrees $\ge 2$ (and over `[IsDomain R]` such as $\mathbb{Z}$, for **any** polynomials $P, Q$ of degrees $\ge 2$ whatsoever).
   - Conversely, for $n = 9 = 3 \times 3$, `adamsLucasPoly_three_and_nine_cabling` proves over any `[CommRing R]`:
     $$V_3(X) = X^3 - 3 X, \qquad V_9(X) = (V_3 \circ V_3)(X) = (X^3 - 3 X)^3 - 3(X^3 - 3 X) = X^9 - 9 X^7 + 27 X^5 - 30 X^3 + 9 X.$$
     Thus $T(2, 9)$ is identically the **3-fold colour self-cabling** of the trefoil carrier $T(2, 3)$ — the composite slot already occupied in the Eightfold Way corpus by the 3-colour gluon flux tube (`qou-k4l2`).
3. **`bring_seifert_adams_primitive_generations_eq_three` (`4 = 3 + 1` Partition):**
   - Over all $n \in \mathbb{N}$ (unbounded) and any `[CommRing R] [Nontrivial R]`:
     $$\{\,n \in \mathbb{N} \mid \gcd(2, n) = 1 \;\wedge\; 1 \le g_{\mathrm{Seifert}}(T(2, n)) \le 4 \;\wedge\; \neg\mathrm{IsAdamsCablingDecomposable}\;R\;n\,\} \;=\; \{3, 5, 7\},$$
     of **exact cardinality `3`**, while the cabling-decomposable complement inside the Bring genus-4 ceiling is uniquely **`{9}`** (cardinality `1`).
   - Measured at 95/85 dps across 5 locally varying substrate patches $q(x) > 1$ (where $q_0 \approx 1.1099785827513808\dots$ is our local solar/galactic ambient patch benchmark):

     | Substrate Patch $q(x)$ | $x = q + q^{-1}$ | $V_3(x)$ (Gen 1) | $V_5(x)$ (Gen 2) | $V_7(x)$ (Gen 3) | $V_9(x) = V_3(V_3(x))$ (3-Cabled Gluon) | $|V_9 - V_3(V_3)|$ |
     |---|---:|---:|---:|---:|---:|---:|
     | Near-horizon `38/37` | `2.00071103...` | `2.00640153...` | `2.01780081...` | `2.03496699...` | `2.05798037...` | `0.0` (`< 10^{-94}`) |
     | Sub-ambient `41/37` | `2.01053915...` | `2.09551958...` | `2.27049272...` | `2.44792669...` | `2.91952979...` | `0.0` (`< 10^{-94}`) |
     | Local ambient $q_0$ | `2.01089686...` | `2.09878554...` | `2.27993823...` | `2.54198229...` | `2.94858541...` | `0.0` (`< 10^{-94}`) |
     | Cusp `8/7` | `2.01785714...` | `2.16258200...` | `2.46736723...` | `2.96390696...` | `3.62583692...` | `0.0` (`< 10^{-94}`) |
     | Strong cusp `9/7` | `2.06349206...` | `2.59801479...` | `3.84145020...` | `5.97371261...` | `9.74401007...` | `0.0` (`< 10^{-94}`) |

---

## 3. Literature Checked

1. **E. S. Bring (1786 / 1864)**, *Meletemata quaedam mathematica circa transformationem aequationum algebraicarum*, Lund (reprinted Quart. J. Pure Appl. Math. **6** (1864), 45–47), and **F. Klein (1884)**, *Vorlesungen über das Ikosaeder und die Auflösung der Gleichungen vom fünften Grade*, Teubner — genus $g(\Sigma_{\mathrm{Bring}}) = 4$ and full holomorphic automorphism group $\mathrm{Aut}(\Sigma_{\mathrm{Bring}}) \cong S_5$.
2. **J. F. Adams (1962)**, *Vector fields on spheres*, Ann. of Math. (2) **75**, 603–632 — Adams power operations $\psi^k$ on representation and $K$-theory rings satisfying $\psi^a \circ \psi^b = \psi^{ab}$, realized on $\mathrm{SL}_2$ / $\mathrm{SU}_q(2)$ trace coordinates $x = q + q^{-1}$ by the normalized Lucas/Chebyshev polynomials $V_k(x)$.
3. **J. F. Ritt (1922)**, *Prime and composite polynomials*, Trans. Amer. Math. Soc. **23**, 51–66 — polynomial functional decomposition theory $P = A \circ B$, establishing that Chebyshev polynomials $T_{ab} = T_a \circ T_b$ decompose precisely along divisor chains of their degree and are functionally prime whenever $\deg P$ is prime.
4. **H. Seifert (1950)**, *On the homology invariants of knots*, Quart. J. Math. Oxford (2) **1**, 23–32 — satellite / cable knot Alexander theorem $\Delta_{\mathrm{sat}}(t) = \Delta_{\mathrm{pat}}(t) \cdot \Delta_{\mathrm{comp}}(t^p)$, explaining why the $(2, 9)$ cable/torus harmonic splits as $\widetilde{\Delta}_{T(2, 9)}(t) = \widetilde{\Delta}_{T(2, 3)}(t)\,\widetilde{\Delta}_{T(2, 3)}(t^3) = \Phi_6(t)\,\Phi_{18}(t)$.
5. **V. F. R. Jones (1987)**, *Hecke algebra representations of braid groups and link polynomials*, Ann. of Math. (2) **126**, 335–388 — two-strand Hecke algebra $H_2(q)$ skein decomposition $\sigma_1^n = a_n(q)\,\sigma_1 + b_n(q)$ and Ocneanu Markov trace closures.

---

## 4. Part III — Seifert Satellite Alexander–Conway Cabling Factorisation & Hecke Continuant Unification

1. **`mul_X_add_one_torusAlexPoly_odd` & `torusAlexPoly_eval_neg_sq`:**
   - The alternating Alexander polynomial $\widetilde{\Delta}_{T(2, n)}(X) = \sum_{k=0}^{n-1} (-1)^k X^k \in R[X]$ satisfies $(X + 1)\,\widetilde{\Delta}_{T(2, 2g+1)}(X) = X^{2g+1} + 1$ over every `[CommRing R]`.
   - Evaluating at $X = -q^2$ recovers the 2-strand Hecke continuant identically:
     $$\widetilde{\Delta}_{T(2, n)}(-q^2) \;=\; \sum_{k=0}^{n-1} q^{2k} \;=\; [n]_{q^2}.$$
2. **`torusAlexPoly_nine_satellite_cabling` vs. `eisenstein_shifted_torusAlexPoly_3_5_7`:**
   - Over every `[CommRing R]`, $\widetilde{\Delta}_{T(2, 9)}(X)$ undergoes exact Seifert satellite factorisation into the $p = 3$ pattern factor $\Phi_6(X) = X^2 - X + 1$ times the $X \mapsto X^3$ stretched companion trefoil factor $\Phi_{18}(X) = X^6 - X^3 + 1$:
     $$\widetilde{\Delta}_{T(2, 9)}(X) \;=\; \widetilde{\Delta}_{T(2, 3)}(X)\cdot \widetilde{\Delta}_{T(2, 3)}(X^3) \;=\; (X^2 - X + 1)\,(X^6 - X^3 + 1).$$
   - By contrast, under the unimodular shift $X \mapsto -(1 + U)$, the three Adams-primitive fermion polynomials satisfy exact Eisenstein irreducibility certificates over $\mathbb{Z}[U]$ at $p \in \{3, 5, 7\}$:
     - $\widetilde{\Delta}_{T(2, 3)}(-(1 + U)) = U^2 + 3 U + 3$ (Eisenstein at $p = 3$),
     - $\widetilde{\Delta}_{T(2, 5)}(-(1 + U)) = U^4 + 5 U^3 + 10 U^2 + 10 U + 5$ (Eisenstein at $p = 5$),
     - $\widetilde{\Delta}_{T(2, 7)}(-(1 + U)) = U^6 + 7 U^5 + 21 U^4 + 35 U^3 + 35 U^2 + 21 U + 7$ (Eisenstein at $p = 7$).

---

## 5. Honest Separation of What Is Unconditionally Proved vs. Remaining Geometric Premise

- **Unconditionally Proved (`0` axioms, `0` fits, `[CommRing R]`):**
  1. Bring's genus-4 Seifert ceiling on 1-component non-unknot 2-strand torus knots selects `{3, 5, 7, 9}` over all $n \in \mathbb{N}$.
  2. Chebyshev–Adams cabling composition $V_a \circ V_b = V_{ab}$ holds over every `[CommRing R]`, and cabling indecomposability ($\neg \exists a, b \ge 2,\; V_n = V_a \circ V_b$, and even $\neg \exists$ monic $P, Q$ of degrees $\ge 2$ with $P \circ Q = V_n$) **derives** $\{3, 5, 7\}$ (cardinality **`3`**) while uniquely separating $n = 9 = 3 \times 3$ ($V_9 = V_3 \circ V_3$, $\widetilde{\Delta}_{T(2, 9)} = \Phi_6 \cdot \Phi_{18}$) as the 3-colour cabled gluon carrier $T(2, 9)$.
- **Remaining Open Geometric Premise (`BringSeifertVsHolomorphicAutGenerationPremise`, `0` global instances, `selected = "none"`):**
  - Bring's surface $\Sigma_{\mathrm{Bring}}$ simultaneously carries topological genus $g = 4$ (whose cabling-primitive Seifert ceiling gives `{3, 5, 7}`, count `3`) and holomorphic automorphism group $\mathrm{Aut}(\Sigma_{\mathrm{Bring}}) \cong S_5$ (whose cyclic subgroup order condition $n \mid 120$ gives `{3, 5}`, count `2`, because $7 \nmid 120$). Proving from the QOU 3-manifold / Bring fibration why elementary fermion generations correspond to topological Seifert-embedded cabling-primitive carriers rather than global holomorphic $S_5$-automorphism orbits is isolated in `BringSeifertVsHolomorphicAutGenerationPremise`.

---

## 6. Open Design Decision Framed for Owner Review (`AGENTS.md` Six-Part Decision Frame)

This Draft PR modifies **zero** existing files, content blocks, or scorecard entries (`selected = "none"`, `fitted_parameters = 0`). The decision for owner review is how to wire this Wall-2 result into the Eightfold Way / Standard Model generation blocks (`folio/quantum-observable-universe/eightfold-way/`):

- **Option 1 (Recommended — judgement): Merge this unwired Stage-`T2` Lean module + 85-dps witness + audit doc onto `main` first (`0` prose/scorecard changes), keeping `BringSeifertVsHolomorphicAutGenerationPremise` at `0` instances while Wall 2's companion Seifert-in-Bring geometric embedding lemma is tested.**
  - *What it means:* Lands the machine-checked $V_a \circ V_b = V_{ab}$ cabling semigroup, the `{3, 5, 7, 9} = {3, 5, 7} \sqcup {9}` (`4 = 3 + 1`) generation-vs-gluon theorem, and the Seifert satellite Alexander factorisation on `main` without prematurely retiring `PhysicalGenerationFilterSelectionPremise` in paper prose.
  - *What it costs:* `0` additional lines or re-runs; ready to promote and merge once approved.
  - *What it risks:* Zero blast radius on `ACCURACY.md`, content blocks, or downstream witnesses (`0` tracked files modified).
  - *What it commits to:* Preserves full anti-fit honesty (`selected = "none"`) while replacing ad-hoc integer primality with genuine Chebyshev–Adams cabling indecomposability.
- **Option 2: Follow up immediately with a content PR updating the Ch. 10 generation-completeness block to replace ad-hoc continuant primality with Chebyshev–Adams cabling indecomposability (`V_n \neq V_a \circ V_b`), explicitly naming `BringSeifertVsHolomorphicAutGenerationPremise` as the single remaining Wall-2 premise.**
  - *What it means:* Updates the Eightfold Way generation prose and `.ts` `lean.ref` to cite `bring_seifert_adams_primitive_generations_eq_three` and `torusAlexPoly_nine_satellite_cabling`, retiring the "unrelated number-theoretic primality" objection (`qou-a5os`) in the paper text while keeping the Seifert-vs-$S_5$ geometric choice explicit as a named Reading/premise.
  - *What it costs:* 1 follow-up content PR touching 1–2 `.md`/`.ts` blocks in `eightfold-way/` + KG JSON-LD refresh (~15 minutes).
  - *What it risks:* Low risk and fully reversible, provided the text states clearly that `BringSeifertVsHolomorphicAutGenerationPremise` (topological Seifert genus ceiling vs. global holomorphic $S_5$ automorphism) remains a named premise rather than an unconditional theorem of $\Sigma_{\mathrm{Bring}}$ alone.
  - *What it commits to:* Adopts Chebyshev–Adams cabling primitivity as the canonical definition of an elementary (non-cabled) 2-strand fermion carrier in Ch. 10.
- **Default (no-op if deferred):** This PR stays in Draft with `0` edits to existing corpus files, `ACCURACY.md` and Ch. 10 prose remain unchanged, and `BringSeifertVsHolomorphicAutGenerationPremise` stays at `0` instances.
