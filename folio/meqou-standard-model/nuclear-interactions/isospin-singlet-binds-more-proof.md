The two interface scalars share the denominator $q + q^{-1}$, and their numerators add up to it: $(z + q^{-1}) + (q - z) = q + q^{-1}$, so $\mu_+ + \mu_- = 1$. The triplet and singlet channels therefore split the free trace between them, and the claim $\mu_- < \mu_+$ says that the singlet receives the smaller share. Comparing the shares comes down to the sign of one rational function of $q$, evaluated in closed form. Binding is a decreasing function of the scalar, so the smaller scalar gives the larger binding.

**The inequality**

The common denominator $q + q^{-1}$ is positive for $q > 0$, so $\mu_- < \mu_+$ is equivalent to the inequality of numerators $q - z < z + q^{-1}$, that is, to $h < 2z$ with $h = q - q^{-1}$. Substituting the Markov parameter $z = q^{3}/(q^{2}+1)$ and putting everything over one denominator gives the exact value of the gap:

$$
  2\,\frac{q^{3}}{q^{2}+1} \;-\; \Bigl(q - \frac1q\Bigr)
  \;=\; \frac{2q^{4} - (q^{2}-1)(q^{2}+1)}{q\,(q^{2}+1)}
  \;=\; \frac{q^{4}+1}{q\,(q^{2}+1)} .
$$

The middle step uses $(q^2-1)(q^2+1) = q^4 - 1$, so the numerator is $2q^4 - q^4 + 1 = q^4 + 1$. Both $q^{4}+1$ and $q(q^{2}+1)$ are strictly positive for $q > 0$, hence $2z - h > 0$ for every $q > 0$. Dividing by the positive denominator $q + q^{-1}$ gives $\mu_- < \mu_+$. The argument uses only the field operations and the ordering, so it holds over any ordered field containing $q > 0$, and no particular value of $q$ enters.

**Transport to binding energy**

The binding of a channel is read from its scalar as $B_T = -\alpha \log \mu_T$, with $\alpha > 0$ the energy scale ([mass identity](#meqou-geometry-and-mass:def:mass-identity), comparison paragraph). Both scalars are positive: $\mu_- > 0$ because $q - z = q/(q^2+1) > 0$, and $\mu_+ > \mu_-$. Since $\log$ is strictly increasing on the positive reals, $\mu_- < \mu_+$ gives $\log \mu_- < \log \mu_+$, and multiplying by $-\alpha < 0$ reverses the inequality:

$$
  B_+ \;=\; -\alpha\log\mu_+ \;<\; -\alpha\log\mu_- \;=\; B_- .
$$

This step uses only that the logarithm is strictly increasing on positive elements and that $\alpha$ is positive. The real logarithm, taken after evaluating at a real $q$, is one such comparison. The singlet therefore binds more than the triplet at every $q > 0$. $\square$
