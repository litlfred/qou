# Tier-2 Standard Model Wall 6 Audit — Klein/Bring Rational $j$-Invariant Disjointness from Local Patch Curves & Rank-3 Companion $q$-Difference RSZ Slopes

- **Tracking Issue:** `#15335` (extends `#15275` `FanoOctonionRestrictionSeibergWittenDiscAndBringSpan.lean`, `#15300` `T29ColourTubeThreeGenFilterDisagreementAndQBringOffset.lean`, and `#15307` `QDiffBranchInvarianceChiralFermionWordsAndFureyIdeals.lean`)
- **Date:** `2026-12-17`
- **Calibration & Local-Patch Discipline:** Zero empirical fitting outside the admissible weak-sector calibration triple $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$; `fitted_parameters = 0`, `selected = "none"`. Across the framework, the quantum parameter $q(x) > 1$ varies locally across cosmic spacetime patches as the deformation modulus of the quadratic extension $k_{q(x)} = k[X]/(X^2 - \delta(x) X + 1)$ ($\delta(x) = q(x) + q(x)^{-1}$); $q_0 = \text{q\_at}(95) \approx 1.10997858046890297546$ (`q0Anchor = "proton"`) enters strictly as our local ambient patch benchmark.
- **Deliverables (`4` net-new files, `0` edits to existing tracked files):**
  1. `folio/quantum-observable-universe/lean/QOU/EightfoldWay/KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.lean` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 sorryAx`, `0` custom axioms, `0 Matrix`, `0 Module`, `0 Classical`, `0 noncomputable`, `0 [Field]`, `0 ℝ/ℂ`).
  2. `computations/eightfold_way/sm_wall6_klein_rational_j_rank3_qdiff_probe.py` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `selected = "none"`).
  3. `computations/eightfold_way/sm-wall6-klein-rational-j-rank3-qdiff.witness.json` (2-commit producer-first stamped, `stale = False`).
  4. `docs/audits/2026-12-17-sm-wall6-klein-rational-j-rank3-qdiff.md` (this audit report).

---

## 1. Executive Summary & Algebraic Resolution of Wall 6

Standard Model Wall 6 addresses two coupled structural questions left open after `#15275`, `#15300`, and `#15307`:
1. *Can the substrate parameter $q(x) > 1$ be pinned by equating the modular $j$-invariant of a real Tate curve $E_{q_T(x)}$ ($q_T = q(x)^{-1} \in (0, 1)$) or the colour spectral elliptic curve $E_q(\sqrt{q(x)})$ (`#15275`) to the rational $j$-invariant of an elliptic quotient of Klein's genus-3 quartic $\Sigma_3$ ($\mathrm{PSL}(2, 7)$) or Bring's genus-4 curve $\Sigma_4$ ($S_5$)?*
2. *In `#15307`, a scalar rank-1 $q$-difference equation $\sigma_q(y)(z) = R(z) y(z)$ carried only a single Newton-polygon slope $\deg_{\mathrm{num}} - \deg_{\mathrm{den}}$ and trivial scalar Stokes structure; how does passing to the rank-3 companion $q$-difference system of a 3-strand $H_3(R, q)$ / coloured-Jones 3-term $q$-holonomic recurrence resolve that single-slope obstruction?*

### Part I — Exact Rational $j$-Invariants of Klein ($\Sigma_3$) & Bring ($\Sigma_4$) Quotients vs Local Patch Curves

