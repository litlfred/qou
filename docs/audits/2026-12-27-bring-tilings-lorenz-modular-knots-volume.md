# Bring's surface, torus knots and hyperbolic volume; a Lorenz (modular) knot probe

**Date:** 2026-12-27 · **Thread:** "Link Bring knot complements to the volume conjecture" · **Asked by:** ofri · **Issue:** #21080
**Probe:** [`computations/probes/lorenz_modular_knots/`](../../computations/probes/lorenz_modular_knots/) (preregistration committed in `349060010a`, before any code; Addendum 1 committed before the n = 10, 11 run).
**Nothing is wired. No content block, no Lean, no witness changes. No measured value enters a proof.**

## 1. Question

The owner's question: we embed torus knots in Bring's surface; does taking the knot complement give a hyperbolic volume, and can tilings from that picture be tied to the Jones polynomial, the Markov trace and the volume conjecture?

## 2. Literature (read first)

- **Thurston trichotomy; Burde–Zieschang ch. 12.** The complement of a knot in S³ is Seifert fibred (torus knot), toroidal (satellite) or hyperbolic. Torus-knot complements have hyperbolic volume 0.
- **Kashaev–Tirkkonen** (`kashaev-tirkkonen2014`, already cited). For torus knots the Kashaev invariant grows polynomially, so the volume conjecture holds for them with volume 0.
- **Ghys, *Knots and dynamics*** (ICM 2006, `ghys2007`, already cited). The unit tangent bundle of the modular orbifold PSL₂(ℤ)\ℍ is S³ minus the trefoil. The periodic orbits of its geodesic flow, written as words in L = [[1,1],[0,1]] and R = [[1,0],[1,1]], are exactly the Lorenz knots.
- **Birman–Williams (1983), Birman–Kofman (2009).** The Lorenz braid of a word is the positive permutation braid of the shift on its sorted rotations. Lorenz knots are positive braids, hence fibred, and every torus knot is a Lorenz knot.
- **Canonical lifts.** A filling closed geodesic on a hyperbolic surface lifts to a knot in the unit tangent bundle whose complement is hyperbolic. Bergeron–Pinsky–Silberman give an upper bound and Rodríguez-Migueles ([arXiv 1711.10757](https://arxiv.org/abs/1711.10757)) a lower bound on its volume in terms of the geodesic's combinatorics. Follow-ups: [arXiv 2008.12436](https://arxiv.org/abs/2008.12436), [arXiv 2108.08419](https://arxiv.org/abs/2108.08419). None of these papers is in `library/`.
- **Brooks–Goldman, Seifert volume.** For manifolds with SL₂(ℝ)~ geometry this is the volume invariant, and it is nonzero for unit tangent bundles of hyperbolic surfaces.

## 3. What the corpus already says

| Claim | Status | Where |
|---|---|---|
| Exactly six torus knots fit on genus 4: T(2,3), T(2,5), T(2,7), T(2,9), T(3,4), T(3,5) | proved | `brings-surface/torus-embeddable-complete.md`; pages: `mass-archimedean-realisation/torus-chain-pages-on-bring.md` |
| Their complements have volume 0; the depth-2 row of the depth correspondence holds trivially | proved | `appendix-surreals/b1-torus-knot-rows-theorem.md` |
| A curve contains no knots. Every 3-manifold built from Bring (unit tangent bundle, S₅ quotient over S²(2,4,5), cone link) is Seifert fibred, so it is not hyperbolic | recorded | `docs/audits/2026-12-05-non-hyperbolic-knots-su2-bring.md` |
| Hyperbolic volume in the corpus comes from closures of (σ₀σ₁⁻¹)ᵐ: 4₁ (m = 2), the Borromean rings (m = 3), 8₁₈ (m = 4) | 4₁ and Borromean volume conjecture proved sorry-free in Lean; 8₁₈ open | `docs/audits/2026-11-27-knot-volume-conjecture.md` |

**Answer to the question as asked:** no. Taking the complement of a torus knot that embeds in Bring gives volume 0, in S³ and in every 3-manifold the corpus builds from Bring. The owner's memory merges two true facts: torus knots embed in Bring, and 4₁ has volume 2.0299. That volume belongs to the S³ complement of 4₁; 4₁ is not a torus knot.

**Wording issue, not changed here (math content, needs the owner).** The block `conj:bring-figure-eight-depth-2-witness` opens with "the hyperbolic volume of the figure-8 knot 4₁ embedded in Bring's genus-4 surface". The number it gives is Vol(S³ ∖ 4₁).

## 4. Where tilings can give hyperbolic volume

1. **Canonical lifts of Bring geodesics.** A geodesic of the {5,4} map, such as a systole or a Petrie walk, lifts to the unit tangent bundle of Bring. If it fills the surface, the complement of the lift is hyperbolic, with volume bounded by the tile combinatorics. This is the direct tiling-to-volume route. It is not run here (see §6).
2. **Ghys's modular knots (run here).** This is the same construction over the modular orbifold. The ambient manifold is S³ minus the trefoil, so the knots are knots in S³, where the Jones polynomial, the Markov trace and the volume conjecture all apply. By Thurston's Dehn-filling inequality, Vol(S³ ∖ K) ≤ Vol(S³ ∖ (K ∪ trefoil)), and the right side is the volume of the canonical lift's complement.
3. **Seifert volume.** This is the honest volume invariant for the Bring 3-manifolds themselves. It is not the volume in the Kashaev–Murakami–Murakami (KMM) volume conjecture.

## 5. Probe results (Lorenz knots, words of length n = 2 … 11, 410 knots)

The Jones polynomial is computed exactly as the Markov (Ocneanu) trace on the Temperley–Lieb quotient of H_n(q), in the TL diagram basis. Volumes and hyperbolicity come from SnapPy 3.3.2 and are floats, reported as SnapPy gives them. Full log: [`analysis.log`](../../computations/probes/lorenz_modular_knots/analysis.log).

| Prediction | Result |
|---|---|
| **P1** Jones by two independent routes agrees | **Pass.** Every row checked by the separate state sum (307 of 410, those with at most 18 crossings) agrees exactly. Route (b) was meant to be spherogram, which needs Sage, so it was replaced as recorded in Addendum 1. No row with a torus-knot Jones polynomial is called hyperbolic by SnapPy. |
| **P2** n ≤ 3 gives only the unknot or torus knots | **Pass** (all unknots). |
| **P3** a hyperbolic Lorenz knot appears by n = 9; expect 12n242 | **Pass.** The first one is at n = 9 and it is 12n242 = the (−2,3,7) pretzel, volume 2.82812209, as predicted. |
| **P4** max Vol/n at n = 11 not above its value at n = 10 | **Pass** on this range: 0.314 (n = 9), 0.592 (n = 10), 0.538 (n = 11). Max Vol/ℓ = 0.670, with ℓ the modular geodesic length. Too short a range to say more. |
| **P5** Spearman ρ(log det, Vol) > 0 | **Positive, ρ = 0.4, but only 4 knot types.** This is not evidence either way. |

**Knot types found (n ≤ 11):**
- the unknot and 11 torus knots: T(2,3), T(2,5), T(2,7), T(2,9), T(3,4), T(3,5), T(3,7), T(3,8), T(4,5), T(4,7), T(5,6);
- four hyperbolic knots: 12n242 (2.82812209), K5_10 (4.08209139, determinant 11), 14n6022 (4.12490325, determinant 3), 12n725 (5.91674574, determinant 5);
- two further Jones classes, 18 words in all. SnapPy finds no geometric structure for them, and their Jones polynomials equal those of the trefoil 2-cables (σ₂σ₁σ₃σ₂)³σ₁ᵏ with k = 5 and k = 7. These are satellites; the identification is by Jones polynomial only.

**Bring remark.** All six Bring-embeddable torus knots occur as Lorenz knots by n = 11, the last being T(2,9) at n = 11. So do torus knots of genus above 4: T(3,7), T(4,5), T(3,8), T(4,7), T(5,6). The modular family therefore does not single out Bring's genus. That is expected, since every torus knot is Lorenz. Scope (a): this family, this range.

## 5b. Canonical-lift volumes: Vol(S³ ∖ (K ∪ T)), bean qou-lz8b (added 2026-12-29)

**What is measured.** For each Lorenz word w, the complement of K_w together with the trefoil T. By Ghys, S³ ∖ T is the unit tangent bundle of the modular orbifold, so this is the complement of the closed geodesic's canonical lift, and it is hyperbolic for every geodesic (Foulon and Hasselblatt). Preregistration: [`PREREGISTRATION_canonical_lift.md`](../../computations/probes/lorenz_modular_knots/PREREGISTRATION_canonical_lift.md), committed before the code.

**Literature read first.** Brandts, Pinsky and Silberman (arXiv 1705.04760) give the template picture and compute these volumes for class-group families. Pinsky, Purcell and Rodríguez-Migueles (arXiv 2307.09409, Pacific J. Math. 327, 2023) prove that the LR lift complement is the Whitehead link complement and that the links LR ∪ L²R² ∪ … of their Theorem 5.3 are built from regular ideal octahedra. Hui and Rodríguez-Migueles (arXiv 2308.12847) give the upper bound used in Q3.

**Construction.** The template is drawn as 3D polygons (two ears round holes at (±1, 0), x-strands over y-strands on return), T threads both holes upward and returns through a three-half-twist region outside all orbits. The diagram is read off as a PD code and passed to SnapPy (high-precision volumes). Script: [`canonical_lift_probe.py`](../../computations/probes/lorenz_modular_knots/canonical_lift_probe.py); scoring: [`analyze_canonical_lift.py`](../../computations/probes/lorenz_modular_knots/analyze_canonical_lift.py); log: [`analysis_canonical_lift.log`](../../computations/probes/lorenz_modular_knots/analysis_canonical_lift.log).

**Gates.**

| gate | preregistered test | result |
|---|---|---|
| V0 | T has the writhe sign of the Lorenz trefoil drawn by the same code | **failed as stated.** It picks the twist handedness that gives Vol(LR ∪ T) = 6.13814 (L7a3), not the Whitehead complement. The assumption "T and the Lorenz knots have the same chirality" was mine, not the literature's, and is wrong. |
| V1 | LR ∪ T is the Whitehead link complement | **passes for the other handedness only**: 3.66386237670888, identified as m129 = L5a1 = ooct01. This handedness is used throughout. |
| V1b | added after V0 failed: the PPR Theorem 5.3 links | LR ∪ L²R² ∪ T = 7.32772475341775 = 2·v_oct (ooct02); both four-component links = 10.9915871301266 = 3·v_oct (ooct03). Matches the theorem's octahedral decomposition. |
| V2 | lk(K, T) = ±(#L − #R), one sign | passes on all 410: lk = #R − #L. |
| V3 | L ∪ T and R ∪ T are not hyperbolic | passes: 5 crossings, an unknot with lk ±1 on the trefoil, SnapPy finds only degenerate solutions. |

Because V0 failed, the handedness was fixed by the literature anchor (V1) and confirmed by two further anchors (V1b) that were not used to choose it. This is a deviation from the preregistration and is stated here rather than hidden.

**Predictions (410 words, n = 2 … 11; run time 15 s).**

| | prediction | result |
|---|---|---|
| Q1 | every word with both letters gives a hyperbolic complement | **pass**: 410 of 410 positively oriented solutions |
| Q2 | Vol(S³ ∖ K) < Vol(S³ ∖ (K ∪ T)) for hyperbolic Lorenz K | **pass**: 47 of 47 hyperbolic rows, strict (e.g. 12n242: 2.828 against 9.138 to 13.63) |
| Q3 | no violation of Vol ≤ 12·v_tet·(p² + 3p + 2) | **pass**: largest ratio 0.150 |
| Q4 | xᵃyᵇ with a + b ≤ 11 has Vol < 7.33 | **fails**: 55 words, maximum 10.9485 at (5,6). The 7.33 was my guess at the Brandts–Pinsky–Silberman bounding constant; their theorem says bounded, not bounded by 7.33. Boundedness itself is consistent with the table (each row and column levels off). |
| Q5 | Spearman(geodesic length, Vol) > 0.5 | **pass**: 0.632 (period alone: 0.385) |
| Q6 | exploratory matches to the corpus volumes 4₁, Borromean, 8₁₈ (8 digits) | **none**. The only exact octahedral multiple among single words is LR = v_oct. |

**Other measured facts (exploratory, scope (a): this range).** 155 distinct volumes. The smallest is the Whitehead value 3.66386 (the shortest geodesic, as PPR state), and the smallest volume at each length n is always x·yⁿ⁻¹, rising slowly: 5.2367 at n = 11, 5.2860 at n = 16, 5.3150 at n = 26. That approach is consistent with a limit at the magic-manifold volume 5.33349 with a 1/b² rate, as Dehn filling would give, but this is a fit by eye on three points and is not claimed.

**What this means for the volume-conjecture link.** The canonical lift complement is a two-cusped manifold whose volume grows with geodesic length, while the knots K themselves are almost never hyperbolic (section 5). So if a Markov-trace / Jones object is to see hyperbolic volume along this family, it has to be an invariant of the two-component link K ∪ T (a coloured Jones or Kashaev invariant of a link), not of K alone. None of these volumes equals a corpus volume, so nothing here is wired to the paper.

## 5c. Kashaev invariants of the four hyperbolic Lorenz knots, bean qou-lz7k (added 2026-12-29)

**What is measured.** The Kashaev invariant ⟨K⟩_N = J_N(K; e^{2πi/N}) for N = 2 … 36 (three 3-braid knots) and N = 2 … 12 (K5_10, which needs 4 strands), and how fast it grows. The Kashaev–Murakami–Murakami volume conjecture predicts ⟨K⟩_N ~ N^{3/2}·e^{N·Vol/2π}. This is numerical evidence about a conjecture; nothing here enters a proof, a Lean file or a content block. Preregistration: [`PREREGISTRATION_kashaev.md`](../../computations/probes/lorenz_modular_knots/PREREGISTRATION_kashaev.md), committed before the code.

**Literature read first.** Garoufalidis and Zagier (arXiv 2111.06645, SIGMA 20 (2024) 055) study the (−2,3,7) pretzel knot = 12n242 = m016 in depth, including its Kashaev invariant and its level-2 behaviour; its Kashaev invariant has no known positive state-sum formula and is computed through the Garoufalidis–Koutschan recursion (arXiv 1101.2844). Nothing was found for the other three knots.

**Method.** The coloured Jones polynomial from the U_q(sl₂) R-matrix on the N-dimensional module, evaluated at q = e^{2πi/N} in ball arithmetic (python-flint, 320 bits), sector by sector over total weight, closing all strands but one with the q^{H/2} trace. Every value is a certified ball; the radii are below 10⁻¹⁴ in v_N. Script: [`kashaev_growth_probe.py`](../../computations/probes/lorenz_modular_knots/kashaev_growth_probe.py); scoring: [`analyze_kashaev.py`](../../computations/probes/lorenz_modular_knots/analyze_kashaev.py); log: [`analysis_kashaev.log`](../../computations/probes/lorenz_modular_knots/analysis_kashaev.log).

**Gates (all pass).**

| gate | test | result |
|---|---|---|
| K0 | at N = 2 the invariant is the Jones polynomial (computed independently through Temperley–Lieb) at three generic q | passes for exactly one choice of closing weight and framing unit; that choice is used throughout |
| K1 | ⟨4₁⟩_N = Σ_k |(q;q)_k|² for N = 2 … 12 | passes |
| K2 | |⟨3₁⟩_N| = |Σ_k (q;q)_k| for N = 2 … 12 | passes |
| K3 | the open-strand operator is a scalar (both diagonal entries agree as balls) | passes on every row. Six 14n6022 rows (N = 31 … 36) were first flagged because my tolerance (10⁻⁴⁰ relative) was tighter than the ball radius; with a ball-overlap test they were recomputed and agree to the same digits. |

**Predictions.** Model: v_N = 2π·log|⟨K⟩_N|/N fitted as V + a·log N/N + b/N + c/N² by least squares on N = 10 … N_max. The preregistration fixes N_max as the largest N reached within 20 minutes of compute per knot; by the recorded per-N times that is N = 34 for the three 3-braid knots and N = 10 for K5_10. The runs went on to N = 36 (and N = 12 for K5_10); those extra rows are used only in the exploratory fits below. In these units the predicted log coefficient is a = 3π, so the quantity compared with 3/2 in P2 is a/(2π), the exponent of N in the prefactor. (The preregistration wrote "a within 25 % of 3/2"; it meant this exponent, so the pass band is 1.125 … 1.875.)

| knot | Vol | P1: fitted V, error (preregistered, N = 10 … 34) | P2: exponent a/(2π) | P3: |⟨K⟩_N| increasing from N = 6 |
|---|---|---|---|---|
| 12n242 (m016) | 2.828122 | 2.81728, −0.38 %: **pass** | 1.63: **pass** | **pass** (to N = 36) |
| 12n725 (v2642) | 5.916746 | 5.91907, +0.039 %: **pass** | 1.49: **pass** | **pass** (to N = 36) |
| 14n6022 (m223) | 4.124903 | 4.04611, −1.91 %: **pass, narrowly** | 2.00: **fails** | **pass** (to N = 36) |
| K5_10 (m211) | 4.082091 | not scoreable: the budget ends at N = 10 | not scoreable | **fails**: 2968.9 at N = 9, 2195.3 at N = 10 |

P4 (12n242, qualitative only): the even-N and odd-N values separate clearly (4-term V: −0.07 % on even N, −3.7 % on odd N), which is the kind of parity dependence a level-2 knot shows. No digit-by-digit comparison with Garoufalidis–Zagier was made.

**Exploratory refits (not preregistered; reported because they change the reading of the 14n6022 result).** Using all rows to N = 36 the preregistered model gives 12n242 −0.53 %, 12n725 +0.031 %, 14n6022 −1.57 % (exponents 1.65, 1.49, 1.92). Moving the window to N ≥ 16 or fixing the exponent at 3/2 brings all three 3-braid knots close to their volumes:

| knot | 4-term, N = 16 … 36 | 3-term (V, a, b), N = 16 … 36 | exponent fixed at 3/2, N = 16 … 36 |
|---|---|---|---|
| 12n242 | +0.61 % (exponent 1.35) | +0.054 % (exponent 1.47) | −0.075 % |
| 12n725 | −0.010 % (exponent 1.51) | +0.26 % (exponent 1.39) | +0.005 % |
| 14n6022 | +0.30 % (exponent 1.40) | +0.15 % (exponent 1.45) | −0.016 % |

So the 14n6022 exponent failure under the preregistered model looks like a short-N effect of the four-parameter fit (at N = 10 the 1/N² term is still large and trades off against the log term), not a disagreement with the conjecture. That is a reading of exploratory fits; the preregistered verdict stays a fail. K5_10 swings strongly between even and odd N at these sizes (|⟨K⟩_12| = 13455); each parity increases on its own, but N = 12 is too short to fit. Reaching N ≈ 20 for a 4-strand knot needs a faster method (cost grows about as N⁷ here).

**What this means.** For three of the four hyperbolic Lorenz knots, Kashaev growth follows the volume conjecture's form to well under 1 % with the predicted N^{3/2} prefactor, and two of them pass every preregistered test and the third passes P1 but misses the exponent band. These are four knots that the Lorenz/modular family produces and are not the knots the paper uses, so nothing is wired to the paper. The open question carried forward is the canonical-lift link K ∪ T of section 5b, whose volume grows with geodesic length: its link Kashaev invariant is not computed.

## 6. What this does not do, and the honest next steps

- Kashaev growth is now computed for the four hyperbolic Lorenz knots (section 5c): 12n242 and 12n725 pass every preregistered test, 14n6022 passes P1 and misses the exponent band (exploratory refits put it within 0.3 %), K5_10 is too short to score and is not monotone. Coloured Jones at other roots of unity, and a 4-strand method fast enough for K5_10 at N ≈ 20, are not done.
- The canonical-lift link K ∪ trefoil is now built and measured (section 5b). Its link invariants (Jones of the two-component link, Kashaev at the second component) are not computed.
- **The Bring analogue (route 1) was not attempted.** The ambient manifold there is not S³, so the Jones polynomial must be replaced by WRT-type invariants of that manifold.

All three are open and filed as beans (see the PR).

## 7. Reproduce

```bash
reset; cd ~/space_cats/qou && git fetch && git switch claude/project-thread-f4zssc && git pull && pip install snappy mpmath && python3 -I computations/probes/lorenz_modular_knots/lorenz_modular_knots_probe.py 9 && python3 -I computations/probes/lorenz_modular_knots/lorenz_modular_knots_probe.py 11 10 && python3 -I computations/probes/lorenz_modular_knots/analyze.py
```

The n = 2 … 9 run takes about 1 minute and the n = 10, 11 run about 14 minutes, both single-threaded.

Canonical-lift volumes (section 5b), about 20 seconds:

```bash
reset; cd ~/space_cats/qou && git fetch && git switch claude/project-thread-f4zssc && git pull && python3 computations/probes/lorenz_modular_knots/canonical_lift_probe.py 11 && python3 computations/probes/lorenz_modular_knots/analyze_canonical_lift.py
```

Kashaev growth (section 5c). The three 3-braid knots to N = 36 take several hours each (the last N about 5 minutes); K5_10 to N = 12 about 50 minutes:

```bash
reset; cd ~/space_cats/qou && git fetch && git switch claude/project-thread-f4zssc && git pull && pip install python-flint mpmath && cd computations/probes/lorenz_modular_knots && python3 kashaev_growth_probe.py gates && python3 kashaev_growth_probe.py run 36 12n242 12n725 14n6022 && python3 kashaev_growth_probe.py run 12 K5_10 && python3 analyze_kashaev.py 10 34
```
