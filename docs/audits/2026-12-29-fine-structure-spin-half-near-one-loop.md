# One spin 1/2 strand near bare mass zero or below: how close to one loop (2026-12-29)

Follows `2026-12-29-fine-structure-spin-half-negative-mass.md` and uses its notation: Wilson fermions, `r = 1`, one strand, photon Gaussian of strength `t`, `V` sites, `D = 4` unless stated. `b` is a background that does not depend on time and has no time component. Compare the vacuum energies per site and time step

    e_t(b) = -lim (1/V) log Z_t(b),    Z_t(b) = E[det M(A+b)],    e_0(b) = -lim (1/V) log |det M(b)|,

`E` the average over the free photon, the limit first in the time length, then in the size of space (or an upper and a lower limit, if it is not known to exist). `e_0` is the one-loop energy: its second derivative in `b` is the one-loop response.

## 1. Outcome

**Result.** There are constants, independent of the volume, with

1. *Upper side.* `e_t(b) ≤ e_0(b) + C t` for every `m > -1`, every `b`, every `t`. `C` depends on `m` only, and is bounded for `|m| ≤ ½`.
2. *Lower side at a gap.* If `‖M(b)^{-1}‖ ≤ 1/μ`, then `e_t(b) ≥ e_0(b) - C(μ) t` for `t ≤ t_0(μ)`. For `-1 < m < 0` and `b` weak at every plaquette there is such a gap.
3. *Lower side at zero field.* `e_t(0) ≥ e_0(0) - C t` for `t ≤ t_0`, with `C`, `t_0` the same for all `|m| ≤ ½`, **the point `m = 0` without gap included**.

So for the energy a background costs, `Δ_t(b) = e_t(b) - e_t(0)`:

- `Δ_t(b) ≤ Δ_0(b) + C t` for every `b` and all `|m| ≤ ½`: **the one-loop ceiling holds up to an error `C t`, through the critical mass**;
- `|Δ_t(b) - Δ_0(b)| ≤ C(μ) t` where `M(b)` has a gap `μ`, also at negative mass.

In terms of a response read off a background of field strength `ε` per site, `2Δ/ε²`, the error is `2Ct/ε²`. It is small once `ε` is large against `√t`, the size of the photon's own fluctuations.

**What this does not give.** The response `P` is the limit `ε → 0` at fixed `t`. Two functions of `ε` that differ by at most `Ct` can have different curvature at 0, so **`|P - X| ≤ C t` does not follow and stays open.** The constants are not computed; no number at `q₀` follows.

**Status.** By hand; the inequalities it rests on are tested numerically (section 5). Nothing here is in Lean.

**The sign plays no part.** For the lower side `|E det M| ≤ E|det M|` is enough: signs can only lower `Z`. For the upper side the positive time step replaces the probability law. So no splitting by flux sector was needed.

*Convention.* Space is periodic. The constant modes of the photon and its total fluxes are removed, except for the uniform angle along time. In earlier notes they were integrated; this affects one mode per direction.

## 2. Upper side

Notation of the previous note, sections 3a and 3b: `S(A) = det B · Γ(τ(A))`, `C = e^{-(t/2) q·Gq}`, `T_γ` the time step of the photon alone, `ρ` its largest eigenvalue, `g > 0` its normalised eigenvector. `C` acts on occupations and `T_γ` on fields, so they commute, and per time step

    Z_t(b) / Z_photon → λ_t/ρ,    λ_t = largest eigenvalue of R = (C ⊗ T_γ)^{1/2} S(A+b) (C ⊗ T_γ)^{1/2} on Q = 0.

Let `λ_0` be the largest eigenvalue of `S(b)`, with eigenvector `f`: all levels of `τ(b)` above 1 filled. Let `P` be the projector on these levels.

**Step 1, the filled sea is neutral.** There is a matrix `Γ_5'`, acting on spin only, that anticommutes with `γ_0` and all `γ_0γ_i`. It conjugates `τ(b)` to `τ(b)^{-1}`, so `P` to `1 - P`, and `P(x,x)` has trace equal to half the number of components: `⟨q_x⟩_f = 0` for every `b`. (If `τ(b)` has the eigenvalue 1, change `b` a little; both sides of the result are continuous in `b`.)

**Step 2, trial vector.** `λ_t ≥ ⟨f⊗g, R f⊗g⟩ = ρ ∫ g(A)² ⟨h, S(A+b) h⟩ dA`, `h = C^{1/2} f`. By Cauchy-Schwarz

    ⟨h, S h⟩ ≥ ⟨f, C^{1/2} f⟩² / ⟨f, S^{-1} f⟩.

