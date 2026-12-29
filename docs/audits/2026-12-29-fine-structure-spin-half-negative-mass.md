# Spin 1/2 at bare mass zero or negative (2026-12-29)

Follows `2026-12-29-fine-structure-spin-half-small-mass.md`, whose proof stops where a determinant can vanish. Wilson fermions with `r = 1` in `D` dimensions, bare mass `m`, photon Gaussian of strength `t = 4πα`, background `b` measured by its field strength, `|b|² = Σ_p F_p(b)²`, and

    Z(ε) = E[ det M(A + εb) ],    P(b) = -(log Z)''(0),

`E` the average over the free photon. This makes sense whenever `Z(0) ≠ 0`; no logarithm of a determinant is needed. For `m > -1` that is so in every box with an open or periodic axis called time (sections 3b, 3f). Spinors are the usual ones in even `D` and doubled ones in odd `D`, so that `det M` is real and a charge conjugation exists. The observed strength is `t_obs = t (1 - t P)`.

## Outcome

| question | answer | status |
|---|---|---|
| Can the determinant vanish at `m = 0`? | No, in no open box. At `m < 0` only once the box is long enough (section 1). | by hand |
| Are the bad fields rare, uniformly in the volume? | No. In open squares 48% and 56% of the fields have `det M < 0` at `m = -0.5`, `t` = 0.1 and 0.3, side 20. | computed |
| Do bad fields exist in four dimensions? | Yes: side 5, `m = -0.95`, constant field `F_12 = F_34 = 0.6`. | computed |
| Does `|P - D_t| ≤ 3sg/(1-s)` extend? | No. `D_t` is not a finite number once the determinant changes sign in an open box, for `b` outside a hyperplane. | by hand |
| What holds instead, for one strand and every `m > -1`? | Floor `P ≥ 0`: every background that is a potential on the links along a periodic time axis. Ceiling `P ≤ 1/t`: every background at rest along a periodic axis and without component along it; it has content only for `D ≥ 3`. Every order, every volume, every `t`. | by hand, core of the floor in Lean |
| Do two equal strands help? | The same bounds hold for them. They do not rescue `D_t`. | by hand |

Both bounds together, `0 ≤ t_obs ≤ t`, are proved for `D ≥ 3` and backgrounds `f(x_0) e_i`, axis 0 and one more axis periodic, axis `i` open: there the photon only screens the charge. The new bound is much weaker than the old one in size: it does not say that `P` is close to one loop.

## 1. Where the determinant can vanish

**No bad field in a short box.** In an open box with sides `L_μ`, `det M(A) > 0` for every `A` if

    m > - Σ_μ (1 - cos(π/(L_μ+1))).

*Why.* The hermitian part of `M(A)` is `m + D - ½ Σ_μ (T_μ + T_μ†)`, `T_μ` the covariant step along `μ`. Along one axis the box is a set of open lines, on each of which the field is removed by a gauge transformation, so `½(T_μ + T_μ†)` has norm `cos(π/(L_μ+1))`. So the hermitian part is positive and no eigenvalue is zero. `det M` is real (`γ_5 M γ_5 = M†`), has no zero on the path `m → ∞`, so it is positive. ∎

In particular `m = 0` is safe in every finite open box, but the margin closes like `L^-2`.

**Bad fields are not rare in long open boxes, once `m` is clearly negative.** Fraction of photon fields with `det M < 0`, two dimensions, open squares (`negative-mass-sign-output.txt`):

| `m`, `t` | side 8 | 12 | 16 | 20 |
|---|---|---|---|---|
| -0.2, 0.1 | 0 | 0.02 | 0.19 | 0.44 |
| -0.5, 0.1 | 0.06 | 0.26 | 0.48 | 0.48 |
| -0.5, 0.3 | 0.24 | 0.45 | 0.52 | 0.56 |

100 fields at side 20, so about ±0.05. At `m = -0.05` none was found up to side 20, at `m = -0.1` at most 0.08, and at `t = 0.03` the fractions at side 20 are 0.11 and 0.24 for `m = -0.2` and `-0.5`. A likely reason, not proved: at `m < 0` an open box carries modes along its edge with level spacing `1/L`, and the flux through the box moves them across zero.

