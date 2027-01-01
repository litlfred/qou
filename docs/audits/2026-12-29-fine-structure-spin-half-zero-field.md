# One spin 1/2 strand: the response at vanishing field (2026-12-29)

Follows `2026-12-29-fine-structure-spin-half-near-one-loop.md`, which compares energies in a background of fixed size and leaves open the limit of vanishing background, the response `P`. `X` is its one-loop value. Wilson fermions, `r = 1`, one strand of bare mass `m`, photon Gaussian of strength `t`.

## 1. Outcome

1. **At zero mass the statement `|P - X| ≤ C t` is false.** Four dimensions, the model of the earlier notes. At `m = 0` and any fixed `t`, `X - P` is unbounded over volumes and slow backgrounds. For small `|m|` any constant that works for all small `t` must grow at least like `(log 1/|m|)²`.
2. **With a gap there is a floor.** Three space dimensions, **time made continuous** (section 3), any `m` except 0, -2, -4, -6, so also `-1 < m < 0`. For a static electric potential `a`

        P(a) ≥ X(a) - C(m) √t

   for every `t`, every `a`, every cubic space box, with `C(m)` independent of its side, the time length taken to infinity first. A static external charge `σ`, with potential `a = Gσ`, costs `(t/2) σ·Gσ (1 - tP(a))`, by second-order perturbation in the Coulomb energy. So the charge seen from far away is screened by at least the one-loop amount, up to that error: `t(1 - tP) ≤ t(1 - tX) + C t^{5/2}`.
3. **The other side, `P ≤ X + error`, stays open.** Section 4 says where it stalls.

**Status.** By hand. The script of section 5 tests step 1 in one space dimension, where there is no photon oscillator, and the stability of the sea in three dimensions at `λ = 0`; the readers' own tests go a little further (section 5). The floor itself is not tested in three dimensions. Nothing here is in Lean. The constants are not computed, so no number at `q₀` follows.

**Change of setting.** Part 2 is not for the lattice in time used before, but for its limit of continuous time. The strand, the photon and `r = 1` in space are unchanged. Why it was needed: section 4.

## 2. Zero mass: why no uniform constant exists

Take `b = cos(k x_1) e_2`, `k = 2π/L`, in the box of side `L`, with the convention of the near-one-loop note (constant parts of the photon removed on every slice, total fluxes zero). `b` is static and has no time component.

*Ceiling.* `P ≤ 1/t`. This is section 3d of the negative-mass note with axis 0 as time. Its proof uses the shift `A → A + b`, which respects the convention since `b` has mean zero, and the positive time step, which exists since the convention is local in time.

*One loop.* At `m = 0`, `X ≥ c log L - c'`. By the symmetry of the axes let the field vary along time instead, `cos(k x_0) e_2`. Axis 2 is periodic, so `b` is not a potential on the time links and 3c of that note does not apply directly. Write `k̂² X(k) = Π(k)`, `k̂² = 2 - 2cos k`. By the pair sum of 3c, now with the current in place of the charge, `Π(k)` is a constant independent of `k` minus pair terms with denominators `w_i² + w_j² - 2 w_i w_j cos k`. So `Π(k) - Π(0)` is a sum of non-negative terms over pairs with space momentum `p` (pairs with `w_i = w_j` enter only at `k = 0`, with the same sign). `Π(0)` is the response to a constant field: a Riemann sum of the total derivative `∂² log D(p)/∂p_2²`, with `D ~ p²` at 0. It is `O(L^{-2})`, so `Π(0)/k̂²` stays bounded and goes into `c'`. For `1/L ≤ |p| ≤ 1` the energies are of order `|p|`, the current couples with strength of order one outside a cone of directions, and with the factor `k²` of the field strength taken out the term is of order `L^{-3} |p|^{-3}`. The sum over `p` is a logarithm. The known coefficient is `1/(6π²)`, and Z1 finds it.

So `X - P ≥ c log L - c' - 1/t`, unbounded in `L`. ∎

