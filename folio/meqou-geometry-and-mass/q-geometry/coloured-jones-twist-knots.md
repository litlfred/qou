*For $p \in \mathbb{Z}$ let $K_p$ be the twist knot whose standard diagram is a chain of $|p|$ full twists of two antiparallel strands, closed by a clasp with two negative crossings; the crossings of the chain are negative for $p > 0$ and positive for $p < 0$. So $K_0$ is the unknot, $K_1$ the left-handed trefoil, $K_{-1}$ the figure-eight knot. Write $\{k\} = q^k - q^{-k}$ and $[k] = \{k\}/\{1\}$, and let $J_K(N) \in \mathbb{Z}[q^{\pm 1}]$ be the Jones polynomial of $K$ coloured by the $N$-dimensional irreducible representation, with value $[N]$ at the unknot. For all $N \ge 1$,*

$$
  J_{K_p}(N) \;=\; [N] \sum_{i = 0}^{N-1} f_{p,i}(q)\, \prod_{j=1}^{i} \{N + j\}\{N - j\},
$$

*with $f_{0,0} = 1$, $f_{0,i} = 0$ for $i > 0$, and for $k \ge 1$*

$$
  f_{k,i}(q) = (-1)^i q^{i(i+3)}\, C_{k,i}(q^2), \qquad f_{-k,i}(q) = C_{k,i}(q^{-2}),
$$

$$
  C_{1,i}(x) = 1, \qquad C_{k+1,i}(x) = \sum_{j=0}^{i} x^{j^2 + j} \binom{i}{j}_{\!x} C_{k,j}(x).
$$

*The coefficients are Laurent polynomials with integer coefficients, so the formula holds for every invertible $q$ in every commutative ring.*

**Proof.** This is Theorem 5.1 of Masbaum \cite{masbaum2003}, who proved it with skein theory; the coefficients are due to Habiro. Here is a proof from the diagram itself. The idea is that the two strands of the chain carry $V \otimes V$, which splits into irreducible summands, and that both the twists and the clasp act on each summand by a number. What remains is to rewrite the number of the clasp.

Let $m = N - 1$, let $V$ be the $(m+1)$-dimensional irreducible quantum-$\mathfrak{sl}_2$ module, and write $q = s^2$. Work first where $s$ and all $\{k\}$, $k \ge 1$, are invertible.

*The chain is a power of one operator.* The value of the diagram is a sum over labellings of its edges. Sum over the inner edges of one full twist first. Its strands run in opposite directions, so its crossings are read sideways. By crossing symmetry a crossing $\check R^{\pm 1}$ read sideways is $\check R^{\mp 1}$, up to one cup coefficient and one cap coefficient. The cap coefficient of each twist cancels the cup coefficient of the next. So the chain contributes $W^{|p|}$, with $W = \check R^{2}$ for negative crossings and $W = \check R^{-2}$ for positive ones. In the same way the clasp contributes the operator $X$ obtained from $\check R^{2}$ by a quarter turn, and closing up gives

$$
  (-1)^m \operatorname{tr}\bigl((K \otimes K)\, X\, W^{|p|}\bigr).
$$

*Every factor is a number on each summand.* $V \otimes V$ is the sum of irreducible representations of dimensions $2n + 1$, $0 \le n \le m$, and $W$ and $X$ commute with the action, so each acts on the $n$-th summand by a number. The trace of $K \otimes K$ there is $[2n+1]$. The framing correction, by the writhe $-2p - 2$, turns the eigenvalue of $W^{|p|}$ into $q^{2n(n+1)p}$ and leaves the factor $q^{m(m+2)}$. With $\zeta_n$ the eigenvalue of $X$,

$$
  J_{K_p}(N) = (-1)^m q^{m(m+2)} \sum_{n=0}^{m} [2n+1]\, q^{2n(n+1)p}\, \zeta_n .
$$

The number $\zeta_n$ is found by applying $X$ to a highest weight vector and reading one coefficient. With $M = m - n$ and $\{k\}! = \{1\} \cdots \{k\}$ it is

$$
  \zeta_n = (-1)^M \sum_{j + k = M} q^{j(j+n+1) - k(k+n+1) - n(n+1)/2}\, \frac{\{n+k\}!\,\{n+j\}!}{\{n\}!\,\{k\}!\,\{j\}!} .
