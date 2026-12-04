# Saddle-point locations: exact or not (2026-12-04)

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

1. **5₂ saddle-offset zero** (qou-sdx1). The zero of the Stokes offset o(q) is given only
   as q ≈ 0.0875 = (−9 + √193)/56, the root of the *quadratic truncation* 1 − 9q − 28q²
   (`PlancherelNormalisationAndScaleBounds.saddleQuadPoly`, bean qou-hgm6). The zero of the
   full series has no exact form; `SaddleOffsetBarGrade` rests on a numerical probe for
   it. Related open gap qou-q86o.
2. **5₂ saddle-pair collision φ₀** (qou-sdx2). `FiveTwoEnvelopeInstance` locates it by IVT
   and quotes c* = −0.7422176659 "measured" on a grid; the uniqueness is carried as a
   hypothesis (`hcoll`). The pieces for an exact form are already there:
   `collQuartic t = t⁴ − 2t³ + 7t² − 6t + 1` on the real root path, strictly monotone.
   Target: state cos φ₀ as an algebraic number (resultant with the 5₂ cubic) and
   discharge `hcoll`.
3. **Nine-strand β connected saddle** (qou-sdx3). No location at all: the content is the
   named hypothesis class `NineStrandSaddleFactorises` (C9-F weights pinned by the owner's
   tap). Target: the critical equations of the 9-strand potential and their solution.
4. **Lepton-bundle Nahm saddles** (qou-sdx4). `LeptonBundleNahm` cites the saddle
   equations 1 − z = z^{−B⁻¹A} without solving them for the lepton words (Hopf, T(2,4),
   σ₀⁶σ₁⁻¹). Target: the solutions as named roots of explicit polynomials.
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
