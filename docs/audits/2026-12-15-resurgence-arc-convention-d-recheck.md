# The resurgence arc re-checked under convention D: 45 bannered audits, four verdicts

**Date:** 2026-12-15 · **Bean:** `qou-3qla` (parent `qou-frzo`) · **Swarm:** `qou-sfms`
**Predecessors:** [`2026-09-06-resurgence-arc-convention-d-reanalysis.md`](2026-09-06-resurgence-arc-convention-d-reanalysis.md)
(the measurement), bean `qou-h6o3` (the banner it led to), and
[`2026-12-04-qbeta-d-frame-ck-ladder-exact.md`](2026-12-04-qbeta-d-frame-ck-ladder-exact.md) (the D-frame ladder).
**Scope:** documentation. No number moves, nothing is wired, no claim changes status. Each banner keeps
its text and gains one line giving the verdict below.

## Why the re-check can be done now

On 2026-09-06 the 45 audits were bannered as convention-C-conditional "until the ladder is re-derived
(bean `qou-cds1`)". That re-derivation exists since 2026-12-04 (PR #11616): the scored D-frame Q_β row is
one rational function of `q`, and its ladder is the product expansion of that function,

    R(x) = (3/4) ∏_{k≥1} (1 + c_k x^k),   x = ℏ_q,   c_k ∈ ℤ[1/6],

with Lean `QOU.QBeta.DFrameCkLadder.scored_ratio_in_hbar` (the row as a ratio of polynomials) and
`ladder_six_rungs`, over any commutative ring. Two consequences decide most of the arc.

1. **The D-frame ladder converges.** The logarithm of a rational function is analytic away from the
   function's zeros and poles, so its Taylor series at the regular point `x = 0` (where `R = 3/4`) has a
   positive radius, and the same holds for the bar-odd part `[log R(q) − log R(1/q)] / (2(q − 1/q))`.
   A convergent series has an entire Borel transform. So there is no Borel singularity, no Stokes constant
   and no alien derivative on the Q_β side in the D frame. This is a standard fact about rational
   functions, not a measurement; the radius itself (`ρ = q*/(q* − 1) = 2.744` in `x`, set by the flavour
   sign flip) is the 2026-12-04 audit's.
2. **The D-frame row has no phase.** The C-frame `cos(α − u/2)` ansatz is pruned under D, and the phase
   bean `qou-q2oa` is scrapped as superseded. So targets defined through the C-frame c₃ bar-odd swing (its
   phase, `S`, `|S_p/S_m|`, `A_ω → S`) have no D-frame counterpart.

## Method

For each of the 45 bannered documents, the lines matching the 2026-09-06 regex
(`c_3`, `c₃`, `c_k`, `Q_β`, `precision ladder`, `truncation order`) were read with the document's
result section, and the conclusion was assigned to one of four verdicts. 17 of the 45 mention the ladder
only in a "no `c_k` wired" disclaimer or in a pointer.

| verdict | meaning | count |
|---|---|---|
| **V2 superseded in both frames** | the object is the bar-odd D-ladder; its resurgence premise was already false in C (2026-08-09) and is false in D by point 1 | 14 |
| **V3 result stands, Q_β use void** | a theorem or measurement about a knot series (4₁, 5₂, GGM, Fantini–Wheeler), independent of the trace convention; the Q_β target it served is C-frame only (point 2) | 20 |
| **V4 not ladder-dependent** | the ladder appears only in passing; the conclusion is about the binding kernel, the deuteron wall, the C1 operator, or the word "divergence" in the sense of disagreement | 7 |
| **V5 stays C-conditional** | the conclusion uses C-frame ladder values (c₃ ≈ −2, the `u = b·ℏ_q²` product ansatz, a C-frame Habiro element); D-frame rungs are in another variable and not index-comparable | 4 |

So **4 of the 45 remain genuinely C-conditional**, 14 are superseded whatever the frame, and 27 never
depended on the ladder's frame.

## V2 — superseded in both frames

