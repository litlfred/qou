[The coloured Jones polynomials of a knot satisfy a linear recursion](#prop:coloured-jones-q-holonomic) in the colour. This page gives explicit recursions for the knots $3_1$, $4_1$, $5_2$ and $6_1$. They are for the normalised polynomials, and they have a right side that is not $0$. The recursions hold for every invertible $q$ in every commutative ring, so also at roots of unity.

*Notation.* The $q$ of this page is the square of the $q$ on [the page of the twist knots](#thm:coloured-jones-twist-knots). Let $q$ be a unit of a commutative ring. For $n \ge 0$ let
$$
  U_n(q) = \sum_{k=0}^{n} q^{k^2 + k} \binom{n}{k}_{\!q} , \qquad
  P_n(N) = \prod_{j=1}^{n} \bigl( q^{N} + q^{-N} - q^{j} - q^{-j} \bigr) , \qquad
  J(N) = \sum_{n=0}^{N-1} c_n\, P_n(N) .
$$
By [the formula for the twist knots](#thm:coloured-jones-twist-knots), $J(N)$ is the Jones polynomial with the colour of dimension $N$, divided in $\mathbb{Z}[q^{\pm 1}]$ by its value at the unknot, for

| knot | $c_n$ |
|---|---|
| $3_1 = K_1$ (left-handed trefoil) | $(-1)^n q^{n(n+3)/2}$ |
| $4_1 = K_{-1}$ (figure-eight knot) | $1$ |
| $5_2 = K_2$ | $(-1)^n q^{n(n+3)/2}\, U_n(q)$ |
| $6_1 = K_{-2}$ | $U_n(q^{-1})$ |

So $J(0) = 0$ and $J(1) = 1$.

1. *For every $N \ge 0$ and with $m = q^N$ the following equations hold.*

*For $3_1$:*
$$
  q^2 m^3 (1 - m)\, J(N) + (1 - q m)\, J(N+1) = m\,(1 - q m^2) .
$$

*For $4_1$:*
$$
\begin{aligned}
  & q^2 m^2 (m - 1)(q^3 m^2 - 1)\, J(N) \\
  &\; - (q m - 1)^2 (q m + 1) \bigl( q^4 m^4 - q^3 m^3 - (q^3 + q)\, m^2 - q m + 1 \bigr)\, J(N+1) \\
  &\; + q^2 m^2 (q^2 m - 1)(q m^2 - 1)\, J(N+2) \\
  &= q m\, (q m + 1)(q m^2 - 1)(q^3 m^2 - 1) .
\end{aligned}
$$

*For $5_2$:*
$$
\begin{aligned}
  & q^9 m^7 (m - 1)(q^2 m - 1)(q^2 m + 1)(q^5 m^2 - 1)\, J(N) \\
  &\; - q^5 m^2 (q m - 1)^2 (q m + 1)(q^5 m^2 - 1)\, f_1\, J(N+1) \\
  &\; + q\, (q^2 m - 1)^2 (q^2 m + 1)(q m^2 - 1)\, f_2\, J(N+2) \\
  &\; + (q m - 1)(q m + 1)(q^3 m - 1)(q m^2 - 1)\, J(N+3) \\
  &= q^4 m^2 (q m + 1)(q^2 m + 1)(q m^2 - 1)(q^3 m^2 - 1)(q^5 m^2 - 1) ,
\end{aligned}
$$
*where*
$$
\begin{aligned}
  f_1 &= q^6 m^5 - 2 q^5 m^4 - (q^5 + q^2)\, m^3 + (q^4 - q^3 - q^2 + q)\, m^2 + q m - 1 , \\
  f_2 &= q^9 m^5 - q^7 m^4 - (q^7 - q^6 - q^5 + q^4)\, m^3 + (q^5 + q^2)\, m^2 + 2 q^2 m - 1 .
\end{aligned}
$$

*For $6_1$:*
$$
\begin{aligned}
  & q^8 m^4 (m - 1)(q^3 m - 1)(q^3 m + 1)(q^5 m^2 - 1)(q^7 m^2 - 1)\, J(N) \\
  &\; - q^5 m^2 (q m - 1)^2 (q m + 1)(q^3 m - 1)(q^3 m + 1)(q^7 m^2 - 1)\, g_1\, J(N+1) \\
  &\; + q\, (q m^2 - 1)(q^2 m - 1)^2 (q^2 m + 1)(q^7 m^2 - 1)\, g_2\, J(N+2) \\
  &\; - (q m - 1)(q m + 1)(q m^2 - 1)(q^3 m - 1)^2 (q^3 m + 1)\, g_3\, J(N+3) \\
  &\; + q^{12} m^4 (q m - 1)(q m + 1)(q m^2 - 1)(q^3 m^2 - 1)(q^4 m - 1)\, J(N+4) \\
  &= q^6 m^2 (q m + 1)(q^2 m + 1)(q^3 m + 1)(q m^2 - 1)(q^3 m^2 - 1)(q^5 m^2 - 1)(q^7 m^2 - 1) ,
\end{aligned}
$$
*where*
$$
\begin{aligned}
  g_1 &= (1 +q)\, - (2q^{2} +q^{3})\,m - (q +q^{2} -q^{3} +q^{5} +q^{6})\,m^{2} \\
  &\qquad + (q^{3} -q^{5} -q^{6} +q^{7})\,m^{3} - (q^{4} -q^{6} -q^{7} +q^{8})\,m^{4} - q^{8} m^{5} \\
  &\qquad + q^{9} m^{6} , \\
  g_2 &= 1 - (2q^{2} +q^{3})\,m - (q^{2} +q^{3} -q^{4} -q^{5} +q^{6})\,m^{2} \\
  &\qquad + (2q^{4} +q^{5} -2q^{6} -q^{7} +2q^{8} +q^{9})\,m^{3} + (q^{5} -q^{6} +3q^{8} +3q^{9})\,m^{4} \\
  &\qquad + (2q^{8} +q^{9} -2q^{10} -q^{11} +2q^{12} +q^{13})\,m^{5} \\
  &\qquad - (q^{10} +q^{11} -q^{12} -q^{13} +q^{14})\,m^{6} - (2q^{14} +q^{15})\,m^{7} + q^{16} m^{8} , \\
  g_3 &= 1 - q^{3} m - (q^{3} -q^{5} -q^{6} +q^{7})\,m^{2} + (q^{6} -q^{8} -q^{9} +q^{10})\,m^{3} \\
  &\qquad - (q^{8} +q^{9} -q^{10} +q^{12} +q^{13})\,m^{4} - (2q^{13} +q^{14})\,m^{5} \\
  &\qquad + (q^{15} +q^{16})\,m^{6} .
\end{aligned}
$$

2. *Let $E$ be the left side of one of these equations with $L^j$ in place of $J(N + j)$. At $q = 1$ and $m = M^2$ we get*

| knot | $E$ at $q = 1$, $m = M^2$ |
|---|---|
| $3_1$ | $-(M^2 - 1)\, (L + M^6)$ |
| $4_1$ | $(M^2 - 1)^2 (M^2 + 1)\, A_{4_1}$ |
| $5_2$ | $(M^2 - 1)^3 (M^2 + 1)^2\, A_{5_2}$ |
| $6_1$ | $(M^2 - 1)^4 (M^2 + 1)^3\, A_{6_1}$ |

*with $A_{4_1} = M^4 L^2 - (M^8 - M^6 - 2M^4 - M^2 + 1)\, L + M^4$, and*
$$
\begin{aligned}
  A_{5_2} &= L^3 + (M^{10} - M^8 + 2M^4 + 2M^2 - 1)\, L^2 \\
  &\qquad - (M^{14} - 2M^{12} - 2M^{10} + M^6 - M^4)\, L + M^{14} , \\
  A_{6_1} &= M^8 L^4 - (2M^{12} - 3M^{10} - 3M^8 - M^2 + 1)\, L^3 \\
  &\qquad + (M^{16} - 3M^{14} - M^{12} + 3M^{10} + 6M^8 + 3M^6 - M^4 - 3M^2 + 1)\, L^2 \\
  &\qquad - (M^{16} - M^{14} - 3M^8 - 3M^6 + 2M^4)\, L + M^8 .
\end{aligned}
$$

The polynomials in item 2 are the A-polynomials of the four knots as printed in the tables of Garoufalidis and Sun \cite{garoufalidis-sun2010}, without the factor $L - 1$. Other tables use $L^{-1}$ in place of $L$. We do not prove here that they are the A-polynomials. For $4_1$ see [the A-polynomial from the gluing equations](#prop:a-polynomial-of-figure-eight-from-gluing). That the recursion of minimal order gives the A-polynomial at $q = 1$ is the AJ conjecture of Garoufalidis \cite{garoufalidis2004}.

The coefficient of the highest term contains the factor $q^d m - 1$, where $d$ is the order of the recursion. It is $0$ if $q^{N+d} = 1$. So at a root of unity the recursion is true, but it does not determine every $J(N)$ from the earlier ones.

*Example.* For $3_1$ and $N = 1$ we have $m = q$, and the equation is $q^5 (1 - q) + (1 - q^2)\, J(2) = q\,(1 - q^3)$. So $J(2) = q + q^3 - q^4$, the Jones polynomial of the left-handed trefoil in the variable $t = q^{-1}$.

**Earlier work.** Garoufalidis found recursions for $3_1$ and $4_1$ with a computer and checked his conjecture for them \cite{garoufalidis2004}. Takata obtained the A-polynomial of twist knots from recurrences for the summand \cite{takata2004}. Garoufalidis and Sun computed the recursions of the twist knots $K_p$ for $-8 \le p \le 11$ \cite{garoufalidis-sun2010}. The four recursions above are the ones in their Theorem 1, the first one with the opposite sign. They also prove that the order is minimal, and deduce the conjecture for these knots. Lê proved the conjecture for a large class of two-bridge knots \cite{le2006}.

What we add is a formal proof for $4_1$, $5_2$ and $6_1$, at every unit of every commutative ring. For $3_1$ the formal proof is over a field, and the proof over every ring is only on paper. We do not prove that the order is minimal.