*Near zero mass.* For `L → ∞` first, `X ≥ c log(1/|m|) - c'`. If `X - P ≤ C(m) t` for all `t` up to `2/X`, then at `t = 2/X` we get `X/2 ≤ 2 C(m)/X`, so `C(m) ≥ X²/4`. ∎

*What this means.* `P` counts chains of loops too: with `Π` the part that does not fall apart when one photon line is cut, `P = Π/(1 + tΠ)`. Already for `Π = X` the difference is `-tX²/(1 + tX)`. Comparing `Π` with `X` removes this chain. It does not remove the shift of the critical mass by the photon, which is of order `t`; so near `m = 0` one should also compare at equal distance from the critical mass. That is an expectation, not proved here.

## 3. The floor at a gap

**Setting.** Space is the periodic box of side `L`, `D - 1 = 3`, fermions antiperiodic along each axis as before (the proof does not use this for cubic boxes). With `E_l = -i ∂/∂A_l`,

    H = (t/2) Σ_l E_l² + (1/2t) Σ_p F_p² + ψ†h(A)ψ,
    h(A) = γ_0 [ m + 3 - ½ Σ_i (T_i + T_i†) + ½ Σ_i γ_i (T_i - T_i†) ],

on states that obey Gauss's law, no constant modes, no total flux. The Coulomb energy sits in the longitudinal part of `E`. `h(0)² = Σ sin² p_i + (m + Σ(1 - cos p_i))²` has a gap `μ > 0` unless `m` is 0, -2, -4, -6.

`E_0` is the lowest energy, `ρ` the normalised projector on the lowest states. `ρ` is invariant under translations. For `a` with `Y = Σ_x a(x) q_x`, coupling `iεY`, and `⟨Y⟩ = 0` by charge conjugation,

    P(a) = 2 ⟨ Y (H - E_0)^{-1} Y ⟩ / |∇a|².

The spectrum is discrete: finitely many fermion states times oscillators, all of positive frequency because there are no constant modes. If `Y` has matrix elements between different lowest states, `-(log Z)''` grows like the square of the time length, `P = +∞`, and there is nothing to prove. Otherwise `Yψ` is orthogonal to all lowest states, the inverse is taken on their complement, and step 1 holds for each lowest state `ψ`, hence for the average `ρ`.

**Step 1, a variational bound.** For every hermitian `G`, take `iGψ` as trial vector for the inverse:

    |∇a|² P(a) ≥ 2 ⟨ i[Y,G] ⟩ - ⟨ [G,[H,G]] ⟩.

Only commutators occur. If `G` is a sum of local terms, so is the right side. This is the point of the proof: no control of the soft photons in `(H - E_0)^{-1}` is needed.

**Step 2, the choice of `G`.** At `t = 0` the best choice is `G_0 = ψ†gψ`, `g` the part of `a` between filled and empty levels, divided by the sum of the two energies (and a factor `±i`). With it the right side is exactly `|∇a|² X(a)`. That part of `a` is `[p,[p,a]]`, `p` the projector on the filled levels, and

    [p,a](x,y) = p(x,y) (a(y) - a(x)).

The kernels of `p` and of `e^{-s|h|}` decay exponentially because of the gap. So `|g(x,y)| ≤ C e^{-c|x-y|}` times a local average of `|∇a|`: only the field of `a` enters, however long its wave. For `t > 0` put the phase of `A` along a path from `x` to `y` on `g(x,y)`, a path that depends on `y - x` only, and take half the sum with the adjoint. Then `G` is hermitian and obeys Gauss's law.

**Step 3, what has to be compared.** The right side of step 1 is a sum of