**Step 3, the charges.** By Jensen `⟨f, C^{1/2} f⟩² ≥ exp(-(t/2) ⟨q·Gq⟩_f)`. The total charge is zero, so `G` may be replaced by minus half the effective resistance `R(x,y)` between sites. For the filled state `⟨q_x q_y⟩ = -tr|P(x,y)|²` at `x ≠ y`. Hence

    ⟨q·Gq⟩_f = ½ Σ_{x≠y} R(x,y) tr|P(x,y)|² ≤ ½ R_max Σ_x tr P(x,x) = R_max V_s,

`V_s` the number of sites of a slice, four components. In three space dimensions `R_max` is bounded for all sizes. No gap is used: `P² = P` bounds the sum.

**Step 4, the spatial photon.** `⟨f, S(A+b)^{-1} f⟩ = det B(A+b)^{-1} det(P τ(A+b)^{-1} P)`, the second determinant on the range of `P`. `log det` is concave, and `P` commutes with `τ(b)`, so

    log det(P τ(A+b)^{-1} P) ≤ log det(P τ(b)^{-1} P) + tr( P τ(b) [τ(A+b)^{-1} - τ(b)^{-1}] ).

`B ≥ m+1` is bounded below and all other operators are bounded, so `τ^{-1}` and `log det B` are smooth functions of the link variables: up to terms linear in `A` they change by at most `C Σ_l A_l²` over the links of the slice. So `log⟨f, S(A+b)^{-1} f⟩ ≤ -log λ_0 + ℓ(A) + C Σ_l A_l²`, `ℓ` linear.

**Step 5.** By Jensen for `g²`, which is even in `A`, `ℓ` drops out. In the divergence-free gauge the variance of `A_l` under `g²` is at most `C t` in every volume, since `∫ d⁴k/k̂²` converges. Together `-log(λ_t/ρ) ≤ -log λ_0 + C t V_s`. As `|det M(b)|` grows like `λ_0` per time step, this is part 1. ∎

For `D = 3` the slice has two dimensions, `R_max` grows like the logarithm of its size, and step 3 costs `C t log L` per site.

## 3. Lower side at a gap

**Stability.** Let `H(A) = M(A)†M(A)`, so `log|det M| = ½ log det H`. If `H(b) ≥ μ²`,

    log|det M(b+A)| ≤ log|det M(b)| + ℓ(F) + C(μ) Σ_p F_p(A)² + (boundary error),

`ℓ` linear in the field strengths with `|ℓ|² ≤ C(μ) V`.

*Why.* Order the sites. Then `det H = Π_x det s(x)`, `s(x)` the 4x4 Schur complement of `x` against all earlier sites, and as a form

    s(x) = min over u of ⟨u, H u⟩,  u = 1 at x, supported on x and earlier sites.

1. Any trial `u` gives an upper bound for `s(x)` at the field `b+A`. Take the minimiser `u_x` at `b`. The restriction of `H(b)` to earlier sites is at least `μ²` and has finite range, so `|u_x(y)| ≤ C e^{-c|x-y|}` (Combes-Thomas).
2. Before inserting `u_x`, change the gauge of `A` to one centred at `x`: along coordinate paths, `|A_l|` is at most the sum of `|F_p|` over at most `D·r` plaquettes, `r` the distance of `l` from `x`. This is allowed because `det s(x)` is gauge invariant. Cut `u_x` at a third of the box; the error is exponentially small.
3. `⟨u_x, H(b+A) u_x⟩ = ‖M(b+A) u_x‖²` differs from its value at `b` by a term linear in `A` and at most `C Σ_l A_l² |u_x|²` near `l`. Take `log det` of both sides, use concavity and `s(x) ≥ μ²`, and sum over `x`. The coefficient of `F_p²` is a sum over distances of `r² |u|²`, and converges. ∎

**Conclusion.** `Z_t(b) ≤ E|det M(A+b)|`. Under `E` the field strengths have covariance `t` times a projector, so for `4 C(μ) t ≤ 1` the average of `exp(ℓ + C(μ) ΣF²)` is at most `exp(C'(μ) t V)`: the determinant of the quadratic part gives `e^{CtV}`, the linear part `e^{t|ℓ|²}`. This is part 2. The gap at `-1 < m < 0`: `|M(0)|² ≥ m²` in momentum space, and for weak `b` by Neuberger's bound. ∎

## 4. Lower side at zero field, through `m = 0`