1. **Exact Weierstrass Invariants of Canonical Klein & Bring Elliptic Quotients (`klein_and_bring_elliptic_quotients_negative_rational_j`):**
   Using the division-free Tate Weierstrass syzygy $c_4^3 - c_6^2 = 1728 \, \Delta$ over `[CommRing R]`:
   - **Klein's genus-3 quartic $\Sigma_3$ ($\mathrm{Jac}(\Sigma_3) \sim E_{\mathrm{Klein}}^3$, conductor `49a1`, Complex Multiplication by $\mathbb{Z}[\frac{1 + \sqrt{-7}}{2}]$):**
     Minimal model $y^2 + x y = x^3 - x^2 - 2 x - 1$ (`[1, -1, 0, -2, -1]`) has $c_4 = 105$, $c_6 = 1323$, $\Delta = -343 = -7^3 < 0$, and exact rational $j$-invariant
     $$j(E_{\mathrm{Klein}, 49a1}) = \frac{105^3}{-343} = -3375 = -15^3 < 0.$$
   - **Bring's genus-4 curve $\Sigma_4$ ($\mathrm{Jac}(\Sigma_4) \sim E_{50a}^3 \times E_{50b}$, conductor `50`):**
     * Cremona `50a1` ($y^2 + x y + y = x^3 - x - 2$, `[1, 0, 1, -1, -2]`): $c_4 = 25$, $c_6 = 1475$, $\Delta = -1250 = -2 \cdot 5^4 < 0$, $j(E_{\mathrm{Bring}, 50a1}) = -\frac{25}{2} < 0$;
     * Riera–Rodríguez `50b` ($y^2 = (x + 2)(x^2 + 1) = x^3 + 2 x^2 + x + 2$, `[0, 2, 0, 1, 2]`): $c_4 = 16$, $c_6 = -1664$, $\Delta = -1600 = -2^6 \cdot 5^2 < 0$, $j(E_{\mathrm{Bring, RR}}) = -\frac{64}{25} < 0$;
     * Cremona `50a3` ($y^2 + x y + y = x^3 + x^2 - 3 x + 1$, `[1, 1, 1, -3, 1]`): $c_4 = 145$, $c_6 = -2105$, $\Delta = -800 = -2^5 \cdot 5^2 < 0$, $j(E_{\mathrm{Bring}, 50a3}) = -\frac{121945}{32} < 0$.

2. **Two Exact Ordered-Ring Disjointness Obstructions (`split_tate_and_colour_curve_disjoint_from_negative_rational_j` & `patch_variation_obstruction_and_aether_quadratic_extension`):**
   - **Obstruction 1A (Sign & `1728` Interval Obstruction):**
     * Every Weierstrass / real split-nome Tate curve with positive discriminant $\Delta > 0$ ($0 < q_T < 1$, where $\Delta(q_T) = q_T \prod_{m \ge 1}(1 - q_T^m)^{24} > 0$) satisfies $c_4^3 - 1728 \, \Delta = c_6^2 \ge 0$, hence $c_4^3 \ge 1728 \, \Delta > 0$ ($j \ge 1728 > 0$). At our proton-pinned patch benchmark $q_0 \approx 1.10997858$ ($q_T = q_0^{-1} \approx 0.90091829$), direct cancellation-free Jacobi theta evaluation and $\mathrm{SL}_2(\mathbb{Z})$ $S$-duality ($q_{T,\mathrm{dual}} = e^{-4\pi^2/\ln q_0} \approx 4.7871 \times 10^{-165}$) agree to $92$ digits on
       $$j(E_{q_0^{-1}}) \approx 2.088931683473561252218 \times 10^{164} \gg 1728 > 0.$$
     * Moreover, for `#15275`'s colour spectral elliptic curve $E_q(s)$ ($s = \sqrt{q}$, $j(E_q(s)) = 256 P_4(s)^3 / N_{12}(s)$), we prove the exact sum-of-squares identity
       $$32 \, P_4(s) = (8 s^2 + 2 s - 5)^2 + 3 (2 s - 1)^2 + 36 > 0$$
       alongside $N_{12}(s) > 0$, forcing $j(E_q(s)) > 0$ for **every** $s : R$ in every `[IsStrictOrderedRing R]` ($j(E_q(\sqrt{q_0})) \approx 757.589 > 0$).
     * Consequently, cross-cleared equality $D_\Sigma c_4^3 = N_\Sigma \Delta$ (or $256 D_\Sigma P_4(s)^3 = N_\Sigma N_{12}(s)$) is **strictly impossible** over `[IsStrictOrderedRing R]` against every negative rational $j_\Sigma = N_\Sigma / D_\Sigma < 0$ — excluding all four canonical Klein and Bring quotients (`49a1`, `50a1`, `50b/RR`, `50a3`).
   - **Obstruction 1B (Local Cosmic Patch-Variation Obstruction vs Quadratic Aether Extension):**
     * Even against positive rational $j$-invariants (such as the $7$-isogenous curve `49a2` with $j = +255^3$), any algebraic curve $\Sigma / \mathbb{Q}$ has a constant $q$-independent rational invariant $j(E_\Sigma) = N_\Sigma / D_\Sigma \in \mathbb{Q}$. Over `[IsStrictOrderedRing R]`, the cleared first-order Laurent modular equation $D_\Sigma (q^2 + 744 q + 196884) = N_\Sigma q$ can hold on at most $2$ values of $q$ (provably failing on at least one of any three distinct cosmic patches $q_1 < q_2 < q_3$), and any strictly monotonic modulus family fails across every pair $q_1 < q_2$.
     * By contrast, the quadratic extension $k_{q(x)} = R[X] / (X^2 - \delta(x) X + 1)$ ($\delta(x) = q(x) + q(x)^{-1}$) satisfies $(X - q(x))(X - q(x)^{-1}) = X^2 - \delta(x) X + 1$ with strictly positive hyperbolic discriminant $\delta(x)^2 - 4 = (q(x) - q(x)^{-1})^2 > 0$ across **every** locally varying patch $q(x) > 1$.