- `ψ†o_Aψ`, with a kernel quadratic in `∇a` and exponentially decaying. It is the kernel `o_0` at `A = 0` with phases along paths, up to a remainder that is at most a local average of `|F|` times such a kernel;
- terms from the electric energy, `t Σ J_l²` and `(t/2) Σ (E_l K_l + K_l E_l)` up to sign, where `J_l = ∂G/∂A_l` and `K_l = i[G, J_l]` are bounded, local, linear and quadratic in `∇a`. Without constant modes `J_l` is replaced by `J_l` minus its mean over parallel links; this only lowers `Σ J_l²`, and changes nothing in the second term, since `Σ E_l = 0` in each direction.

**Step 4, energies.** Let `O_z = Σ_x ψ†_x U_A(x,x+z) ψ_{x+z}`, a spin matrix included, plus its adjoint. Let `E(λ)` be the lowest energy of `H + λ O_z`, `e(λ)` that of the free sea with `h(0) + λ o_z`, and `E_ph` that of the photon. Then

    E(0) ≤ E_ph + e(0) + C t V,        E(λ) ≥ E_ph + e(λ) - C t V   for |λ| e^{c|z|} ≤ c'.

*Upper side:* the trial state sea times photon ground state, as in section 2 of the near-one-loop note. *Lower side:* for each `A`

    -½ Tr|h_λ(A)| ≥ -½ Tr|h_λ(0)| - C Σ_p F_p².

Write `Tr|h|` as an integral over `ω` of `log det(1 + h²/ω²)/2π` and use the stability argument of section 3 of that note for `ω² + h_λ²`, which has the gap. The hopping of `h_λ` has range `|z|`, but `|λ| e^{c|z|} ≤ c'` keeps the operator with exponential weights close to that of `h(0)`, so the minimiser `u_x` still decays exponentially. The bound and `Tr|h_λ|` agree at `A = 0`, so they have the same derivative there. It is a linear function of `A` invariant under translations, so it is a combination of the sums `Σ_l A_l` over the links of each direction, and these vanish because there are no constant modes. Then `(1/2t)F² - CF²` only lowers the photon frequencies by a factor `1 - O(t)`, which costs `C t V`.

*No boundary error.* In step 5 an error `e^{-cL} V` would be divided by `√t`, so it must not occur here, and it does not. Do not cut `u_x`. Take the box centred at `x` and the gauge along coordinate paths inside it. A link inside the box is bounded by a sum of `|F_p|`, as before. A link that closes a loop round the torus carries the phase `θ` of that loop up to fluxes. The mean of `θ` over all parallel loops is `L` times the constant part of `A`, which is zero, so `θ` is itself a weighted sum of fluxes. Hence `|A_l| ≤ C L^n Σ|F_p|` there for some power `n`. Every term that contains such a link has weight at most `C e^{-cL}`: from the decay of `u_x`, and for a long hop of `λO_z` also from `|λ| ≤ c' e^{-c|z|}`. This absorbs the power of `L`. The bound is `C Σ F_p²` in every cubic box, `C` independent of `L`. For unequal sides the same argument needs a power of the longest side times `e^{-c · shortest side}` to stay bounded.

In step 3 a loop that winds round the torus has length at least `L`, so its kernel carries a factor `e^{-cL}`. Its phase is at most `C L^n Σ|F_p|` over the whole box. The remainder there is then not local, but `⟨F_p²⟩ ≤ C t` holds at every place (step 5), so step 6 is unchanged.

**Step 5, expectation values.** `E(λ) ≤ E(0) + λ ⟨O_z⟩`. With step 4 and `e(λ) ≥ e(0) + λ⟨O_z⟩_free - Cλ²V`, for `λ = ±√t e^{-c|z|}`,

    |⟨O_z⟩ - ⟨O_z⟩_free| ≤ C √t e^{c|z|} V,

with `c` as small as we like. The same energy bounds give, with invariance under translations, `⟨F_p²⟩ ≤ C t` and `⟨E_l²⟩ ≤ C/t` at every place.

**Step 6, sum.** Insert this in step 3. The first terms give `|∇a|² X(a)` up to `C√t |∇a|²`. The remainder is at most `C ⟨F_p²⟩^{1/2} ≤ C√t` per unit of `|∇a|²`. The electric terms are at most `C t` and `C t ⟨E_l²⟩^{1/2} ≤ C√t`. For `t` not small the claim is trivial, since `X ≤ C` and `P ≥ 0`. ∎

