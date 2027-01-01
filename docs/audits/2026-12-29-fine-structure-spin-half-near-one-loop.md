# One spin 1/2 strand near bare mass zero or below: how close to one loop (2026-12-29)

Follows `2026-12-29-fine-structure-spin-half-negative-mass.md` and uses its notation: Wilson fermions, `r = 1`, one strand, photon Gaussian of strength `t`, `V` sites, `D = 4` unless stated. `b` is a background that does not depend on time and has no time component. Compare the vacuum energies per site and time step

    e_t(b) = -lim (1/V) log Z_t(b),    Z_t(b) = E[det M(A+b)],    e_0(b) = -lim (1/V) log |det M(b)|,

`E` the average over the free photon, the limit first in the time length, then in the size of space (or an upper and a lower limit, if it is not known to exist, the same choice in every term; `b` is then a family of backgrounds, one for each size, and `μ` is the same for all of them). `e_0` is the one-loop energy: its second derivative in `b` is the one-loop response.

## 1. Outcome

**Result.** There are constants, independent of the volume, with

1. *Upper side.* `e_t(b) ≤ e_0(b) + C t` for every `m > -1`, every `b`, every `t`. `C` depends on `m` only, and is bounded for `|m| ≤ ½`, so `m = 0`, the critical mass of the free strand, is included.
2. *Lower side at a gap.* If `‖M(b)^{-1}‖ ≤ 1/μ`, then `e_t(b) ≥ e_0(b) - C(μ) t` for every `t`; `C(μ)` depends on `μ` and `m`. For `m > 0` there is always such a gap, `μ = m`. For `-1 < m < 0` there is one if `b` is weak at every plaquette, how weak depending on `m`.
3. *Lower side for all fields.* For `m > -1`, `|det M(A)| ≤ det M(0)` for every photon field `A`. Hence `e_t(b) ≥ e_0(0)` for every `b` and every `t`, without error term and without gap.

So for the energy a background costs, `Δ_t(b) = e_t(b) - e_t(0)`:

- `Δ_t(b) ≤ Δ_0(b) + C t` for every `b` and every `m > -1`: **the one-loop ceiling holds up to an error `C t`, through `m = 0`**;
- `Δ_t(b) ≥ -C t` for every `b` and every `m > -1`;
- `|Δ_t(b) - Δ_0(b)| ≤ C(μ) t` where `M(b)` has a gap `μ`, also at negative mass.

In terms of a response read off a background of field strength `ε` per site, `2Δ/ε²`, the error against the one-loop value at the same `ε` is `2Ct/ε²`, on both sides at a gap and for the ceiling in general. It is small once `ε` is large against `√t`, the size of the photon's own fluctuations.

**What this does not give.** The response `P` is the limit `ε → 0` at fixed `t`. Two functions of `ε` that differ by at most `Ct` can have different curvature at 0, so **`|P - X| ≤ C t` does not follow and stays open.** The constants are not computed; no number at `q₀` follows.

**Status.** By hand; the inequalities it rests on are tested numerically (section 5). Nothing here is in Lean.

**The sign plays no part.** For the lower side `|E det M| ≤ E|det M|` is enough: signs can only lower `Z`. For the upper side the positive time step replaces the probability law. So no splitting by flux sector was needed.

*Convention.* Space is periodic, fermions are antiperiodic along every axis. On every time slice the spatially constant part of the photon's space components is set to zero, and all total fluxes are zero; the angle along time is integrated uniformly. These conditions are local in time, so sections 3a and 3b of the previous note apply, and the photon alone is a set of oscillators with a Gaussian ground state. In the previous note the constant parts were integrated and the total fluxes summed; here `D-1` modes per slice and the flux sum are dropped.

## 2. Upper side

Notation of the previous note, sections 3a and 3b: `S(A) = det B · Γ(τ(A))`, `C = e^{-(t/2) q·Gq}`, `T_γ` the time step of the photon alone, `ρ` its largest eigenvalue, `g > 0` its normalised eigenvector. `C` acts on occupations and `T_γ` on fields, so they commute, and per time step

    Z_t(b) / Z_photon → λ_t/ρ,    λ_t = largest eigenvalue of R = (C ⊗ T_γ)^{1/2} S(A+b) (C ⊗ T_γ)^{1/2} on Q = 0.

Let `λ_0` be the largest eigenvalue of `S(b)`, with eigenvector `f`: all levels of `τ(b)` above 1 filled. Let `P` be the projector on these levels.