### Part II — Coordinate-Array-Free Rank-3 Companion $q$-Difference Operators & RSZ 3-Slope Splitting

Building on `#15307`, we construct explicit coordinate-array-free 3-vectors `Vec3 R` and 9-entry endomorphisms `End3Comp R` (`0 Matrix`, `0 Module`) for the monic order-3 $q$-difference recurrence $\psi_{n+3} + a_2 \psi_{n+2} + a_1 \psi_{n+1} + a_0 \psi_n = 0$:

1. **Exact Companion Cayley–Hamilton & Recurrence Equivalence (`companion3_char_poly_and_cayley_hamilton`):**
   $\det(\lambda I_3 - C(a_2, a_1, a_0)) = \lambda^3 + a_2 \lambda^2 + a_1 \lambda + a_0$, $\mathrm{tr}(C) = -a_2$, $\det(C) = -a_0$, and $C^3 + a_2 C^2 + a_1 C + a_0 I_3 = 0$ identically over `[CommRing R]`.
2. **Ramis–Sauloy–Zhang (RSZ) Newton-Polygon 3-Slope Splitting (`rsz_newton_three_slope_sum_and_scalar_vs_companion_splitting`):**
   For coefficient valuations $(v_0, v_1, v_2, v_3) \in \mathbb{Z}^4$ with consecutive slopes $s_1 = v_1 - v_0$, $s_2 = v_2 - v_1$, $s_3 = v_3 - v_2$:
   - **Exact Sum Rule:** $s_1 + s_2 + s_3 = v_3 - v_0$ (vanishing identically when unimodular, $v_0 = v_3 = 0$);
   - **Scalar Rank-3 Degeneracy:** $(\sigma_q - \alpha)^3$ has valuations $(3 v(\alpha), 2 v(\alpha), v(\alpha), 0)$ and **three identical slopes** $s_1 = s_2 = s_3 = -v(\alpha)$ (`0` splitting);
   - **Non-Scalar Unimodular Companion Splitting:** Every palindromic unimodular rank-3 companion system with valuations $(0, -r, -r, 0)$ ($r \ge 1$) has four strict lower-convex-hull vertices and **three strictly distinct symmetric RSZ slopes $(-r, 0, +r)$** ($-r < 0 < +r$, $s_1 + s_2 + s_3 = 0$), instantiated concretely by:
     * $r = 1$: $z$-graded coloured-Jones $A$-polynomial companion, slopes $(-1, 0, +1)$;
     * $r = 2$: $H_3(R, q)$ gluon-unit cubic $(X - 1)(X^2 - (1 - q^2 - q^{-2}) X + 1)$, slopes $(-2, 0, +2)$;
     * $r = 4$: figure-eight $4_1$ braid-square $g^2$ cubic $(X - 1)(X^2 - ((1 - q^2 - q^{-2})^2 - 2) X + 1)$, slopes $(-4, 0, +4)$.
