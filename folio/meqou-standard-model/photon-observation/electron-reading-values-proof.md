Write $h = q - q^{-1}$. Cyclicity collects the powers of $\sigma_0$ on one side of the single $\sigma_1$:

$$
  \mathrm{tr}_M(\sigma_0\sigma_1\sigma_0) = \mathrm{tr}_M(\sigma_0^2\,\sigma_1), \qquad
  \mathrm{tr}_M(\sigma_0\sigma_1\sigma_0^2) = \mathrm{tr}_M(\sigma_0^3\,\sigma_1) .
$$

The quadratic relation reduces the powers to $\sigma_0^2 = h\,\sigma_0 + 1$ and $\sigma_0^3 = (h^2 + 1)\,\sigma_0 + h$, and the Markov rules then remove $\sigma_1$ at the cost of a factor $z$. This gives

$$
  \mathrm{tr}_M(\Delta) = z\,(h z + 1), \qquad \mathrm{tr}_M(\Delta\,\sigma_0) = z\,\bigl( (h^2 + 1)\,z + h \bigr) .
$$

It remains to clear $q^2+1$, using $(q^2+1)\,z = q^3$ and $q\,q^{-1} = 1$. Multiplying the two brackets by $q^2+1$ gives

$$
  (q^2+1)(h z + 1) = q^3 h + q^2 + 1 = q^4 + 1, \qquad
  (q^2+1)\bigl( (h^2+1)\,z + h \bigr) = q^3 (h^2+1) + (q^2+1)\,h = q^{-1}\,(q^6 + q^2 - 1) .
$$

The remaining factor $z$ takes the second copy of $q^2+1$ and becomes $q^3$. The products are $q^3 (q^4+1)$ and $q^2 (q^6 + q^2 - 1)$, as stated.
