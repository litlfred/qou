# A bound on the corrections that does not see the volume, and the one-loop ceiling for spin 1/2 (2026-12-29)

Follows `2026-12-29-fine-structure-error-formula.md`. Owner's go-ahead: 2026-12-29 21:46Z, bound first, then the ceiling.

**Where the Lean is.** General lemmas: `MathlibContrib` in litlfred/mathlib4 (`Algebra.BigOperators.SeriesRatioError`, `Analysis.SpecialFunctions.ExpSumError`, `Analysis.SpecialFunctions.CosAverageBounds`, `Analysis.Convex.ReferenceJensen`). Statements about the response: `QOU.StandardModel.UniformLoopBound`.

## Setting

An open box of any size in `d` dimensions; one charged strand with weight `exp(-V(A))`, `V(A) = -Σ_J w_J cos(J·A)` up to a constant, `w_J` the loop weights; a Gaussian photon of strength `t = 4πα`. Coordinates are chosen so that the photon has covariance `t·1`. In them the length of a background `b` is its field strength, and `J·b` is the flux through `J`. The response to `b` is `P = b·H_t b`, and `X = b·H_0 b` is its one-loop value. The bare gap is held fixed. `P` is the full connected response, `-∂² log Z`. Every site has the same diagonal entry, also at the boundary, and in three dimensions the spin 1/2 strand has four components, so that `V` contains cosines only.

    g = ‖Σ_J |w_J| J Jᵀ‖,   β = ‖Σ_J |w_J| |J|² J Jᵀ‖,   δ = ‖Σ_J |w_J| |J|⁴ J Jᵀ‖,   s = t g.

## 1. The three constants do not see the volume

A closed walk of length `l` bounds a surface of at most `a(l) = (1 - 1/d) l²/4` plaquettes, counted with multiplicity, inside the box: sort its steps by direction, one plaquette for each exchange of neighbours. Sorting to the opposite order as well and keeping the smaller surface gives the factor 1/4. The sorted walk retraces itself. Hence `|J|² ≤ a(l)²`, and by Cauchy-Schwarz the squared fluxes of all translates of one loop add up to at most `a(l)² |b|²`. So `g`, `β`, `δ` are at most the sum over closed walks from one site of `|w| a^2`, `|w| a^4`, `|w| a^6`. This converges

- for spinless strands for every bare gap `m > 0`: each step costs `1/(m² + 2d)` and there are `2d` of them;
- for Wilson spin 1/2 when `m + d > 1 + √2 (d-1)`, that is `m > 1.25` in four dimensions: a step straight on costs `1/(m+d)`, a turn has a further factor `1/√2`, and turning back gives zero. For smaller `m` this argument with absolute values does not apply.

## 2. The error after two orders

**Result.** If `g`, `β`, `δ` are finite and `s < 1`, then in every box

    | P - X + t ( ½ Σ_J w_J |J|² (J·b)² + |H_0 b|² ) |  ≤  t² ( g³ + (5/2) g β + δ/8 ) / (1-s)²    for |b| = 1.

*Why.* `P = <b·Hess V b> - Var(b·∇V)`. Since `-g ≤ Hess V ≤ g`, the averaged measure is log-concave with convexity between `(1-s)/t` and `(1+s)/t`.

1. *Second moments.* The covariance of `A` is `t - t² H_t`, and it lies between `t/(1+s)` and `t/(1-s)` (one test direction below, Brascamp-Lieb above). So `‖H_t‖ ≤ g/(1-s)`, and `<(J·A)²>` differs from `t|J|²` by at most `t² g |J|²/(1-s)`.
2. *First term.* `|1 - cos x - x²/2| ≤ x⁴/24` (Lean: `abs_one_sub_cos_sub_sq_le`), and `<(J·A)⁴> ≤ 3 t² |J|⁴/(1-s)²` by Brascamp-Lieb. So the first term is `X - ½ t Σ w_J |J|² (J·b)²` up to `t² ( gβ/(2(1-s)) + δ/(8(1-s)²) )`.
3. *Variance, from above.* Brascamp-Lieb: `Var f ≤ t/(1-s) <|∇f|²>` with `∇f = Hess V b = H_0 b - N b`, where the averaged loss obeys `<N̄> ≤ ½ t β/(1-s)`. Here `N̄ = Σ|w_J| (1 - cos J·A) J Jᵀ`, and `|N b|² ≤ ‖N̄‖ b·N̄ b ≤ 2g b·N̄ b`, so `<|N b|²>` and the cross term are each at most `t g β/(1-s)`. So `Var ≤ t|H_0 b|² + t² ( g³/(1-s) + 2gβ/(1-s)² )`.
4. *Variance, from below.* One test direction `h = H_0 b`: `Var f ≥ (h·<∇f>)²/(h·<Hess U> h)`, `U` the full exponent. So `Var ≥ t|h|² - t² ( gβ/(1-s) + g³ )` (Lean: `test_direction`).