| audit | note |
|---|---|
| [`2026-07-12-dladder-divergence-correction`](2026-07-12-dladder-divergence-correction.md) | already struck through by the 2026-08-09 convergence correction |
| [`2026-07-13-dladder-coupled-recurrence-and-2adic-parity-grading`](2026-07-13-dladder-coupled-recurrence-and-2adic-parity-grading.md) | exact C-frame d_k arithmetic stands as C-frame fact; the 2-adic odd-rung pattern recurs in the D-frame h-ladder |
| [`2026-07-17-dladder-ecalle-acceleration`](2026-07-17-dladder-ecalle-acceleration.md) | — |
| [`2026-07-17-dladder-ecalle-phib-resummation`](2026-07-17-dladder-ecalle-phib-resummation.md) | — |
| [`2026-07-17-dladder-extension-qgevrey-drift-confirmed`](2026-07-17-dladder-extension-qgevrey-drift-confirmed.md) | — |
| [`2026-07-17-dladder-odd-singularity-even-order`](2026-07-17-dladder-odd-singularity-even-order.md) | — |
| [`2026-07-17-dladder-parity-split-arithmetic-normalized`](2026-07-17-dladder-parity-split-arithmetic-normalized.md) | — |
| [`2026-07-17-dladder-parity-split-resummation`](2026-07-17-dladder-parity-split-resummation.md) | — |
| [`2026-07-17-dladder-qborel-acceleration`](2026-07-17-dladder-qborel-acceleration.md) | — |
| [`2026-07-18-dladder-fibre-branch-stokes-ambiguity`](2026-07-18-dladder-fibre-branch-stokes-ambiguity.md) | — |
| [`2026-07-18-dladder-fibre-two-action`](2026-07-18-dladder-fibre-two-action.md) | — |
| [`2026-07-18-dladder-single-instanton-extraction`](2026-07-18-dladder-single-instanton-extraction.md) | — |
| [`2026-08-01-qborel-ecalle-resum-barodd`](2026-08-01-qborel-ecalle-resum-barodd.md) | its Lean lemma barOdd_leastTerm_at_edge is frame-free and stands |
| [`2026-08-09-dladder-is-convergent-radius-is-the-qb-zero`](2026-08-09-dladder-is-convergent-radius-is-the-qb-zero.md) | its form survives under D: convergent, radius set by a zero of the scored function |

## V3 — the result stands; its Q_β use is void under D

