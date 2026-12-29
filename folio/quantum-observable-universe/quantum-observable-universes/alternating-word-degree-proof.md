With inverse letters the top terms of a trace can cancel, so the positivity used for positive words is not available. In the letters $\sigma_0$ and $\sigma_1^{-1}$ a different mechanism controls the top term: a single matrix entry grows with every letter, and nothing else reaches its degree.

*The representation.* Multiply each letter by $q$ to clear denominators. On pairs of polynomials put

$$
  q\sigma_0 = \begin{pmatrix} -1 & 0 \\ -q & q^2 \end{pmatrix}, \qquad
  q\sigma_1^{-1} = \begin{pmatrix} 1 & -q \\ 0 & -q^2 \end{pmatrix} .
$$

These satisfy the Hecke relations and the braid relation, and they give the two-dimensional representation. Each letter has one entry of degree $2$, in the same corner, with coefficient $1$ for $\sigma_0$ and $-1$ for $\sigma_1^{-1}$.

*Item 1.* Let $W$ be the product for a word of length $n$. By induction on $n$, the corner entry of $W$ has degree $2n$ with leading coefficient $\pm 1$, where the sign is $-1$ to the number of letters $\sigma_1^{-1}$, and the other three entries have degree below $2n$ once the word is not empty. Multiplying by one more letter adds $2$ to the degree of the corner entry. An entry outside the corner can only feed into the corner through a factor $q$, and it gains at most $1$ there, so it stays behind. The trace of $W$ is the corner entry plus an entry of lower degree. Thus $q^{\ell}\chi(w)$ has degree $2\ell$, which is item 1.

*Items 2 and 3.* The Markov trace is a combination of characters. After multiplication by $(q^2+1)^2$ it has weight $q^4 + 1$ on the character $\sigma_i \mapsto q$, weight $q^2$ on $\chi$, and weight $0$ on $\sigma_i \mapsto -q^{-1}$; these weights reproduce the values of the trace on the six basis elements used for [positive words](#prop:positive-word-degree). Let $m$ be the number of letters $\sigma_1^{-1}$ in $w$. The first character takes the value $q^{\ell - 2m}$, so

$$
  q^{\ell}(q^2+1)^2\, \mathrm{tr}_M(w) = (q^4 + 1)\, q^{2(\ell - m)} + q^2 \cdot q^{\ell}\chi(w) .
$$

The second term has degree $2\ell + 2$ and leading coefficient $(-1)^m$. The first has degree $2\ell - 2m + 4$. If $m \geq 2$ the first is lower, so the sum has degree $2\ell + 2$, and removing the factor $q^{\ell}(q^2+1)^2$ leaves $\ell - 2$. If $m = 1$ both terms have degree $2\ell + 2$, with leading coefficients $1$ and $-1$, and they cancel. This is item 3.
