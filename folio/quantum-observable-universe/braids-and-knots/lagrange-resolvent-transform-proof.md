The resolvents $w_k$ are the eigenvectors of the cyclic shift. A cyclically invariant polynomial must therefore be built from products of eigenvectors whose eigenvalues multiply to $1$, and since the eigenvalues are powers of $\zeta$, this is a condition on the indices mod $n$. That one condition produces all three Bring constraints.

*The shift is diagonal.* With $\sigma(x_j) = x_{j+1}$, indices mod $n$, re-index the sum by $j' = j + 1$:

$$
\sigma(w_k) = \frac{1}{\sqrt n}\sum_j \zeta^{kj}x_{j+1} = \frac{1}{\sqrt n}\sum_{j'}\zeta^{k(j'-1)}x_{j'} = \zeta^{-k}w_k .
$$

Shifting the coordinates multiplies each mode by a phase. The transform is invertible, $x_j = n^{-1/2}\sum_k \zeta^{-kj}w_k$, by the orthogonality $\sum_j \zeta^{rj} = n$ for $r \equiv 0$ and $0$ otherwise, so nothing is lost in the change of coordinates.

*Invariants are index sums.* A monomial $w_{k_1}\cdots w_{k_r}$ is multiplied by $\zeta^{-(k_1 + \cdots + k_r)}$, so it is invariant exactly when $k_1 + \cdots + k_r \equiv 0 \pmod n$. In degree two this pairs each mode $w_k$ with its conjugate $w_{n-k}$.

*The case $n = 5$.* A power sum $p_r = \sum_j x_j^r$ is cyclically invariant. Substituting the inverse transform and summing over $j$, orthogonality kills every monomial except the invariant ones:

$$
p_1 = \sqrt5\,w_0, \qquad p_2 = w_0^2 + 2(w_1w_4 + w_2w_3), \qquad p_3 = \frac{1}{\sqrt5}\sum_{k+l+m \equiv 0} w_kw_lw_m .
$$

So $p_1 = 0$ removes the invariant mode, $w_0 = 0$. With it gone, $p_2 = 0$ becomes the pairing of conjugate modes, $w_1w_4 + w_2w_3 = 0$. For $p_3$, the index triples from $\{1,2,3,4\}$ summing to $5$ or $10$ are the orderings of $\{1,1,3\}$, $\{1,2,2\}$, $\{2,4,4\}$ and $\{3,3,4\}$, three each. Triples of distinct indices sum to $6$, $7$, $8$ or $9$ and never qualify. Hence $p_3 = \tfrac{3}{\sqrt5}(w_1^2w_3 + w_2^2w_1 + w_4^2w_2 + w_3^2w_4)$, and $p_3 = 0$ is the stated cubic. $\square$

The three identities use nothing about $\zeta$ beyond $1 + \zeta + \zeta^2 + \zeta^3 + \zeta^4 = 0$, which is the orthogonality relation in its simplest form; written for the unnormalised resolvents $W_k = \sqrt5\,w_k$ they read $W_0 = p_1$, $W_0^2 + 2(W_1W_4 + W_2W_3) = 5p_2$ and $W_0^3 + 6W_0(W_1W_4 + W_2W_3) + 3(W_1^2W_3 + W_2^2W_1 + W_4^2W_2 + W_3^2W_4) = 25p_3$, and hold over any commutative ring. The converse direction needs only that $2$, $3$ and $5$ can be cancelled: if $w_0$, the quadric and the cubic vanish, the same three identities give $p_1 = p_2 = p_3 = 0$. So the power-sum constraints and the resolvent constraints cut out the same locus.