| audit | note |
|---|---|
| [`2026-07-07-borel-pade-action-real-amphichiral`](2026-07-07-borel-pade-action-real-amphichiral.md) | 4_1 Borel-Pade action is real (amphichirality) |
| [`2026-07-07-fmap-resurgence-action-and-pion-knot`](2026-07-07-fmap-resurgence-action-and-pion-knot.md) | 4_1 resurgence action and the half-figure-eight |
| [`2026-07-12-c6-saddle-fluctuation-transseries-derivation`](2026-07-12-c6-saddle-fluctuation-transseries-derivation.md) | 4_1 kappa ladder from the saddle transseries |
| [`2026-07-12-ohtsuki-symbolic-derivation-borel-phib`](2026-07-12-ohtsuki-symbolic-derivation-borel-phib.md) | Ohtsuki kappa_n exact; Phi_b construction |
| [`2026-07-13-alien-calculus-surreal-integration-review`](2026-07-13-alien-calculus-surreal-integration-review.md) | tool review; its odd-face Q_beta target (G3) has no D-frame counterpart |
| [`2026-07-14-g3-stokes-via-3d-index`](2026-07-14-g3-stokes-via-3d-index.md) | GGM 3d index of 4_1 |
| [`2026-07-18-aomega-stokes3-is-dt-invariant-not-tracefield-disc`](2026-07-18-aomega-stokes3-is-dt-invariant-not-tracefield-disc.md) | 4_1 Stokes constant -3 is a DT/BPS invariant |
| [`2026-07-18-g3-stokes-keystone-evidence-base`](2026-07-18-g3-stokes-keystone-evidence-base.md) | evidence base for the G3 keystone; its Q_beta/Phi_b column has no D-frame target |
| [`2026-07-19-jets-alien-qmobius-bring-interaction`](2026-07-19-jets-alien-qmobius-bring-interaction.md) | cross-link map of jets, alien data and the q-Mobius kernel on Bring's surface |
| [`2026-07-25-elliptic-theta-vs-resurgent-c3-synthesis`](2026-07-25-elliptic-theta-vs-resurgent-c3-synthesis.md) | elliptic-theta idea for c_3 refuted; resurgence-modularity synthesis |
| [`2026-07-31-awpk-perwinding-stokes-41`](2026-07-31-awpk-perwinding-stokes-41.md) | per-winding Stokes constants of 4_1 |
| [`2026-08-01-c3-magnitude-multiwinding-and-resurgent-obstructions`](2026-08-01-c3-magnitude-multiwinding-and-resurgent-obstructions.md) | two obstructions for |S_p/S_m|; the S target is C-frame only |
| [`2026-08-01-fantini-wheeler-summability-c3-borel-reframe`](2026-08-01-fantini-wheeler-summability-c3-borel-reframe.md) | Fantini-Wheeler summability, read onto the c_3 gap |
| [`2026-08-01-ri9w-zq-stokes-prefactor-52-inversion`](2026-08-01-ri9w-zq-stokes-prefactor-52-inversion.md) | 5_2 Z[q^pm] Stokes prefactor |
| [`2026-08-01-stokes-constant-qdim-categoricity`](2026-08-01-stokes-constant-qdim-categoricity.md) | orbit magnitudes vs quantum dimensions |
| [`2026-08-01-stokes-descent-ward-filtration-counting`](2026-08-01-stokes-descent-ward-filtration-counting.md) | Stokes-matrix descent scaffold |
| [`2026-08-01-stokes3-largeorder-amplitude-41`](2026-08-01-stokes3-largeorder-amplitude-41.md) | 4_1 large-order amplitude vs A_omega = 3 |
| [`2026-08-02-stokes-dt-bridge-moduli-gap-unification`](2026-08-02-stokes-dt-bridge-moduli-gap-unification.md) | Stokes = DT = BPS bridge |
| [`2026-08-08-stokes-amplitude-e-local-wall`](2026-08-08-stokes-amplitude-e-local-wall.md) | local Stokes route cannot supply the amplitude E |
| [`2026-08-19-stokes-constant-set-shared-across-fourone-fivetwo`](2026-08-19-stokes-constant-set-shared-across-fourone-fivetwo.md) | already retracted as a duplicate |

## V4 — not ladder-dependent

| audit | note |
|---|---|
| [`2026-05-03-categorical-mass-divergence-audit`](2026-05-03-categorical-mass-divergence-audit.md) | three mass implementations; 'divergence' means disagreement, not a divergent series |
| [`2026-07-03-theta-lambda-via-reeb-nastokes-jet-filtration`](2026-07-03-theta-lambda-via-reeb-nastokes-jet-filtration.md) | binding theta_lambda gate; the c_k kernel is a forward pointer only |
| [`2026-07-12-alien-calculus-review-binding-gevrey-half`](2026-07-12-alien-calculus-review-binding-gevrey-half.md) | binding kernel D(n), which the audit itself separates from the c_k ladder |
| [`2026-08-08-w2-stokes-qborel-attack-plan`](2026-08-08-w2-stokes-qborel-attack-plan.md) | C1 operator (W2); the D-ladder beans it names are covered by V2 |
| [`2026-08-14-non-holonomic-implies-resurgent-corpus-sweep`](2026-08-14-non-holonomic-implies-resurgent-corpus-sweep.md) | corpus sweep of a lemma's use sites |
| [`2026-08-21-deuteron-wall-qborel-resummation`](2026-08-21-deuteron-wall-qborel-resummation.md) | deuteron wall Z_n, not the Q_beta ladder |
| [`2026-08-28-alpha-em-lean-vs-compute-divergence`](2026-08-28-alpha-em-lean-vs-compute-divergence.md) | alpha_em constructions; 'divergence' means disagreement |

## V5 — stays C-conditional

