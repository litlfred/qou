Write $h = q - q^{-1}$. Cyclicity collects the powers of $\sigma_0$ on one side of the single $\sigma_1$:

$$
  \mathrm{tr}_M(\sigma_0\sigma_1\sigma_0) = \mathrm{tr}_M(\sigma_0^2\,\sigma_1), \qquad
  \mathrm{tr}_M(\sigma_0\sigma_1\sigma_0^2) = \mathrm{tr}_M(\sigma_0^3\,\sigma_1) .
$$

The quadratic relation reduces the powers to $\sigma_0^2 = h\,\sigma_0 + 1$ and $\sigma_0^3 = (h^2 + 1)\,\sigma_0 + h$, and the Markov rules then remove $\sigma_1$ at the cost of a factor $z$. This gives

$$
  \mathrm{tr}_M(\Delta) = z\,(h z + 1), \qquad \mathrm{tr}_M(\Delta\,\sigma_0) = z\,\bigl( (h^2 + 1)\,z + h \bigr) .
$$

With $z = q^3/(q^2+1)$ one has $h z = q^2(q^2-1)/(q^2+1)$, so $h z + 1 = (q^4+1)/(q^2+1)$, which is the first value. For the second, $(h^2 + 1)\,z + h = \bigl( q(q^4 - q^2 + 1) + q^{-1}(q^4 - 1) \bigr)/(q^2+1) = (q^6 + q^2 - 1)/(q\,(q^2+1))$, and multiplying by $z$ gives the stated fraction.
