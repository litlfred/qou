# A bound on the corrections that does not see the volume, and the one-loop ceiling for spin 1/2 (2026-12-29)

Follows `2026-12-29-fine-structure-error-formula.md`. Owner's go-ahead: 2026-12-29 21:46Z, bound first, then the ceiling.

## Setting

An open box of any size in `d` dimensions; one charged strand with weight `exp(-V(A))`, `V(A) = -Σ_J w_J cos(J·A)` up to a constant, `w_J` the loop weights; a Gaussian photon of strength `t = 4πα`. Coordinates are chosen so that the photon has covariance `t·1`. In them the length of a background `b` is its field strength, and `J·b` is the flux through `J`. The response to `b` is `P = b·H_t b`, and `X = b·H_0 b` is its one-loop value. The bare gap is held fixed.

    g = ‖Σ_J |w_J| J Jᵀ‖,   β = ‖Σ_J |w_J| |J|² J Jᵀ‖,   δ = ‖Σ_J |w_J| |J|⁴ J Jᵀ‖,   s = t g.

## 1. The three constants do not see the volume

A closed walk of length `l` bounds a surface of at most `a(l) = (1 - 1/d) l²/4` plaquettes, counted with multiplicity, inside the box: sort its steps by direction, one plaquette for each exchange of neighbours. Sorting to the opposite order as well and keeping the smaller surface gives the factor 1/4. The sorted walk retraces itself. Hence `|J|² ≤ a(l)²`, and by Cauchy-Schwarz the squared fluxes of all translates of one loop add up to at most `a(l)² |b|²`. So `g`, `β`, `δ` are at most the sum over closed walks from one site of `|w| a^2`, `|w| a^4`, `|w| a^6`. This converges

- for spinless strands for every bare gap `m > 0`: each step costs `1/(m² + 2d)` and there are `2d` of them;
- for Wilson spin 1/2 when `m + d > 1 + √2 (d-1)`, that is `m > 1.25` in four dimensions: a step straight on costs `1/(m+d)`, a turn has a further factor `1/√2`, and turning back gives zero. For smaller `m` this argument with absolute values does not apply.

## 2. The error after two orders

**Result.** If `s < 1`, then in every box

    | P - X + t ( ½ Σ_J w_J |J|² (J·b)² + |H_0 b|² ) |  ≤  t² ( g³ + (5/2) g β + δ/8 ) / (1-s)²    for |b| = 1.

*Why.* `P = <b·Hess V b> - Var(b·∇V)`. Since `-g ≤ Hess V ≤ g`, the averaged measure is log-concave with convexity between `(1-s)/t` and `(1+s)/t`.

1. *Second moments.* The covariance of `A` is `t - t² H_t`, and it lies between `t/(1+s)` and `t/(1-s)` (one test direction below, Brascamp-Lieb above). So `‖H_t‖ ≤ g/(1-s)`, and `<(J·A)²>` differs from `t|J|²` by at most `t² g |J|²/(1-s)`.
2. *First term.* `|1 - cos x - x²/2| ≤ x⁴/24` (Lean: `quartic`), and `<(J·A)⁴> ≤ 3 t² |J|⁴/(1-s)²` by Brascamp-Lieb. So the first term is `X - ½ t Σ w_J |J|² (J·b)²` up to `t² ( gβ/(2(1-s)) + δ/(8(1-s)²) )`.
3. *Variance, from above.* Brascamp-Lieb: `Var f ≤ t/(1-s) <|∇f|²>` with `∇f = Hess V b = H_0 b - N b`, where the averaged loss obeys `<N̄> ≤ ½ t β/(1-s)`. So `Var ≤ t|H_0 b|² + t² ( g³/(1-s) + 2gβ/(1-s)² )`.
4. *Variance, from below.* One test direction `h = H_0 b`: `Var f ≥ (h·<∇f>)²/(h·<Hess U> h)`, `U` the full exponent. So `Var ≥ t|h|² - t² ( gβ/(1-s) + g³ )` (Lean: `test_direction`).

