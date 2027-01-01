# A bound that starts from the gap the photon makes (2026-12-29)

Follows `2026-12-29-fine-structure-uniform-bound.md` and uses its setting: open box of any size, weight `exp(-V)`, `V = -Σ_J w_J cos(J·A)`, photon of covariance `t·1`, `g = ‖Σ|w_J| J Jᵀ‖`, `s = t g`. Coordinator's request, 21:55Z.

**Where the Lean is.** General lemmas: `MathlibContrib` in litlfred/mathlib4 (`Algebra.BigOperators.SeriesRatioError`, `Analysis.SpecialFunctions.ExpSumError`, `Analysis.SpecialFunctions.CosAverageBounds`, `Analysis.Convex.ReferenceJensen`). Statements about the response: `QOU.StandardModel.UniformLoopBound`.

## 1. The split

    P = D_t(b) + rest,    D_t(b) = Σ_J w_J (J·b)² exp(-t|J|²/2).

In `D_t` every loop is damped by the photon it exchanges with itself. That damping grows with the length of the loop, so it carries the part of the gap that the photon makes. The rest holds what loops do to each other. No expansion in `t` is made.

## 2. The bound

**Result.** If `s < 1`, then in every box and for `|b| = 1`

    |P - D_t(b)| ≤ 3 s g/(1-s);    for spinless strands    -s g/(1-s) ≤ P - D_t(b) ≤ 2 s g.

*Why.* `P = Σ_J w_J (J·b)² <cos J·A> - Var(b·∇V)`.

1. The variance lies between 0 and `t/(1-s) <|Hess V b|²> ≤ t g²/(1-s) = s g/(1-s)` (Brascamp-Lieb).
2. The flux `x = J·A` alone has an even density `f` with `(1-s)/(t|J|²) ≤ -(log f)'' ≤ (1+s)/(t|J|²)`: the lower side is Prékopa's theorem, the upper side holds because integrating out the other directions only takes a variance off the second derivative. So `f(x)/f(0)` lies between two Gaussians, and `f ≥ r γ` with `γ` the Gaussian of variance `t|J|²/(1+s)` and `r = √((1-s)/(1+s)) ≥ 1-s` (Lean: `one_sub_le_sqrt_ratio`). What is left of `f` has mass `1-r ≤ s`.
3. Hence `|<cos J·A> - exp(-t|J|²/2)| ≤ 2s` for **every** loop, however long (Lean: `exp_neg_div_sub_le`, `cos_average_close`). Summing with the weights costs `2 s g`.
4. For spinless strands `<cos J·A> ≥ exp(-t|J|²/2)`, because the current weights are positive, so the lower side only pays the variance. ∎

Assembly in Lean: `dressed_loop_bound`, with the conclusions of steps 1 and 2 as hypotheses. The error is of size `t g²`, two loops exchanging one photon, and is not multiplied by the length of the loops. That is the gain over cutting the series in `t`.

For spin 1/2 the result needs `g` finite, which we have only for `m > 1.25` in four dimensions. For every `m > 0` see `2026-12-29-fine-structure-spin-half-small-mass.md`.

