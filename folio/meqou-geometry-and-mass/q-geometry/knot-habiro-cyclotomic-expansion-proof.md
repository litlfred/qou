By the cyclotomic expansion criterion, a sequence $J_N$ has an expansion as in item 1 exactly when (I) on every range $N \le K$ it is, up to a power of $q^N$, a polynomial in $q^N$ with coefficients in $\mathbb{Z}[q^{\pm 1}]$, and (S) $J_{r-N} - J_N$ is divisible by the cyclotomic polynomial $\Phi_r$ for $0 < N < r$. Both properties come from one idea: write $J_N$ as a sum over states, and let the parameter $N$ in the weights of the states vary independently of the range of the summation indices.

*The state sum.* Put $\{m\} = u^{2m} - u^{-2m}$. Let $V$ have the basis $e_0, e_1, \ldots$. For an integer $\nu$ a positive crossing acts by

$$
  e_k \otimes e_l \;\longmapsto\; \sum_{m \ge 0} c_\nu(k,l,m)\; e_{l-m} \otimes e_{k+m}, \qquad
  c_\nu(k,l,m) = u^{xy + m(y-x) - m^2 - m} \begin{bmatrix} l \\ m \end{bmatrix} \prod_{t=0}^{m-1} \{\nu - 1 - k - t\},
$$

with $x = 2k - \nu + 1$, $y = 2l - \nu + 1$, and the Gaussian binomial $\begin{bmatrix} l \\ m \end{bmatrix}$ symmetric under $u \mapsto u^{-1}$. A negative crossing acts by the same formula with $u^{-1}$ for $u$ and with the two strands exchanged. For $\nu = N$ and indices $0 \le k < N$ these are the matrices that define $J_N$. In a crossing the index $k$ goes up by $m$ along its strand and the index $l$ goes down by $m$. So the operator of a braid is a sum over the ways to choose $m$ at each crossing, and $J_N$ is the sum over the closed states whose index at the open strand is $0$. Each closed strand with index $k$ has the weight $u^{2x}$, and the framing is corrected by $u^{-(\nu^2-1)w}$, where $w$ is the sum of the signs of the crossings.

*Closed states of a knot do not cross $N$.* Let $\nu = N$. If an index goes up from $k < N$ to $k + m \ge N$, then the product in $c_N(k,l,m)$ contains $\{0\} = 0$. So an index below $N$ stays below $N$ along its strand. In a closed state of a knot all strands form one cycle, so either all indices are below $N$ or all are at least $N$. This is the place where it matters that $K$ is a knot.

*Property (I).* Fix $K$ and let the indices run over $0 \le k < K$, with the index $0$ at the open strand. For $\nu = N \le K$ only states with all indices below $N$ contribute, and the sum is $J_N$. So one finite sum $F_K(\nu)$ gives $J_N$ for all $N \le K$. It remains to see how it depends on $\nu$. Up to factors that are Laurent polynomials in $q$ and $q^\nu$, the coefficient $c_\nu(k,l,m)$ is

$$
  u^{(\nu-1)^2 - 2(\nu-1)(k+l-m)} .
$$

If $\theta$ is the sum of all indices, each multiplied by the number of its strand position, then a positive crossing changes $\theta$ by $k + m - l$, which differs from $-(k+l-m)$ by the even number $2k$. A negative crossing gives the same with the opposite signs. Along a closed state the changes of $\theta$ add up to $0$, so of these powers only $u^{(\nu-1)^2 w}$ is left. Together with the framing factor and the weights $u^{-2(\nu-1)}$ of the $n$ closed strands the total is $u^{-2(\nu-1)(w+n)}$. The permutation of the braid is a cycle of length $n+1$, so its sign is $(-1)^n$; it is also $(-1)^w$. Hence $w + n$ is even, the total is a power of $q^{\nu-1}$, and $F_K(\nu)$ is a Laurent polynomial in $q$ and $q^\nu$ with integer coefficients. This is (I), and with $K = N$ it shows $J_N \in \mathbb{Z}[q^{\pm 1}]$.

*Property (S): the open index does not matter at a root of unity.* Let $u$ be such that $q = u^4$ is a primitive $r$-th root of unity in a field of characteristic $0$, and take $K = r$, so that the indices run over $0 \le k < r$, with any integer $\nu$. The operator $E e_k = \{k\} e_{k-1}$ acts on $V \otimes V$ by $E \otimes u^{x} + u^{-x} \otimes E$, where $u^x$ multiplies $e_k$ by $u^{2k-\nu+1}$. The crossings commute with this action. Comparing the coefficients of $e_{l-m-1} \otimes e_{k+m}$ and using $\{m+1\}\begin{bmatrix} l \\ m+1 \end{bmatrix} = \{l-m\}\begin{bmatrix} l \\ m \end{bmatrix}$, this is an identity between products of two factors $\{\cdot\}$. Leaving out the indices $\ge r$ does no harm, because $E e_r = \{r\} e_{r-1} = 0$. Closing all strands but one preserves the commutation, so the partly closed braid commutes with $E$. Its diagonal entries at $a$ and $a+1$ are then equal for $a + 1 < r$, since $\{a+1\} \ne 0$. So the state sum has the same value for the open index $0$ and for the open index $N$.

*Property (S): the shift by $N$.* Let $\nu = N$ with $0 < N < r$. For the open index $0$ the sum is $J_N$. For the open index $N$ all indices are at least $N$; write them as $k = k' + N$ with $0 \le k' < r - N$. Then $2k - N + 1 = 2k' + N + 1$, which is $x$ for the index $k'$ and $\nu = -N$, and

$$
  c_N(k'+N,\, l'+N,\, m) = c_{-N}(k', l', m)\, \frac{g(k')\, g(l')}{g(l'-m)\, g(k'+m)}, \qquad g(k) = \prod_{t=1}^{N} \{k + t\} .
$$

The factors $g$ do not vanish here and cancel along a closed state, and $\nu^2$ is unchanged. So the sum is $F_{r-N}(-N)$. This is a Laurent polynomial in $q$ and $q^\nu$ at $\nu = -N$, and $q^{-N} = q^{r-N}$, so it equals $F_{r-N}(r-N) = J_{r-N}$. Hence $J_N$ and $J_{r-N}$ have the same value at every primitive $r$-th root of unity $q$, and $\Phi_r$ divides their difference in $\mathbb{Z}[q^{\pm 1}]$.

*Item 1.* The criterion gives the $a_i$. They are unique, because the product for $i = N - 1$ is not zero at dimension $N$, so $J_1, J_2, \ldots$ determine $a_0, a_1, \ldots$ one after the other.

*Item 2.* The product $\prod_{j \le i}(2 - q^j - q^{-j})$ is a unit times $(q;q)_i^2$. It vanishes modulo $(q;q)_N$ for $i \ge N$, so the series $\Phi_K = \sum_i a_i \prod_{j \le i} (2 - q^j - q^{-j})$ converges in the Habiro ring, in which $q$ is a unit. At $q = r^4$ with $q^N = 1$ the terms with $i \ge N$ vanish, and in the others $2 = q^N + q^{-N}$. What is left is the expansion of $J_N$.

*Item 3.* By the theorem of Murakami and Murakami \cite[§§3--4]{murakami-murakami2001} Kashaev's $R$-matrix is, at such an $r$, conjugate by a change of basis to the one that defines $J_N$, up to a scalar factor. Conjugation does not change the number by which the partly closed braid acts, and Murakami and Murakami compensate the scalar factor by the framing normalisation, so the framing-normalised number, after the framing correction $u^{-(\nu^2-1)w}$ above, is unchanged. $\square$
