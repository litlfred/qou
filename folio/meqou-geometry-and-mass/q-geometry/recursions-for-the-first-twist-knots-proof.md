**Item 1, the method.** This is creative telescoping. Let $m = q^N$ and
$$
  T_n(m) = \prod_{j=1}^{n} (1 - m q^j)(1 - m^{-1} q^j) = (-1)^n q^{n(n+1)/2}\, P_n(N) .
$$
For $N \ge 1$ and $n \ge N$ this is $0$, because of the factor with $j = N$. So we can extend the sum for $J(N)$ to any upper bound that is at least $N - 1$. For $N = 0$ we do not need this, because the coefficient of $J(0)$ has the factor $m - 1 = 0$. Let $a_j$ be the coefficients of the recursion and $d$ its order. It is enough to find $G_n$ with
$$
  \sum_{j=0}^{d} a_j\, c_n\, P_n(N + j) = G_{n+1} - G_n \qquad (0 \le n < N + d) , \tag{1}
$$
with $G_{N + d} = 0$ and $-G_0$ equal to the right side of the recursion. Then we sum over $n$.

**The trefoil.** Here $c_n P_n(N) = q^n T_n(m)$. Put $G_0 = -m\,(1 - q m^2)$ and, for $n \ge 1$,
$$
  G_n = (m - 1)(q m^2 - 1)\,(1 - m q^n)\, T_{n-1}(m) .
$$
To check (1), let $X = q^n$. We have
$$
  (1 - q m)\, T_n(q m) = (1 - q m X)\,(1 - m^{-1})\,(1 - m X)\, T_{n-1}(m) \qquad (n \ge 1) ,
$$
since both sides are products of the same factors. We divide (1) by $(m - 1)(1 - m X)\, T_{n-1}(m)$, and use $T_n(m) = T_{n-1}(m)(1 - mX)(1 - m^{-1}X)$. What is left is
$$
  -q^2 m^3 X (1 - m^{-1} X) + m^{-1} X (1 - q m X)
  = (q m^2 - 1)\bigl( (1 - q m X)(1 - m^{-1} X) - 1 \bigr) ,
$$
an identity of polynomials. (Nothing is divided in the proof: we multiply the last identity by the common factor.) For $n = 0$ equation (1) is $q^2m^3(1 - m) + (1 - qm) = G_1 - G_0$, which is checked directly. At the top, $G_{N+1}$ has the factor $T_N(m)$, which is $0$ for $N \ge 1$, and for $N = 0$ it has the factor $m - 1 = 0$.

**The figure-eight knot.** Here the function is, as a rational function of $X = q^n$ and $m$,
$$
  G_n = - \frac{q m X\,(q m + 1)(q m^2 - 1)(q^3 m^2 - 1)(1 - m)(1 - q m)}{(X - m)(X - q m)}\; P_n(N) .
$$
At $n = 0$ it is $-q m (q m + 1)(q m^2 - 1)(q^3 m^2 - 1)$. Equation (1) becomes an identity of rational functions when we divide it by $P_n(N)$ and use
$$
  \frac{T_n(q m)}{T_n(m)} = \frac{(1 - q m X)(m - 1)}{(1 - q m)(m - X)} , \qquad
  \frac{P_{n+1}(N)}{P_n(N)} = m + m^{-1} - q X - q^{-1} X^{-1} .
$$
The factors $X - m$ and $X - q m$ can be $0$ at $m = q^N$. For $n \ge 2$ they cancel against factors of $P_n(N)$, because the factor with $j = n$ is $-X^{-1}(X - m)(X - m^{-1})$ and the one with $j = n - 1$ is a unit times $(X - qm)(X - q m^{-1})$. So $G_n$ is a Laurent polynomial in $q$ and $m$, and it has no denominator except powers of $q$ and $m$. The cases $n = 0$ and $n = 1$ are checked directly. At $n = N + 2$ the product that is left still contains the factor with $j = N$ if $N \ge 1$, so $G_{N+2} = 0$. For $N = 0$ it contains $1 - m = 0$.

**The knots $5_2$ and $6_1$.** The coefficient $c_n$ is now itself a sum. By Pascal's two rules for the $q$-binomial coefficients, it has a recursion without denominators:
$$
  U_{n+2} = (1 + q - q^{n+2} + q^{2n+4})\, U_{n+1} - q\,(1 - q^{n+1})\, U_n .
$$
So we look for $G_n$ of the form
$$
  G_n = (\alpha_n\, c'_n + \beta_n\, c'_{n+1}) \prod_{j=1}^{n} (1 - m q^j)(1 - m^{-1} q^{j-d}) ,
$$
where $c'_n$ is the coefficient of $T_n(m)$ in the sum for $J(N)$ and $d$ is the order, $3$ or $4$. With the recursion for $U$, equation (1) splits into two identities of polynomials in $q$, $q^n$, $m$ and their inverses, one for $c'_n$ and one for $c'_{n+1}$. The functions $\alpha_n$ and $\beta_n$ were found by a computer. They are long, so we do not print them. The function $G_n$ is `certG` in the Lean files `AJFiveTwoAnnihilation` and `AJSixOneAnnihilation`. There it is checked that (1) holds (for small $n$ separately), that $-G_0$ is the right side of the recursion, and that $G_{N+d} = 0$, because the factor with $j = N + d$ is $1 - q^{-N} q^{N}$. For $6_1$ the recursion for $U$ is used with $q^{-1}$ in place of $q$.

**Every ring.** All the identities are identities of Laurent polynomials in $q$ with integer coefficients, for each $N$ and $n$. So they hold for every unit $q$ of every commutative ring.

**Item 2.** We put $q = 1$ and $m = M^2$ in the coefficients and multiply out. $\square$
