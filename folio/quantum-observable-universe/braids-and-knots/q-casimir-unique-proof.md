The idea is that the part $FE$ is shared, so a Casimir-type element is decided by its Laurent polynomial $\phi$, and a Laurent polynomial is decided by its values at infinitely many points.

Let $FE + \phi(K, K^{-1})$ and $FE + \phi'(K, K^{-1})$ have the same highest-weight values. Multiplying by a common power of $K$, write $\phi(K, K^{-1}) = K^{-N} p(K)$ and $\phi'(K, K^{-1}) = K^{-N} p'(K)$ with ordinary polynomials $p, p' \in k[X]$ and the same $N$. On the highest-weight vector of the module of highest weight $q^{n}$, the operator $E$ gives zero, so $FE$ contributes nothing, and $K^{-N} p(K)$ acts by $q^{-nN} p(q^{n})$. Equal values for every $n$ give $q^{-nN} p(q^n) = q^{-nN} p'(q^n)$. Since $q \neq 0$, the factor $q^{-nN}$ cancels, so $p$ and $p'$ agree at every point $q^{n}$, $n \ge 0$.

Because $q$ is not a root of unity, the points $q^{n}$ are pairwise distinct, so $p - p'$ has infinitely many roots and is the zero polynomial. Hence $\phi = \phi'$ and the two elements are equal. No relation of $\mathcal{U}_q(\mathfrak{su}(2))$ enters this step: it uses only the form $FE + \phi(K,K^{-1})$ and $K K^{-1} = 1$.

To identify the element, write the $q$-Casimir as a Casimir-type element. Using $K^{-1}K = 1$,
$$
  C_q = FE + K^{-N}\, X^{N-1} p_0 (K), \qquad p_0(X) = \frac{q X^{2} - (q + q^{-1}) X + q^{-1}}{(q - q^{-1})^{2}},
$$
for any $N \ge 1$. Its value on the highest-weight vector of weight $q^{n}$ is
$$
  q^{-n} p_0(q^{n}) = \frac{q^{n+1} + q^{-(n+1)} - q - q^{-1}}{(q - q^{-1})^{2}},
$$
which for $q^{n} = q^{2j}$ is $[j]_q [j+1]_q$, because $(q^{a} - q^{-a})(q^{b} - q^{-b}) = q^{a+b} + q^{-(a+b)} - q^{a-b} - q^{b-a}$ with $a = j$, $b = j + 1$. So any Casimir-type element with the values $[j]_q[j+1]_q$ has the highest-weight values of $C_q$, and by the first part it equals $C_q$. $\square$
