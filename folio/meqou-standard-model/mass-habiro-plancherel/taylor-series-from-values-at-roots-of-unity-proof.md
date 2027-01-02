**Item 1, integer-valued polynomials.** Fix $j$ and let $c = c_j$, of degree at most $d$. The values $c(N)$, $N \ge 1$, are integers. The $(d+1)$-st difference of $c$ is zero, so $c(0)$ is a combination of $c(1), \dots, c(d + 1)$ with integer coefficients, and it is an integer. So
$$
  c(N) = \sum_{k=0}^{d} g_k \binom{N}{k}
$$
with integers $g_k$, the differences of $c$ at $0$. Let $p$ be a prime and $p^m > d$. For $1 \le k \le d$ the binomial $\binom{p^m}{k}$ is divisible by $p$. So
$$
  c(p^m) \equiv c(0) \pmod p .
$$

**Item 1, the congruence.** Let $N = p^m$, with $m$ so large that $p^m > d$ and $p^m - p^{m-1} > j$. Let $Q \in \mathbb{Z}[q]$ be a polynomial in the class $x_N$. The Laurent polynomial $q^e Q - J_N$ is zero at all primitive $N$-th roots of unity. So it is $\Phi_N K$ with $K \in \mathbb{Z}[q, q^{-1}]$, where $\Phi_N$ is the cyclotomic polynomial. Modulo $p$ we have $q^{p^m} - 1 = (q - 1)^{p^m}$, and so
$$
  \Phi_{p^m}(q) = \frac{q^{p^m} - 1}{q^{p^{m-1}} - 1} \equiv (q - 1)^{p^m - p^{m-1}} = h^{\,p^m - p^{m-1}} \pmod p .
$$
So the coefficients of $h^j$ in $(1 + h)^e Q(1 + h)$ and in $J_N(1 + h)$ are congruent modulo $p$. As $N > j$, the first one is the coefficient $T_j$ of $h^j$ in $(1 + h)^e\, T(x)$. The second one is $c(N) \equiv c(0)$. So $T_j - c(0)$ is an integer that is divisible by every prime $p$, and it is $0$.

**Item 2, a functional equation.** For $L \ge 0$ and a unit $a$ of $\mathbb{Z}[q, q^{-1}]$ let $(a;q)_n = \prod_{k=0}^{n-1} (1 - a q^k)$ and
$$
  S_L(a) = \sum_{n=0}^{L-1} a^n\, (a;q)_{n+1} .
$$
We claim
$$
  S_L(a) + q^2 a^3\, S_L(aq) = 1 - q a^2 - a^L\, (aq;q)_L\, \bigl(1 - q^{L+1} a^2\bigr) .
$$
For $L = 0$ both sides are $0$. When $L$ goes to $L + 1$, both sides change by $a^L (aq;q)_L$ times
$$
  1 - a + q^{L+2} a^3 - q^{2L+3} a^4 .
$$
On the left this is $(1 - a) + q^{L+2} a^3 (1 - a q^{L+1})$. On the right it is $(1 - q^{L+1} a^2) - a (1 - a q^{L+1})(1 - q^{L+2} a^2)$. So the claim holds by induction.

Let $Z_N = S_N(q^{-N})$. We put $a = q^{-N-1}$ and $L = N + 1$. Then $(aq;q)_L = 0$, because its last factor is $1 - q^{-N} q^{N}$. For the same reason the last term of $S_{N+1}(q^{-N})$ is zero, and $S_{N+1}(q^{-N}) = Z_N$. So
$$
  Z_{N+1} = 1 - q^{-1-2N} - q^{-1-3N}\, Z_N , \qquad Z_0 = 0 .
$$

**Item 2, Morton's formula.** By [Morton's formula](#meqou-geometry-and-mass:thm:torus-knot-n-dim-jones) for $s = 2$, $t = 3$, $g = 1$ we have $(q^N - 1) J_N = M_N$ with
$$
  M_N = \sum_{j=0}^{N-1} \bigl( q^{\,6j^2 - 6Nj + j + 1} - q^{\,6j^2 - 6Nj + 5j - 2N + 2} \bigr) .
$$
In $M_{N+1}$ the exponents are $6j^2 - 6Nj - 5j + 1$ and $6j^2 - 6Nj - j - 2N$. The term $j = 0$ is $q - q^{-2N}$. In the terms $1 \le j \le N$ we put $j = N - i$. The exponents are then $6i^2 - 6Ni + 5i - 5N + 1$ and $6i^2 - 6Ni + i - 3N$. These are the second and the first exponent of the term $i$ of $M_N$, minus $1 + 3N$. So
$$
  M_{N+1} = q - q^{-2N} - q^{-1-3N} M_N , \qquad M_0 = 0 .
$$
This is the recursion for $q Z_N$. So $M_N = q Z_N$. In $Z_N$ we have $(q^{-N};q)_{n+1} = (1 - q^{-N})\,(q^{1-N};q)_n$. As $q^N - 1 = q^N (1 - q^{-N})$, we get
$$
  J_N = q^{1-N} \sum_{n=0}^{N-1} q^{-nN}\, (q^{1-N};q)_n .
$$
This is an identity in $\mathbb{Z}[q, q^{-1}]$. We put $q = z$ with $z^N = 1$. Then the right side is $z \sum_{n < N} (z;z)_n = z\,F(z)$, because $F_N$ is the class of $\sum_{n < N} (q;q)_n$.

**Item 3.** The first condition of item 1 is item 2. For the second one we use [Habiro's sum for the trefoil](#meqou-geometry-and-mass:thm:torus-knot-n-dim-jones), which we may write as
$$
  J_N = \sum_{m \ge 0} q^{-m(m+2)} \prod_{k=1}^{m} \bigl(1 - q^{k+N}\bigr)\bigl(1 - q^{k-N}\bigr) ,
$$
because the terms with $m \ge N$ are zero. For $q = 1 + h$ the coefficients of $q^{k \pm N}$ are polynomials in $N$, and the constant coefficient is $1$. So the term $m$ is divisible by $h^{2m}$. For a fixed $j$ only the terms with $2m \le j$ count, and the coefficient of $h^j$ in $J_N$ is a polynomial in $N$. Its value at $N = 0$ is the coefficient of $h^j$ in $\sum_m q^{-m(m+2)} \prod_{k=1}^{m} (1 - q^k)^2$. By item 1, the two sides of item 3 have the same Taylor series. An element of the Habiro ring is determined by its Taylor series at $q = 1$ \cite[Theorem 5.4]{habiro2004cyclotomic}. So the two sides are equal. $\blacksquare$