**Step 1, the filled sea is neutral.** There is a matrix `Γ_5'`, acting on spin only, that anticommutes with `γ_0` and all `γ_0γ_i`. It conjugates `τ(b)` to `τ(b)^{-1}`, so `P` to `1 - P`, and `P(x,x)` has trace equal to half the number of components: `⟨q_x⟩_f = 0` for every `b`. (If `τ(b)` has the eigenvalue 1, change `b` a little: both sides of the result are continuous in `b`, and `det(τ(b) - 1)` is analytic in `b` and not zero for a constant `b` in general position, so its zeros are nowhere dense.)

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

**Conclusion.** `Z_t(b) ≤ E|det M(A+b)|`. Under `E` the field strengths have covariance `t` times a projector, so for `4 C(μ) t ≤ 1` the average of `exp(ℓ + C(μ) ΣF²)` is at most `exp(C'(μ) t V)`: the determinant of the quadratic part gives `e^{CtV}`, the linear part `e^{t|ℓ|²}`. This is part 2 for small `t`. For larger `t` it holds with a larger constant: `|det M(A+b)| ≤ K^V`, and `|det M(b)| ≥ μ^{4V}` because all singular values of `M(b)` are at least `μ`, so `e_0(b) - e_t(b) ≤ log K + 4 log(1/μ)`, which is at most a constant times `t` in this range. The gap at `-1 < m < 0`: `|M(0)|² ≥ m²` in momentum space, and for weak `b` by Neuberger's bound. ∎

## 4. Lower side for all fields, through `m = 0`

**Claim.** For `m > -1`, `|det M(A)| ≤ det M(0)` for every `A` on the periodic box, of any sides.

*Why.* By section 3a of the previous note, with axis 0 as time,

    det M(A) = Tr[ S(A_0) G_0 S(A_1) G_1 … S(A_{N-1}) G_{N-1} ],

`A_s` the field on slice `s`, `S(A_s) ≥ 0`, and `G_s = e^{iθ_s·q}` unitary. Hölder's inequality for traces gives

    |det M(A)| ≤ Π_s ( Tr S(A_s)^N )^{1/N} = Π_s det M(A_s^{stat})^{1/N},

`A_s^{stat}` the field that repeats slice `s` at all times and vanishes on the links along axis 0. So it is enough to bound the determinant for fields that do not depend on `x_0` and have no component along it. Now call axis 1 time. The same step replaces such a field by fields that also do not depend on `x_1` and have no component along it, and it creates nothing along axis 0. After all `D` axes the field is zero. ∎

So `Z_t(b) ≤ E|det M(A+b)| ≤ det M(0)`, which is part 3. The bound `|Z_t(b)| ≤ det M(0)` holds also for a background that depends on time or has a time component; there `Z_t(b) > 0` is not known in general. For lattice Dirac fields a bound of this kind goes back to Brydges, Fröhlich and Seiler, by reflection positivity on boxes with even sides (Theorem 2.3 of the paper cited below, read in part); the argument above is short because the positive time step is at hand. For naive fermions the same reduction axis by axis, up to a surface term, is in Zin and Veitia (section 7).

At `b ≠ 0` and `m = 0` the two-sided comparison with `e_0(b)` is not proved: the field can produce modes at zero energy, and then the `u_x` of section 3 need not decay fast enough. Already at `b = 0`, `m = 0` they decay only like `|x|^{-(D-1)}`, and the sum in step 3 there grows like a logarithm of the volume for `D = 4`.

## 5. Tests

Rules written before the runs: `computations/probes/fine_structure_bound/near-one-loop-rules.md`; L5 to L7 were added later, each before its run. Output: `near-one-loop-output.txt`.