$$

*The clasp in the brackets of the colour.* The factors $\{N \pm j\}$ of the theorem do not appear in $\zeta_n$. They come from the identity

$$
  (-1)^m q^{m(m+2)} \zeta_n = (-1)^n \sum_{i=n}^{m} q^{i(i+3)/2}\,
     \frac{\{i\}!\,\{N+i\}!}{\{m-i\}!\,\{i+n+1\}!\,\{i-n\}!} .
$$

To prove it, put $x = q^2$ and $(\alpha)_r = \prod_{t<r}(1 - \alpha x^t)$. Up to a common factor the left side is $\sum_k \binom{M}{k}_x (\beta)_k (\beta)_{M-k}\, z^k$ with $\beta = x^{n+1}$ and $z = x^{m+1}$, a polynomial studied by Rogers, and the right side is another expansion of it:

$$
  x^{\binom{M}{2}} \beta^M \sum_{k=0}^{M} \binom{M}{k}_{\!x} (\beta)_k (\beta)_{M-k}\, z^k
  = \sum_{l=0}^{M} (-1)^l \binom{M}{l}_{\!x} x^{\binom{M-l}{2}} (\beta)_l\, (\beta z)_l\, (\beta^2 x^l)_{M-l} .
$$

This holds for all $\beta, z, x$ in a commutative ring. Expand $(\beta z)_l$ in powers of $z$ by the $q$-binomial theorem and compare coefficients of $z^k$. Since $(\beta)_{k+j} = (\beta)_k (\beta x^k)_j$ and $\binom{M}{k+j}_x \binom{k+j}{k}_x = \binom{M}{k}_x \binom{M-k}{j}_x$, what is needed is

$$
  \sum_{j=0}^{r} (-1)^j \binom{r}{j}_{\!x} x^{\binom{r-j}{2}} (u)_j\, (uy\,x^j)_{r-j} = x^{\binom{r}{2}} u^r (y)_r
$$

for $r = M - k$, $u = \beta x^k$, $y = \beta$. This is the $q$-analogue of the Chu–Vandermonde sum. Call its left side $S_r(u, y)$. Splitting the binomial coefficient by Pascal's rule gives $S_{r+1}(u,y) = x^r (1 - uy\,x^r)\, S_r(u, y) - (1 - u)\, S_r(ux, y)$, and the right side satisfies the same recursion.

*Collecting.* Insert the identity and sum over $n$ first. Because $\{N\} \prod_{j \le i} \{N+j\}\{N-j\} = \{N+i\}!/\{N-1-i\}!$, the sum becomes the one in the theorem with

$$
  f_{p,i} = q^{i(i+3)/2}\, \{i\}! \sum_{n=0}^{i} (-1)^n q^{2n(n+1)p}\, \frac{\{2n+1\}}{\{i+n+1\}!\,\{i-n\}!} .
$$

This is Masbaum's coefficient; his $a$ is $q$ here. For $p = 0$ the sum over $n$ is $0$ unless $i = 0$. For $p = k \ge 1$ it was evaluated by Habiro: Bailey's lemma passes from $k$ to $k + 1$ and produces the recursion for $C_{k,i}$ above. Replacing $q$ by $q^{-1}$ changes the sign of every bracket and turns $p$ into $-p$, which gives the formula for $f_{-k,i}$.

*Removing the assumption.* Both sides of the theorem are now elements of $\mathbb{Z}[q^{\pm 1}]$ that agree in the field $\mathbb{Q}(s)$, so they are equal. A ring homomorphism from $\mathbb{Z}[q^{\pm 1}]$ sends $q$ to any chosen invertible element, which gives the statement over every commutative ring, roots of unity included. $\square$

**Examples.** For the figure-eight knot all $f_{-1,i} = 1$, and for the left-handed trefoil $f_{1,i} = (-1)^i q^{i(i+3)}$. For $6_1 = K_{-2}$ and $5_2 = K_2$ the coefficients are the sums $C_{2,i}(x) = \sum_j x^{j^2+j} \binom{i}{j}_x$ at $x = q^{-2}$ and, up to the factor $(-1)^i q^{i(i+3)}$, at $x = q^2$.
