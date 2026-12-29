The idea is to compare $T(\beta)$ and $\overline{T(\beta)}$ through a one-dimensional representation, which sees only the exponent sum of $\beta$ and turns it into a power of $q$.

**(1)** The bar involution is multiplicative and exchanges $\sigma_i$ and $\sigma_i^{-1}$. It therefore replaces every letter of $\beta$ by its inverse and keeps the order of the letters. Inverting a product reverses the order and inverts every letter, so the inverse of $T(\beta')$ is again the word $\beta$ with every letter inverted. This is $\overline{T(\beta)}$. If $\beta = \sigma_{i_1} \cdots \sigma_{i_k}$ comes from a reduced word of $w$, then the reversed word is a reduced word of $w^{-1}$, which gives the statement for $T_w$.

**(2)** Sending every $\sigma_i$ to $q$ respects the relations of $H_n(q)$. The braid and commutation relations hold because $K$ is commutative, and the quadratic relation holds because $q^2 = (q - q^{-1})\,q + 1$. So there is an algebra homomorphism $\chi \colon H_n(q) \to K$ with $\chi(\sigma_i) = q$, and $\chi(T(\beta)) = q^{e}$, where $e$ is the exponent sum of $\beta$. The word of $\overline{T(\beta)}$ has every exponent reversed, so $\chi(\overline{T(\beta)}) = q^{-e}$. If $T(\beta)$ is fixed, then $q^{-e} = q^{e}$, so $q^{2e} = 1$, and the assumption on $q$ gives $e = 0$.

**(3)** The exponent sum of $\sigma_{i_1} \cdots \sigma_{i_k}$ is $k$, so by (2) the product is fixed only if $k = 0$. For $T_w$ the number $k$ is the length $\ell(w)$, and only $w = 1$ has length $0$. Conversely $\overline{1} = 1$.

**(4)** Applying the involution to $x + \overline{x}$ exchanges the two terms. For the generator, the quadratic relation gives $\sigma_i^{-1} = \sigma_i - (q - q^{-1})$, so
$$
  \overline{\sigma_i + q^{-1}} = \sigma_i^{-1} + q = \sigma_i - q + q^{-1} + q = \sigma_i + q^{-1}. \qquad \square
$$