Adding up is `second_order_bound` in Lean. Steps 1, 3 and 4 use the Brascamp-Lieb inequality and integration by parts, which are not in Lean here; the Lean statement takes their conclusions as hypotheses. ∎

It holds for either sign of the loop weights, so for spin 1/2 as well, where section 1 gives finite constants. The error has the right size, `t²`.

**Not covered:** orders three and up. The third truncated average brings in the gradient of the whole action, whose length grows with the volume; the inequality above controls lengths, and one needs instead that this gradient is bounded place by place. That is an estimate on the resolvent of the measure that we do not have. We know of no reason why it should fail.

## 3. The one-loop ceiling for spin 1/2

Claim to test: `H_t ≤ H_0`, that is `P ≤ X` for every background.

**Proved for a heavy strand.** For Wilson spin 1/2 there is `m_0(d)` so that for `m ≥ m_0`, in every box and for every `t` with `t g ≤ ½`, `P ≤ X` for every background.

*Why.* A variance is not negative, so `X - P ≥ Σ_J w_J (J·b)² (1 - <cos J·A>)`. Plaquettes carry a positive weight `w_1`, of order `m^-4`; all longer loops together are of order `m^-6`. A loop filled by `n` plaquettes satisfies `1 - cos(J·A) ≤ n Σ_p (1 - cos(A_p))`, `A_p` the flux through `p` (Lean: `one_sub_cos_sum_le`). So what the long loops take off is bounded by what the plaquettes give, at the same places (Lean: `long_loops_le_plaquettes`), provided the averages `u_p = <1 - cos A_p>` are comparable from place to place. They are: the density of `A_p` alone is log-concave with convexity between `(1-s)/(t|p|²)` and `(1+s)/(t|p|²)`, and `1/(2(d-1)) ≤ |p|² ≤ 1`, so for `s ≤ ½` the ratio of largest to smallest `u_p` is at most `2√3/(1 - exp(-1/(3(d-1))))`. In detail: `u_p ≥ √((1-s)/(1+s)) (1 - exp(-t|p|²/(2(1+s))))` by comparing densities, `u_p ≤ min(2,t)`, and the ratio is worst at `t = 2`. The lower bound on `|p|²` comes from the field of one edge of `p`, which has flux `±1` through at most `2(d-1)` plaquettes. ∎

The crude count (`heavy_mass.py`) gives `m_0 = 734, 6043, 20921` in 2, 3, 4 dimensions. This is far above any mass of interest. It shows that the ceiling is not an accident of small boxes, and nothing more.

**Open for a light strand.** No counterexample was found:

- all backgrounds, 35 pairs of box and mass, four couplings each (`uniform-output.txt`, Test 2): the ceiling holds in each;
- first order in `t`, boxes up to 12x12, 4x4x4 and 3x3x3x3, `m` from 0.01 to 2, 40 pairs (`slope-large-output.txt`, Test 3): the smallest eigenvalue of `X - P` at first order is positive in each. Relative to the largest one-loop value it shrinks as a light strand gets a larger box (0.015 on 12x12, `m` = 0.01), because that largest value grows.

The obstruction to a proof: long loops of spin 1/2 carry both signs, and for a light strand they are not small against the plaquettes. The statement is about the bare gap held fixed. With the observed gap held fixed it is a different statement, not studied here (qou-afb6).

## 3a. The observed gap held fixed (spinless)

Let `M` be the bare decay rate of the strand, `4 sinh²(M/2) = m²`, and `M_obs` its decay rate with the photon, read off the propagator in Feynman gauge in infinite volume. (Changing to another covariant gauge should alter only end-point factors, not the rate; not proved here.) A walk `ω` with free ends gets the factor

    F(ω) = <cos(ω·A)> = exp(-t|ω|²/2) <cosh(t J·ω)>_J,    so    exp(-t|ω|²/2) ≤ F(ω) ≤ 1,

