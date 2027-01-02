The Gram matrix records how the Markov trace pairs the six normal-form basis elements of $H_3(q)$ with one another. Its determinant detects when that pairing is degenerate, and a degenerate pairing means some nonzero element is invisible to every trace measurement. The proof computes the matrix entry by entry, factors its determinant, and then identifies the invisible element at the canonical Markov weight.

**The entries.** Each entry $G[i,j] = \mathrm{tr}_M(b_i b_j)$ is obtained by multiplying two basis words, reducing the product to [normal form](#meqou-foundations:def:hecke-normal-form) with the Hecke relation $\sigma_k^2 = h\sigma_k + 1$ and the braid relation $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$, and applying the [Jones–Markov trace](#meqou-foundations:thm:jones-markov-trace) to the result with the basis values $(1, z, z, z^2, z^2, hz^2 + z)$. For example, $b_1 b_1 = \sigma_0^2 = h\sigma_0 + 1$ has trace $hz + 1$, and $b_3 b_4 = \sigma_0\sigma_1\sigma_1\sigma_0 = h\,\sigma_0\sigma_1\sigma_0 + \sigma_0^2$ has trace $h(hz^2 + z) + hz + 1 = h^2z^2 + 2hz + 1$. Every entry is a polynomial in $z$ and $h$.

**Item 1.** A Markov trace is a trace: $\mathrm{tr}_M(ab) = \mathrm{tr}_M(ba)$. Hence $G[i,j] = \mathrm{tr}_M(b_i b_j) = \mathrm{tr}_M(b_j b_i) = G[j,i]$, and $G$ is symmetric. Since $b_0 = 1$, $G[0,0] = \mathrm{tr}_M(1) = 1$, for every $z$.

**Item 2.** Expanding the $6 \times 6$ determinant as a polynomial in $z$ and $h$ gives

$$
  \det G = -\,(z^2 - hz - 1)^5\,\bigl((h^2 + 4)z^2 - (h^3 + 4h)z - 1\bigr).
$$

At $h = q - q^{-1}$ both factors split over $\mathbb{Q}(q)$. The first is $z^2 - hz - 1 = (z - q)(z + q^{-1}) = (z - q)(qz + 1)/q$, because its roots are the eigenvalues $q$ and $-q^{-1}$ of a Hecke generator. The second satisfies $q^3\bigl((h^2+4)z^2 - (h^3+4h)z - 1\bigr) = \bigl((q^2+1)z - q^3\bigr)\bigl((q^3+q)z + 1\bigr)$, which one checks by expanding both sides. Collecting the powers of $q$ gives the stated factorisation with denominator $q^5 \cdot q^3 = q^8$.

**Item 3.** At $z = q^3/(q^2+1)$ the factor $(q^2+1)z - q^3$ is zero, so $\det G = 0$ for every $q$. To find what the pairing cannot see, apply $G$ to the vector $v = (-q^3, q^2, q^2, -q, -q, 1)$. A direct computation gives $Gv = 0$ at this $z$, so $v$ spans part of the radical. The coefficients of $v$ are $-q^3(-q^{-1})^{\ell_i}$, where $\ell_i$ is the word length of $b_i$, so $v$ is a multiple of $\sum_i(-q^{-1})^{\ell_i}b_i$, the $q$-antisymmetriser on three strands. This is the element that spans the sign representation $(1^3)$, and the canonical Markov weight is exactly the one at which that representation has trace weight zero. To see that the radical is no larger, look at the leading $5 \times 5$ principal minor at this $z$:

$$
  -\,\frac{(q^4+1)(q^2-q+1)^4(q^2+q+1)^4}{(q^2+1)^{10}} ,
$$

which is nonzero for every real $q$ because each factor is a sum of positive terms or, for $q^2 \pm q + 1 = (q \pm \tfrac12)^2 + \tfrac34$, a square plus a positive constant. So $G$ has rank exactly $5$ and its radical is the line through $v$. A positive definite form has nonzero determinant, so $G$ is not positive definite.

**Item 4.** By Item 2, $\det G$ is a product of linear factors in $z$, and it vanishes exactly when one of them does, that is, at $z \in \{q,\, -q^{-1},\, q^3/(q^2+1),\, -1/(q^3+q)\}$. At every other $z$ the determinant is nonzero. The vanishing in Item 3 is therefore the statement that the canonical Markov weight is one of these four roots; it is not a formal identity in $z$.
