Off the unit circle the size of $[n]_q$ decides everything, and the ratio of two consecutive terms is enough. On the unit
circle $[n]_q$ comes back near $0$ again and again, and the product $[n]_q!$ of many such factors is hard to estimate
directly. The way out is to take a logarithm: the logarithm of the series has simple coefficients, with one small factor
each, and it has the same radius.

*Items 1 and 2, the radius.* The quotient of the coefficients of $x^{n+1}$ and $x^n$ is $1/[n+1]_q$, and
$(1 - q)[n]_q = 1 - q^n$. For $\lvert q \rvert > 1$ this gives
$\lvert [n]_q \rvert \geq (\lvert q \rvert^n - 1)/\lvert 1 - q \rvert \to \infty$, so the radius is infinite. For
$\lvert q \rvert < 1$ it gives $[n]_q \to (1-q)^{-1}$, so the radius is $\lvert 1 - q \rvert^{-1}$.

*Item 1, the order.* Take an integer $m > 1/\varepsilon$. For $\lvert x \rvert \geq 1$ put $y = \lvert x \rvert^{1/m}$. One term of
the exponential series gives
$$
  \lvert x \rvert^n = y^{mn} \leq (mn)!\; e^{y} \leq (mn)!\; e^{\lvert x \rvert^\varepsilon},
$$
and for $\lvert x \rvert \leq 1$ the outer inequality is clear. So the sum is at most $C e^{\lvert x \rvert^\varepsilon}$ with
$C = \sum_n (mn)! / \lvert [n]_q! \rvert$. This $C$ is finite: the quotient of consecutive terms is at most
$(m(n+1))^m / \lvert [n+1]_q \rvert$, a polynomial over an exponentially growing sequence.

*Item 2, the asymptotics.* Let $P_n = (1-q) \cdots (1-q^n) = (1-q)^n [n]_q!$. The product $(q;q)_\infty$ converges absolutely
and has no zero factor, so it is not $0$. The $P_n$ are bounded, for example by
$B = \prod_{k \geq 1} (1 + \lvert q \rvert^k)$, and
$\lvert P_n - P_{n+1} \rvert = \lvert P_n \rvert\, \lvert q \rvert^{n+1} \leq B \lvert q \rvert^{n+1}$. Summing the geometric series,
$\lvert P_n - (q;q)_\infty \rvert \leq B \lvert q \rvert^{n+1} / (1 - \lvert q \rvert)$.

*Item 3.* As $1/[n]_q! = (1-q)^n / P_n$, the identity $\exp_q(x) = C((1-q)x)$ holds with the series $C$ below, and rescaling $x$ divides the
radius by $\lvert 1 - q \rvert$. So it is enough to show that
$$
  C(x) = \sum_{n \geq 0} \frac{x^n}{P_n} \qquad\text{and}\qquad L(x) = \sum_{n \geq 1} \frac{x^n}{1 - q^n}
$$
have the same radius, since that of $L$ is $\liminf \lvert 1 - q^n \rvert^{1/n}$ by the root formula. Three identities of formal
power series are used.

- $(1 - x)\, C(x) = C(qx)$, because $(1 - q^n)/P_n = 1/P_{n-1}$.
- $C(x)\, D(x) = 1$ for $D(x) = \sum_n (-1)^n q^{\binom n2} x^n / P_n$. In the same way $D(x) = (1-x)\, D(qx)$, so
  $F = C D$ satisfies $F(qx) = F(x)$. Its coefficients satisfy $(q^n - 1) F_n = 0$, so $F$ is its constant term $1$.
- $x\, C'(x) = L(x)\, C(x)$. Let $W = x\, C'(x)\, D(x)$. Applying $x\,\frac{d}{dx}$ to the first identity and multiplying by
  $D(qx) = D(x)/(1-x)$ gives $W(qx) = W(x) - x/(1-x)$. So $(1 - q^n) W_n = 1$ for $n \geq 1$, and $W_0 = 0$; that is
  $W = L$. Multiply by $C$.

Now let $a_n = 1/\lvert P_n \rvert$ and $b_n = 1/\lvert 1 - q^n \rvert$. As $\lvert q \rvert = 1$, the coefficients of $D$ also have
absolute values $a_n$. This is the point at which the unit circle is used.

*The radius of $L$ is at least that of $C$.* Let $r < r'$ be smaller than the radius of $C$, so that $a_n r'^n$ is bounded.
Then $\sum_n n\, a_n r^n$ converges and $a_n r^n$ is bounded. The coefficients of $L = (x C')\, D$ satisfy
$b_n r^n \leq \sum_{k+j=n} (k\, a_k r^k)(a_j r^j)$, which is bounded.

*The radius of $C$ is at least that of $L$.* Let $r$ be smaller than the radius of $L$, so that $K = \sum_n b_n r^n$ is
finite. From $x C' = L C$, the numbers $A_n = a_n r^n$ satisfy
$$
  n\, A_n \leq \sum_{k=1}^{n} b_k r^k\, A_{n-k} \leq K \max_{j < n} A_j .
$$
For $n \geq K$ this gives $A_n \leq \max_{j<n} A_j$. So $(A_n)$ is bounded.

*The bound.* $\lvert 1 - q^n \rvert \leq 2$ and $2^{1/n} \to 1$, so the lower limit is at most $1$.

*Item 4.* Let $\lVert t \rVert$ be the distance from $t$ to the nearest integer. As
$\lvert 1 - e^{2\pi i t} \rvert = 2\, \lvert \sin \pi t \rvert$, it lies between $4 \lVert t \rVert$ and $2\pi \lVert t \rVert$. If $\theta$ is
Diophantine, then $4c\, n^{-\tau} \leq \lvert 1 - q^n \rvert \leq 2$, and the $n$-th roots of both bounds tend to $1$.

For the second part let $U_N$ be the set of the $\theta$ with $\lVert n\theta \rVert < (N+1)^{-n}$ for some $n > N$. It is open, and it
contains every rational number $p/d$: take $n = d(N+1)$. So $U_N$ is open and dense, and by Baire's theorem the
intersection of all $U_N$ with the irrational numbers, a dense $G_\delta$ set, is dense. For $\theta$ in it and every $N$ there is
$n > N$ with $\lvert 1 - q^n \rvert^{1/n} \leq (2\pi)^{1/n}/(N+1) \leq 2\pi/(N+1)$. So the lower limit is $0$.

*Item 5.* Reversing the order of summation, $[n+1]_q = q^n [n+1]_{q^{-1}}$. The product over $n$ is the first formula. As
$q \to \infty$, $[n]_{q^{-1}}! \to [n]_0! = 1$. At $q = 1$, $[n]_1 = n$. $\square$
