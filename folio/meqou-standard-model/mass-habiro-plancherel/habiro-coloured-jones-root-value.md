Let $R$ be a commutative ring and $\widehat{R[q]} = \varprojlim_N R[q]/((q;q)_N)$ its Habiro ring, in which $q$ is a unit, as in Proposition \ref{prop:habiro-cyclotomic-series}. For a sequence $C = (C_n)_{n \ge 0}$ in $\widehat{R[q]}$ and $N \ge 1$ put
$$
  J_N(C) \;=\; \sum_{n=0}^{N-1} C_n \,(q^{1+N};q)_n\,(q^{1-N};q)_n ,
  \qquad
  (q^{1+N};q)_n = \prod_{k=0}^{n-1} \bigl(1 - q^{N+1+k}\bigr),
  \quad
  (q^{1-N};q)_n = \prod_{k=0}^{n-1} \bigl(1 - q^{-(N-1-k)}\bigr),
$$
(only $n \le N$ is used; for $n \ge N$ the factor with $k = N-1$ is $0$), and let $K(C) = \sum_{n \ge 0} \bigl(C_n (q;q)_n\bigr)(q;q)_n \in \widehat{R[q]}$ be the cyclotomic series with coefficients $C_n (q;q)_n$. Let $S$ be a commutative $R$-algebra, $\zeta \in S$ a root of the $N$-th cyclotomic polynomial $\Phi_N$, and $\mathrm{ev}_\zeta \colon \widehat{R[q]} \to S$ the evaluation homomorphism of Proposition \ref{prop:habiro-cyclotomic-series}. Then
$$
  \mathrm{ev}_\zeta\bigl(J_N(C)\bigr) \;=\; \mathrm{ev}_\zeta\bigl(K(C)\bigr).
$$

No condition is put on $R$, on $S$, or on the coefficients $C_n$, and $\zeta$ need not be a primitive root of unity. Three facts proved alongside: $(q^{1-N};q)_n = 0$ for $n \ge N$, so extending the sum defining $J_N(C)$ to any range $n < M$ with $M \ge N$ does not change it; $J_1(C) = C_0$; and, as an immediate consequence of the displayed equality, if a family $(J_N)_{N \ge 1}$ satisfies $J_N = J_N(C)$ for every $N$, then every value $\mathrm{ev}_\zeta(J_N)$ is the value at $\zeta$ of the single element $K(C)$. By [Habiro's theorem](#meqou-geometry-and-mass:thm:knot-habiro-cyclotomic-expansion) \cite{habiro2008} the coloured Jones polynomials of every knot have such an expansion, in the normalisation of \cite{lovejoy-osburn}, eq. (1.1): the product $(q^{1+N};q)_n (q^{1-N};q)_n$ is $(-1)^n q^{n(n+1)/2}$ times $\prod_{j=1}^{n} (q^N + q^{-N} - q^j - q^{-j})$; the companion link-level Habiro formula for the Borromean rings is established in Volume 1 ([Borromean $N$-dimensional Jones polynomial](#meqou-geometry-and-mass:thm:borromean-n-dim-jones)).
