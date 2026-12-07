The idea is that the [bar involution](#def:bar-involution) $q \mapsto q^{-1}$ acts very simply on the two ingredients of $\sigma_c$. The Hecke parameter $h$ changes sign, and the Markov parameter $z$ is shifted by exactly $-h$. So the failure of $\sigma_c = z - c\,h$ to be bar-invariant is a multiple of $h$, and the coefficient of $h$ is the criterion. The uniform choice $c = \tfrac12$ is the one that splits the shift $-h$ evenly between $q$ and $q^{-1}$.

*Both sides are defined.* Since $q \neq 0$, $q^{-1}$ exists and $h$ is defined at $q$ and at $q^{-1}$. Since $q^{-2} + 1 = q^{-2}(q^2 + 1)$, the hypothesis $q^2 + 1 \neq 0$ also gives $q^{-2} + 1 \neq 0$, so $z$ is defined at $q^{-1}$ as well.

*Step 1: $\overline{h} = -h$.* We have $h(q^{-1}) = q^{-1} - q = -h(q)$, directly from the definition.

*Step 2: $\overline{z} = z - h$.* Multiplying the numerator and the denominator of $z(q^{-1})$ by $q^3$ gives
$$
  z(q^{-1}) = \frac{q^{-3}}{q^{-2} + 1} = \frac{1}{q(q^2+1)} .
$$
On the other hand, putting $z - h$ over the common denominator $q(q^2+1)$ gives
$$
  z - h = \frac{q^4 - (q^2 - 1)(q^2 + 1)}{q(q^2+1)} = \frac{q^4 - (q^4 - 1)}{q(q^2+1)} = \frac{1}{q(q^2+1)} .
$$
The key cancellation is $(q^2-1)(q^2+1) = q^4 - 1$, which removes the $q^4$ in the numerator and leaves $1$. So $\overline{z} = z - h$. In particular $z$ is not bar-invariant whenever $h \neq 0$. The same identity shows that $z - h/2 = \tfrac12(z + \overline{z})$ is the bar-symmetrisation of $z$.

*Step 3: the criterion.* Write $\overline{c} = c(q^{-1})$. By Steps 1 and 2,
$$
  \sigma_c(q^{-1}) = \overline{z} - \overline{c}\,\overline{h} = (z - h) + \overline{c}\,h ,
$$
and therefore
$$
  \sigma_c(q) - \sigma_c(q^{-1}) = (z - c\,h) - (z - h + \overline{c}\,h) = -\bigl(c + \overline{c} - 1\bigr)h .
$$
The left side vanishes exactly when $(c + \overline{c} - 1)\,h = 0$, which is the stated equivalence.

*Step 4: constant coefficients.* If $c$ is constant then $\overline{c} = c$, and the criterion reads $(2c - 1)\,h = 0$. In a field, a product is zero only if one factor is. So with $h \neq 0$ we get $2c = 1$. When $2$ is invertible this means $c = \tfrac12$. Conversely, $c = \tfrac12$ makes the bracket vanish, so $z - h/2$ is bar-invariant for every admissible $q$. If $2 = 0$ in $R$, the equation $2c = 1$ has no solution, and no constant coefficient gives a bar-invariant averaging.

The criterion constrains only the combination $c + \overline{c}$. A $q$-dependent coefficient such as $c = \tfrac12 + g$ with $\overline{g} = -g$ passes as well. So uniqueness holds only within the constant coefficients, as stated. ∎
