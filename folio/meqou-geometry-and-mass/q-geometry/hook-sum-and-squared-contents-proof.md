The idea is that $p_2$ is a character value, and $H$ is the constant term of a product of two functions that act on symmetric functions by a simple operator.

*Step 1: a character of a $3$-cycle.* Let $\chi^\lambda_3$ be the value of the character of $\lambda$ at a $3$-cycle. The sum of the squares of the Jucys–Murphy elements is $n(n-1)/2$ plus the sum of all $3$-cycles \cite{jucys1974}, and there are $n(n-1)(n-2)/3$ of these. So
$$
  f^\lambda\Bigl(p_2(\lambda) - \tfrac{n(n-1)}2\Bigr) = \tfrac13\,n(n-1)(n-2)\,\chi^\lambda_3 .
$$
Since $\sum_\lambda f^\lambda\chi^\lambda_3 = 0$, the mean of $p_2$ is $n(n-1)/2$. It remains to show $\sum_\lambda f^\lambda\,\chi^\lambda_3\,H(\lambda) = S_m$.

*Step 2: the hook sum.* Let $C_\lambda(q) = \sum_\square q^{\,c(\square)}$. Let $d$ be the number of cells with content $c$. The cells in row $i$ and column $j$ with this content have $i + j - 1 = |c| + 2k + 1$ for $k = 0, \dots, d - 1$, with sum $|c|\,d + d^2$. Also $H(\lambda) = \sum (i + j - 1)$. So
$$
  H(\lambda) = \mathrm{CT}\bigl(C_\lambda(q)\,C_\lambda(q^{-1})\bigr) + \Lambda\bigl(C_\lambda(q)\bigr) ,
$$
where $\mathrm{CT}$ is the constant term of a Laurent polynomial in $q$, and $\Lambda$ is linear with $\Lambda(q^c) = |c|$. Put $\sigma = (1 - q)(1 - q^{-1}) = 2 - q - q^{-1}$. Then $\mathrm{CT}(\sigma^k) = c_k$, and $\Lambda(\sigma\,g) = -2\,\mathrm{CT}(g)$, because $2|c| - |c + 1| - |c - 1|$ is $-2$ for $c = 0$ and $0$ otherwise.

*Step 3: an operator.* This operator is in \cite[\S 3]{lascoux-thibon2001}; we include the proof. Let $p_1, p_2, \dots$ now be the power sums in the ring of symmetric functions, $\partial_r = \partial/\partial p_r$ and $s_\lambda$ the Schur functions. Let $V$ be the coefficient of $w^0$ in
$$
  V(w) = \exp\Bigl(\sum_{r \ge 1}(q^r - 1)\,w^r\,\frac{p_r}r\Bigr)\,\exp\Bigl(\sum_{r \ge 1}(1 - q^{-r})\,w^{-r}\,\partial_r\Bigr) .
$$
*Then $V s_\lambda = (1 - \sigma\,C_\lambda(q))\,s_\lambda$.* To see this, take $N$ variables $x_1, \dots, x_N$ with $N \ge n$. Let $\tau_i$ replace $x_i$ by $q\,x_i$. Write $s_\lambda$ as the quotient of two alternating sums, with denominator $\prod_{i<j}(x_i - x_j)$ \cite{macdonald1995}. The operator
$$
  f \mapsto \sum_i \prod_{j \ne i}\frac{q\,x_i - x_j}{x_i - x_j}\;\tau_i f
$$
multiplies $s_\lambda$ by $\sum_i q^{\lambda_i + N - i}$. On a polynomial in the $p_r$, $\tau_i$ is $\exp(\sum_r(q^r - 1)\,x_i^r\,\partial_r)$. The sum over $i$ is the sum of the residues at $z = x_i$ of
$$
  \prod_j \frac{q\,z - x_j}{z - x_j}\;\exp\Bigl(\sum_r(q^r - 1)\,z^r\,\partial_r\Bigr)f\;\frac{dz}{(q - 1)\,z} .
$$
The residue at $z = 0$ is $f/(q - 1)$. At infinity the product is $q^N\exp\bigl(\sum_r(1 - q^{-r})\,z^{-r}\,p_r/r\bigr)$. With $z = q^{-1}w^{-1}$ the residue there gives $q^N\,Vf/(q - 1)$. So the operator is $(q^N V - 1)/(q - 1)$. Comparing with
$$
  \sum_i q^{\lambda_i + N - i} = \frac{q^N - 1}{q - 1} + q^{N-1}(q - 1)\,C_\lambda(q)
