With only one generator, everything about $T(2,n)$ can be read off from the number $n$. The one point that needs a theorem is that no surface is better than the obvious one, and this follows from the degree of the Conway polynomial.

**Item 1: components.** The components of a closed braid are the cycles of its permutation. The generator $\sigma_1 \in B_2$ maps to the transposition $s = (0\,1)$ of $S_2$, so $\sigma_1^{\,n}$ maps to $s^n$. Since $s^2 = 1$, this is the identity when $n$ is even, giving two cycles, and $s$ itself when $n$ is odd, giving one.

**Item 2: the Conway polynomial.** Take one crossing of $T(2,n+2)$. Changing it gives $\sigma_1^{\,n+1}\sigma_1^{-1} = \sigma_1^{\,n}$, so $L_- = T(2,n)$, and smoothing it deletes one letter, so $L_0 = T(2,n+1)$. The skein relation $\nabla(L_+) - \nabla(L_-) = z\,\nabla(L_0)$ therefore reads
$$
  \nabla_{n+2} = z\,\nabla_{n+1} + \nabla_n, \qquad \nabla_0 = 0, \quad \nabla_1 = 1,
$$
because $\sigma_1^{\,0}$ closes to two strands that are not braided, and $\sigma_1$ closes to the unknot. By induction $\nabla_{n+1}$ is monic of degree $n$: the term $z\nabla_{n+1}$ is monic of degree $n+1$, and $\nabla_n$ has degree $n - 1 < n + 1$ (or is $0$), so it cannot change the leading term. Running the recursion up to $n = 8$ gives $z^7 + 6z^5 + 10z^3 + 4z$.

**Item 3: the genus.** The surface of the closed braid has one disc for each strand and one band for each crossing, so $\chi = 2 - n$, and it is connected since $n \ge 1$. If $S$ is any connected Seifert surface of a link of this type, then [the degree of the Conway polynomial is at most $1 - \chi(S)$](#meqou-foundations:prop:positive-braid-genus). By item 2 this degree is $n - 1$, so $\chi(S) \le 2 - n$, and the surface of the closed braid is the best one. With $\mu = \gcd(2,n)$ components, $2 - 2g - \mu = 2 - n$ gives $2g = n - \gcd(2,n)$. For $n = 8$ this is $g = 3$ with $\chi = -6$. $\square$
