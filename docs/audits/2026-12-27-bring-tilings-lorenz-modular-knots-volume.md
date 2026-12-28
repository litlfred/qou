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

## 6. What this does not do, and the honest next steps

- **No Kashaev invariant or coloured Jones growth was computed** for the four hyperbolic Lorenz knots. The 8₁₈ result shows that term-wise positivity of the Habiro sum can fail, so each knot needs its own check.
- **The canonical-lift link K ∪ trefoil, whose complement is the dynamically natural one, was not built.**
- **The Bring analogue (route 1) was not attempted.** The ambient manifold there is not S³, so the Jones polynomial must be replaced by WRT-type invariants of that manifold.

All three are open and filed as beans (see the PR).

## 7. Reproduce

```bash
reset; cd ~/space_cats/qou && git fetch && git switch claude/project-thread-f4zssc && git pull && pip install snappy mpmath && python3 -I computations/probes/lorenz_modular_knots/lorenz_modular_knots_probe.py 9 && python3 -I computations/probes/lorenz_modular_knots/lorenz_modular_knots_probe.py 11 10 && python3 -I computations/probes/lorenz_modular_knots/analyze.py
```

The n = 2 … 9 run takes about 1 minute and the n = 10, 11 run about 14 minutes, both single-threaded.
