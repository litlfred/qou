# M_tower F12e: is the slot statistic the Stokes / orientation choice, and does anything select it?

2026-12-01. Lead task F12e. Owner, relayed: *"I want you to prioritize chipping away at the the
polylog mass Tower 9 billion Stokes and derivation gaps. Fill in everything that you can"*.
Pre-registered in `computations/probes/mtower/f12e_preregistration.md`.

- Probe: `f12e_stokes_orientation_probe.py`. 9/9 PASS, mpmath at the proton q₀, 60 dps.
- Lean: `f12e_slot_statistics.lean`. lean-direct exit 0, standard axioms only, no sorry.
- Chart fugacities: the committed F11b/F11c outputs (branch claude/mtower-f11-consistency).
  No AME value is used anywhere.

Objects:
- p = q⁻², K_m = q^{−(2m+1)}.
- Exclusion product E(x) = ∏(1 + xK_m); the tower term is f = h·ln E.
- Bosonic product B(x) = ∏(1 − xK_m)⁻¹.
- θ(x) = Σ p^{n²/2}xⁿ.

## Q1: is S2 the same choice as the orientation / Stokes sector? REFUTED. They are two independent choices.

Exact relations, each checked to 10⁻⁵⁰:
- **E(x)·B(−x) = 1.** S2 is the fugacity sign flip x ↦ −x together with f ↦ −f. Lean
  `exclusion_mul_bosonic_neg`, finite form.
- **E(x)·E(1/x) = θ(x)/(p;p)_∞** (Jacobi triple product). The orientation x ↦ 1/x acts as
  f ↦ Θ − f, where Θ = h(ln θ − ln(p;p)_∞) is the Gaussian term F10f found.
- Combining the two: **B(−1/x)·θ(x) = (p;p)_∞·E(x).** Exclusion at x equals bosonic at
  −1/x, up to θ. This is the only exact map from "exclusion at 0" to "bosonic at ∞", and it
  needs the sign flip, which takes a positive fugacity off the positive half-line.

Modulo Θ, with F = ln E, the two maps are O: F(x) ↦ −F(x) and S2: F(x) ↦ −F(−x). They
generate Z₂ × Z₂ = {F(x), −F(x), −F(−x), F(−x)}. So they are independent, and neither is
the other.

A by-product: modulo Θ, the orientation is just the overall sign of f. This is the
particle–hole reading.

## Q2: does a derived principle select either choice?

**S2: DERIVED, conditional on one premise (P+).** The premise: the slot product must be
positive for every positive fugacity a word can produce.
- E is entire, and positive for all x ≥ 0 (Lean `exclusion_pos`).
- B has poles at x = q^{2m+1}. The first is q₀ = 1.10998, and B turns negative just past it
  (Lean `bosonic_factor_neg`), so ln B is not real there.
- So P+ forces exclusion, independent of any chart.

Evidence that the premise bites on the actual data:
- The chart's 24 fugacities run over [0.384, 22.6].
- Orientation r: 21 of 24 are at or above q, so bosonic fails.
- Orientation 1/r: only the 2 G-piece values cross q. On the p, n and bond.p/n pieces
  alone, 1/r̃ stays below q. So the chart data alone exclude bosonic + 1/r only through the
  G pieces, and P+ is what makes the selection chart-independent.

**Orientation: CHOSEN. None of the four candidate principles selects it.**
- (a) Positivity: E(x) and E(1/x) are both positive on x > 0, so it does not decide.
- (b) Markov positivity / the F12c Doob walk: that walk moves on the colour index, not the
  fugacity. No derived link from it to x vs 1/x is known, and none was found.
- (c) Stokes data: E(q²x) = (1 + qx)E(x) is a first-order (rank-1) equation (Lean
  `exclusion_qshift`, finite form). By Ramis–Sauloy–Zhang (library `arxiv-0903.0853v3`,
  theorem "schemadesmodules"), dim 𝓕 = Σ_{i<j} rᵢrⱼ(μⱼ−μᵢ), which is 0 for one slope.
  So there are no analytic Stokes moduli. The 0 and ∞ solutions are related by θ alone.
- (d) q-Borel resummation: at real q > 1 both the 0-solution E and the ∞-solution
  θ/((p;p)E(1/x)) converge, so there is no divergent series to resum and no direction to
  choose. (RSZ's q-Borel theory, and `aif-2009-59-1-347-0` on q-summation, concern q-Gevrey
  divergent series.)

The vacuum x = 1 is self-dual (F10f), so it selects nothing either.

## Q3: what this does to the gap list

- They do **not** merge into one choice (Q1).
- S2 can **close** if the owner adopts P+.
- The orientation stays **one open choice**. Its exact content is "the sign of f modulo Θ".
  The Stokes and q-Borel routes are now shown to be unable to fix it (scope (b): RSZ
  rank-1 dimension zero, plus convergence at |q| > 1).

## Not established

- The Jacobi triple product and the infinite products are not formalised in Lean; they are
  checked numerically and cited.
- P+ is a premise, not a theorem.
- Whether a word in the production set can produce a fugacity ≥ q in the 1/r orientation
  outside the G pieces depends on the presentation, and F10l shows R̂ is
  presentation-dependent.
