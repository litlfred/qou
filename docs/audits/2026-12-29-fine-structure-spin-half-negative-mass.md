# Spin 1/2 at bare mass zero or negative (2026-12-29)

Follows `2026-12-29-fine-structure-spin-half-small-mass.md`, whose proof stops where a determinant can vanish. Wilson fermions with `r = 1` in `D` dimensions, bare mass `m`, photon Gaussian of strength `t = 4πα`, background `b` measured by its field strength, `|b|² = Σ_p F_p(b)²`, and

    Z(ε) = E[ det M(A + εb) ],    P(b) = -(log Z)''(0),

`E` the average over the free photon. This makes sense whenever `Z(0) ≠ 0`; no logarithm of a determinant is needed. The observed strength is `t_obs = t (1 - t P)`.

## Outcome

| question | answer | status |
|---|---|---|
| Can the determinant vanish at `m = 0`? | No, in no open box. At `m < 0` only once the box is long enough (section 1). | by hand |
| Are the bad fields rare, uniformly in the volume? | No. In open squares about half the fields have `det M < 0` once the side is 16 to 20. | computed |
| Do bad fields exist in four dimensions? | Yes: side 5, `m = -0.95`, constant field `F_12 = F_34 = 0.6`. | computed |
| Does `|P - D_t| ≤ 3sg/(1-s)` extend? | No. `D_t` is infinite as soon as the determinant changes sign. | by hand |
| What holds instead, for one strand and every `m > -1`? | `0 ≤ P` for every electric background, `P ≤ 1/t` for every background at rest along an axis; every order, every volume, every `t`. | by hand, core in Lean |
| Do two equal strands help? | The same bound holds for them. They do not rescue `D_t`. | by hand |

So the photon only ever screens the charge: `0 ≤ t_obs ≤ t`. The lower side `P ≥ 0` was open for spin 1/2 at every mass. The new bound is much weaker than the old one in size: it does not say that `P` is close to one loop.

## 1. Where the determinant can vanish

**No bad field in a short box.** In an open box with sides `L_μ`, `det M(A) > 0` for every `A` if

    m > - Σ_μ (1 - cos(π/(L_μ+1))).

*Why.* The hermitian part of `M(A)` is `m + D - ½ Σ_μ (T_μ + T_μ†)`, `T_μ` the covariant step along `μ`. Along one axis the box is a set of open lines, on each of which the field is removed by a gauge transformation, so `½(T_μ + T_μ†)` has norm `cos(π/(L_μ+1))`. So the hermitian part is positive and no eigenvalue is zero. `det M` is real, has no zero on the path `m → ∞`, so it is positive. ∎

In particular `m = 0` is safe in every finite box, but the margin closes like `L^-2`.

**Bad fields are not rare in long open boxes.** Fraction of photon fields with `det M < 0`, two dimensions, open squares (`negative-mass-sign-output.txt`):

| `m`, `t` | side 8 | 12 | 16 | 20 |
|---|---|---|---|---|
| -0.2, 0.1 | 0 | 0.02 | 0.19 | 0.44 |
| -0.5, 0.1 | 0.06 | 0.26 | 0.48 | 0.48 |
| -0.5, 0.3 | 0.24 | 0.45 | 0.52 | 0.56 |

100 fields at side 20, so about ±0.05. A likely reason, not proved: at `m < 0` an open box carries modes along its edge with level spacing `1/L`, and the flux through the box moves them across zero. On periodic squares, which have no edge, 0.03 to 0.04 of the fields were bad at `m = -0.2`, `t = 0.3`, sides 16 and 20, and none in the other cases. There they are rare per place, but any local event of positive probability occurs somewhere in a large enough box, so no estimate uniform in the volume can say that the whole box is free of them.

For fields weak at every plaquette there is a gap also at `-2 < m < 0`, on a box without edges (Neuberger; Hernández, Jansen, Lüscher). That is the starting point of an expansion in which bad places are rare and dilute; see section 5.

## 2. Why the old statement cannot extend

`D_t(b)` is the free average of `b·Hess(-log|det M|) b = (∂_b det/det)² - ∂_b² det/det`.

**Claim.** If `det M` takes both signs, `D_t(b) = +∞` for all `b` outside a hyperplane, for every `t > 0`: the integral diverges near a piece of the zero set.

*Why.* `det M` is real analytic in `A`. As it changes sign, its zero set contains a smooth piece of codimension one near which `det M = x^k u`, `x` a coordinate with non-zero gradient, `u ≠ 0`, `k` odd. For `∂_b x ≠ 0` the integrand is `k (∂_b x)²/x²` up to `O(1/|x|)`, which is not integrable, and the photon density is positive there. ∎