3. **Unipotent Stokes Commutant Dichotomy (`gluon_and_fig8_companion3_unimodular_and_stokes_dichotomy`):**
   Over `[IsStrictOrderedRing R]` with $1 < q$, upper-triangular unipotent Stokes operators $U(\alpha, \beta, \gamma)$ ($\det U = 1$) commute trivially with every scalar 1-slope operator $c \cdot I_3$ for all $(\alpha, \beta, \gamma)$, whereas against the 3-slope graded diagonal formal model $\mathrm{diag}(q^{-r}, 1, q^r)$ ($r \ge 1$), $U(\alpha, \beta, \gamma) D = D U(\alpha, \beta, \gamma) \iff \alpha = \beta = \gamma = 0$.

---

## 2. Lean Theorem & 85-dps Witness Verification Map

| Lean Theorem / Witness Assertion | Ring Constraints | Verified Result (`95` work dps / `85` out dps at proton benchmark $q_0$) |
| --- | --- | --- |
| `klein_and_bring_elliptic_quotients_negative_rational_j` | `[CommRing R]` (`0` axioms) | Exact cleared Tate invariants: `49a1` ($j = -3375$), `50a1` ($j = -25/2$), `50b/RR` ($j = -64/25$), `50a3` ($j = -121945/32$). |
| `split_tate_and_colour_curve_disjoint_from_negative_rational_j` | `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` | Real split-Tate $c_4^3 \ge 1728 \Delta > 0$ ($j(E_{q_0^{-1}}) \approx 2.0889 \times 10^{164}$, $S$-dual vs Jacobi theta rel. err. $4.4 \times 10^{-92}$) and $32 P_4(s) \ge 36 > 0$ exclude all $j < 0$. |
| `patch_variation_obstruction_and_aether_quadratic_extension` | `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` | Cleared Laurent pin fails across any 3 distinct patches $q_1 < q_2 < q_3$, whereas $k_q = R[X]/(X^2 - \delta X + 1)$ satisfies $\delta^2 - 4 = (q - q^{-1})^2 > 0$ across all $1 < q$. |
| `companion3_char_poly_and_cayley_hamilton` | `[CommRing R]` | $\det(\lambda I_3 - C) = \lambda^3 + a_2 \lambda^2 + a_1 \lambda + a_0$, $\det C = -a_0$, and $C^3 + a_2 C^2 + a_1 C + a_0 I_3 = 0$ (`< 10^{-80}` at $q_0$). |
| `rsz_newton_three_slope_sum_and_scalar_vs_companion_splitting` | `ℤ` / `[CommRing R]` | Scalar $(\sigma_q - \alpha)^3$ has single slope $-v(\alpha)$; palindromic rank-3 companions split into $(-r, 0, +r)$ ($r = 1, 2, 4$) with $s_1 + s_2 + s_3 = 0$. |
| `gluon_and_fig8_companion3_unimodular_and_stokes_dichotomy` | `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `1 < q` | $\det C_g = \det C_{4_1} = 1$, $C(1, 1, 1) = (1, 1, 1)$, and $[U(\alpha, \beta, \gamma), \mathrm{diag}(q^{-r}, 1, q^r)] = 0 \iff \alpha = \beta = \gamma = 0$. |

---

## 3. Literature Checked

1. **F. Klein (1879),** *"Über die Transformation siebenter Ordnung der elliptischen Functionen,"* Math. Ann. **14**, 428–471, and **J. E. Cremona (1997),** *Algorithms for Modular Elliptic Curves* (2nd ed., Cambridge Univ. Press) — Jacobian factorisation $\mathrm{Jac}(\Sigma_3) \sim E_{49a1}^3$ of Klein's genus-3 quartic and minimal Weierstrass invariants of `49a1` ($j = -3375 = -15^3$, CM by $\mathbb{Z}[(1 + \sqrt{-7})/2]$) and conductor-50 curves `50a1`, `50a3`, `50b`.
2. **G. Riera & R. E. Rodríguez (1992),** *"The period matrix of Bring's curve,"* Pacific J. Math. **154**, 179–200, and **H. W. Braden & T. P. Northover (2012),** *"Bring's curve: its period matrix and the vector of Riemann constants,"* SIGMA **8**, 065 — isogeny decomposition $\mathrm{Jac}(\Sigma_4) \sim E_{50a}^3 \times E_{50b}$ of Bring's genus-4 curve into conductor-50 elliptic quotients (`50a1` with $j = -25/2$ and `50b` $y^2 = (x+2)(x^2+1)$ with $j = -64/25$).
3. **J. Tate (1975 / 1995),** *"A review of non-Archimedean elliptic functions,"* in *Elliptic Curves, Modular Forms, & Fermat's Last Theorem* (Int. Press, 1995), 162–184, and **J. H. Silverman (1994),** *Advanced Topics in the Arithmetic of Elliptic Curves* (GTM 151, Springer, Ch. V) — Tate curve $E_{q_T}$, Weierstrass syzygy $c_4^3 - c_6^2 = 1728 \Delta$, and real split-nome bound $j(E_{q_T}) > 1728$ for $0 < q_T < 1$.
4. **J.-P. Ramis, J. Sauloy & C. Zhang (2013),** *"Local analytic classification of $q$-difference equations,"* Astérisque **355**, 1–151 (§2.2–2.3 & §3) — Newton polygon of higher-rank $q$-difference modules, slope filtration, sum of slopes $= v(\det)$, and unipotent Stokes classification across distinct slopes $s_1 < s_2 < s_3$.
5. **S. Garoufalidis & T. T. Q. Lê (2005),** *"The colored Jones function is $q$-holonomic,"* Invent. Math. **161**, 579–615, and **S. Garoufalidis (2004),** *"On the characteristic and deformation varieties of a knot,"* Geom. Topol. Monogr. **7**, 291–309 — inhomogeneous/homogenized rank-3 $q$-difference recurrence of the coloured Jones polynomial for the figure-eight knot $4_1$.

---

## 4. Framed Owner Decision (`AGENTS.md` Six-Part Decision Frame)

**Decision required:** Now that ring-level obstructions refute pinning $q(x)$ via $j(E_{q_T(x)}) = j(E_\Sigma)$ or $j(E_q(\sqrt{q(x)})) = j(E_\Sigma)$ against the negative rational $j$-invariants of Klein's (`49a1`, $j = -3375$) and Bring's (`50a1`, $j = -25/2$; `50b/RR`, $j = -64/25$) elliptic quotients — and now that the rank-3 companion $q$-difference operator resolves `#15307`'s single-slope obstruction into three distinct symmetric RSZ slopes $(-r, 0, +r)$ — how should the Standard Model / algebraic-curves chapters treat (a) modular $j$-pinning vs local quadratic-extension $q(x)$ and (b) the physical assignment of the three RSZ companion slopes?

