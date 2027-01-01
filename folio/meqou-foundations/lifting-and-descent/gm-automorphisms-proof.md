*Part 1.* Identify $R[q, q^{-1}] \otimes R[q, q^{-1}]$ with $R[\mathbb{Z} \times \mathbb{Z}]$, so that $\Delta$ sends $q^n$ to $q^{(n,n)}$. Write $p = \sum_n p_n q^n$. Then $p \otimes p = \sum_{m,n} p_m p_n q^{(m,n)}$, while $\Delta p$ is supported on the diagonal. So $p_m p_n = 0$ for $m \neq n$, and $p_n^2 = p_n$. So each $p_n$ is an idempotent, hence $0$ or $1$, and at most one $p_n$ is non-zero. Since $p \neq 0$, $p = q^k$ for one $k$. Conversely, every $q^k$ is group-like.

*Part 2.* An algebra map out of $R[q, q^{-1}]$ is determined by the image $p = \varphi(q)$, which is a unit and in particular non-zero. Both $\Delta\varphi$ and $(\varphi \otimes \varphi)\Delta$ are algebra maps, so they agree exactly when they agree on $q$, that is, when $\Delta p = p \otimes p$. By part 1, $p = q^k$, and $k$ is unique because $R \neq 0$. Conversely, $q^k$ is a group-like unit, so $q \mapsto q^k$ is an endomorphism. The composite of $q \mapsto q^k$ and $q \mapsto q^l$ is $q \mapsto q^{kl}$.

*Part 3.* If $\varphi(q) = q^k$, the image of $\varphi$ is spanned by the powers $q^{kn}$. For $q$ to be in the image, $k$ must divide $1$, so $k = \pm 1$. The maps $q \mapsto q$ and $q \mapsto q^{-1}$ are their own inverses.

*Part 4.* Let $e^2 = e$ and $u_n = (1 - e) + e\,q^n$. Since $1 - e$ and $e$ are orthogonal idempotents, $u_m u_n = u_{m+n}$, so $u_1$ is a unit with inverse $u_{-1}$. For the same reason
$$
  u_1 \otimes u_1 = (1 - e)\, 1 \otimes 1 + e\, q \otimes q = \Delta u_1 .
$$
So $q \mapsto u_1$ is an endomorphism. The coefficient of $q^0$ in $u_1$ is $1 - e$, which is neither $0$ nor $1$, so $u_1$ is not a power of $q$. $\square$
