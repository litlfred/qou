Everything in the proposition follows from the two crossing weights that the
braiding gives on the symmetric channel: there the positive crossing
$L_+ = \sigma_i$ acts by its eigenvalue $q$ and the negative crossing
$L_- = \sigma_i^{-1}$ by $q^{-1}$, and the skein relation
$L_+ - L_- = (q - q^{-1})L_0$, read on that channel, says that their
difference is the bridge $q - q^{-1}$.
Their mean is the symmetric (strong) weight and half their difference is the
antisymmetric (Coulomb) weight; the claims are statements about these two
numbers.

*The correction.* A mixed-charge pair contributes one crossing of each sign,
so its per-crossing baseline is the mean weight $\tfrac12(q + q^{-1})$. A
same-charge pair contributes positive crossings, weight $q$. The correction is
the excess of the second over the first:

$$
  \delta_{\mathrm{Coulomb}} = q - \tfrac12(q + q^{-1})
  = \tfrac12 q - \tfrac12 q^{-1} = \tfrac12(q - q^{-1}).
$$

So the correction is exactly the antisymmetric part of the pair of weights:
writing $q = \tfrac12(q + q^{-1}) + \tfrac12(q - q^{-1})$ and
$q^{-1} = \tfrac12(q + q^{-1}) - \tfrac12(q - q^{-1})$ splits each weight into
the shared symmetric part and a signed antisymmetric part.

*Positivity.* For $q > 1$, $0 < q^{-1} < 1 < q$, so $q - q^{-1} > 0$ and
$\delta_{\mathrm{Coulomb}} > 0$: same-charge pairs cost more per crossing than
the mixed baseline, which is the repulsive sign.

*The ratio.* Dividing the antisymmetric weight by the symmetric one (the
factors $\tfrac12$ cancel) gives $(q - q^{-1})/(q + q^{-1})$, and since
$q = e^{\ln q}$ for $q > 0$ this is
$(e^{\ln q} - e^{-\ln q})/(e^{\ln q} + e^{-\ln q}) = \tanh(\ln q)$, as in
[the Coulomb–strong ratio](#prop:coulomb-strong-ratio-q-rational).

*The limits.* At $q = 1$ the two weights coincide, so the antisymmetric part
$q - q^{-1}$ is zero and both the correction and the ratio vanish. As
$q \to \infty$, $q^{-1} \to 0$, so numerator and denominator of the ratio are
both $q + o(1)$ and the ratio tends to $1$; equivalently
$\tanh(\ln q) \to 1$ as $\ln q \to \infty$.

For real $q > 1$, the weight asymmetry $q^{-1} < q$, the identity $q - \tfrac12(q + q^{-1}) = \tfrac12(q - q^{-1})$, and its positivity combine directly with [the Coulomb–strong ratio](#prop:coulomb-strong-ratio-q-rational). $\square$