| audit | note |
|---|---|
| [`2026-06-08-surreal-rank2-nonabelian-stokes-quadratic-probe`](2026-06-08-surreal-rank2-nonabelian-stokes-quadratic-probe.md) | uses the C-frame product ansatz Q_beta = Q_base prod(1 + c_k u^k), u = b hbar_q^2 |
| [`2026-07-12-borel-alien-calculus-utilization-audit`](2026-07-12-borel-alien-calculus-utilization-audit.md) | item C4 (bounded vs factorial c_k) is settled under D: the D ladder is convergent |
| [`2026-07-13-na-stokes-ck-recursion-binding-adversarial-review`](2026-07-13-na-stokes-ck-recursion-binding-adversarial-review.md) | finding F4 compares c_3 = 10/3 with the C-frame c_3 ~ -2; the D-frame rung c_3 = 1/2 is in another variable |
| [`2026-08-01-uq0-map-resurgence-surreal-tool-assessment`](2026-08-01-uq0-map-resurgence-surreal-tool-assessment.md) | uses the C-frame Habiro element F(q) with c_2 Taylor-exact, c_3 near-match |

## What this does to the lane (`qou-frzo`)

The epic's stated motivation (roast R5: "the c₃ closure is the shared root of three of the five L2 misses")
was a C-frame motivation. In the D frame the Q_β side of the arc has nothing for alien calculus to act on
(point 1). What survives is the part of the lane whose object is not the Q_β ladder:

* the **C1 q-difference operator** and its bridge to the spectral curve (W1–W3, W7, `qou-xufp`,
  `qou-qbe9x`, `qou-qbf0`, Door i `qou-jwbq`);
* the **knot side** (4₁ and 5₂ Stokes data, GGM, Fantini–Wheeler, DT/BPS: `qou-ri9w`, `qou-h7yk`,
  `qou-rsrg`, `qou-rtec`, `qou-sfwp`, `qou-cvst`, `qou-xi16`, `qou-yju0`);
* **formal infrastructure** (q-Gevrey and Newton polygons `qou-7b7v`, Watson bricks `qou-l6fz`, transseries
  `qou-tr5s`, Habiro restatements `qou-gfsr`, `qou-28qh`, h-adic limits `qou-134z`);
* the **α_EM R2-core** items filed here (`qou-2qt2`, `qou-q04o`, `qou-u7hx`), whose object is the loop
  measure, not the ladder.

Only `qou-6hzr` ("higher c_k = alien-derivative data of the divergent even channel") is answered by this
re-check: in the D frame the c_k are the rungs of a rational function and carry no alien-derivative data.

## Literature

* D. Sauzin, *Introduction to 1-summability and resurgence*, arXiv:1405.0356v1 (`sauzin2014`; library
  entry [`arxiv-1405.0356v1`](../../library/arxiv-1405.0356v1/manifest.jsonld)). Two statements carry point 1,
  checked against the text on 2026-12-15:
  - **Lemma 4.2** ([section 4](../../library/arxiv-1405.0356v1/sections/sec-004-4-the-formal-borel-transform-and-the-space-of-1.md)):
    a formal series `φ̃ ∈ z⁻¹ℂ[[z⁻¹]]` is convergent if and only if its formal Borel transform has infinite
    radius of convergence and is an entire function of bounded exponential type.
  - **Remark 27.2** ([section 27](../../library/arxiv-1405.0356v1/sections/sec-033-27-simple--resurgent-functions-and-alien-operato.md)):
    the intersection of the kernels of all the alien operators `A^{γ,ξ}_ω` is `ℂδ ⊕ O(ℂ)`, so
    `B⁻¹φ ∈ ℂ{z⁻¹}` implies `A^{γ,ξ}_ω φ = 0`. The alien derivations `Δ_ω` are combinations of these
    operators (§28), so they vanish on convergent series too.
  J. Écalle, *Les fonctions résurgentes* (1981–85), is the original source.
* J.-P. Ramis, J. Sauloy, C. Zhang, *Local analytic classification of q-difference equations*,
  Astérisque 355 (2013): the q-Borel side, relevant only to the C1 operator here.
* S. Garoufalidis, J. Gu, M. Mariño, *The resurgent structure of quantum knot invariants*,
  Commun. Math. Phys. 386 (2021), arXiv:2007.10190: the knot-side Stokes data (V3 rows).

## Reproduce

    grep -l 'making convention D' docs/audits/*.md          # the 45 bannered documents
    grep -n 'Re-checked under convention D' docs/audits/*.md  # the verdict line on each