`P` stays finite. So the target of the comparison is lost, not only its proof. With two strands the weight `det²` is a law, but `D_t` is only doubled, hence infinite as well; and the law is split by the zero set, so it is not log-concave. The same obstruction stands.

## 3. The bound that holds

**Result.** Let `m > -1`, any number of equal strands, one included, and any `t > 0`.

1. *Floor.* Let axis 0 be periodic with `N` steps and space be any open box. Then `Z(0) > 0`, and `P(b) ≥ 0` for every background that is a potential `a_s(x)` on the links along axis 0, with any dependence on `s` and `x`. This includes `b = f(s) e_i` along an open axis `i`.
2. *Frequency.* For `a_s(x) = cos(ks) h(x)` and `|b| = 1`, `P` falls and `P · (2 - 2 cos k)` rises as `|k|` runs over `2π/N, 4π/N, …, π`. So `t_obs` rises with the frequency.
3. *Ceiling.* `P(b) ≤ 1/t` for `|b| = 1` and every `b` that does not depend on the position along some periodic axis `a` and has no component along it.

For `D ≥ 3` both sides hold in one box, axes 0 and `a` periodic and the rest open, for `b = f(x_0) e_i`: `0 ≤ P ≤ 1/t`.

*Convention.* Fermions are antiperiodic along periodic axes. Constant parts of the photon along periodic axes are angles, integrated uniformly, and the photon's total flux through a periodic pair of axes runs over `2πℤ`. This is what makes the integral the same trace whichever periodic axis is called time.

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

Fix the gauge `θ_s(x_0) = 0` at one site and, on each slice, take `A_s` divergence-free. The gauge transformations that do this shift `θ_s`, and `S(A + ∇λ) = e^{iλ·q} S(A) e^{-iλ·q}`. The electric energy splits orthogonally, `|A_{s+1} - A_s - ∇θ_s|² = |A_{s+1} - A_s|² + |∇θ_s|²`, so the integral over the time links gives

    K = e^{tΔ/2} ⊗ C,    C = ∫ e^{-|∇θ|²/2t} e^{iθ·q} dθ = const · e^{-(t/2) q·G q},

`G ≥ 0` the Green function of the slice, zero at `x_0`. Both factors are positive. With the magnetic weight `W(A) = e^{-|F(A)|²/2t}`,

    Z(0) = Tr (K S W)^N.

If space has a periodic axis `a`, the angle `h` along it is a further coordinate and wave functions obey `ψ(h + 2π) = U ψ(h)`, `U` the large gauge transformation, a function of `q`. All operators respect this. `W` is Gaussian in the fluxes and the angle is compact, so the trace converges.

`K` commutes with functions of `q`, and `S W`, for fixed `A`, with functions of `A`. So `T = K^{1/2} S W K^{1/2} ≥ 0` commutes past nothing but may be cut at a function of `q`, and `T' = (SW)^{1/2} K (SW)^{1/2} ≥ 0` at a function of `A`. `Z(0) = Tr T^N > 0`.

### 3c. Floor and frequency

A potential `ε a_s` on the time links multiplies step `s` by `e^{iε X_s}`, `X_s = Σ_x a_s(x) q_x`, a bounded self-adjoint operator that commutes with `K`. Charge conjugation, `b → -b`, removes the first derivative, so

    P = (1/Z) Σ_{s,s'} Tr( T^{N-|s-s'|} X_s T^{|s-s'|} X_{s'} ),    |s-s'| = 0 … N-1.

In the eigenbasis of `T`, eigenvalues `w_i ≥ 0`, Fourier transform in `s`: with `X_k = Σ_s e^{iks} X_s`, `z = e^{ik}`,

    P = (1/2NZ) Σ_k Σ_ij |⟨i|X_k|j⟩|² (w_i^N - w_j^N)(w_i² - w_j²) / |w_i - w_j z|²  ≥ 0,

because `w^N` and `w²` are both increasing. Where the denominator vanishes the summand is its limit `2N w_i^N ≥ 0`. For `a_s = cos(ks) h` only `±k` occur, `|w_i - w_j z|² = w_i² + w_j² - 2 w_i w_j cos k`; this rises with `|k|`, and `(2 - 2cos k)/|w_i - w_j z|²` rises too, since `w_i² + w_j² ≥ 2 w_i w_j`. The factor from `cos²` summed over `s` is the same for `P` and `|b|²`, except that at `k = π` both double. This gives 2.

For `b = f(s) e_i` along an open axis, a gauge transformation turns `b` into the potential `a_s(x) = (f_s - f_{s+1}) x_i` up to sign, with the same field strength. ∎

### 3d. Ceiling