**On periodic squares the sign follows the total flux of the photon.** That flux is `2πn`, and all integers `n` occur (convention of section 3). At `m = -0.5` and `t` = 0.01, 0.1, 0.3, sides 8, 12, 16, every sampled field with `n` = 1 or 3 has `det M < 0`, and none or almost none with `n` = 0, 2, 4 (`negative-mass-flux-sectors-output.txt`). Weighted over `n` the bad fraction at side 16 is 0.46 for `t = 0.1` and 0.50 for `t = 0.3`. Again nothing was found at `m = -0.05`. This fits the index theorem, by which each unit of flux carries one real mode of the Wilson operator; that is a comparison, not used in a proof. So the sign is not carried by rare local events only. Within `n = 0` bad fields are few: 0.025 and 0.04 at `m = -0.2`, `t = 0.3`, sides 16 and 20, and none in the other cases of the first run.

For fields weak at every plaquette there is a gap also at `-2 < m < 0`, on a box without edges (Neuberger; Hernández, Jansen, Lüscher). That could be the starting point of an expansion in which places with strong fields are rare and dilute; see section 5.

## 2. Why the old statement cannot extend

`D_t(b)` is the free average of `b·Hess(-log|det M|) b = (∂_b det/det)² - ∂_b² det/det`.

**Claim.** In an open box, if `det M` takes both signs, then for all `b` outside a hyperplane and every `t > 0` the positive part of this integrand has infinite average. So `D_t(b)` is not a finite number: it is `+∞` if the negative part has a finite average, and undefined otherwise.

*Why.* `det M` is real analytic in `A`. As it changes sign, its zero set contains a smooth piece of codimension one near which `det M = x^k u`, `x` a coordinate with non-zero gradient, `u ≠ 0`, `k` odd. At a point `p` of it, for `b·∇x(p) ≠ 0`, that is for `∂_b x ≠ 0`, the integrand is `k (∂_b x)²/x²` up to `O(1/|x|)`, which is not integrable, and the photon density is positive there. ∎

In a periodic box fields of different total flux are not connected, so the sign can differ without a zero in between. The claim holds there if `det M` changes sign inside one flux sector and its gradient at the zero is not only along the angles.

`P` stays finite for `m > -1`. So the target of the comparison is lost, not only its proof. With two strands the weight `det²` is a law, but `D_t` is only doubled, hence not finite either; and the law is split by the zero set, so it is not log-concave. The same obstruction stands.

## 3. The bound that holds

**Result.** Let `m > -1`, any number of equal strands, one included, and any `t > 0`.

1. *Floor.* Let axis 0 be periodic with `N` steps and each space axis open or periodic. Then `Z(0) > 0`, and `P(b) ≥ 0` for every background that is a potential `a_s(x)` on the links along axis 0, with any dependence on `s` and `x`. This includes `b = f(s) e_i` along an open axis `i`.
2. *Frequency.* For `a_s(x) = cos(ks) h(x)` and `|b| = 1`, `P` does not rise and `P · (2 - 2 cos k)` does not fall as `|k|` runs over the multiples of `2π/N` up to `π`. So `t_obs` never falls with the frequency.
3. *Ceiling.* `P(b) ≤ 1/t` for `|b| = 1` and every `b` that does not depend on the position along some periodic axis `a` and has no component along it. For `D = 2` such a `b` has no field strength.

For `D ≥ 3` both sides hold in one box, axes 0 and `a` periodic and the rest open, for `b = f(x_0) e_i`: `0 ≤ P ≤ 1/t`.

*Convention.* Fermions are antiperiodic along periodic axes. Constant parts of the photon along periodic axes are angles, integrated uniformly, and the photon's total flux through a periodic pair of axes runs over `2πℤ`. Then the integral is the same trace whichever periodic axis is called time; without the average over the angles it is not.

### 3a. One time step of the strand is a positive operator

Write `γ_0 = diag(1,-1)`, `ψ = (u,v)`, and on one time slice

    B = m + D - ½ Σ_i (T_i + T_i†),    c = ½ Σ_i σ_i (T_i - T_i†),

