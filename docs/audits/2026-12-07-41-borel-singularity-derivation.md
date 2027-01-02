# Where the Borel transform of the 4₁ series becomes singular: a derivation of the T3 step

2026-12-07. Owner: "derivve t3", for the statement "B has radius of convergence 2·Vol/√3".
This is a math write-up, not yet Lean. It separates what follows from algebra, what
follows from one analytic step, and what is still cited.

## Literature first

- **Corpus.** `computations/probes/qbeta_g3_ggm_stokes_41.py` implements the
  Garoufalidis–Gu–Mariño 4₁ Stokes data. Its singularity sits at `ι = ±Vol(4₁)/π`, and
  `S⁰ = [[1,0],[−3,1]]`, so the Stokes constant is the integer 3. The descendant tower is
  `S⁺₁₁ = 1 − 8q̃ − 9q̃² + …`. See `docs/audits/2026-07-18-g3-stokes-keystone-evidence-base.md`
  §2 and `docs/audits/2026-07-31-awpk-perwinding-stokes-41.md`.
- **External.** Garoufalidis–Gu–Mariño, arXiv 2007.10190 and 2012.00062: resurgent
  structure and the peacock pattern. Garoufalidis–Zagier, arXiv 2111.06645: quantum
  modularity of the 4₁ series. Andersen–Kashaev: the state integral.
- **New in this note.** Nothing in the corpus derives why the nearest singularity is the
  conjugate critical value. The pieces below do that, up to one analytic step.

## 1. The potential and its critical points (algebraic)

