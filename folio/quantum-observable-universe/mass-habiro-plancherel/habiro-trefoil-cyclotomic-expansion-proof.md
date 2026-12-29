The proof first shows the identity over a field at a generic point, by showing that both sides satisfy the same first-order recurrence in $N$. It then removes the genericity by clearing denominators and passing through the universal case, the Laurent ring $\mathbb{Z}[X^{\pm 1}]$. Part 2 is read back off part 1 at the end.

*Step 1: a field, $q = w^4$ not a root of unity.* Write $H_N$ for the right-hand sum of part 2 and $x = q^N$. The Rosso–Jones sums are known to satisfy the inhomogeneous first-order $q$-difference equation
$$
  a_0\, J_N + a_1\, J_{N+1} = b, \qquad
  a_0 = -\frac{x - 1}{x^5}, \quad a_1 = -\frac{q\,(xq - 1)}{x^2}, \quad b = -\frac{q\,(x^2 q - 1)}{x^4},
$$
for every $N \ge 1$. Since $w^{-3n(n+2)}T_j^3 = (-1)^{n-j}w^{6j(j+1)-6n(n+2)}$, one has $J_N = (-1)^n w^{-6n(n+2)}P(n)/[N]_v$ with $P(n)=\sum_{j\le n}(-1)^j w^{6j(j+1)}[2j+1]_v$. The sums $P(n)$ and $P(n+1)$ differ by a single term, so eliminating $P$ between colours $N$ and $N+1$ leaves a rational identity in $w$ and $w^{2N}$, which rearranges to the displayed equation for every colour with $q^N\ne1$, $q^{N+1}\ne1$. The point is that $H_N$ satisfies the same equation. Write the summands in terms of $x$: the colour-$N$ summand is $t_0(m) = q^{-m(m+2)} \prod_{k<m}(1 - xq^{k+1}) \prod_{k<m}(1 - q^{k+1}/x)$ and the colour-$(N+1)$ summand is $t_1(m) = q^{-m(m+2)} \prod_{k<m}(1 - xq^{k+2}) \prod_{k<m}(1 - q^{k}/x)$, because $q^{-(N-1-k)} = q^{k+1}/x$ and $q^{-(N-k)} = q^k/x$. Put
$$
  G(m) = q\Bigl(\frac{q}{x^2} - \frac{1}{x^4}\Bigr)\, q^{-m^2} \prod_{k<m}\bigl(1 - xq^{k+1}\bigr) \prod_{k<m}\bigl(1 - q^{k}/x\bigr).
$$
The certificate identity is
$$
  a_0\, t_0(m) + a_1\, t_1(m) = G(m+1) - G(m) \qquad (m \ge 0).
$$
To check it, express everything through $P = \prod_{k<m}(1 - xq^{k+1})$ and $D = \prod_{k<m}(1 - q^k/x)$. Shifting the index in the products gives $\prod_{k<m}(1 - xq^{k+2}) = P\,(1 - xq^{m+1})/(1 - xq)$ and $\prod_{k<m}(1 - q^{k+1}/x) = D\,(x - q^m)/(x - 1)$, while $G(m+1)$ is $G(m)$ times $q^{-2m-1}(1 - xq^{m+1})(1 - q^m/x)$. After these substitutions both sides are $P D\, q^{-m^2}$ times a rational function of $q$, $x$ and $z = q^m$, and those two rational functions agree; the denominators are $x$, $x - 1$ and $1 - xq$, which are nonzero because $q^N \ne 1$ and $q^{N+1} \ne 1$.

Now sum the certificate identity over $0 \le m \le N$. The right side telescopes to $G(N+1) - G(0)$. The product in $G(N+1)$ contains the factor with $k = N$, which is $1 - q^N/x = 0$, and $G(0) = q(q/x^2 - 1/x^4) = -b$. On the left, the colour-$N$ sum runs only over $m < N$, but the extra term $t_0(N)$ is $0$ (its last factor is $1 - q^N/x$), and the colour-$(N+1)$ sum runs over $m \le N$ exactly. So $a_0 H_N + a_1 H_{N+1} = b$.

Both sequences start at $1$: $J_1 = 1$ because $[1]_v = 1$ once $v - v^{-1} \ne 0$, which holds since $w^4 \ne 1$, and $H_1 = C_0 = 1$. The leading coefficient $a_1$ is nonzero because $q \ne 0$ and $xq = q^{N+1} \ne 1$. So $J_{N+1}$ and $H_{N+1}$ are both determined by the same equation from $J_N = H_N$, and induction on $N$ gives $J_N = H_N$ for all $N \ge 1$.

*Step 2: clear the denominator.* Multiply $J_N = H_N$ by $(v - v^{-1})[N]_v = v^N - v^{-N}$. Since $(v - v^{-1})[2j+1]_v = v^{2j+1} - v^{-(2j+1)}$, the result is exactly the identity of part 1 for $u = w$. So part 1 holds for every nonzero $w$ in a field with $w^4$ not a root of unity.

*Step 3: both sides are natural.* Each side of part 1 is built from $u$ and $u^{-1}$ by sums, products and integer constants. A ring homomorphism $f \colon A \to B$ sends a unit to a unit, and it sends each side for $u$ to the same side for $f(u)$.

*Step 4: the universal unit.* In the Laurent ring $L = \mathbb{Z}[X^{\pm 1}]$ the variable $X$ is a unit. Let $F$ be the field of fractions of $L$; since $L$ is a domain, the map $L \to F$ is injective. The image of $X$ in $F$ is nonzero, and $(X^4)^k \ne 1$ for $k > 0$, because $X^{4k}$ and $X^0$ are different monomials of $L$. Step 2 therefore applies in $F$, and by Step 3 it says that the images of the two sides for $u = X$ agree in $F$. By injectivity they agree in $L$: part 1 is an identity of Laurent polynomials.

*Step 5: every unit.* For a unit $u$ of a commutative ring $A$ there is a ring homomorphism $L \to A$ with $X \mapsto u$. By Step 3 it carries the identity of Step 4 to part 1 for $u$.

*Part 2.* First take $u = X$ in $L$. By part 1 and $(v - v^{-1})[k]_v = v^k - v^{-k}$, both sides of
$$
  X^{-3n(n+2)} \sum_{j=0}^{n} T_j^{3}\,[2j+1]_v = [N]_v \sum_{m=0}^{N-1} q^{-m(m+2)}\,(q^{1+N};q)_m\,(q^{1-N};q)_m
$$
become equal after multiplication by $v - v^{-1} = X^2 - X^{-2}$. This element is not $0$, since $X^2$ and $X^{-2}$ are different monomials, and $L$ is a domain, so it can be cancelled and the identity holds in $L$. Its two sides are again built from $u$ and $u^{-1}$ by sums, products and integer constants, so as in Step 5 it holds for every unit $u$ of every commutative ring. If $[N]_v$ is a unit, dividing by it gives $J_N(u) = \sum_m q^{-m(m+2)}(q^{1+N};q)_m(q^{1-N};q)_m$. So $[N]_v$ is the only denominator, whereas Step 1 needed $w^4$ to be no root of unity at all.
