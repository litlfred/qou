*Let $K$ be a knot and $J_K(n) \in \mathbb{Z}[q^{\pm 1}]$ its coloured Jones function, the $n$-th term being the Jones polynomial coloured by the $(n+1)$-dimensional irreducible representation. There are $d \ge 1$ and polynomials $a_0, \dots, a_d \in \mathbb{Z}[q^{\pm 1}, Q]$, not all zero, such that*

$$
  \sum_{j = 0}^{d} a_j(q, q^{n})\, J_K(n + j) \;=\; 0 \qquad \text{for all } n \ge 0 .
$$

*No bound on $d$ is part of the statement.*

**Proof.** The result is Theorem 1 of Garoufalidis and Lê \cite{garoufalidis-le-2005}. The idea is that $J_K(n)$ is a finite sum of explicit products, and that there are too few such products for all their shifts to be independent. Write $q = s^2$, $[k] = (q^k - q^{-k})/(q - q^{-1})$, and work first over the field $\mathbb{Q}(s)$.

*The state sum.* Take a diagram of $K$ and label its edges by $0, \dots, n$, the basis $v_0, \dots, v_n$ of the representation. Then $J_K(n)$ is the sum, over all labellings, of a product of one entry of $\check R^{\pm 1}$ for each crossing, a weight $s^{\pm 2(n - 2a)}$ for each turn, where $a$ is the label there, and a framing factor $s^{-n(n+2)w}$, with $w$ the writhe. The entry of $\check R$ from $v_x \otimes v_y$ to $v_a \otimes v_b$ is $0$ unless $a + b = x + y$ and $m = a - y \ge 0$, and then it is

$$
  s^{(n - 2a)(n - 2b)}\; s^{m(m-1)}\, \frac{(q - q^{-1})^m}{[m]!}\; \frac{[n-b]!}{[n-x]!}\; \frac{[a]!}{[y]!} .
$$

The entries of $\check R^{-1}$ have the same shape, by crossing symmetry. So $J_K(n) = \sum_k f(n, k)$, where $k$ runs over the labels, extended to all of $\mathbb{Z}^r$, and $f$ is a product of three kinds of factor: $q$-factorials or their inverses at integer linear forms, powers of $s$ with exponents of degree at most two, and conditions that a linear form is $\ge 0$ or $= 0$.

*Elimination.* Suppose first that $f$ has no zeros. A shift of the variables multiplies $f$ by a rational function of $s^n, s^{k_1}, \dots, s^{k_r}$. So for $0 \le \alpha, b_i \le H$ all the functions $q^{\alpha n} f(n + b_0, k + b)$ are one fixed function, which contains the common denominator of these rational functions, times Laurent polynomials in $s^n, s^{k_1}, \dots, s^{k_r}$ with exponents bounded by a multiple of $H + 1$. There are $(H+1)^{r+2}$ of these functions, and the polynomials span a space of dimension $O(H^{r+1})$. For large $H$ there is therefore a linear relation

$$
  \sum_{\alpha, b_0, b} c_{\alpha, b_0, b}\; q^{\alpha n} f(n + b_0, k + b) \;=\; 0,
  \qquad c \ne 0,
$$

and its coefficients do not contain $k$.

The actual $f$ has zeros, from the conditions and from $1/[m]! = 0$ for $m < 0$. It is the value at $\varepsilon = 0$ of a product without zeros. For $\rho = s^4$, the inverse of $\prod_{j \le m} (1 - (1 + \varepsilon)\rho^j)$, continued to $m < 0$ by its recurrence, contains the factor $1 - (1 + \varepsilon) = -\varepsilon$ when $m < 0$, so it vanishes at $\varepsilon = 0$ exactly where it should. The $q$-factorial that is $0$ for $m < 0$ is deformed to $\prod_{j \le m} (1 - (1 + \varepsilon)\rho^j)^2 / (1 - (1 + \varepsilon^3)\rho^j)$. Its recurrence, continued to $m < 0$, gives the factor $-\varepsilon^3 / (-\varepsilon)^2 = -\varepsilon$, so it too vanishes at $\varepsilon = 0$ for $m < 0$. The condition $m \ge 0$ is the product of the two. The relation is found over the power series in $\varepsilon$, divided by the highest power of $\varepsilon$ that divides all its coefficients, and then taken at $\varepsilon = 0$. It remains non-zero.

*Summation.* Let $E_i$ be the shift of $k_i$. The relation says that a non-zero polynomial $P$ in $E_1, \dots, E_r$, with coefficients that are operators in $n$ alone, annihilates $f$. Setting every $E_i = 1$ gives an operator that annihilates $\sum_k f$, but it could be $0$. This is avoided as follows. For fixed $n$ the function $f$ has finite support in $k$, and a function of finite support that does not change under a shift is $0$. So if $(E_i - 1)P'$ annihilates $f$, then $P'$ does. Hence one can divide $P$ by the powers of $E_1 - 1$ that it contains, set $E_1 = 1$, sum over $k_1$, and go on with $E_2$. The result is a non-zero operator in $n$ that annihilates $J_K$.

*Integral coefficients.* In each entry above the $q$-factorials combine to a $q$-binomial coefficient $[n-b]!/([n-x]!\,[m]!)$ and a product $[a]!/[y]!$ of $q$-integers. So each entry is $s^{-n}$ times an element of $\mathbb{Z}[q^{\pm 1}]$. The turn weights are powers of $q$. The writhe has the parity of the number of crossings, so the framing factor makes the total power of $s$ even, and $J_K(n) \in \mathbb{Z}[q^{\pm 1}]$. Now apply to the equation a $\mathbb{Q}(q)$-linear map $\mathbb{Q}(s) \to \mathbb{Q}(q)$ that does not kill one chosen non-zero coefficient. The values $J_K(n + j)$ and the powers of $q^n$ come out of the map, so the equation keeps its form, now with coefficients in $\mathbb{Q}(q)$. Multiplication by a common denominator puts them in $\mathbb{Z}[q^{\pm 1}]$. $\square$