**Relation to [PR 21622](https://github.com/litlfred/qou/pull/21622)** (another project). It proves `P ≤ X_ν` in Lean, `X_ν = Σ w_J (J·b)² <cos J·A>`, and has a lower side whose constant grows with the loops. Step 1 gives a lower side without that growth, `X_ν - s g/(1-s) ≤ P`, and steps 2 and 3 replace `X_ν` by the explicit `D_t`.

## 3. Numbers at q₀, spinless, q₀ setting the bare gap

`q0_dressed.py`, `q0_numbers.py`, background in the long-wave limit, `t g = 0.00069`.

| quantity | value | status |
|---|---|---|
| the inequality of section 2 | | proved by hand, partly in Lean |
| `t` | 0.09184 | taken from the project's formula for α at q₀, an input here |
| one-loop value `X` | 0.00754(7) | sampled loops; 0.00748 at the smallest momentum of a 48⁴ grid |
| `g = X` | | largest at long wave on that grid; not proved |
| damped loops `D_t` | 0.00501(3) | sampled loops only |
| error, all orders | -0.10% to +0.21% of `D_t` | the inequality, with the sampled `g` put in |

So no number in this table is rigorous. The error percentages scale with `g`, and would stay below half a percent if the sampled `g` were 50% too small. The sampling error of `D_t`, 0.6%, is larger than the proved error. Cutting the series after two orders left 91% of `X`. This is one spinless strand on a hypercubic lattice: it is not a value for the fine-structure constant.

## 4. The first-order shift of the gap is finite, d ≥ 4

`σ(M) = limsup E|ω|²/(2n)` over bare walks `ω` from `0` to `x = n e_1`. With `G` the photon propagator and `G_0` the bare propagator of the strand, splitting a walk at two of its points gives, up to a constant factor and the diagonal, which counts the length,

    E|ω|² ≤ c Σ_y G(y) G_0(y) (G_0*G_0)(x-y) / G_0(x).

Use the decay of the bare propagator, `G_0(z) ≈ |z|^{-(d-1)/2} exp(-‖z‖)` with `‖·‖` the decay norm and `‖e_1‖ = M`, and `G_0^{*k}(x) ≤ C n^{k-1} G_0(x)` (derivatives in `m²`).

The decay law is needed uniformly in the direction, with `1+|z|` in place of `|z|`.

- `|y| ≤ n/2`: by convexity and reflection symmetry of the norm `‖x-y‖ ≥ M(n - y_1)`, so `(G_0*G_0)(x-y) ≤ C n G_0(x) exp(M y_1)`, and `Σ_y G(y) G_0(y) exp(M y_1)` behaves like `Σ_{y_1} y_1^{-(d-2)}`: the transverse spread cancels the prefactor. It converges for `d ≥ 4`.
- `|y| > n/2`: `G(y) ≤ C n^{-(d-2)}`, and the remaining sum is at most `G_0^{*3}(x) ≤ C n² G_0(x)`. Total `C n^{4-d}`.

So `E|ω|² ≤ C n` and `σ < ∞` for every `M > 0`; the constant is not uniform as `M → 0`. In three dimensions the first sum diverges like `log n`, the known infrared growth.

## 5. The observed gap at q₀: what stops it

For a spinless strand, holding the observed gap at q₀'s value would need a bare `m² < 0` at first order. In a large box **that model does not exist.** For `m²` below minus the lowest eigenvalue of the bare box, which tends to 0 as the box grows, the quadratic form of the charged field is negative in some direction at `A = 0`, hence for all `A` in a neighbourhood. The integral over the charged field is infinite there, the neighbourhood has positive photon weight, and the integrand is positive, so `Z = ∞`.

So in the limit of large boxes a spinless strand with nothing but the photon must have a bare `m² ≥ 0`. Its observed gap at `m² = 0` is, to leading order, `m²_obs = (d-1) G(0) t = 0.0427` in four dimensions at this `t`, about twice q₀'s value 0.0218. If that estimate is right, q₀ cannot be the observed gap of such a strand. **This is not proved.** What we have is a ceiling, `U(0)`, about 0.043 with `σ` taken numerically from the first-order formula (`observed_gap.py`); a ceiling cannot exclude a smaller value. Missing is a positive lower bound for the observed gap at `m² = 0`.

Ways out, each a change of the model and so not taken here: a repulsion of the charged field with itself, or spin 1/2, where the determinant stands in the numerator and negative bare masses are allowed. For spin 1/2 the obstruction is a different one: near the critical mass the sum of `|w_J|` that defines `g` is not known to be finite.

## 6. Tests

Rules in `uniform-rules.md`, Tests 4 and 4b, each written before its run; 60 cases each, no violation. Test 4 says little: its couplings are so large that both sides nearly vanish. Test 4b has `t` of order 0.02 to 5; there the rest reaches 91% of the lower limit `-s g`, so the lower side is close to sharp.

**Independent check.** A separate reader (another AI agent) rederived sections 1, 2, 4 and 5. Sections 2 and 4 were found correct, 300 further random models gave no violation, and section 5 was cut back to what is proved. The Lean files and the numbers of section 3 were not part of that check.

## 7. Literature

Prékopa 1973 and Brascamp-Lieb 1976 for log-concave marginals and variances. The decay of the lattice propagator (Ornstein-Zernike form) is standard for the simple random walk. No search beyond the one in the earlier note.