$$
and $q^{-1}(q - 1)^2 = -\sigma$ gives the claim.

*Step 4: a pairing.* For $f$ of degree $n$ let $\langle f\rangle$ be $n!$ times the coefficient of $p_1^n$. Then $\langle s_\lambda\rangle = f^\lambda$, and $p_3\,p_1^m = \sum_\lambda \chi^\lambda_3\,s_\lambda$.

*One operator.* In $V(w)$ the second exponential replaces $p_r$ by $p_r + (1 - q^{-r})\,w^{-r}$. After that only the terms without $p_2, p_3, \dots$ count. So $\langle V\,p_3\,p_1^m\rangle$ is the coefficient of $w^0$ in
$$
  (1 - q^{-3})\,w^{-3}\,\bigl\langle e^{(q - 1)\,w\,p_1}\,\bigl(p_1 + (1 - q^{-1})\,w^{-1}\bigr)^m\bigr\rangle .
$$
Since $(1 - q^{-3})(q - 1)^3 = \sigma^2(3 - \sigma)$ and $(1 - q^{-1})(q - 1) = -\sigma$, this is $\sigma^2(3 - \sigma)\,O$ with
$$
  O = \sum_{i=0}^m \binom mi(-\sigma)^i\frac{(m+3)!}{(i+3)!} .
$$
By step 3, and since $\langle p_3\,p_1^m\rangle = 0$,
$$
  \sum_\lambda f^\lambda\,\chi^\lambda_3\,C_\lambda(q) = -\sigma\,(3 - \sigma)\,O . \qquad (1)
$$

*Two operators.* Let $V'$ be $V$ with $q^{-1}$ in place of $q$, and write its variable as $q\,v$. Moving the second exponential of $V(w)$ past the first one of $V'(qv)$ gives the factor
$$
  k(y) = \frac{(1 - q\,y)(1 - q^{-1}y)}{(1 - y)^2} = 1 + \frac{\sigma\,y}{(1 - y)^2} , \qquad y = v/w ,
$$
as a power series in $y$. The rest is as before, with $w - v$ in place of $w$ in the first exponential and $w^{-r} - v^{-r}$ in place of $w^{-r}$ in the second. So
$$
  \langle V V'\,p_3\,p_1^m\rangle = \sigma^2(3 - \sigma)\sum_{i=0}^m\binom mi(-\sigma)^i\frac{(m+3)!}{(i+3)!}\,t_i ,
$$
where $t_i$ is the coefficient of $y^0$ in $k(y)\,(1 - y^{-3})\,(1 - y^{-1})^i\,(1 - y)^{i+3} = (-1)^i\,k(y)\,(1 - y^{-3})\,y^{-i}\,(1 - y)^{2i+3}$. Expanding,
$$
  t_i = 2\tbinom{2i+3}{i} - 2\,\sigma\tbinom{2i+1}{i-1} .
$$
Let $T$ be the sum $O$ with the $i$-th term multiplied by $\tfrac12t_i$. By step 3 the left side is $\sum_\lambda f^\lambda\chi^\lambda_3\,(1 - \sigma C_\lambda(q))(1 - \sigma C_\lambda(q^{-1}))$. With (1), which does not change under $q \to q^{-1}$,
$$
  \sum_\lambda f^\lambda\,\chi^\lambda_3\,C_\lambda(q)\,C_\lambda(q^{-1}) = 2\,(3 - \sigma)(T - O) . \qquad (2)
$$

*Step 5: the constant term.* By (1) and step 2, $\Lambda$ of (1) is $2\,\mathrm{CT}((3 - \sigma)\,O)$. Adding the constant term of (2) gives
$$
  \sum_\lambda f^\lambda\,\chi^\lambda_3\,H(\lambda) = 2\,\mathrm{CT}\bigl((3 - \sigma)\,T\bigr) .
$$
With $\mathrm{CT}(\sigma^k) = c_k$ this is $S_m$.

*Step 6: the sign.* The terms of $S_m$ alternate and are large, so the sign is not visible in the formula. The sequence $S_{n-3}/(n-3)!$, for $n \ge 3$, satisfies a linear recurrence of order four with polynomial coefficients. From $n = 300$ on, this recurrence keeps the differences of the sequence in a region where the sequence is positive and stays positive. For $3 \le n \le 300$ the recurrence is run in exact integers. Both parts are long calculations with polynomials and integers, and they are checked in Lean (`momentSum_pos`), not on this page.