`σ_i` the upper right block of `γ_i`, sums over the `D-1` space axes. `M ψ = 0` reads, with no field along time,

    B u_s + c v_s = u_{s-1},    B v_s - c† u_s = v_{s+1},

so `(u_{s-1}, v_s) ↦ (u_s, v_{s+1})` is the matrix

    τ = [ B⁻¹ , -B⁻¹c ; -c†B⁻¹ , B + c†B⁻¹c ] = [ 1, 0 ; -c†, 1 ] · diag(B⁻¹, B) · [ 1, -c ; 0, 1 ].

Since `‖½(T_i + T_i†)‖ ≤ 1`, `B ≥ m + 1 > 0` for **every** field. So `τ` is of the form `K† K` with `K` invertible, hence positive. Eliminating the blocks gives

    det M = Π_s det B_s · Tr[ Π_s Γ(τ_s) e^{iθ_s·q} ],

`Γ` the action on the space of all occupations, `θ_s(x)` the photon on the time links, `q_x` the occupation number at `x` minus half the number of components. `S(A) = det B · Γ(τ(A))` is a positive operator for each spatial field `A`. This is Lüscher's construction; his condition on the hopping parameter is `m > -1` in four dimensions. For several strands take tensor products.

### 3b. One time step of the photon is a positive operator

Fix the gauge `θ_s(x_0) = 0` at one site on every step but the last. What is left there is the angle `φ` along time, which no gauge transformation removes. On each slice take `A_s` divergence-free. The gauge transformations that do this shift `θ_s`, and `S(A + ∇λ) = e^{iλ·q} S(A) e^{-iλ·q}`. The electric energy splits orthogonally, `|A_{s+1} - A_s - ∇θ_s|² = |A_{s+1} - A_s|² + |∇θ_s|²`, so the integral over the time links gives

    K = e^{tΔ/2} ⊗ C,    C = ∫ e^{-|∇θ|²/2t} e^{iθ·q} dθ = const · e^{-(t/2) q·G q},

`G ≥ 0` the Green function of the slice, zero at `x_0`. Both factors are positive. The integral over `φ` gives `Π_0`, the projector on total charge `Q = Σ q_x = 0`. With the magnetic weight `W(A) = e^{-|F(A)|²/2t}`,

    Z(0) = const · Tr[ Π_0 (K S W)^N ],    const > 0.

`Q` commutes with every operator here and below, so from now on everything is restricted to `Q = 0`, a space that is not zero.

If space has a periodic axis `a`, the angle `h` along it is a further coordinate and wave functions obey `ψ(h + 2π) = U ψ(h)`, `U` the large gauge transformation, a function of `q`. All operators respect this. With several periodic space axes the slice carries integer total fluxes, which do not change in time; `W` makes the sum over them converge.

`K` commutes with functions of `q`, and `S` and `W` with functions of `A`. Put `T = K^{1/2} S W K^{1/2} ≥ 0` and `T' = (SW)^{1/2} K (SW)^{1/2} ≥ 0`. Factors that are functions of `q` can be placed between copies of `T`, functions of `A` between copies of `T'`. `S(A)` is bounded uniformly in `A`, `W` is Gaussian in the fluxes and the angles are compact, so the continuous kernel of `T'` has a finite integral over the diagonal. A positive operator with such a kernel is trace class. Both are injective, so `Z(0) = const · Tr T^N > 0`.

### 3c. Floor and frequency

As `det M` is real, so is `Z(ε)`, and `P` is the real part of any expression for it. A potential `ε a_s` on the time links multiplies step `s` by `e^{iε X_s}`, `X_s = Σ_x a_s(x) q_x`, a bounded self-adjoint operator that commutes with `K`. Charge conjugation, `b → -b`, removes the first derivative, so

    P = (1/Z) Σ_{s,s'} Tr( T^{N-|s-s'|} X_s T^{|s-s'|} X_{s'} ),    |s-s'| = 0 … N-1,

up to the order of `X_s` and `X_{s'}`; the two orders give complex conjugates, so the real part does not see it.

