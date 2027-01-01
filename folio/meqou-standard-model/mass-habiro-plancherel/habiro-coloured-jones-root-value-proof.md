The idea is that at a root of $\Phi_N$ the two shifted Pochhammer products in $J_N(C)$ both collapse to the ordinary product $(\zeta;\zeta)_n$, which is exactly what the series $K(C)$ produces term by term.

Two facts about $\zeta$ are used. First, $\Phi_N$ divides $X^N - 1$, so $\zeta^N = 1$. Second, write $\zeta' = \mathrm{ev}_\zeta(q^{-1})$. Applying the ring homomorphism $\mathrm{ev}_\zeta$ to $q \cdot q^{-1} = 1$ gives $\zeta\,\zeta' = 1$, because $\mathrm{ev}_\zeta(q) = \zeta$.

*The left side.* Since $\mathrm{ev}_\zeta$ is a ring homomorphism it may be applied to each summand and each factor of $J_N(C)$. A factor of the first product becomes $1 - \zeta^{N+1+k} = 1 - \zeta^N \zeta^{k+1} = 1 - \zeta^{k+1}$, so $(q^{1+N};q)_n$ goes to $(\zeta;\zeta)_n = \prod_{k=1}^{n} (1 - \zeta^k)$. A factor of the second product becomes $1 - \zeta'^{\,N-1-k}$ with $0 \le k < n < N$. Here $\zeta'^{\,N-1-k} = \zeta^{k+1}$: both are inverses of $\zeta^{N-1-k}$, the first because $(\zeta\zeta')^{N-1-k} = 1$ and the second because $\zeta^{N-1-k}\zeta^{k+1} = \zeta^N = 1$, and an element of a commutative ring has at most one inverse. So $(q^{1-N};q)_n$ also goes to $(\zeta;\zeta)_n$, and
$$
  \mathrm{ev}_\zeta\bigl(J_N(C)\bigr) = \sum_{n=0}^{N-1} \mathrm{ev}_\zeta(C_n)\,(\zeta;\zeta)_n^2 .
$$

*The right side.* $K(C)$ is the cyclotomic series with coefficients $a_n = C_n (q;q)_n$. Its residue modulo $(q;q)_N$ is the finite sum $\sum_{n<N} a_n (q;q)_n$, because $(q;q)_n$ is a multiple of $(q;q)_N$ when $n \ge N$, and $\mathrm{ev}_\zeta$ reads exactly this residue (Proposition \ref{prop:habiro-cyclotomic-series}, part 3). So $\mathrm{ev}_\zeta(K(C)) = \sum_{n<N} \mathrm{ev}_\zeta(C_n)\,(\zeta;\zeta)_n \cdot (\zeta;\zeta)_n$, using once more that $(q;q)_n$ maps to $(\zeta;\zeta)_n$. This is the same finite sum, which proves the equality.

*The three further facts.* The product $(q^{1-N};q)_n$ with $n \ge N$ contains the factor with $k = N - 1$, which is $1 - q^0 = 0$; hence every summand with $n \ge N$ is $0$ and a longer cut gives the same element. For $N = 1$ only $n = 0$ occurs, with empty products, so $J_1(C) = C_0$. For a family with $J_N = J_N(C)$, substitute and apply the main equality at each $N$.