At `b = 0` only the decay of `u_x` has to be replaced. In momentum space `M(0)†M(0)` is a number,

    H(p) = (w+1)² + 1 + σ² - 2(w+1) cos p_0,    w = m + Σ_i (1 - cos p_i),    σ² = Σ_i sin² p_i,

of degree one in `cos p_0`. So `H = κ |1 - ζ e^{ip_0}|²`, `ζ < 1` the smaller root of `ζ + 1/ζ = ((w+1)² + 1 + σ²)/(w+1)`, `κ = (w+1)/ζ`. Order the sites by time, then lexicographically in space. The best `u` against all earlier slices reaches back one slice only, with kernel `ζ`; inside the slice it is the inverse of the lexicographic factor of `κ`.

1. The discriminant is `(w² + σ²)((w+2)² + σ²)`. For `|m| ≤ ½` it vanishes only at `p = 0`, `m = 0`, so `ζ` and `log κ` are smooth functions of `p` and of a root that behaves like `√(m² + |p|²)`. Their Fourier coefficients in `d = D-1` dimensions are at most `C |x|^{-(d+1)}`, uniformly in `|m| ≤ ½`.
2. The lexicographic factor is the exponential of half the Fourier series of `log κ`. Cutting the series keeps the bound, and coefficients bounded by `C|x|^{-(d+1)}` are closed under products and exponentials. So `|u_x(y)| ≤ C |x-y|^{-(d+1)}` for the full `u_x`.
3. `Σ_y |x-y|² |u_x(y)|²` converges, since `r² r^{-2(d+1)} r^{d-1}` is integrable at infinity. This sum is all that section 3 needs. `s(x)` is bounded below by the geometric mean of `κ`. The cut at a third of the box costs a power of its size, which vanishes in the limit. ∎

At `b ≠ 0` and `m = 0` the lower side is not proved: the field can produce modes at zero energy, and then `u_x` need not decay fast enough.

## 5. Tests

Rules written before the runs: `computations/probes/fine_structure_bound/near-one-loop-rules.md`; L5 and L6 were added after L1 to L4. Output: `near-one-loop-output.txt`.

- L1, stability at `b = 0`: 2, 3 and 4 dimensions, `|m| ≤ ½`, rough and smooth fields. The largest ratio to `Σ F²` is negative in every case: `|det M(A)| < |det M(0)|` for all sampled fields (total flux zero). So the constant may well be zero. That would be a diamagnetic inequality; it is not proved or looked up here.
- L2, neutrality: half filling at every site to 14 digits, random fields, slices of 1, 2 and 3 dimensions.
- L3, step 4: with `±A` averaged the ratio to `Σ A_l²` stays level as the slice grows: 0.24, 0.23, 0.24 for `3³`, `4³`, `5³` at `m = -0.5`, less at larger `m`.
- L4, steps 2 and 3, exact in two dimensions, where there is no spatial photon: 96 cases, no violation; the bound is reached to 0.2% at small `t`.
- L5, stability around a wave `b`, `±A` averaged: ratio negative in every case, boxes up to `18²` and `6³`.
- L6, the comparison itself, three dimensions, sampled, `m` = 0.3, 0, -0.3, `t` = 0.1, 0.4: `[Δ_t(b) - Δ_0(b)]/t` per site is between -0.022 and 0.031, and not larger on `6³` than on `4³`. The sampling error of `Z` itself reaches 25% on `6³` at `m = -0.3`, so these last values are rough.

Four dimensions is tested only in L1, on boxes of side 3 and 4.

## 6. What stays open

1. `|P - X| ≤ C t` uniformly in the volume, that is `ε → 0` first. Needed: control of the curvature in `ε`, for instance of the fourth derivative, uniformly in the volume. The transfer matrix gives signs of second derivatives, not sizes.
2. The two-sided comparison at `m = 0` and `b ≠ 0`.
3. Explicit constants. Whether `C = 0` in the stability bound.
4. Backgrounds that depend on time.

## 7. Literature

Peierls-Jensen bounds for the upper side and Schur complements for the lower side are standard tools. Combes-Thomas 1973 for decay, H. Neuberger, [hep-lat/9911004](https://arxiv.org/abs/hep-lat/9911004), for the gap at weak fields. Diamagnetic inequalities for lattice fermion determinants are discussed by D. Brydges, J. Fröhlich and E. Seiler, Ann. Phys. 121 (1979) 227-284; cited from memory, and to be checked against L1. No search was made for the comparison of section 1 itself.

No measured value enters.