- L1, stability at `b = 0`: 2, 3 and 4 dimensions, `|m| ≤ ½`, rough and smooth fields. The largest ratio to `Σ F²` is negative in every case, as section 4 demands.
- L7, both steps of section 4, axis 0 as time: 504 random fields, 2 and 3 dimensions, `m` from -0.95 to 0.5, sides odd and even, no violation.
- L2, neutrality: half filling at every site to 14 digits, random fields, slices of 1, 2 and 3 dimensions.
- L3, step 4: with `±A` averaged the ratio to `Σ A_l²` stays level as the slice grows: 0.24, 0.23, 0.24 for `3³`, `4³`, `5³` at `m = -0.5`, less at larger `m`. For slices of one and two dimensions it still creeps up at `m = -0.5`: 1.19, 1.30, 1.33 and 1.15, 1.19, 1.26. These are maxima over six fields, three random and three long waves.
- L4, steps 2 and 3, exact in two dimensions, where there is no spatial photon: 96 cases, no violation; the bound is reached to 0.2% at small `t`.
- L5, stability around a wave `b`, `±A` averaged: ratio negative in every case, boxes up to `18²` and `6³`.
- L6, the comparison itself, three dimensions, sampled, `m` = 0.3, 0, -0.3, `t` = 0.1, 0.4: `[Δ_t(b) - Δ_0(b)]/t` per site is between -0.022 and 0.031. From `4³` to `6³` its size falls at `t = 0.1`; at `t = 0.4` it is level at `m = 0.3` and rises by about a quarter at `m = 0` (3 standard errors) and `m = -0.3` (1.5). Two sizes do not decide whether it stays bounded. This run removes only the overall constant mode of the photon, not one per slice. The sampling error of `Z` itself reaches 25% on `6³` at `m = -0.3`, so these last values are rough.

Four dimensions is tested only in L1, on boxes of side 3 and 4.

**Independent check.** A separate reader (another AI agent) rederived sections 1 to 3 and confirmed them after a repair of the convention. In the first version of section 4, a different and longer argument, it found a wrong step; the present section 4 replaces it. A second separate reader (also an AI agent) rederived section 4 and what follows from it in section 1, and found no wrong step. With its own code it tested the trace formula with each axis as time, and the bound on small boxes in 2, 3 and 4 dimensions for `m` down to -0.999, with total fluxes and holonomies: no violation. For `m` at -2 and below it found violations in two dimensions, so some lower limit on `m` is needed. With periodic fermions the bound fails too. It asked for the missing half sentence at large `t` in section 3 and for a fuller account of Zin and Veitia; both are in. That second reader's code is not kept here. No person has reviewed this.

## 6. What stays open

1. `|P - X| ≤ C t` uniformly in the volume, that is `ε → 0` first. Needed: control of the curvature in `ε`, for instance of the fourth derivative, uniformly in the volume. The transfer matrix gives signs of second derivatives, not sizes. Partly settled in `2026-12-29-fine-structure-spin-half-zero-field.md`: false at `m = 0`; at a gap, with time made continuous, a floor with error `C√t` holds.
2. The two-sided comparison at `m = 0` and `b ≠ 0`.
3. Explicit constants. Whether `C(μ) = 0` in the stability bound around a background.
4. Backgrounds that depend on time.

## 7. Literature

Peierls-Jensen bounds for the upper side and Schur complements for the lower side are standard tools. Combes-Thomas 1973 for decay, H. Neuberger, [hep-lat/9911004](https://arxiv.org/abs/hep-lat/9911004), for the gap at weak fields. D. Brydges, J. Fröhlich, E. Seiler, "On the construction of quantized gauge fields I", Ann. Phys. 121 (1979) 227-284, [preprint](https://repo-archives.ihes.fr/FONDS_IHES/I_Prepublications/FROHLICH/1978-1980/P_78_237/P_78_237_web.pdf), for the bound on partition functions in an external gauge field.

Closest recent work: P. Zin and A. Veitia, "Nonperturbative bounds on the ground-state energy of lattice QED", [arXiv:2611.27975](https://arxiv.org/abs/2611.27975), read in part (main argument and the dimensional reduction of the supplement). For naive fermions in Coulomb gauge, continuous time, it proves that in the limit of infinite volume no link configuration has a lower fermionic energy density than the trivial one. The proof cuts the lattice into layers, bounds a product of transfer matrices by their singular values, and removes one axis after the other, without reflection positivity and for sides of either parity. **Section 4 follows the same strategy, so the idea is not new here.** What differs: Wilson fermions, discrete time, a positive time step and antiperiodic fermions, which make the bound exact in every finite box; for their periodic naive fermions there are counterexamples in finite boxes. From their bound they get a ground state energy per site between `-C q²/a` and 0, measured from the expectation value in the Fock vacuum. Parts 1 and 3 at `b = 0`, `0 ≤ e_t(0) - e_0(0) ≤ C t`, are the analogue; the sign differs because here only the free photon and the free filled sea are subtracted, not the first-order terms. A comparison in a background was not found there; two searches were made in all.

No measured value enters.
