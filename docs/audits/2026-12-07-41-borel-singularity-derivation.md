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
| Gap `= V(x₋) − V(x₊) = 2i Vol` | algebraic up to the naming bridge `Vol = 2 Im Li₂(e^{iπ/3})` (T3, Bridges/Periods) |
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