because the current weights of a spinless strand are positive. This includes all closed loops. Let `σ(M) = limsup E|ω|²/(2n)`, the average over bare walks from `0` to `n e_1`. Jensen's inequality gives, to all orders,

    M ≤ M_obs ≤ M + t σ(M).

This is of no use for a light strand, since `σ(M)` grows like `1/M`. Jensen's inequality with the walks of a different, free reference gap `M'`, `m'² = 4 sinh²(M'/2)`, is better:

    M_obs ≤ U(M) = inf_{M'>0} [ M' - (2d + m'²)/(2 sinh M') · log( (2d + m'²)/(2d + m²) ) + t σ(M') ].

(The mean length of a walk is `n (2d + m'²)/(2 sinh M')`.) `U` increases with the bare gap and is finite at `M = 0`. For small gaps it says `m²_obs ≤ m² + (d-1) G(0) t` to leading order in `t` and `m`, `G(0) = 0.1549` in four dimensions. Put `M_- = inf{ M ≥ 0 : U(M) ≥ M_obs }`, a lower bound for the bare gap. Since `X`, `g`, `β` decrease with the gap, for `M_- > 0` and `t g(M_-) < 1`

    X(M_obs) - t ( ½β(M_-) + g(M_-)²/(1 - t g(M_-)) )  ≤  P  ≤  X(M_-).

In Lean: the Jensen step for finite sums (`sum_mul_exp_ge`) and this last step (`observed_gap_two_sided`). Both sides are stated with the observed gap and do not see the volume. The width is of order `t`. **It says nothing when `M_obs ≤ U(0)`**, that is for `m²_obs` below about `0.465 t`.

This holds for `d ≥ 4`, where `σ` is finite (`2026-12-29-fine-structure-dressed-bound.md`, section 4). It covers one order only.

**Independent check.** An earlier version defined `M_-` from `M + tσ(M)`; a separate reader (another AI agent) showed that this gives `M_- = 0` always, and supplied the reference gap. The other steps were found correct. The corrected version was checked by a second reader and found correct, given `m² ≥ 0` for the bare strand and `σ` finite. Existence of the infinite-volume limit and independence of the gauge were not checked.

## 3b. Numbers at q₀, spinless, infinite lattice

`m² = 0.02179`, `t = 0.09184` (`q0_numbers.py`, conventions in `q0-rules.md`). The constants are long-wave values from sampled walks. On a momentum grid `g` is largest there; for `β` and `δ` this is assumed.

| quantity | value |
|---|---|
| one-loop `X`, equal to `g` | 0.00754(7) |
| `β` | 0.114(3) |
| `δ` | 6.5(2) |
| `t g` | 0.0007 |
| first correction, relative to `X` | -70% |
| bound on the error after two orders, relative to `X` | 91% |
| shift of `m²` by the photon, first order | 0.0432, twice `m²` |

So the bound applies at q₀ and is not sharp there. The reason is visible in the last line: with the bare gap at q₀'s value the photon triples `m²`. With the observed gap at q₀'s value, `m²` lies below the threshold, 0.0427 to leading order, so the bare `m²` would have to be negative and section 3a gives nothing. At first order, holding the observed gap fixed removes about three quarters of the correction: the coefficient of the shift of `1/(4πt)` goes from -0.057 to about -0.014.

## 4. Tests

Rules: `computations/probes/fine_structure_bound/uniform-rules.md`; Tests 1 and 2 were fixed before any run, Test 3 after seeing Tests 1 and 2 and before its own run. Test 1: 60 cases of the bound in section 2, no violation; the true error is between 0.5% and 34% of the bound.

**Independent check.** A separate reader rederived sections 1 to 3 (not 3b, nor the Lean files; for 3a see there) and found no wrong step and no wrong constant. It asked for the arguments and conventions now added in the setting, step 3 and section 3. Its own test on 300 random two-dimensional models, with weights of both signs and `s` from 0.02 to 0.9, gave no violation. The reader was another AI agent, not a person.

## 5. Literature

The method is standard for log-concave lattice fields: Brascamp and Lieb, J. Funct. Anal. 22 (1976) 366-389, for the variance and moment bounds. A close relative for the dipole gas is J. G. Conlon and M. Dabkowski, "Extensions of the Brascamp-Lieb inequality and the dipole gas", [arXiv:2412.05122](https://arxiv.org/abs/2412.05122) (abstract read only); it treats dipole weights, not charged loops. One web search was made; no paper with the statement of section 2 or 3 was found, which is not evidence that none exists.

No measured value enters.
