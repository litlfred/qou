Everything here is algebra inside $\widehat{R[q]}$: the chain sums are built from $q$, $q^{-1}$ and Gaussian binomials by finitely many ring operations, so they are honest elements, and $K^{\pm}_{m,p}$ are cyclotomic series with coefficients $a_n = H^{\pm}_{m,p}(n)\,(q;q)_n$.

*Part 1.* The residue of a cyclotomic series $\sum_n a_n (q;q)_n$ modulo $(q;q)_N$ is the finite sum over $n < N$, since $(q;q)_n$ is a multiple of $(q;q)_N$ for $n \ge N$; the map $\mathrm{ev}_\zeta$ reads that residue and substitutes $q = \zeta$ (Proposition \ref{prop:habiro-cyclotomic-series}, part 3). Applied to $a_n = H^{\pm}_{m,p}(n)(q;q)_n$ this gives $\sum_{n<N} \mathrm{ev}_\zeta(H^{\pm}_{m,p}(n))\,\mathrm{ev}_\zeta((q;q)_n)\,(\zeta;\zeta)_n$, and $\mathrm{ev}_\zeta((q;q)_n) = (\zeta;\zeta)_n$ because a ring homomorphism maps a product of factors $1 - q^k$ to the product of the factors $1 - \zeta^k$. This is the first formula, for both signs at once.

For the Gaussian binomials, a ring homomorphism $f$ satisfies $f(\binom{n}{j}_x) = \binom{n}{j}_{f(x)}$ for all $n, j$. This follows by induction on $n$ along the defining recursion: the boundary values $1$ and $0$ are preserved, and $f$ carries $\binom{n}{j}_x + x^{j+1}\binom{n}{j+1}_x$ to $\binom{n}{j}_{f(x)} + f(x)^{j+1}\binom{n}{j+1}_{f(x)}$ by the induction hypothesis. With $f = \mathrm{ev}_\zeta$ and $f(q) = \zeta$ this is the second formula. So $\mathrm{ev}_\zeta(H^{\pm}_{m,p}(n))$ is the same chain sum written in $\zeta$ and $\mathrm{ev}_\zeta(q^{-1})$.

*Part 2.* The identity holds for any $a, b$ with $ab = 1$ in a commutative ring: $(b;b)_n = (-1)^n b^{n(n+1)/2} (a;a)_n$. For $n = 0$ both sides are $1$. For the step, the new factor on the left is $1 - b^{n+1}$, and since $b^{n+1}a^{n+1} = 1$,
$$
  1 - b^{n+1} = -b^{n+1} + b^{n+1}a^{n+1} = -\,b^{n+1}\,\bigl(1 - a^{n+1}\bigr).
$$
So passing from $n$ to $n+1$ multiplies the right side by $-b^{n+1}(1 - a^{n+1})$, which raises the sign to $(-1)^{n+1}$, the exponent to $n(n+1)/2 + (n+1) = (n+1)(n+2)/2$, and adds the factor $1 - a^{n+1}$ to $(a;a)_n$. Taking $a = q$ and $b = q^{-1}$ gives the identity in $\widehat{R[q]}$. For $m = p = 1$ both chain sums are $1$, so $H^{-}_{1,1}(n)(q;q)_n = (-1)^n q^{-n(n+1)/2}(q;q)_n = (q^{-1};q^{-1})_n$, and the two series have the same coefficients.

The closing remark of the statement uses only that $K^{\pm}_{m,p}$ is by definition the series $K(H^{\pm}_{m,p})$ of Proposition \ref{prop:habiro-coloured-jones-root-value}.