The rate `√t` comes from step 5 and is probably not the true one: the tests show an error proportional to `t`.

## 4. Where the other side stalls

- **Electric.** An upper bound on `⟨Y (H - E_0)^{-1} Y⟩` needs `±εY ≤ (H - E_0) + ε² C`, with energies counted from the true lowest energy. Our energy bounds have an error `C t V` that does not vanish with `ε`.
- **Magnetic.** For a static magnetic background a trial state bounds `P` from above. The rotation of the sea it needs has the size of the potential `b`, not of its field strength. So the same argument can give at best an error `C√t/k²` for a wave of wave number `k`, useless for `k → 0`. Not worked out.
- **Both at once.** With discrete time, and with the angles integrated and the fluxes summed as in the negative-mass note, the two responses are the same by symmetry of the axes, so a ceiling on one and a floor on the other would close the gap. But there the exponentials of the Coulomb energy do not split, and step 1 produces squares of sums over all space, whose size is not controlled. This is also why time was made continuous.

What would settle it is a multi-scale expansion for the massless photon with signed weights, as named in the negative-mass note.

## 5. Tests

Rules written before the run: `computations/probes/fine_structure_bound/zero-field-rules.md`. Script `zero_field.py`, output `zero-field-output.txt`.

- Z1: at `m = 0`, `X(k)` rises by `log 2/(6π²)` at each halving of `k`, within about 2% on the finer mesh, down to `k = 2^-7`.
- Z2: step 1 with the `G` of step 2, exact many-body matrices, **one** space dimension, sides 3 to 6, `m` = 0.5, 0.2, -0.3, -0.7, `t` up to 1: 96 cases, no violation. At `t = 0` floor, `P` and `X` agree to 1e-14.
- Z3: in those cases `X - P` grows like `t`, not `√t`, for small `t`. It grows with the side at `m` = 0.5, 0.2 and -0.3 and falls with the side at `m = -0.7`. Growth is no surprise in one dimension, where the Coulomb force does not fall off. So this says nothing about uniformity in three dimensions.
- Z4: stability of the sea at `λ = 0`, three dimensions, sides 3 and 4: the ratio to `Σ F²` is negative in every case. One value, smooth fields at `m = -0.5`, more than doubles in size from side 3 to 4, on the harmless (negative) side.

Z1 is for the infinite box, not for the finite boxes of section 2. Steps 5 and 6 are not tested in three dimensions.

**Independent check.** A separate reader (another AI agent) rederived both results and found no fatal error. It found two gaps, now filled with its arguments: the logarithm in section 2, and the boundary error in step 4. It also corrected the statement on Z3 and several wordings. Its own code, not kept here, found: `X` at `m = 0` on antiperiodic boxes falls up to side 8 and then rises, from side 12 to 48 at 0.91 to 0.997 of the slope `1/(6π²)` in `log L`; the stability bound with `λ` = 0.1 and 0.25 in three dimensions, no violation; and the floor of step 1 with a **dynamical photon** on a 2 by 2 torus in two space dimensions, 12 runs, no violation, `X - P` proportional to `t`. A further reader (another AI agent) checked these two repairs, by hand and with its own code. It confirmed them for cubic boxes and asked for the restriction to equal sides. In long thin boxes with periodic fermions it found the ratio of step 4 growing with the length (0.5 and 2.2 on `2 × 2 × 8` and `2 × 2 × 16` at `m = -0.5`), so some restriction is needed there. No person has reviewed this.

## 6. Literature

Bounds of the form of step 1 are standard: a variational principle for second-order energies with a trial vector made by a one-body operator (Hylleraas; Feynman for excitations). Cited from memory. No search was made for this use of it. The logarithm at zero mass is the textbook running of the charge.

No measured value enters.