In the eigenbasis of `T`, eigenvalues `w_i ≥ 0`, Fourier transform in `s`: with `X_k = Σ_s e^{iks} X_s`, `z = e^{ik}`,

    P = (1/2NZ) Σ_k Σ_ij |⟨i|X_k|j⟩|² (w_i^N - w_j^N)(w_i² - w_j²) / |w_i - w_j z|²  ≥ 0,

because `w^N` and `w²` are both increasing. Where the denominator vanishes the summand is its limit `2N w_i^N ≥ 0`. For `a_s = cos(ks) h` only `±k` occur, `|w_i - w_j z|² = w_i² + w_j² - 2 w_i w_j cos k`; this rises with `|k|`, and `(2 - 2cos k)/|w_i - w_j z|²` rises too, since `w_i² + w_j² ≥ 2 w_i w_j`. The factor from `cos²` summed over `s` is the same for `P` and `|b|²`, except that at `k = π` both double. This gives 2.

For `b = f(s) e_i` along an open axis, a gauge transformation turns `b` into the potential `a_s(x) = (f_s - f_{s+1}) x_i` up to sign, with the same field strength. It is a proper one: `f_s x_i` is periodic in `s`, and `Σ_s a_s = 0`, so the angle along time is unchanged. ∎

### 3d. Ceiling

A background on a periodic box is a periodic potential, so its total fluxes vanish and the shift `A → A + εb` respects the flux sectors and the uniform angles: `Z(ε) = ∫ e^{-|A - εb|²/2t} det M(A) dA / ∫ e^{-|A|²/2t} dA`, `|·|` the field strength. So

    P = |b|²/t - (1/t²) ⟨ (Σ_p F_p(A) F_p(b))² ⟩,

`⟨·⟩` the signed average with weight `det M`. Take `a` as the time axis. The background has only fluxes inside a slice, the same on every slice, so the sum is `Σ_s Y_s` with one multiplication operator `Y`, a real function of the slice field. `Y` is linear in the fluxes, so it is unbounded, but `Y W^{1/2}` is bounded, and `(SW)^{1/2} = S^{1/2} W^{1/2}`; so the traces below converge. Hence the average is `(1/Z) N Σ_{n=0}^{N-1} Tr(T'^{N-n} Y T'^n Y) ≥ 0`, each term being a sum of `w_i^{N-n} w_j^n |⟨i|Y|j⟩|²`. ∎

This is the place where a probability law would give the ceiling for every `b` at once, the average of a square. For one strand the positive operator replaces it.

### 3e. In Lean

`QOU/StandardModel/PositiveTransferResponse.lean`, no sorry, no cosines and no limits. Over any commutative ring: `wave_sum` and `pair_sum` (the sum over time). Over any linearly ordered one: `response_nonneg` (floor), `response_antitone` and `response_mul_monotone` (frequency), all for `a_s = cos(ks) h` and finitely many levels. **Not in Lean:** sections 1 and 2, the construction of `T` in 3a and 3b, the passage to infinitely many levels (`T` is trace class and `X_s` bounded, so the sums converge absolutely), general `a_s`, the ceiling, and 3f.

### 3f. Time axis open

For `m > -1` also `Z(0) > 0` when the time axis is open. The end slices fix the vector `v` with all lower components filled and all upper ones empty. It is constant in `A` and has `q_x = 0` at every site, so `U v = v` and it is allowed also when space axes are periodic. The vector `v' = (SW)^{1/2} v` is square integrable and not zero, and `Z(0) = const · ⟨v', T'^{N-1} v'⟩ > 0`, since `T'` is positive and injective. Hence `P` is finite in open boxes too. The floor and the ceiling are not proved there.

## 4. Tests

Rules written before the runs: `computations/probes/fine_structure_bound/negative-mass-rules.md`. N6 to N9 were added later. For N8 and N9 a checker had seen the effect before the rule was written.

