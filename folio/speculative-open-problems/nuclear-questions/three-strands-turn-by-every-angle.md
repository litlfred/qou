Let $\sigma_0, \sigma_1$ be the crossings of three strands in the Hecke algebra $H_3(q)$, with $\sigma_i^2 = h\sigma_i + 1$ and $h = q - q^{-1}$. Put
$$
  K = \sigma_0\sigma_1 - \sigma_1\sigma_0,
  \qquad
  m = h^2 + 3 = q^2 + 1 + q^{-2} = [3]_q .
$$

1. *The commutator generates a turn.* $K^2 = \sigma_0\sigma_1 + \sigma_1\sigma_0 - h(\sigma_0 + \sigma_1) - 2$ and $K^3 = -m K$. On the two-dimensional representation $V_{(2,1)}$, for $q$ in a field, $K^2 = -m$.
2. *Turns.* For $s, t$ with $s^2 = 2t - m t^2$ put $T(s,t) = 1 + sK + tK^2$ and $c = 1 - mt$, so that $c^2 + m s^2 = 1$. Then $T(s,t)\,T(-s,t) = 1$ and $(T^2 - 2c\,T + 1)K = 0$. The product of two turns is a turn, with $c'' = cc' - m ss'$ and $s'' = sc' + cs'$, the addition law of cosine and sine. On $V_{(2,1)}$ the turn has trace $2c$ and determinant $1$, and satisfies $T^2 - 2cT + 1 = 0$.
3. *Rational turns.* Every $u$ for which $1 + mu^2$ is invertible gives a turn with cosine $c = (1 - mu^2)/(1 + mu^2)$, whose coefficients are rational in $q$ and $u$.
4. *Every angle occurs.* Let $q \ne 0$ be real. For every real $\theta$ the element
$$
  T_\theta = 1 + \frac{\sin\theta}{\sqrt m}\,K + \frac{1 - \cos\theta}{m}\,K^2
$$
is a turn with $c = \cos\theta$. On $V_{(2,1)}$ it has trace $2\cos\theta$, determinant $1$ and eigenvalues $e^{+i\theta}$ and $e^{-i\theta}$.

So at real $q$ the algebra $H_3(q)$ contains elements with the eigenvalues $e^{\pm i\theta}$ on $V_{(2,1)}$, and it contains them for every $\theta$. That such an operator exists is no evidence for a particular angle.
