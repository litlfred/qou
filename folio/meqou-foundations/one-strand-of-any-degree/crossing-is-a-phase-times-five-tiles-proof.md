*Proof.* Since $\{k\} = q^k(1 - p^k)$, a product of $n$ brackets is a power of $q$ times a quotient of two tiles:
$$
  \{k+1\}\cdots\{k+n\}\,(p)_k = q^{\,kn + n(n+1)/2}\,(p)_{k+n} .
$$
Use this for $k = j$, for $k = r$ and for $k = 0$, and multiply by $f(j) f(r) f(n)$. Since $(p)_k f(k) = 1$, the quotient of brackets in the theorem is $q^{(j+r)n + n(n+1)/2}\,(p)_{j+n}(p)_{r+n}\,f(j)f(r)f(n)$.

It remains to compare the exponents of $q$. On the left the exponent is $-2(r+n)(j+n) + n(n-1)/2 + (j+r)n + n(n+1)/2$, next to the term with $a$. On the right it is $t(j) + t(r) - t(j+n) - t(r+n) + n - 2jr$. Since $t(k+n) - t(k) = kn + t(n)$, both are equal to $-2jr - (j+r)n - n^2$. $\square$