- N3: `Z` from the many-body matrices agrees with a direct photon average of `det M`, angle along time included, to 13 digits (3 steps, 2 sites, `m = -0.5` and `0.3`). This tests 3a, `C` and `Π_0`.
- N2 and N5: floor and frequency, two dimensions, exact matrices, space of 2 to 5 sites, 4, 9 and 24 steps, `m` from -0.95 to 0.5, `t` from 0.01 to 5; one strand and two. 576 cases, no violation. At `m = -1.2` and `-1.45` the matrix does get negative eigenvalues in some of these boxes; the claims still held there, so this test does not show that `m > -1` is needed.
- N7: N2 covers weights of both signs. On its cylinder with 5 sites and 24 steps 36% of 2000 sampled fields have `det M < 0` at `m = -0.7`, `t = 0.1`, and the sampled `Z` is 1.01 ± 0.06 of the exact one. At `t = 1` it is 49% (`m = -0.7`) and 42% (`m = -0.5`); there the signs cancel so much that sampling gives no useful `Z`.
- N4: three dimensions, `3 × 3 × 2`, sampled: `0 ≤ P ≤ 1/t` for a wave (15 cases) and `P ≥ 0` for a random potential along time (15 cases), no violation, `t P` below 0.12. The doubled spinors make `det M` the square of a modulus, so this is a test with a positive weight only.
- N8: the ceiling with two-component spinors in three dimensions, whose determinant is complex: 16 cases, boxes `3 × 4 × 4` and `4 × 7 × 7`, no violation, `t P` below 0.13. The weight is only mildly non-positive: the average phase is at least 0.90. The ceiling proof covers this case: it does not use that `det M` is real, the positive operators of 3a and 3b exist for these spinors too, and `σ_2 σ_i σ_2 = -σ_iᵀ` gives `det M(-A) = det M(A)`, hence `Z'(0) = 0`. **There is no test of the ceiling with a strongly cancelling weight, and none in four dimensions.**

**Independent check.** A separate reader (another AI agent) rederived sections 1 to 3 and confirmed the core: 3a numerically in 2, 3 and 4 dimensions, the formula of 3c on random matrices. It found one error, now corrected: the first version set the angle along time to zero instead of integrating it, in the text and in N2, N3, N5, N7. Its other corrections, on the limits of the claims, on N4, on convergence and on 3f, are worked in. A second reader (a third AI agent) checked the corrected text and confirmed the bound, among other things by computing `Z` on a two-dimensional torus as a trace along either axis, equal to 15 digits. It found that the first text wrongly called bad fields rare on periodic squares, and that some claims were stated too widely; both are corrected, and N9 reproduces the first point. Neither reader compiled the Lean file. No person has reviewed this.

## 5. What stays open

1. **A small error at `m ≤ 0`.** Wanted: `|P - (something explicit)| ≤ C(m,D) t` in every volume. `D_t` cannot be the explicit term once the sign changes. Its replacement would have to handle the sign that goes with the total flux (section 1) and, besides, treat strong local fields as rare insertions in a gapped background, with signed activities. The photon is massless and its field correlations fall only like `|x|^{-D}`, so a plain cluster expansion does not converge by absolute values; a multi-scale one is needed. Not attempted.
2. **At `m = 0`** the determinant is positive and `D_t` is finite in each open box, but no bound on the error uniform in the volume is known: the supremum `G` of the earlier note grows with the box.
3. A ceiling sharper than `1/t`, and backgrounds that move along every axis.
4. `m ≤ -1`.

## 6. Literature

- M. Lüscher, Commun. Math. Phys. 54 (1977) 283-292: the positive transfer matrix. K. Osterwalder and E. Seiler, Ann. Phys. 110 (1978) 440-471: reflection positivity with Wilson fermions. Both cited from memory; the construction used here is written out above.
- H. Neuberger, [hep-lat/9911004](https://arxiv.org/abs/hep-lat/9911004), and P. Hernández, K. Jansen, M. Lüscher, [hep-lat/9808010](https://arxiv.org/abs/hep-lat/9808010): the gap of the Wilson operator for weak fields.
- W. Bardeen, A. Duncan, E. Eichten, H. Thacker, [hep-lat/9705002](https://arxiv.org/abs/hep-lat/9705002): real modes and exceptional configurations in two-dimensional electrodynamics.
- That positivity makes the photon screen the charge is textbook in the continuum (spectral representation of the photon propagator). One search was made for the lattice statement of section 3 with Wilson fermions and a signed determinant; it was not found, which is not evidence that it is new. The papers above were found by search and not read in full.

No measured value enters.
