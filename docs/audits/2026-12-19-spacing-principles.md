# Site spacing: no principle other than "the mean" gives d = 3a (bean qou-djv9)

**Date:** 2026-12-19 · **Bean:** qou-djv9 (milestone qou-mfx1) · **Scope:** (b) for the volume and Wigner–Seitz rules (unconditional at ℝ: π² ∉ ℚ is proved in Lean), (a) for the list as a whole. Nothing is wired; no production number, content block or scorecard row changes.
**Lean:** [`QOU/Nuclear/SpacingVolumeRulesExcluded.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/SpacingVolumeRulesExcluded.lean) (any commutative ring, division-free, `π` a named constant; axioms `propext`, `Classical.choice`, `Quot.sound`).
**Probe:** [`computations/probes/spacing_principles/`](../../computations/probes/spacing_principles/), preregistration committed alone first (`201cda3f1`), then `probe.py` and `probe.out.json`. Exact sympy. No measured value is an input.

## Where this sits

The bean's open item is "one density derived and shared by Coulomb, shell and ladder". On main the one density is the FCC site density √2/d³ ([2026-12-07-one-density-one-length.md](2026-12-07-one-density-one-length.md)), and its spacing reduces to one Reading, `SpacingIsPairDensityMean`: d is the mean separation of the pair-folded density ρ₂ = e^{−r/a}/(8πa³), so d = 3a and 2d = 3λ̄_π (`SiteSpacingPairDensityMean.lean`, no instance). That file lists the other moments of ρ₂. This note asks a different question: does any **principle** that fixes d from the same density, without naming the mean, give 3a?

## Literature

- FCC cell d³/√2 and packing π/(3√2): Conway–Sloane; Hales (`library/arxiv-0902.0350v1`).
- Participation volume 1/∫ρ² (inverse participation ratio): Bell–Dean 1970, Thouless 1974 (not held; used as a definition).
- π² irrational: Legendre 1794. Mathlib proves only `irrational_pi`, so [`QOU/Transcendental/Analysis/PiSqIrrational.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/Analysis/PiSqIrrational.lean) proves `irrational_pi_sq`, adapting Mathlib's Cartwright proof (Bhavik Mehta, Apache 2.0) with the polynomials re-indexed in θ². The ring-first file keeps it as a hypothesis; [`SpacingVolumeRulesReal.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/Nuclear/SpacingVolumeRulesReal.lean) discharges it at ℝ (`ne_three_of_volume_rule_real`, axioms propext/choice/Quot.sound).
- Library scan (query in the preregistration): nothing fixes a lattice spacing from a smearing range.

## Result

ρ₁ = e^{−r/a}/(4πa²r), ⟨r⟩₁ = 2a, ∫ρ₁² = 1/(8πa³); ρ₂: ⟨r⟩₂ = 3a, ∫ρ₂² = 1/(64πa³).

| id | principle | d/a | (d/a)³ | gives 3a? |
|---|---|---|---|---|
| P1 | cell = participation volume of ρ₁ | 2·2^{1/6}π^{1/3} = 3.2879 | 8√2π | no (Lean) |
| P2 | cell = participation volume of ρ₂ | 4·2^{1/6}π^{1/3} = 6.5758 | 64√2π | no (Lean) |
| P3 | touching balls, d/2 = ⟨r⟩₁ | 4 | 64 | no (Lean) |
| P4 | Wigner–Seitz radius = ⟨r⟩₁ | 3.6188 | (32/3)√2π | no (Lean) |
| P5 | Wigner–Seitz radius = ⟨r⟩₂ | 5.4282 | 36√2π | no (Lean) |
| P6 | stationary site-sum pair energy | none: U′ ∝ x²+2x+2−2eˣ < 0 for x > 0 | — | no stationary point |
| P7 | d = ⟨r⟩₂ (the existing Reading, control) | 3 | 27 | yes |

`ne_three_of_volume_rule`: any rule den·d³ = num·√2·π·a³ with integers num ≠ 0, den ≠ 0 (κ = num/den) forces d ≠ 3a, because d = 3a would make π² = 729/(2κ²) rational. That covers every volume-matching and Wigner–Seitz rule of this density on the FCC cell, not only the four listed: the cell contributes √2, any ball contributes π, and every moment and overlap of ρ₁, ρ₂ is a rational multiple of a power of a (and of 1/π for the overlaps). P6 fails because the site-sum potential is strictly decreasing (eˣ > 1 + x + x²/2).

## Verdict (by the preregistered rule)

No candidate other than P7 gives d = 3a. The mean-separation Reading stays a Reading: the spacing is not derived, and this list gives no principle that forces it. Any future principle that does must avoid comparing a cell or ball volume with a volume read off the density (excluded in scope b, unconditionally at ℝ); a moment equation like P7 is the only shape left that can give a rational d/a. The bean stays open.

## Round 2 (owner: "Also d=3a")

Preregistered in `computations/probes/spacing_principles_round2/PREREGISTRATION.md` before any code ran.
Three new principles; none derives d = 3a from corpus premises.

| id | principle | result | status |
|---|---|---|---|
| R1 | harmonic bond rest length over ρ₂ | d = 3a | same equation as the mean Reading; needs a harmonic bond premise the corpus does not state, so a second Reading |
| R2 | mean separation of nucleons smeared about sites d apart equals d | no solution: excess a·e^{−x}(4(eˣ−1)−x)/x > 0 | excluded, scope (b), invariant eˣ ≥ 1 + x |
| R3 | cell volume = entropy volume of ρ₂ | (d/a)³ = 8√2πe³, d ≈ 8.94a | excluded by 8√2πe³ > 27 |

R2 says something about the existing Reading: ⟨r⟩₂ = 3a is the mean separation of two nucleons smeared about
the same point. For sites d apart the mean separation is larger than d at every d, so the Reading cannot be
read as "the spacing equals the nucleons' mean separation". Literature: the EXAFS apparent-bond-length
effect (mean distance exceeds distance between mean positions; Fornasini et al. 2001).

Lean (sorry-free; axioms propext, Classical.choice, Quot.sound): `QOU/Nuclear/SpacingRoundTwo.lean`,
`QOU/Transcendental/Nuclear/SpacingRoundTwoReal/{MeanSeparationExcess,EntropyCell}.lean`.
d = 3a stays a Reading; bean qou-djv9 stays open.

## Round 3: the one-density premises leave d/a free (no-go)

Owner 15:20Z: "Do all followup". After two rounds with no derivation, `QOU/Nuclear/SpacingRatioFree.lean`
(sorry-free, any commutative ring) proves why none was possible without a further choice. Under the same
premises (range 2a = λ̄_π and the exponential moment tower of ρ₂), the mean Reading gives d = 3a and the mode
Reading (`SpacingIsPairDensityMode`, no instance) gives d = 2a; `one_density_does_not_fix_spacing` shows no d
satisfies both. Every functional of the one density gives d = c·a with its own c (round 1 and 2 list:
2, 3, 2√3, 4, the four volume rules, 8.94), and the premises do not single out a functional. Scope (b) for
"derive d from the one density alone": the invariant is that two Readings of one density give distinct c.
d = 3a is therefore a chosen functional (the mean); the row reads "chosen, provably not fixed by the density".
Bean qou-djv9 stays open for any new premise that would select the functional.
