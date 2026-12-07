# Non-exact forms: saddle locations and all compute (2026-12-04)

Owner, 2026-12-04 18:50Z: "do we have exact forms for location of saddle points? if
not that's a bean.... need audit/strangulation milestone for non-exact forms", then
"anything new comes in gets a QA for non-exact forms (treat like transcendental/divided
powers/analytic/etc...)". Milestone **qou-sdx0**. Gate: `scripts/saddle-exactness-audit.py
--check` (strict row `saddle-exactness` in `scripts/lean-qa.py`; paper and compute run as
the warn row `saddle-exactness-prose`).

**Exact** here means: a closed form over ℚ, ℚ(ζ), rational multiples of π or radicals,
or a named root of an explicit ℤ-polynomial with a root selector (sign of Im, a rational
bracket), with the critical equation proved at that point.

## Short answer

The saddles that the volume and mass chains use are exact. Five places are not, and each
now has a bean under qou-sdx0.

## Exact on main

| Saddle | Location | Where (Lean) |
|---|---|---|
| 4₁ Kashaev / Φ_b | θ* = 5π/6, z* = e^{iπ/3} (y² − y + 1 = 0); discrete k* = ⌊5N/6⌋ | `KashaevArgmax`, `FigureEightVolumeSaddle`, `Qsqrt3SaddleArithmetic`, `PhibSaddleA1Exact` |
| Cl₂ minimum (4₁ value) | 5π/3, pinned by the critical equation after compactness | `FigureEightVolumeSaddle.neg_Cl_2_pi_div_three_le` |
| 5₂ | roots of y³ − 2y² + 3y − 1 (≡ plastic x³ − x + 1), disc −23; real root in (0,1), upper root by Im > 0 | `FiveTwoComplexPentagon.SaddleRoots`, `FiveTwoVolumeConstant`, `TwistKnotNahm.fiveTwo_saddle_of_cubic` |
| 5₂ Ohtsuki critical point | real root of t³ − 3t² + 2t − 1 in [23/10, 24/10] | `FiveTwoOhtsukiBridge.exists_isOhtsukiShape`, `FiveTwoOhtsukiCriticalPoint` |
| 5₂ deformed (x ≠ 1) | the algebraic curve of `deformed_saddle_iff_curve` | `FiveTwoDeformedSaddle`, `DeformedSaddleCurve` |
| Twist knots, any p | the polynomial system `TwistSaddle p X Y` | `TwistKnotNahm` |
| Whitehead | y = π/4, (t*, x*) = (1/2, 1/4), k* = ⌊N/4⌋ | `WhiteheadChainVolume.whiteheadFunctional_le` |
| Borromean | a = 3π/4, x = 3/4, l* = ⌊3N/4⌋ | `BorromeanVolume.borromeanFunctional_le` |
| q-β C3 continuum | θ = π/3 | `q-beta-c3-continuum-geometry.lean` |
| Colour cubic (Bring divergent points) | roots of u³ − u + 2/5, disc −8/25 | `ColourCubicDiscriminant(Values)` |
| Koide | the quartic of `koide_saddle_quartic_eliminating_v`, over any CommRing | `KoideSingletDoubletEquipartition` |
| Toric / electrical collision, canonical ordering | finite combinatorial saddles | `ToricConicOpt/*`, `CanonicalOrderingSaddle` |

## Not exact (beans under qou-sdx0)

1. **5₂ saddle-offset zero** (qou-sdx1) — **now a rational cut, proved with no hypothesis**.
   o(q) = c⁺ − c⁻ is an integer q-series (computed exactly to order 55; no product or
   rational structure, so no algebraic closed form is expected). Its zero lies strictly in
   (893108/10⁷, 893109/10⁷). `QOU/Transcendental/MassTheory/FiveTwoOffset/Zero.lean`
   (`offset_zero_in_cut`) proves it for o built from the eighteen GGM towers themselves:
   the towers and E-sums are routed as located cuts with explicit tails (`ESum.eSum_facts`,
   `Tower.tower_facts`), and the signs o(cutLo) > 0, o(cutHi) < 0 are exact rational
   certificates over any ordered field (`QOU/MassTheory/FiveTwoOffset/Signs.lean`, generated
   by `computations/probes/saddle_offset_signs_gen.py`; margins 2.0·10⁻⁷ and 1.1·10⁻⁶ against
   a perturbation bound below 6·10⁻¹⁰). Preregistration:
   `docs/audits/2026-12-07-sdx1-offset-enclosure-prereg.md`. The earlier route
   (`SaddleOffsetZeroCut`, order-18 polynomial plus the named hypothesis `OffsetTailWithin`)
   stays; `quadRoot_below_cut` still shows the old quadratic-truncation root (−9+√193)/56 is
   NOT the zero (it is ~2% low).
2. **5₂ saddle-pair collision φ₀** (qou-sdx2) — **now exact**. The collision quartic
   E = t⁴ − 2t³ + 7t² − 6t + 1 is w² + 6w + 1 in w = t² − t, so t* = (1 + √(8√2 − 11))/2
   and cos φ₀ = (3 − (5 + 4√2)·√(8√2 − 11))/4, a root of 16c⁴ − 48c³ + 28c² + 12c − 31.
   `FiveTwoCollisionExact.lean` proves every zero of `pairDisc` has that cosine and
   φ₀ = arccos c*; the grid decimal is gone from `FiveTwoEnvelopeInstance`.
3. **Nine-strand β connected saddle** (qou-sdx3). No location at all: the content is the
   named hypothesis class `NineStrandSaddleFactorises` (C9-F weights pinned by the owner's
   tap). Target: the critical equations of the 9-strand potential and their solution.
4. **Lepton-bundle Nahm saddles** (qou-sdx4) — **now exact for the ruled words**.
   `LeptonBundleNahm` already solved RL, R²L, R⁴L exactly (its μ/τ labels predate the
   2026-11-29 ruling μ = σ₀⁴σ₁⁻¹ ↦ R⁴L, τ = σ₀⁶σ₁⁻¹ ↦ R⁶L). The missing R⁶L datum is in
   `LeptonBundleNahmTauR6L.lean`: symmetric integral 7×7 N, shapes in ℚ(s) with
   3s⁴ − 13s³ + 25s² − 22s + 8 = 0 (disc 2²·2917), all seven Nahm equations exact with
   sign +1, class in B(F). **Root selector now proved** (`LeptonBundleNahmTauSelector`, the
   algebra over an ordered field, and its `Transcendental/` twin, one IVT step): the quartic
   (Galois group S₄) splits over the sextic field of a = s + s̄,
   27a⁶ − 351a⁵ + 1971a⁴ − 6097a³ + 10895a² − 10595a + 4346 = 0, a in the cut
   [16245948/10⁷, 16245949/10⁷]; the complete structure is s = a/2 + i·√(b(a) − a²/4), and it
   is the only root with Im s, Im t_A, Im t_B, Im t_C > 0 (`tau_complete_structure_unique`).
   The μ/τ labels in `LeptonBundleNahm` already follow the ruling (owner's card, 2026-12-04),
   and `BlochWignerPositive` covers the μ root (Im s > 0 gives Im of every shape > 0).
5. **Exposition and compute** (qou-sdx5). 42 Lean files carry saddle docstrings that say
   "numerically", "≈", "measured" or "truncated" (88 lines), 8 paper files state a saddle
   with a decimal, and 82 compute scripts find saddles with a root finder (214 calls).
   Many are fine (values, not locations; probes that check an exact point), but each
   should either cite the exact form or say why a number is the right output. Examples:
   `WhiteheadSaddleClausen` says the saddle was "validated numerically" though
   `whiteheadFunctional_le` proves y = π/4.

Generic-knot saddles (`AllOrdersSaddleAndGenericKnotCuts.SaddleAsymptoticEquiv`) take
(V, p, c₀) as parameters by design and are out of scope.

## The gate

Counted only in declarations whose name, statement or docstring mentions a saddle, and in
saddle-mentioning comment blocks. Markers: decimal literal, `Float`, compactness
(`exists_isMaxOn` …), choice, IVT, `sorry`, and docstring words ("numerically", "≈",
"approx", "Newton", "findroot", "truncat…", "measured"). Exclusions, each with a reason,
in `scripts/saddle-exactness-exclusions.json` (13 hits: IVT/choice/bracket for named
cubic roots, compactness followed by an exact critical equation). Baseline at
introduction: lean 42 files / 89 hits, paper 8 / 8, compute 82 / 214. It drains, never
grows; `strangler-ratchet-diff.py` picks the strict row up automatically.

## Widened to all compute (owner 18:59Z: "strangle on non0exact is not just saddles, all comptue")

Second ratchet `scripts/nonexact-compute-audit.py --check` (strict lean-qa row
`nonexact-compute`), per file and per cluster, comments and strings excluded. Baseline at
introduction:

| Scope | Files with hits | Hits | Largest clusters |
|---|---|---|---|
| python (computations/, qou-mass/, tools/, docs/audits/scripts/) | 2505 of 6064 | 5810 | precision (mp.dps) 2451, typed-in literals 1634, root finders 612, truncation 474, quadrature 316, fits 134, PSLQ identification 127, grids 62 |
| rust (crates/) | 88 of 162 | 1534 | `f64`/`f32` 1239 (hecke-engine 1080), literals 243, truncation 45 |
| lean (`Float`) | 2 | 12 | compound-beta-shell-calibration, sigma-shell-from-beta-chain-derivation |

Target: compute exactly in ℚ(q) / ℤ[ζ] / named algebraic numbers, and leave a number
only at the very end as a closed-form cut at the pinned q₀ (an empirical input stays a
labelled entry in an input table, never an inline literal). Beans qou-sdx6–sdx11, one per
cluster.
