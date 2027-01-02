Let $R$ be a commutative ring, $q \in R$ a unit, $f \in R[X]$ a monic polynomial of degree $r \ge 1$, and $n \ge 1$. The *Ariki–Koike algebra* $H_n(q, f)$ is the $R$-algebra with the generators $\tau, g_1, \dots, g_{n-1}$ and the relations
$$
\begin{gathered}
  f(\tau) = 0 , \qquad g_i^2 = 1 + (q - q^{-1})\,g_i , \\
  g_i g_{i+1} g_i = g_{i+1} g_i g_{i+1} , \qquad g_i g_j = g_j g_i \ \ (\lvert i - j\rvert \ge 2) , \\
  \tau g_1 \tau g_1 = g_1 \tau g_1 \tau , \qquad \tau g_i = g_i \tau \ \ (i \ge 2) .
\end{gathered}
$$
Let $x_1 = \tau$ and $x_{k+1} = g_k x_k g_k$.

*$H_n(q, f)$ is a free $R$-module of rank $r^n\,n!$. A basis are the products*
$$
  \prod_{j=1}^{n} \bigl( g_{j-1} g_{j-2} \cdots g_{k_j} \bigr)\, x_{k_j}^{a_j} , \qquad 1 \le k_j \le j , \quad 0 \le a_j < r ,
$$
*with the factors in the order $j = 1, 2, \dots, n$ from left to right. For $k_j = j$ the product of the $g$ is empty.*

Nothing is assumed about the roots of $f$. They need not be units, they may coincide, and $f$ need not split over $R$.

*Meaning.* The generators and all relations except $f(\tau) = 0$ and the one for $g_i^2$ are those of the braid group of the annulus: $g_i$ is a crossing of neighbouring strands, and $\tau$ is the first strand, going once around the hole. Then $x_k$ is the strand $k$, going around the hole and the strands before it. So $H_n(q, f)$ describes $n$ strands near an obstacle for which one turn around the obstacle satisfies the equation $f$.

*Examples.* For $f = X - 1$ we have $\tau = 1$. Then $H_n(q, f)$ is the Hecke algebra of the symmetric group, and $x_k$ is the operator $T(k)$ of [the page on the power sums of the Murphy operators](#prop:power-sums-of-murphy-operators). For $q = 1$ and $f = X^r - 1$ we get the group algebra of the group $G(r, 1, n)$ of the monomial matrices whose non-zero entries are $r$-th roots of unity, if $R$ contains $\mathbb{Z}$. For $f = (X - Q)(X + Q^{-1})$ it is the Hecke algebra of type $B_n$ with two parameters.

The algebra and the theorem are due to Ariki and Koike \cite{ariki-koike1994}, for a product $f = \prod_i (X - u_i)$; they use the basis of the products $x_1^{a_1} \cdots x_n^{a_n}\,g_w$ with $w \in S_n$. The general case follows by an extension of the ring, which is in the proof.