Take `q = ω = e^{2πi/N}` and `ħ' = 2πi/N`. The Kashaev summand of 4₁ is
`Π_{j≤k} (1 − ωʲ)(1 − ω⁻ʲ) = (q)_k (q⁻¹)_k`. At `x = qᵏ = e^z`, Euler–Maclaurin gives

    log (q)_k (q⁻¹)_k = (1/ħ') V(z) + W₀(z) + Σ_{m≥1} ħ'^{2m−1} W_m(z),
    V(z) = Li₂(e^{−z}) − Li₂(e^{z}),

where each `W_m` is `B_{2m}/(2m)!` times a sum of `Li_{2−2m}`, a rational function of `x`.

- **Critical equation.** `V′(z) = log(1 − e^{−z}) + log(1 − e^{z})`, so `V′ = 0` exactly when
  `(1 − x)(1 − x⁻¹) = 1`, that is `x² − x + 1 = 0`. This is a polynomial identity over any
  commutative ring.
- **The two critical points.** They are `x± = e^{±iπ/3}`, the two roots of `x² − x + 1`,
  swapped by `√−3 ↦ −√−3`: the geometric point and the conjugate point.
- **Critical values.** `V(x±) = ∓2i·Im Li₂(e^{iπ/3}) = ∓i·Vol(4₁)`, using
  `Vol(4₁) = 2 Im Li₂(e^{iπ/3})` (a T3 naming bridge, `Bridges/Periods/`).
- **The gap.** Divided by `ħ' = 2πi/N`, the gap is `2 Vol/ħ`, with `ħ = 2π/N`. In the
  variable `x = ħ/√3` of the `D_k`, it is `A_x = 2 Vol/√3`.

## 2. Borel transform of a saddle integral (one analytic step)

Write the summand as `exp(V(z)/ħ' + g(z, ħ'))` and expand at the geometric point
`z₊`. Put `ζ = (V(z₊) − V(z))/ħ'`-scaled.

- **Formal side.** The formal Gaussian expansion gives the series `Φ`. Its Borel
  transform is, formally, the sum over the two branches `w = ±√ζ` of
  `G(z(w)) · dz/dζ`. Here `z(w)` is the Lagrange inverse of `w² = V(z₊) − V(z)`, and `G`
  collects `e^{g}`. Every coefficient is a finite expression in the Taylor coefficients of
  `V` and `g` at `z₊`, so this is algebraic, the 4₁ analogue of `FiveTwoFormalGaussian`.
- **Analytic step (T2/T3).** `z(w)` continues analytically along any path on which
  `V′(z(w)) ≠ 0` and `V`, `g` stay holomorphic. So `B(ζ)` is holomorphic on the disc
  `|ζ| < ρ`, where `ρ` is the distance from `0` to the nearest of:
  (a) a critical value `V(z₊) − V(z_c)` reached on a continuation path;
  (b) the image of a singular point of `V` or `g`, here `x = 0, 1, ∞`;
  (c) a Borel singularity of the `ħ'`-series `Σ ħ'^{2m−1} W_m` itself.

## 3. Which of (a), (b), (c) is nearest

- **(a)** The conjugate point gives `|ζ| = 2 Vol(4₁)` in `ħ`, which is `A_x = 2.3439…` in `x`.
- **(c)** The Euler–Maclaurin tail comes from the Poisson-summation images
  `k ↦ k + N·m/…`. The leading estimate puts its singularities at distance of order
  `2π·|log x₊| = 2π·π/3 = 6.58…` in `ħ`, against `2 Vol = 4.0598` for (a). This is the
  peacock tower. **Not yet verified exactly**: the precise positions are GGM's
  `ι + ℤ` lattice in their normalisation, and converting between the two normalisations
  is the next check.
- **(b)** `x = 1` is where `Li₂` branches, at critical value distance `|V(z₊) − V(0)|`,
  that is `|i·Vol − 0|`. That equals `Vol`, **half** the gap. Whether the inverse branches
  actually reach it on the principal sheet is the crucial point. Numerically they do not:
  P1 of `resurgence_41_large_order` sees `2 Vol`, not `Vol`, to `1.5e-6`. In GGM terms
  this is the trivial flat connection `σ₀`, whose Stokes constant to `σ₁` vanishes in the
  relevant direction. **This is the step not yet derived here.** It needs the
  trivial-connection analysis of GGM 2111.04763 (resurgence at the trivial flat
  connection).

## 4. What is derived, what is one analytic step, what is still cited

| Piece | Status |
|---|---|
| Critical equation `x² − x + 1 = 0`; the two points are Galois conjugates | algebraic, provable in Core |
| Gap `= V(x₋) − V(x₊) = 2i Vol` | proved in Lean, and equal to a period of the A-polynomial (§5) |
| `B` is the Lagrange-inverse sum `G(z(w)) dz/dζ` | formal, provable in Core once the all-k series is defined |
| Holomorphic until (a), (b) or (c) | one analytic step: continuation of an inverse function (T2) |
| (c) lies beyond (a) | estimate; exact positions still to check |
| (b) is not reached on the principal sheet | **cited** (GGM trivial-connection Stokes data); not derived |
| Stokes constant at (a) | cited: the integer 3 (GGM; corpus `qbeta_g3_ggm_stokes_41.py`) |

**Observation, not a test.** The probe's control extrapolation gave `2πK ≈ 2.85–3.09`
(`explore_control_limit.out.txt`), close to the corpus Stokes integer 3. It was not
preregistered and its normalisation is not checked, so it is not evidence yet. A
preregistered test with `S = 3` and both singularities `±A` is the natural next probe:
GGM put singularities at `±ι`, and a pair at `±A` would explain the even/odd
oscillation that sank P2.

No measured value is used anywhere in this note.

## 5. The gap is a period of the A-polynomial (2026-12-27, bean `qou-3jgd`)

The critical gap of §1 is `2i Vol(4₁)`. This section proves that it is also an integral of the
regulator form `log |L| d arg M − log |M| d arg L` along a path on the curve `A(L, M) = 0` of
`4₁`. Lean: `QOU/Transcendental/MassTheory/FigureEightConeVolume.lean` and its submodules, with
the ring identity in `QOU/MassTheory/FigureEightConeCurve.lean`.

**Literature.** Murakami (arXiv math/0308002, Theorem 1.2) finds
`2Λ(πr + θ/2) − 2Λ(πr − θ/2)`, `cos θ = cos 2πr − 1/2`, as `r` times a limit of the coloured
Jones polynomials of `4₁`, and his Remark 1.4 identifies it with the volume of the cone-manifold
of cone angle `2π|1 − r|`. Tran and Yadav (arXiv 2510.02095) give integral formulas for two-bridge
knot cone-manifolds. The formula below is therefore known. What is new here is the proof in Lean
and the statement on the A-polynomial curve that the corpus uses.

**The path.** Divide `A(L, M) = M⁴L² − (M⁸ − M⁶ − 2M⁴ − M² + 1)L + M⁴` by `M⁴L`. The curve becomes
`L + L⁻¹ = M⁴ + M⁻⁴ − M² − M⁻² − 2`, over any commutative ring in which `L` and `M` are units
(`A41_neg_eq_zero_iff`). Put `M = e^{iθ/2}`, the holonomy of a meridian of a cone structure of
angle `θ`. The right side is then `−2(1 + cos θ − cos 2θ)`. For `0 ≤ θ ≤ 2π/3` the bracket is at
least `1`, because it equals `1 + (1 − cos θ)(1 + 2 cos θ)`. So the two solutions are
`L = −e^{±ℓ(θ)}` with `cosh ℓ(θ) = 1 + cos θ − cos 2θ` (`A41_cone_path`). The path starts at the
complete structure `(L, M) = (−1, 1)` and ends at `θ = 2π/3`, where `ℓ` is `0` again. On it
`log |M| = 0`, so the regulator form is `½ ℓ(θ) dθ`.

**The primitive.** The summand of the coloured Jones polynomial with `M² = e^{iθ}` is a product of
factors `2 cos θ − 2 cos φ`. Its size stops changing where such a factor has absolute value `1`,
which gives the critical angle `ψ` with `cos ψ = cos θ − 1/2`. The value there is

    W(θ) = Cl₂(ψ + θ) + Cl₂(ψ − θ).

Since `Cl₂′(t) = −log(2 sin(t/2))`, put `a = 2 sin((ψ+θ)/2)` and `b = 2 sin((ψ−θ)/2)`. Both are
positive for `0 < θ < 2π/3`, because `θ < ψ < π` there. Then

    W′(θ) = −ψ′(θ) · log(ab) − (log a − log b).

The first term vanishes, because `ab = 2 cos θ − 2 cos ψ = 1`. That is the critical equation, and
it is why the derivative of `ψ` never has to be computed. For the second term,
`a² + b² = 4(1 − cos θ cos ψ) = 2(1 + cos θ − cos 2θ)`, so `a/b + b/a = 2 cosh ℓ(θ)`. As `a ≥ b`,
`log a − log b = ℓ(θ)`. Hence `W′ = −ℓ` (`hasDerivAt_coneVolume`), which is the Schläfli formula
on this path.

**The endpoints.** At `θ = 2π/3` one has `ψ = π`, and
`W = Cl₂(5π/3) + Cl₂(π/3) = 0`, because `Cl₂(2π − t) = −Cl₂(t)`. `W` is continuous on the closed
interval, so for every `0 ≤ α ≤ 2π/3`

    ∫_α^{2π/3} ℓ(θ) dθ = Cl₂(ψ + α) + Cl₂(ψ − α)        (`integral_coneLength`).

At `α = 0` the critical angle is `ψ = π/3`, the critical point `x₊ = e^{iπ/3}` of §1, and the right
side is `2 Cl₂(π/3) = Vol(4₁)`.

**The gap.** On the unit circle the two dilogarithm series of `V` converge absolutely, and
subtracting them term by term gives `V(iθ) = −2i Cl₂(θ)` (`potential_on_circle`; the potential is
defined only where both series converge). So
(`volume_eq_period`)

    V(−iπ/3) − V(iπ/3) = 4i Cl₂(π/3) = 2i ∫₀^{2π/3} log |L| dθ.

**What this settles and what it does not.** The number expected as the position of the first
Borel singularity is a period of the A-polynomial. The table of §4 is otherwise unchanged: that the
Borel transform continues holomorphically up to that position, that it is singular there, that (b)
is not reached, and the value 3 of the Stokes constant are not proved here. The identification of
the integral from `α` with the volume of a cone-manifold is cited, not proved in Lean.

## 6. The singularity and the constant 3 are proved (2026-12-28, bean `qou-3jgd`)

The open rows of the table in §4 are now theorems. Paper: `thm:figure-eight-borel-singularity`. Lean:
`QOU/Transcendental/QCalculus/FigureEightResurgence.lean` and its folder, theorem
`figureEight_borel_singularity`, with no `sorry` and only the three standard axioms.

**Literature.** Garoufalidis, Gu and Mariño (arXiv 2007.10190, 2012.00062) conjectured the resurgent
structure. Fantini and Wheeler (arXiv 2410.20973) proved Borel summability for `4₁` and `5₂` with steepest
descent contours. The route here is different: three sectors, given by the state integral itself and by the
`q`-series, and Cauchy's formula on their boundary.

**Normalisation.** The variable is `t = b²`, and `J₀(√t) e^{V/(2πt)} ~ ∑ cₙ (−t)ⁿ`. The Borel transform is
`B(ζ) = ∑ c_{n+1} ζⁿ/n!`, and the first singularity is at `V/π`. In the variable `ħ = 2πt` of §3 this is
`2V`, the gap `2 Vol(4₁)` of (a).

| Piece of §4 | Status |
|---|---|
| Holomorphic until (a) | proved: `B` is holomorphic on `|ζ| < V/π` |
| (b) is not reached on the principal sheet | proved: the point `V` in `ħ` lies inside the disc where `B` is holomorphic |
| (c) lies beyond (a) | proved in the form needed: on `|ζ − V/π| < V/π` the only singular part is the one at `V/π` |
| Stokes constant at (a) | proved: exactly `3` |
| Leading coefficient | proved: `c₀ = 3^{−1/4}` |

**Why 3.** On the positive axis the two right-hand sectors give `i(J₀ + J₋₁)` and its complex conjugate
`−i(J₀ + J₁)`. Their difference is `i(2J₀ + J₁ + J₋₁)`, and the `q`-difference equation at the symmetric
point says `J₁ + J₋₁ = J₀`.

**What stays open.** The further singularities are treated in §7. The identification of the whole matrices `S^±(q)`
with Stokes data (GGM Conjecture 10) and the knot `5₂` stay open.

No measured value is used, and no prediction changes.

## 7. All singularities (2026-12-28, bean `qou-b5s2`)

Paper: `thm:figure-eight-borel-all-singularities`. Lean:
`QOU/Transcendental/QCalculus/FigureEightResurgence/AllSingularities.lean`, theorem `figureEight_borel_singularities`,
with no `sorry` and only the three standard axioms.

**Literature.** Garoufalidis, Gu and Mariño (arXiv 2007.10190, 2012.00062) found the two towers of singularities and
the integer constants numerically. Fantini and Wheeler (arXiv 2410.20973) computed the Stokes matrices with steepest
descent contours. The route here uses the `q`-difference equation and Cauchy's formula.

**Result.** With `1 − 1/S⁺₁₁ = ∑ pₙ qⁿ = −8q − 73q² − 638q³ − …` and `−S⁺₂₁/S⁺₁₁ = ∑ sₙ qⁿ = 9q + 75q² + 642q³ + …`,

`B(ζ) = H_N(ζ) + (1/2π) (3 Φ(V/π − ζ) + ∑_{n ≤ N} (i pₙ Φ(ζ − 2πin) + sₙ Φ(V/π + 2πin − ζ)))`,

where `H_N` is holomorphic for `−3 < Im ζ < 2π(N+1)`, and `Φ` is holomorphic on `ℂ ∖ (−∞, 0]` with
`Φ(δ) = c₀/δ + B(δ) log δ` near `0`, up to a holomorphic function.

| Step | Lean |
|---|---|
| Exact relation on the imaginary axis | `state_stokes`, `sec_stokes` |
| The quotients are convergent integer power series | `stokes_ratio` |
| First constants, over any commutative ring | `QCalculus.FigureEightStokesQSeries.four_jumps` |
| One function on the slit plane | `Complex.CauchyHeine.laplace_slit` |
| General theorem on a triple of sectors | `Complex.CauchyHeine.exists_further_singularities` |

**What stays open.** The continuation across the rays, the second column of `S⁺(q)`, and the knot `5₂`.
