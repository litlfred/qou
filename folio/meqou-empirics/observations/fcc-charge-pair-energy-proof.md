*The function $G$.* Put $\lambda(k) = \tfrac13(\cos k_1\cos k_2 + \cos k_2\cos k_3 + \cos k_1\cos k_3)$. The mean of $e^{i e\cdot k}$ over $e \in N$ is $\lambda(k)$, so the equation for $G$ says that its Fourier transform times $1 - \lambda$ is one, and
$$
  G(v) = \frac1{(2\pi)^3}\int_{[-\pi,\pi]^3} \frac{\cos(v\cdot k)}{1 - \lambda(k)}\,dk .
$$
The integrand is singular only where $\lambda = 1$, and there like $1/|k|^2$, which is integrable in three dimensions. By the Riemann–Lebesgue lemma this $G$ tends to zero. It is the only solution that does: the difference of two solutions equals its mean over neighbours at every site. A positive maximum would then be shared by all neighbours and spread to infinity, where the difference tends to zero. The same holds for a negative minimum, so the difference vanishes.

*(a)* At $v = 0$ the integral is Watson's triple integral for this lattice, whose value is the stated one. The coordinate permutations and sign changes preserve $N$ and hence $G$, so $G$ has one value on $N$. The equation at the origin then reads $G(0) - G(e) = 1$.

*(b)* For large $v$ the integral is governed by small $k$, where $1 - \lambda(k) = \tfrac13|k|^2 + O(|k|^4)$. The inverse Fourier transform of $3/|k|^2$ over $\mathbb{R}^3$ is $3/(4\pi|v|)$. The function $1-\lambda$ also vanishes at the corners of the cube, which are one point modulo $2\pi$. There it has the same expansion, and for $v \in \Lambda$ the factor $\cos(v\cdot k)$ behaves as it does at $k = 0$, because $v_1+v_2+v_3$ is even. The two points together give $3/(2\pi|v|)$.

*(c)* Suppose that $m = G(v)$ satisfies $G(u) \ge m$ for every $u \ne 0$ in $\Lambda$. Then $G(0) \ge m$ as well, since $G(0)$ is one more than a mean of such values. So $m$ is the least value of $G$ on $\Lambda$. At a site $u$ with $G(u) = m$, the equation says that the mean of $G$ over the twelve neighbours of $u$ is at most $m$. None of the twelve values is below $m$, so each of them equals $m$. Starting from $v$ and always stepping by $(1,1,0)$, we find $G = m$ along a half-line. Far out on it $G$ is positive by (b), so $m > 0$. But $G$ tends to zero along it, so $m = 0$. This is a contradiction.

At a nearest neighbour $e$ one can see the smaller value directly. Of the twelve neighbours of $e$ one is the origin, where $G$ is larger by $1$. The mean of all twelve is $G(e)$, so the other eleven have a mean below $G(e)$.
