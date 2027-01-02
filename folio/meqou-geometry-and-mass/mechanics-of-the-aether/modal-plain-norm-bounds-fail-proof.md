The idea is to put equal amounts of velocity into many neighbouring modes. The energy then counts the modes once, while each mode of the advection collects a contribution from all of them, so its square grows faster.

Only three properties of $w_k = [k]_q$ are used: $w$ is increasing in $k \ge 0$, $w_0 = 0$, and $w_1 = 1$. Monotonicity follows from $[k+1]_q = q\,[k]_q + q^{-k} \ge [k]_q$ for $q \ge 1$.

Fix $n \ge 1$ and put $a = w_{2n}$, $b = w_{3n}$. Define the velocity in three blocks:
$$
  \hat v_k = 1 \ (0 \le k < 2n), \qquad
  \hat v_k = \frac{a}{w_k} \ (2n \le k < 3n), \qquad
  \hat v_k = \frac{ab}{w_k^2} \ (3n \le k < 4n).
$$
The blocks are chosen so that no single mode is large in any of the three norms. Since $w$ is increasing, $0 \le \hat v_k \le 1$, $w_k \hat v_k \le a$ and $w_k^2 \hat v_k \le ab$ for every $k$. There are $4n$ modes, so
$$
  \lVert v \rVert^2 \le 4n, \qquad \Omega \le 4n\,a^2, \qquad \sum_k (w_k^2 \hat v_k)^2 \le 4n\,a^2b^2 .
$$

Now let $3n \le m < 4n$. In the sum for $\widehat{B(v)}_m$ keep only the terms with $2n \le k < 3n$. Then $m - k < 2n$, so $\hat v_{m-k} = 1$, and $w_k \hat v_k = a$. There are $n$ such terms and every other term is non-negative, hence $\widehat{B(v)}_m \ge n a$. For the same $m$ one has $w_m^2 \hat v_m = ab$. Therefore the pairing of the advection with the Laplacian satisfies
$$
  \sum_m w_m^2 \hat v_m \widehat{B(v)}_m \ge n \cdot ab \cdot na = n^2 a^2 b .
$$

*Item 1.* By Cauchy--Schwarz, $n^4 a^4 b^2 \le \lVert B(v) \rVert^2 \cdot 4n\,a^2 b^2$, so $\lVert B(v) \rVert^2 \ge \tfrac14 n^3 a^2$. On the other side $C \lVert v \rVert^2 \Omega \le 16\, C n^2 a^2$. The left side is larger as soon as $n > 64\,C$.

*Item 2.* The cubic stretching term has a sign, and the blocks make it positive for $-v$. Along the flow,
$$
  \frac{d\Omega}{dt} = -2 \sum_m w_m^2 \hat v_m \widehat{B(v)}_m - 2\nu \sum_m (w_m^2 \hat v_m)^2 .
$$
Take the velocity $-s v$ with $s > 0$. The first term becomes $2 s^3 \sum_m w_m^2 \hat v_m \widehat{B(v)}_m \ge 2 s^3 n^2 a^2 b$, and the viscous term is at most $8 \nu s^2 n\, a^2 b^2$ in size. The claimed upper bound is at most $16\, C s^4 n^2 a^2/\nu$. The scale $s$ is free, and $s$ proportional to $\nu b/(C+1)$ balances the stretching term against the claimed bound. With $s = \nu b / (16 (C+1))$ the stretching term exceeds $16\, C s^4 n^2 a^2 / \nu$ by at least $s^3 n^2 a^2 b$. This is larger than the viscous term once $n > 128\,(C+1)$. $\square$