### Option 1 — Keep `ModularCurveJInvariantPinPremise` and `RankThreeQDiffStokesSlopePremise` uninstantiated (`selected = "none"`, Default / Recommended)
- **What it means:** Record both unconditional `[CommRing R]` results in `QOU/EightfoldWay/` — (i) that $q(x) > 1$ lives on the locally varying quadratic extension $k_{q(x)} = k[X]/(X^2 - \delta(x) X + 1)$ rather than a rigid rational modular pin $j(E_q) = j(E_\Sigma)$, and (ii) that passing from scalar rank-1 to the rank-3 companion $q$-difference operator produces 3 distinct symmetric RSZ slopes $(-r, 0, +r)$ with non-trivial 3-parameter unipotent Stokes action — while leaving any physical identification between the 3 RSZ slopes and fermion generation observables uninstantiated (`selected = "none"`).
- **What it costs:** Zero additional edits (`0` `.md`/`.ts` paper block changes, `0` re-attestations); complete in this Draft PR.
- **What it risks:** Zero risk of premise laundering; leaves the physical interpretation of the 3 RSZ slopes $(-r, 0, +r)$ (e.g. chiral/neutral/antichiral colour or generation filtration) explicitly open until a derived observable requires it.
- **What it commits to:** Retire any informal suggestion that $q_0$ could be derived by setting $j(E_{q_0^{-1}}) = j(E_{\mathrm{Klein}})$ or $j(E_{q_0^{-1}}) = j(E_{\mathrm{Bring}})$, since $j(E_{q_0^{-1}}) \approx 2.09 \times 10^{164} > 1728 > 0 > -12.5 > -3375$.

