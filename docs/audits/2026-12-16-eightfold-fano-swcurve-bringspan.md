# Wave-11D Eightfold Way Derivation-Gap Drain: Fano/Octonion Genus-3 Restriction (`qou-ys29`), Colour Elliptic Curve $E_q$ Seiberg–Witten Discriminant (`qou-swqq`), and Bring $\Gamma_4$ $\mathrm{End}_2$ Span & State Carrier (`qou-pu2x`)

- **Date:** 2026-12-16
- **Epic:** `qou-8lxd` (*Eightfold Way / Standard Model derived from QOU*)
- **Beans Drained:** `qou-ys29`, `qou-swqq`, `qou-pu2x`
- **Tracking Issue:** `#15270`
- **Stage-`T2` Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/EightfoldWay/FanoOctonionRestrictionSeibergWittenDiscAndBringSpan.lean`
- **85-dps Exact Probe & Stamped Witness:**
  - `computations/eightfold_way/eightfold_fano_swcurve_bringspan_probe.py`
  - `computations/eightfold_way/eightfold-fano-swcurve-bringspan.witness.json`
- **Anti-Fit & Patch-Locality Discipline:** `NO FITTING, EXCEPT CAL-1/2/3`, `WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`. Across the framework, the substrate deformation parameter $q(x) > 1$ varies locally across cosmic patches; $q_0 = 1.109978582751380807591669\ldots$ enters only in the companion 85-dps witness as our local proton-pinned patch benchmark.

---

## 1. Executive Summary & Algebraic Results

### 1.1 `qou-ys29` — Directed Fano Plane $\mathrm{PG}(2, 2)$, Octonion Algebra `Octonion8 R`, and $168 \nmid 120$ Symmetry-Inheritance Obstruction

1. **Fano incidence & octonion multiplication (`fanoPlane_incidence_and_gl3f2_order`, `Octonion8.imagUnit_sq_and_anticomm`, `Octonion8.octonion_left_and_right_alternative`, `Octonion8.fano_associator_dichotomy`):**
   - Certifies on `Fin 7` that the $7$ directed cyclic lines $(m, m + 1, m + 3) \bmod 7$ satisfy the projective-plane axioms of $\mathrm{PG}(2, 2)$ ($3$ distinct points per line, $3$ lines per point, unique line through every distinct pair) with automorphism order $|\mathrm{GL}_3(\mathbb{F}_2)| = (2^3 - 1)(2^3 - 2)(2^3 - 4) = 168 = |\mathrm{PSL}(2, 7)|$.
   - Constructs the coordinate-array-free 8-component octonion ring `Octonion8 R` over `[CommRing R]`, proving $e_i^2 = -1$, $e_i e_j = -e_j e_i$ ($i \neq j$), full left and right alternative laws $(x x) y = x (x y)$ and $(y x) x = y (x x)$, exact associativity $[e_i, e_j, e_k] = 0$ on all $7$ Fano lines ($42$ ordered collinear triples), and non-vanishing anti-associator $[e_i, e_j, e_k] = \pm 2 e_m \neq 0$ off Fano lines ($168$ ordered non-collinear triples) whenever $(2 : R) \neq 0$.
2. **Genus-3 pinch vs symmetry-inheritance obstruction (`bring_to_fano_genus_and_symmetry_obstruction`, `BringToFanoOctonionRestrictionPremise`):**
   - Verifies Seifert genus $g(T(2, 7)) = (7 - 1)/2 = 3$, non-separating handle pinch $g = 4 \to 3$ ($\chi : -6 \to -4$), and Hurwitz genus-3 maximum $84(3 - 1) = 168$.
   - Proves $168 \nmid 120$, so $\mathrm{PSL}(2, 7)$ cannot be inherited as a subgroup or quotient of Bring's $S_5$ ($|S_5| = 120$). Their maximal shared bridge has order $\gcd(120, 168) = 24 = |S_4|$ (index $5$ in $S_5$, index $7$ Hurwitz enhancement in $\mathrm{PSL}(2, 7)$), isolated in the zero-instance premise `BringToFanoOctonionRestrictionPremise` (`selected = "none"`).

### 1.2 `qou-swqq` — Colour Elliptic Curve $E_q$ Degree-12 Cleared Discriminant $N(s) > 0$ vs Classical $\mathrm{SU}(2)$ Seiberg–Witten Curve

- **Cleared Weierstrass discriminant, bar-branch symmetry, and sum-of-squares positivity (`colourCurve_cleared_weierstrass_disc`, `colourDiscNum12_bar_branch_symmetry`, `twice_colourDiscNum12_sum_of_squares`, `colourDiscNum12_pos_and_no_real_roots`):**
  For $E_q : y^2 = x^3 + \frac{P_4(s)}{3 s^2} x + \frac{R_6(s)}{27 s^3}$ ($s = \sqrt{q}$), proves over `[CommRing R]` that $4 P_4(s)^3 + R_6(s)^2 = 27 N(s)$ with
  $$N(s) = 16 s^{12} + 24 s^{11} - 61 s^{10} - 70 s^9 + 135 s^8 + 114 s^7 - 164 s^6 - 114 s^5 + 135 s^4 + 70 s^3 - 61 s^2 - 24 s + 16,$$
  satisfies $s^{12} N(s^{-1}) = N(-s)$, and admits the exact Stage-`T2` sum-of-squares decomposition
  $$2 N(s) = 2(4 s^6 + 3 s^5 - 9 s^4 - 2 s^3 + 9 s^2 + 3 s - 4)^2 + s^2 (s^2 - 1)^2 \bigl((2 s^2 - 1)^2 + 3\bigr).$$
  Consequently, over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, **$0 < N(s)$ and $N(s) \neq 0$ for every $s \in R$** (`0` real roots across all $12$ complex singular fibres).
- **Refutation of real-to-real Seiberg–Witten modulus maps (`swSu2Discriminant_vanishes_at_monopole_and_dyon`, `not_colourCurveSwPremise_over_strictOrderedRing`):**
  Contrasts $E_q$ (`12` complex singular fibres, `0` real roots) against the classical $\mathrm{SU}(2)$ Seiberg–Witten curve $y^2 = (x - u)(x^2 - \Lambda^4)$ whose discriminant $16 \Lambda^4 (u^2 - \Lambda^4)^2$ vanishes at the two real monopole/dyon points $u = \pm\Lambda^2$, proving no real-valued modulus map $u \mapsto s(u)$ can satisfy `ColourCurveSeibergWittenIdentificationPremise` (`0` instances, `selected = "none"`).

### 1.3 `qou-pu2x` — Coordinate-Array-Free $\mathrm{End}_2(R)$ Spanning Determinant, $(2, 5, 4)$ Commutator Unit $1 - \varphi$, and $\mathrm{SL}_2$ State-Carrier Obstruction

- **Exact 4-element spanning determinant & Schur scalar commutant (`det4End2_id_x_y_xy_eq_neg_det_comm`, `end2_cramer_universal_span`, `end2_schur_scalar_commutant_of_comm_det_unit`):**
  Proves $\det_{\mathrm{End}_2}(1, x, y, x y) = -\det(x y - y x)$ over `[CommRing R]`, proves Cramer's universal 4-element spanning identity, and proves that any $u \in \mathrm{End}_2(R)$ commuting with $x$ and $y$ when $\det(x y - y x)$ is invertible must be a pure scalar $u = u_{11} \cdot 1$.
- **$(2, 5, 4)$ triangle-group commutator unit $1 - \varphi$ (`bring_254_triangle_commutator_det_is_unit`, `end2_fricke_cayley_hamilton_and_affine_comm`):**
  Over any `[CommRing R]` with $\varphi^2 = \varphi + 1$ and $r^2 = 2$, proves that $x = s u^2$ and $y = u^2 s$ ($\det s = \det u = 1$, $\mathrm{tr}\,s = 0$, $\mathrm{tr}\,u = \varphi$, $\mathrm{tr}(s u) = r$) satisfy $\mathrm{tr}\,x = \mathrm{tr}\,y = \varphi r$, $\mathrm{tr}(x y) = \varphi$, and $\det(x y - y x) = 1 - \varphi$, an explicit unit with inverse $-\varphi$ ($(1 - \varphi)(-\varphi) = 1$), eliminating analytic Borel density in favour of finite-index kernel power membership $\Gamma_4 = \ker(\Delta(2, 5, 4) \to S_5)$.
- **Reduced-norm state-carrier obstruction (`split_reeb_sl2_norm_obstruction`, `not_bringConeCarrierPremise_of_sl2_points_with_Mj`):**
  Proves right multiplication by $I$ ($M_i$, $\det I = +1$) preserves $\mathrm{SL}_2(R)$ whereas right multiplication by $J$ ($M_j$, $\det J = -1$) flips $\det p = 1 \mapsto -1 \neq 1$ whenever $(2 : R) \neq 0$, isolating `BringConeChiralityStateCarrierPremise` (`0` instances, `selected = "none"`).

---

## 2. 85-dps Witness Verification Summary (`q0Anchor = "proton"`)

All 8 assertions in `computations/eightfold_way/eightfold-fano-swcurve-bringspan.witness.json` pass at `WORK_DPS = 95`, `OUT_DPS = 85` under `QOU_WITNESS_STRICT_FLOAT64=1`:

| Quantity / Check | Value / Result at Proton Benchmark $q_0$ | Lean Theorem Anchor |
|---|---|---|
| Local patch benchmark $q_0$ / $s_0 = \sqrt{q_0}$ | `1.109978582751380807591669...` / `1.053555211064607994827225...` | `q0Anchor = "proton"` |
| $\mathrm{PG}(2, 2)$ associator split (`42` zero, `168` $\pm 2 e_m$) & alternativity | `< 10^{-86}` residual | `Octonion8.fano_associator_dichotomy` |
| Symmetry bridge $\gcd(|S_5|, |\mathrm{PSL}(2, 7)|) = \gcd(120, 168)$ | `24 = |S_4|` (`168 ∤ 120`) | `bring_to_fano_genus_and_symmetry_obstruction` |
| $E_{q_0}$ cleared discriminant $N(\sqrt{q_0})$ / $j(E_{q_0})$ | `25.91286783534029915336222...` / `129.860346630113438910099...` | `colourCurve_cleared_weierstrass_disc` |
| Exact $\mathbb{Q}[s]$ Sturm chain on $N(s)$ ($\gcd(N, N') = 1$) | `13` terms, $V(-\infty) - V(+\infty) = 6 - 6 = 0$ real roots (`12` distinct non-real roots) | `colourDiscNum12_pos_and_no_real_roots` |
| $\Delta(2, 5, 4)$ hyperbolic commutator $\det(x y - y x) = 1 - \varphi$ | `-0.618033988749894848204586...` (inverse $-\varphi$) | `bring_254_triangle_commutator_det_is_unit` |
| Split Reeb determinants on $\mathrm{SL}_2$: $\det(p \cdot I)$ vs $\det(p \cdot J)$ | `+1` vs `-1` (`< 10^{-88}` residual) | `split_reeb_sl2_norm_obstruction` |

---

## 3. Literature Checked

1. **J. C. Baez (2002),** *"The Octonions,"* *Bulletin of the American Mathematical Society* **39** (2002), 145–205 — §2.1 cyclic Fano plane $\mathrm{PG}(2, 2)$ lines $(e_m, e_{m+1}, e_{m+3}) \bmod 7$, Moufang/alternative identities, and $\mathrm{Aut}(\mathrm{PG}(2, 2)) = \mathrm{GL}_3(\mathbb{F}_2) \cong \mathrm{PSL}(2, 7)$ of order $168$.
2. **F. Klein (1879),** *"Über die Transformation siebenter Ordnung der elliptischen Functionen,"* *Mathematische Annalen* **14** (1879), 428–471 — Genus-3 Hurwitz curve attaining the maximal automorphism order $84(g - 1) = 168$ ($\mathrm{PSL}(2, 7)$, containing $S_4$ of order $24$ as maximal point/line stabiliser of index $7$).
3. **J. Harris & I. Morrison (1998),** *Moduli of Curves*, Graduate Texts in Mathematics **187**, Springer (1998) — Boundary divisors $\Delta_0 \subset \overline{\mathcal{M}}_4$ corresponding to non-separating 1-cycle pinching $g = 4 \to g' = 3$.
4. **N. Seiberg & E. Witten (1994),** *"Electric-magnetic duality, monopole condensation, and confinement in $N = 2$ supersymmetric Yang–Mills theory,"* *Nuclear Physics B* **426** (1994), 19–52 (Erratum: *Nucl. Phys. B* **430** (1994), 485–486) — Classical $\mathrm{SU}(2)$ Coulomb-branch elliptic family $y^2 = (x - u)(x^2 - \Lambda^4)$ with exactly two real massless monopole/dyon singular fibres at $u = \pm\Lambda^2$.
5. **R. Fricke & F. Klein (1897),** *Vorlesungen über die Theorie der automorphen Functionen*, Band 1, Teubner, Leipzig (1897) — Fricke trace identity $\det(x y - y x) = 2 - \mathrm{tr}(x y x^{-1} y^{-1})$ on $\mathrm{SL}_2$ and $(2, 5, 4)$ hyperbolic triangle-group generators.
6. **D. Kattan & D. Singerman (2024),** *"Bring's curve and $\Delta(2, 4, 5)$,"* `arXiv:2402.08782` (2024) — §1 uniformisation of Bring's genus-4 surface as $\mathbb{H}^2 / \Gamma_4$ where $\Gamma_4 = \ker(\Delta(2, 5, 4) \to S_5)$ has finite index $|S_5| = 120$.

---

## 4. Open Modelling Decision Frame (Owner Review — Not Required for Merging This Algebraic Drain)

### Decision: Disposition of the Three Wave-11D Zero-Instance Premise Carriers (`BringConeChiralityStateCarrierPremise`, `BringToFanoOctonionRestrictionPremise`, `ColourCurveSeibergWittenIdentificationPremise`)

**What is being decided and why it requires the owner:** All pure-algebraic claims in beans `qou-ys29` (the Fano-plane octonion derivation from genus-3 pinching of Bring's surface), `qou-swqq` (identifying the colour elliptic curve $E_q$ with a Seiberg–Witten curve), and `qou-pu2x` (whether Bring's surface group $\Gamma_4$ spans $M_2(\mathbb{R})$ and which geometric carrier hosts chiral states on Bring's cone) are now proved at Stage `T2`, leaving three explicit modelling choices that cannot be selected automatically without violating `NO FITTING, EXCEPT CAL-1/2/3`.

#### Option 1 (Recommended): Keep all three zero-instance premise classes uninhabited (`selected = "none"`)
- **What it means:** Leave `BringToFanoOctonionRestrictionPremise` (whether genus-3 pinching of Bring's curve dynamically enhances $S_4$ of order $24$ to $\mathrm{PSL}(2, 7)$ of order $168$), `ColourCurveSeibergWittenIdentificationPremise` (a complexified modulus map $u \leftrightarrow q$ collapsing $12$ complex singular fibres of $E_q$ onto $2$ monopole/dyon fibres), and `BringConeChiralityStateCarrierPremise` (choosing projective rays/sections of $\mathrm{End}_2$ vs points of the unit tangent bundle $UT(\Sigma_4) = \mathrm{PSL}_2(\mathbb{R})/\Gamma_4$) explicitly open as zero-instance Lean `Prop` classes with `selected = "none"`.
- **What it costs:** Zero additional edits, zero producer re-runs, and zero long computes; this is the exact state delivered by this branch.
- **What it risks:** Those three bridges remain documented open derivation premises rather than closed theorems in the Eightfold Way epic (`qou-8lxd`). Fully reversible whenever a geometric derivation is ready.
- **What it commits to:** Preserves strict anti-laundering and `NO FITTING` discipline: no carrier or modulus map is chosen backwards from Standard Model quantum numbers.

#### Option 2: Adopt associated $\mathrm{End}_2$-bundle projective-ray sections over Bring's surface $\Sigma_4$ for `BringConeChiralityStateCarrierPremise`
- **What it means:** Define physical chiral states on Bring's link as sections of the projective ray bundle associated to the 4-component split-quaternion bimodule $\mathrm{End}_2(\mathbb{R})$ over $\Sigma_4 = \mathbb{H}^2/\Gamma_4$ (where both the hyperbolic grading $M_j$ of determinant $-1$ and the ray-free compact flip $M_i$ of determinant $+1$ act fibrewise, while left multiplications $L_u$ commuting with $\Gamma_4$ are forced to scalars by `end2_schur_scalar_commutant_of_comm_det_unit`).
- **What it costs:** One follow-up content-and-Lean PR (~150–250 lines) updating `folio/quantum-observable-universe/brings-surface/` (`archimedean-chirality.md`) and `folio/quantum-observable-universe/lean/QOU/BringsSurface/BringConeSplitChirality.lean`, plus block-level `kg-update-check.sh` validation; no numerical witness re-runs.
- **What it risks:** Commits the manuscript's chirality narrative to bundle sections rather than raw points of the 3-manifold link $UT(\Sigma_4)$; reversible by reverting that follow-up content PR.
- **What it commits to:** Retires bare point-map language for $M_j$ on $\mathrm{SL}_2(\mathbb{R})/\Gamma_4$ (which is provably refuted by `not_bringConeCarrierPremise_of_sl2_points_with_Mj`) and frames chirality on the split-quaternion module fibres.

#### Option 3: Adopt raw points of $UT(\Sigma_4) = \mathrm{PSL}_2(\mathbb{R})/\Gamma_4$ and drop $M_j$ in favour of a pure CR-geometry grading
- **What it means:** Keep physical states strictly as points of the 3-manifold link $UT(\Sigma_4)$, retain only the norm-$+1$ fibre rotation $M_i$, and derive a new Cauchy–Riemann tangential grading directly on $UT(\Sigma_4)$ without using right multiplication $M_j$.
- **What it costs:** A substantive differential-geometric research tranche formalising the CR tangential Kohn–Rossi operator on $UT(\Sigma_4)$ (multiple new Lean files, no existing Mathlib CR-cohomology support).
- **What it risks:** High formalisation cost with uncertain payoff if the Kohn–Rossi grading does not split algebraically at Stage `T2`.
- **What it commits to:** Abandons the split-quaternion $(M_j, M_i)$ anticommuting algebraic grading proved in `BringConeSplitChirality.lean`.

- **Default if no option is selected:** **Option 1** stays in effect — nothing in existing manuscript blocks changes, all three premise classes remain uninhabited (`selected = "none"`), and all proved Stage-`T2` identities and refutations remain active.
- **Blast radius in physics-and-paper terms:** Only expository/structural framing in `folio/quantum-observable-universe/brings-surface/rem-mi-sw-cartan-seiberg-witten.md`, `folio/quantum-observable-universe/brings-surface/descartes-elliptic-curve.md`, and `folio/quantum-observable-universe/lean/QOU/BringsSurface/BringConeSplitChirality.lean` relates to these three premises. **Zero empirical comparison numbers** (zero CODATA particle masses, zero AME2020 nuclear binding energies, and zero PDG decay widths) read or depend on any of these three premise classes.
- **Recommendation (Judgement):** Take **Option 1** for this merge (keeping all three premises uninhabited with `selected = "none"`), and prefer **Option 2** over Option 3 if you later decide to close `qou-pu2x` item 2 in prose, because `not_bringConeCarrierPremise_of_sl2_points_with_Mj` algebraically rules out $M_j$ on raw $\mathrm{SL}_2/\Gamma_4$ points without requiring unformalised CR cohomology.
