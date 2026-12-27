Markov stabilisation, $\mathrm{tr}(W\sigma) = z\,\mathrm{tr}(W)$, is the rule that a trace on a tower of Hecke algebras obeys when $\sigma$ is the new generator added at the top of the tower and $W$ lives below it. The proposition tests what happens if the rule is applied to a word that already contains $\sigma$. The quickest such word is $W = \sigma$ itself, and there the Hecke relation computes the left-hand side independently, so the two evaluations can be compared.

**The forced equation.** By the Hecke relation $\sigma^2 = h\,\sigma + 1$, linearity of the trace and the normalisations $\mathrm{tr}(1) = 1$, $\mathrm{tr}(\sigma) = z$,

$$
  \mathrm{tr}(\sigma\cdot\sigma) = h\,\mathrm{tr}(\sigma) + \mathrm{tr}(1) = h z + 1 .
$$

If stabilisation also held at $W = \sigma$, it would give $\mathrm{tr}(\sigma\cdot\sigma) = z\,\mathrm{tr}(\sigma) = z^2$. Equating the two values gives $z^2 = hz + 1$. So the assumption is consistent only if $z$ is a root of $x^2 - hx - 1$, whose roots are the eigenvalues $q$ and $-q^{-1}$ of $\sigma$.

**The Markov parameter is not a root.** Put $z = q^3/(q^2+1)$ and $h = (q^2-1)/q$. Over the common denominator $(q^2+1)^2$,

$$
  z^2 - hz - 1 = \frac{q^6 - q^2(q^4 - 1) - (q^2+1)^2}{(q^2+1)^2}
  = -\frac{q^4 + q^2 + 1}{(q^2+1)^2},
$$

using $(q^2 - 1)(q^2 + 1) = q^4 - 1$. The numerator factors as $q^4 + q^2 + 1 = (q^2 - q + 1)(q^2 + q + 1)$, and each factor is a sum of a square and a positive constant, $q^2 \pm q + 1 = (q \pm \tfrac12)^2 + \tfrac34$. So the numerator is positive for every real $q$, and $z^2 - hz - 1 < 0$ for every $q > 0$. The equation $z^2 = hz + 1$ never holds at this $z$, and stabilisation at a repeated generator fails for every value of the aether deformation parameter.

**What this says about words.** The failure is a statement about the shape of the word: stabilisation may be used to peel off a generator only when that generator does not already occur in what remains. Nothing in the argument depends on which element $a\,\sigma + b\,\mathbf{1}$ is placed at the interface, because the obstruction is computed on $\sigma$ alone.