Adding up is `second_order_bound` in Lean. Steps 1, 3 and 4 use the Brascamp-Lieb inequality and integration by parts, which are not in Lean here; the Lean statement takes their conclusions as hypotheses. ∎

It holds for either sign of the loop weights, so for spin 1/2 as well, where section 1 gives finite constants. The error has the right size, `t²`.

**Not covered:** orders three and up. The third truncated average brings in the gradient of the whole action, whose length grows with the volume; the inequality above controls lengths, and one needs instead that this gradient is bounded place by place. That is an estimate on the resolvent of the measure that we do not have. We know of no reason why it should fail.

## 3. The one-loop ceiling for spin 1/2

Claim to test: `H_t ≤ H_0`, that is `P ≤ X` for every background.

**Proved for a heavy strand.** For Wilson spin 1/2 there is `m_0(d)` so that for `m ≥ m_0`, in every box and for every `t` with `t g ≤ ½`, `P ≤ X` for every background.

*Why.* A variance is not negative, so `X - P ≥ Σ_J w_J (J·b)² (1 - <cos J·A>)`. Plaquettes carry a positive weight `w_1`, of order `m^-4`; all longer loops together are of order `m^-6`. A loop filled by `n` plaquettes satisfies `1 - cos(J·A) ≤ n Σ_p (1 - cos(A_p))`, `A_p` the flux through `p` (Lean: `one_sub_cos_sum_le`). So what the long loops take off is bounded by what the plaquettes give, at the same places (Lean: `long_loops_le_plaquettes`), provided the averages `u_p = <1 - cos A_p>` are comparable from place to place. They are: the density of `A_p` alone is log-concave with convexity between `(1-s)/(t|p|²)` and `(1+s)/(t|p|²)`, and `1/(2(d-1)) ≤ |p|² ≤ 1`, so for `s ≤ ½` the ratio of largest to smallest `u_p` is at most `3.47/(1 - exp(-1/(3(d-1))))`. ∎

The crude count (`heavy_mass.py`) gives `m_0 = 734, 6043, 20921` in 2, 3, 4 dimensions. This is far above any mass of interest. It shows that the ceiling is not an accident of small boxes, and nothing more.

**Open for a light strand.** No counterexample was found:

- all backgrounds, 35 pairs of box and mass, four couplings each (`uniform-output.txt`, Test 2): the ceiling holds in each;
- first order in `t`, boxes up to 12x12, 4x4x4 and 3x3x3x3, `m` from 0.01 to 2, 40 pairs (`slope-large-output.txt`, Test 3): the smallest eigenvalue of `X - P` at first order is positive in each. Relative to the largest one-loop value it shrinks as a light strand gets a larger box (0.015 on 12x12, `m` = 0.01), because that largest value grows.

The obstruction to a proof: long loops of spin 1/2 carry both signs, and for a light strand they are not small against the plaquettes. The statement is about the bare gap held fixed. With the observed gap held fixed it is a different statement, not studied here (qou-afb6).

## 4. Tests

Rules: `computations/probes/fine_structure_bound/uniform-rules.md`; Tests 1 and 2 were fixed before any run, Test 3 after seeing Tests 1 and 2 and before its own run. Test 1: 60 cases of the bound in section 2, no violation; the true error is between 0.5% and 34% of the bound.

## 5. Literature

The method is standard for log-concave lattice fields: Brascamp and Lieb, J. Funct. Anal. 22 (1976) 366-389, for the variance and moment bounds. A close relative for the dipole gas is J. G. Conlon and M. Dabkowski, "Extensions of the Brascamp-Lieb inequality and the dipole gas", [arXiv:2412.05122](https://arxiv.org/abs/2412.05122) (abstract read only); it treats dipole weights, not charged loops. One web search was made; no paper with the statement of section 2 or 3 was found, which is not evidence that none exists.

No measured value enters.
