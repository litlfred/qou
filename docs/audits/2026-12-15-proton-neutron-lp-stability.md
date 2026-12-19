# LP stability of the categorical proton and neutron at $z_D$ (2026-12-15)

The owner tapped *"Publish result, Lean and prose"* at 13:08:43Z. This note records the computation behind it. It is a follow-up to bean `qou-m0bv`.

**Object.** The proton and the neutron are the same element of $H_3(q)$: the Borromean word $(\sigma_0\sigma_1^{-1})^3$, whose coordinates are `QOU.BorromeanNF.borromeanPow h 3`. The strand weights do not enter the word. Under `def:lp-stable`, the element $x$ is LP-stable when $Gx \ge 0$, where $G$ is `QOU.Machinery.H3.gramMatrix z h`, taken here at $z = q^3/(q^2+1)$ and $h = q - q^{-1}$.

**Result.** Each of the six channels of $Gx$ is an explicit rational function of $q$, computed exactly with sympy.

| channel | sign for $q > 1$ |
|---|---|
| $1$ | changes at $q \approx 1.65875$ |
| $\sigma_0$ | changes at $q^* \approx 1.55475$, the only root above 1 of $q^{14} - 3q^{12} + 3q^{10} - 5q^8 + 4q^6 - 4q^4 + 3q^2 - 1$ |
| $\sigma_1$, $\sigma_0\sigma_1$, $\sigma_1\sigma_0$, $\sigma_0\sigma_1\sigma_0$ | no root above 1; positive |

**Lean.** The file is `lean/QOU/MassTheory/BorromeanLPStability.lean`. It uses exact arithmetic over ℚ, and its axioms are `propext`, `Classical.choice` and `Quot.sound`.
- `borromean_not_lpStable_at_two`: stability fails at $q = 2$.
- `borromean_not_lpStable_at_zD_forall`: so it does not hold for every $q > 1$.
- `borromean_lpStable_at_eleven_tenths`: stability holds at $q = 11/10$.
- `CategoricalProton.lpStable_at_zD` and `CategoricalNeutron.lpStable_at_zD` restate the result in the block siblings.
- `borromean_lpStable_zD_iff` (any ordered commutative ring, ring-first hypotheses $q\,q_i = 1$, $z(q^2+1) = q^3$): for $q > 1$, stable $\iff$ `sigmaPoly q ≤ 0`. Each channel is cleared by an explicit `linear_combination` certificate.
- `sigmaPoly_nonpos_of_le`: the stable set is an initial segment (via $s = q^2 - 1$).
- `sigmaPoly_neg_of_lt`: strictly below such a point `sigmaPoly` is negative, so it has at most one root above 1.
- `borromean_lpStable_zD_range`: stable for $1 < q \le 31/20$, unstable for $q \ge 311/200$.
- The sibling theorems state the iff, the initial-segment and at-most-one-root lemmas over every ordered commutative ring (so over ℝ), and the two bounds over ℚ.
- `borromean_lpStable_zD_real` (`QOU/Transcendental/MassTheory/BorromeanLPStabilityReal.lean`): over ℝ the root $q^* \in (31/20, 311/200)$ exists (intermediate value theorem) and, for $q > 1$, stability holds exactly when $q \le q^*$. The block siblings restate it.
- So stability holds exactly on $1 < q \le q^*$, all in Lean. The decimal $q^* \approx 1.5548$ is a numerical value, not formalised; the Lean bracket is $(31/20, 311/200)$.

**Independent review (2026-12-15).** A first independent review found the mathematics correct but the statements claiming slightly more than the Lean (the real root, the decimal, the channel of $1$ at $q = 2$), plus stale author notes. Fixed: the real-root lemma above, the statements narrowed, the stale notes marked superseded, the singular Gram matrix at $z_D$ noted in the proof.

**Basis.** `gramMatrix` is invariant under swapping the two length-2 words, so the product-orientation convention does not affect the result.

**Not covered.** A stability condition built from strand-weighted traces would need a weighted Gram matrix, which the paper does not define.