Shift the photon: `Z(ε) = ∫ e^{-|A - εb|²/2t} det M(A) dA / ∫ e^{-|A|²/2t} dA`, `|·|` the field strength. So

    P = |b|²/t - (1/t²) ⟨ (Σ_p F_p(A) F_p(b))² ⟩,

`⟨·⟩` the signed average with weight `det M`. Take `a` as the time axis. The background has only fluxes inside a slice, the same on every slice, so the sum is `Σ_s Y_s` with one multiplication operator `Y`, a real function of the slice field. Hence the average is `(1/Z) N Σ_{n=0}^{N-1} Tr(T'^{N-n} Y T'^n Y) ≥ 0`, each term being a sum of `w_i^{N-n} w_j^n |⟨i|Y|j⟩|²`. ∎

This is the place where a probability law would give the ceiling for every `b` at once, the average of a square. For one strand the positive operator replaces it.

### 3e. In Lean

`QOU/StandardModel/PositiveTransferResponse.lean`, no sorry, over any ordered commutative ring, no cosines and no limits: `wave_sum` and `pair_sum` (the sum over time), `response_nonneg` (floor), `response_antitone` and `response_mul_monotone` (frequency), for `a_s = cos(ks) h` and finitely many levels. **Not in Lean:** sections 1 and 2, the construction of `T` in 3a and 3b, the passage to infinitely many levels, general `a_s`, and the ceiling.

## 4. Tests

Rules written before the runs: `computations/probes/fine_structure_bound/negative-mass-rules.md`. N6 and N7 were added later, before their own runs.

- N3: `Z` from the many-body matrices agrees with a direct photon average of `det M` to 12 digits (`2 × 3` box, `m = -0.5` and `0.3`). This tests 3a and `C`.
- N2 and N5: floor and frequency, two dimensions, exact matrices, space of 2 to 5 sites, 4, 9 and 24 steps, `m` from -0.95 to 0.5, `t` from 0.01 to 5; one strand and two. 576 cases, no violation. At `m = -1.2` and `-1.45` the matrix does get negative eigenvalues in some of these boxes; the claims still held there, so this test does not show that `m > -1` is needed.
- N4: `0 ≤ P ≤ 1/t` in three dimensions, `3 × 3 × 2`, sampled: 30 cases, no violation. `t P` stays below 0.12, so the ceiling is far from sharp. No sampled field there had a negative determinant (section 1 excludes it only near `m = 0`), so N4 tests the inequality but not the signed case.
- N7: the signed case is covered by N2. On its cylinder with 5 sites and 24 steps, 29% of 2000 sampled fields have `det M < 0` at `m = -0.7`, `t = 0.1`, and there the sampled `Z` is 1.006 ± 0.042 of the exact one. At `t = 1` it is 48% (`m = -0.7`) and 46% (`m = -0.5`); the signs cancel so much that sampling gives no useful `Z`, while the operator form stays exact.

These proofs have been checked by their author and by the tests, not by an independent reader.

## 5. What stays open

1. **A small error at `m ≤ 0`.** Wanted: `|P - (something explicit)| ≤ C(m,D) t` in every volume. `D_t` cannot be the explicit term once the sign changes. Its replacement would have to treat bad places as rare insertions in a gapped background, with signed activities. The photon is massless and its field correlations fall only like `|x|^{-D}`, so a plain cluster expansion does not converge by absolute values; a multi-scale one is needed. Not attempted.
2. **At `m = 0`** the determinant is positive and `D_t` is finite in each box, but no bound on the error uniform in the volume is known: the supremum `G` of the earlier note grows with the box.
3. A ceiling sharper than `1/t`, and backgrounds that move along every axis.
4. `m ≤ -1`.

## 6. Literature

- M. Lüscher, Commun. Math. Phys. 54 (1977) 283-292: the positive transfer matrix. K. Osterwalder and E. Seiler, Ann. Phys. 110 (1978) 440-471: reflection positivity with Wilson fermions. Both cited from memory; the construction used here is written out above.
- H. Neuberger, [hep-lat/9911004](https://arxiv.org/abs/hep-lat/9911004), and P. Hernández, K. Jansen, M. Lüscher, [hep-lat/9808010](https://arxiv.org/abs/hep-lat/9808010): the gap of the Wilson operator for weak fields.
- W. Bardeen, A. Duncan, E. Eichten, H. Thacker, [hep-lat/9705002](https://arxiv.org/abs/hep-lat/9705002): real modes and exceptional configurations in two-dimensional electrodynamics.
- That positivity makes the photon screen the charge is textbook in the continuum (spectral representation of the photon propagator). One search was made for the lattice statement of section 3 with Wilson fermions and a signed determinant; it was not found, which is not evidence that it is new. The papers above were found by search and not read in full.

No measured value enters.
