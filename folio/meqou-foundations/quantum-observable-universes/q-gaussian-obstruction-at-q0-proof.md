Write $[k]_q = 1 + q + \cdots + q^{k-1}$, and let $T(N) = \sum_\pi q^{\mathrm{cr}(\pi)}$ be the sum over the perfect matchings of $N$ points on a line. It is $0$ for odd $N$, and $T(2n) = T_n(q)$. The proof has five steps and a conclusion: the Fock space fails, the moments grow, a recurrence explains them, the recurrence gives the Hankel determinants, an explicit measure has these moments, and the growth excludes a moment-generating function.

**Step 1: no $q$-Fock space.** Take two modes with $a_i a_j^\dagger - q\, a_j^\dagger a_i = \delta_{ij}$ and a vacuum $\Omega$ with $a_i\Omega = 0$, on a space where $a_i^\dagger$ is adjoint to $a_i$. Moving annihilators to the right gives $\|a_1^\dagger a_2^\dagger\Omega\|^2 = \|a_2^\dagger a_1^\dagger\Omega\|^2 = \|\Omega\|^2$, and the inner product of these two vectors is $q\|\Omega\|^2$. Hence

$$
  \big\| a_1^\dagger a_2^\dagger\Omega - a_2^\dagger a_1^\dagger\Omega \big\|^2 = 2(1-q)\,\|\Omega\|^2 .
$$

For $q > 1$ the right side is negative unless $\Omega = 0$. This is the easy half of the theorem of Bożejko and Speicher \cite{bozejko-speicher1991}. With a single mode the obstruction is absent, because there is nothing to antisymmetrise.

**Step 2: super-exponential growth.** In the matching $i \leftrightarrow n+i$, $1 \le i \le n$, any two arcs cross, so it has $\binom{n}{2}$ crossings. All terms of $T_n(q)$ are positive, so $T_n(q) \ge q^{n(n-1)/2}$. The exponent is quadratic in $n$, and $T_n(q)$ outgrows $c^n$ for every constant $c$.

**Step 3: matchings and the $q$-Hermite recurrence.** Let $H_0 = 1$, $H_1 = x$ and $xH_k = H_{k+1} + [k]_q H_{k-1}$. Call an arc of a partial matching *open* if its right end is not yet placed, and count a crossing whenever an open arc starts under a closed one. Then

$$
  x^N = \sum_{f} q^{\mathrm{cr}(f)} H_{\mathrm{open}(f)}(x),
$$

where $f$ runs over the partial matchings of $N$ points. To see this, add a point on the right. It either opens an arc, which gives the term $H_{k+1}$, or it closes one of the $k$ open arcs. Closing the arc with $j$ open arcs to its right adds exactly $j$ crossings, so the $k$ choices together give $1 + q + \cdots + q^{k-1} = [k]_q$. This is the recurrence for $xH_k$. Consequently, a linear functional that sends $1$ to $1$ and kills $H_k$ for all $k \ge 1$ has the moments $T(N)$.

**Step 4: Hankel determinants.** Let $c(N,k)$ be the sum of $q^{\mathrm{cr}(f)}$ over the partial matchings of $N$ points with $k$ open arcs. Cut a perfect matching of $i + j$ points after the $i$-th point. If $k$ arcs cross the cut, the left part has $k$ open arcs, so does the mirror image of the right part, and the ways of joining them contribute $[k]_q! = [1]_q\cdots[k]_q$. So

$$
  T(i+j) = \sum_k c(i,k)\, c(j,k)\, [k]_q! .
$$

The numbers $c(i,k)$ vanish for $k > i$ and $c(i,i) = 1$. The Hankel form of size $n$ is therefore a diagonal form with entries $[0]_q!, \ldots, [n-1]_q!$ in a basis reached by a unitriangular change, and its determinant is $\prod_{k<n}[k]_q! = \prod_{k=1}^{n-1}[k]_q^{\,n-k} > 0$. For example, the determinant of size $3$ is $1 + q$.

**Step 5: a measure.** Put $v = \tfrac14\ln q$. Let $\xi$ be Gaussian with variance $v$ and mean $v$ or $-v$, each with probability $\tfrac12$, and let

$$
  x = \frac{2\sinh\xi}{\sqrt{q-1}} .
$$

By Step 3 it is enough that $\mathbb{E}\,H_k(x) = 0$ for $k \ge 1$. For odd $k$ this holds because $H_k$ is odd and the law of $\xi$ is symmetric. For even $k$ the two means give the same value, so take the mean $v$. With $P_k = (q-1)^{k/2}H_k(x)$ the recurrence is $P_{k+1} = (e^{\xi} - e^{-\xi})P_k - (q^k - 1)P_{k-1}$, and the Gaussian integral $g(m) = \mathbb{E}\,e^{m\xi} = q^{m/4 + m^2/8}$ gives, by induction on $k$ for all $m$ at once,

$$
  \mathbb{E}\,\big(P_k\, e^{m\xi}\big) = g(m+k)\prod_{i=0}^{k-1}\Big(1 - q^{\,i-(m+k)/2}\Big).
$$

At $m = 0$ and $k = 2l \ge 2$ the factor $i = l$ is zero. So the law of $x$ is a probability measure whose moments are $T(N)$, and all its moments are finite.

**No moment-generating function.** Let $\mu$ be any measure with these moments, and suppose $M = \int e^{t|x|}\,d\mu$ is finite for some $t > 0$. Since $(t|x|)^{2n} \le (2n)!\,e^{t|x|}$, Step 2 gives $q^{n(n-1)/2} \le T_n(q) \le (2n)!\,t^{-2n}M$ for every $n$. The ratio of consecutive terms of $q^{n(n-1)/2}t^{2n}/(2n)!$ is $q^n t^2/((2n+1)(2n+2))$, which tends to infinity, so this is impossible. The obstruction is therefore to the Fock-space construction, not to the existence of a measure. $\square$
