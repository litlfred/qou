*Let $J_N(q) \in \mathbb{Z}[q^{\pm 1}]$ be the coloured Jones polynomial of the standard diagram of the knot $5_2$ in the $N$-dimensional representation, with
value $1$ at the unknot. Let $\mathrm{Vol}(5_2)$ be the volume of [the hyperbolic structure on its complement](#meqou-geometry-and-mass:thm:five-two-complement).*

1. *There is a number $C > 0$ with*

$$
\bigl| J_N(e^{2\pi i/N}) \bigr| \;\sim\; C\, N^{3/2}\, e^{N\, \mathrm{Vol}(5_2)/2\pi} \qquad (N \to \infty).
$$

2. *Consequently*

$$
\lim_{N \to \infty} \frac{2\pi}{N} \log \bigl| J_N(e^{2\pi i/N}) \bigr| \;=\; \mathrm{Vol}(5_2).
$$

So the [volume conjecture](#conj:kashaev-volume-conjecture) holds for $5_2$. The first proof is due to Ohtsuki \cite{ohtsuki2016}, who also finds the constant and the full
asymptotic expansion. The proof below is a different one, and it uses no result of that paper. It compares $5_2$ with two smaller knots, the trefoil knot and the
figure-eight knot.

**Proof.** Put $q = e^{2\pi i/N}$ and $(q)_l = (1-q)(1-q^2)\cdots(1-q^l)$. Write $(\bar q)_l$ for the complex conjugate of $(q)_l$.

*Step 1: the starting point.* By [the formula for twist knots](#meqou-geometry-and-mass:thm:coloured-jones-twist-knots), and because $q^N = 1$,

$$
J_N = \sum_{n<N} q^n (q)_n^2 \sum_{j \le n} q^{j^2+j} \binom{n}{j}_{\!q}.
$$

*Step 2: a product of two single sums.* The identity $(q)_{N-1-k}\,(\bar q)_k = N$ and $q$-Vandermonde at a root of unity turn the double sum into

$$
N^2 q\, J_N \;=\; S \cdot (T - \varphi) + E, \qquad
S = \sum_{l<N} (q)_l^2\, (\bar q)_l, \quad T = \sum_{j<N} (q)_j, \quad \varphi = \sum_{j<\lfloor N/6 \rfloor} (q)_j .
$$

The factor $|1-q^j| = 2\sin(\pi j/N)$ is at most $1$ for $j \le N/6$ and for $j \ge 5N/6$, and at least $1$ in between. So $|(q)_l|$ decreases, then increases, then decreases.
Together with $|(q)_l|\,|(q)_{N-1-l}| = N$ this bounds every term that was left out by $N^3 \sum_l |(q)_l|^2$, and it gives

$$
|\varphi| \le N, \qquad |E| \le 2 N^5 \sum_{l<N} |(q)_l|^2 = 2N^5\, \langle 4_1 \rangle_N .
$$

The last sum is [the Kashaev invariant of the figure-eight knot](#meqou-geometry-and-mass:thm:figure-eight-borromean-volume-conjecture). It grows like $e^{N\,\mathrm{Vol}(4_1)/2\pi}$ up to a power of $N$.
Since [$\mathrm{Vol}(4_1) < \mathrm{Vol}(5_2)$](#meqou-geometry-and-mass:prop:figure-eight-volume-below-five-two), the term $E$ will be negligible.

*Step 3: the trefoil factor.* The sum $T$ is, up to a root of unity, [the Kashaev invariant of the trefoil knot](#meqou-geometry-and-mass:thm:torus-knot-kashaev-volume-zero). For this knot the finite sum in
the expansion has four terms, with equal phases, and the constant is $1$: $|T| \sim N^{3/2}$. Hence also $|T - \varphi| \sim N^{3/2}$.

*Step 4: $S$ as a contour integral.* The quotient of two successive terms of $S$ is $-q^{-l}(1-q^l)^3$. This recursion has an analytic solution $f(z)$ on the strip $|\operatorname{Re} z| < 1$, built
from an interpolation of $(q)_l$. Let $P(z)$ be the sum of the $N$ successive products of quotients starting at $z$, so that $P(0) = S$. By the residue theorem
$S$ is the integral of $f(z)P(z)/(e^{2\pi i z}-1)$ around a rectangle of width $1$ about $0$. On the horizontal sides the sum $P$ unfolds the
segment of length $1$ into a segment of length $N$. On the vertical sides the difference of the two integrands is elementary and small.

*Step 5: the upper side.* On the upper side, at height $\eta N$, $f$ is an exponential of dilogarithms, and the integrand is
$e^{N\Psi(\tau)}$ times a bounded factor, with $\tau = z/N$ and

$$
\Psi(\tau) = \pi i \tau - \pi i \tau^2 - \frac{3}{2\pi i} \operatorname{Li}_2\bigl(e^{2\pi i \tau}\bigr).
$$

The critical point $\tau_0 = t_0 + i\eta$ satisfies $(1-X)^3 = -X$ with $X = e^{2\pi i \tau_0}$. On the line $\operatorname{Im}\tau = \eta$ the
derivative of $\operatorname{Re}\Psi$ in the direction of the line is $2\pi\eta + 3\log|1-e^{2\pi i\tau}|$, which grows with the distance of $\operatorname{Re}\tau$ from the nearest integer. So
$\operatorname{Re}\Psi$ has its only maximum over $-\tfrac12 \le \operatorname{Re}\tau \le 1$ at $\tau_0$. Laplace's method gives $|S| \sim c\, N^2 e^{N \operatorname{Re}\Psi(\tau_0)}$ with
$c > 0$, once the other sides are shown to be smaller. The vertical sides are at most $e^{\pi \eta N}$ up to a power of $N$, and $\pi\eta$ is the value of $\operatorname{Re}\Psi$ at the end $1 + i\eta$ of the line, which is
below the maximum. The lower side can be moved down until its contribution is at most $e^{\varepsilon N}$ up to a power of $N$, for any $\varepsilon > 0$.

*Step 6: the critical value is the volume.* The critical equation gives $\operatorname{Re}\Psi(\tau_0) = -\tfrac{3}{2\pi} D(X)$ with the Bloch–Wigner function $D$. The number
$1/(1-\bar X)$ is a root of $z^3 - z^2 + 1$ in the upper half plane, the shape of the three ideal tetrahedra of the complement, and $D(1/(1-\bar X)) = D(\bar X) = -D(X)$. So
$2\pi \operatorname{Re}\Psi(\tau_0) = 3D(1/(1-\bar X)) = \mathrm{Vol}(5_2)$.

*Conclusion.* By steps 3 to 6 the product $S(T-\varphi)$ has absolute value asymptotic to $c\, N^{7/2} e^{N\,\mathrm{Vol}(5_2)/2\pi}$, and $E$ is exponentially smaller. Division by
$N^2$ gives part 1, and the logarithm gives part 2. $\square$