### Option 2 — Retire modular $j$-pinning conjectures in paper prose while keeping rank-3 RSZ Stokes filtration as an exploratory conjecture
- **What it means:** In a follow-up paper-wiring PR, cite `split_tate_and_colour_curve_disjoint_from_negative_rational_j` and `patch_variation_obstruction_and_aether_quadratic_extension` in the `appendix-standard-model` / `brings-surface` remark blocks to state explicitly why $q(x)$ is a local quadratic-extension deformation parameter rather than a global modular $j$-pin, and upgrade the rank-1 $q$-difference discussion (`#15307`) to the rank-3 companion system without assigning generation masses to its Stokes multipliers yet.
- **What it costs:** `1–2` content-block updates (`.md` + `.ts` + `.lean` attestation refresh, ~25 minutes, zero long compute).
- **What it risks:** Low risk; improves conceptual clarity for readers asking why Bring's curve fixes discrete symmetry ($S_5$) and $H^1$ degrees of freedom ($3$ calibrations) without pinning $q(x)$ globally to a single rational $j$-value.
- **What it commits to:** Treating $\Sigma_4$ / $\Sigma_3$ strictly as discrete topological/cohomological carriers over $k_{q(x)}$ rather than rigid complex-analytic moduli pins for $q(x)$.

### Option 3 — Extract numerical RSZ connection / Stokes constants of the figure-eight coloured-Jones rank-3 companion system at $q_0$ as a zero-fit exploratory probe
- **What it means:** Compute in a dedicated follow-up probe the explicit Birkhoff–Guillemin–RSZ connection matrix between $z = 0$ and $z = \infty$ for the figure-eight coloured-Jones rank-3 $q$-difference operator at $q_0$ (`(-4, 0, +4)` / `(-1, 0, +1)` slopes) to test whether its elliptic connection ratios match any derived $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$ invariant without free parameters.
- **What it costs:** One dedicated 85-dps `mpmath` $q$-Borel / elliptic theta connection script + ring-first `[CommRing R]` formal connection-cocycle carrier (~1–2 hours).
- **What it risks:** Per RSZ (2013 §4), $q$-difference connection matrices are elliptic (doubly periodic in $\ln_q z$), not single constants, so reducing an elliptic connection matrix to a scalar ratio requires a canonical basepoint evaluation; if no canonical basepoint exists, the probe will honestly report a negative/ambiguous result.
- **What it commits to:** Testing the RSZ Stokes route constructively under strict zero-fit rules before making any physical claim.

- **Default (if owner says nothing):** **Option 1** stays in effect — all `4` net-new files remain self-contained with `selected = "none"` and zero paper `.md`/`.ts` blocks are modified.
- **Blast radius:** Zero existing Lean modules, witnesses, or content blocks read these `4` net-new files yet; downstream consumers once wired are `FanoOctonionRestrictionSeibergWittenDiscAndBringSpan.lean` (`#15275`), `QDiffBranchInvarianceChiralFermionWordsAndFureyIdeals.lean` (`#15307`), and the `appendix-standard-model` / `brings-surface` modular-curve commentary.
- **Recommendation (agent judgement):** **Option 1 now, followed by Option 2** during the Tier-2 paper-wiring pass — retiring the refuted rational-$j$ modular-pin idea in prose immediately prevents future agents from re-attempting $j(E_{q_0^{-1}}) = j(E_{\mathrm{Klein/Bring}})$, while keeping `RankThreeQDiffStokesSlopePremise` uninstantiated until an explicit RSZ connection basepoint is derived.
